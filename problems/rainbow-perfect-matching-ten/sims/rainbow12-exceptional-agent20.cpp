#include <array>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <chrono>
#include <cassert>
using namespace std;
constexpr int MAXN=12, MAXB=9;
int n=12,s=5,b=9,full,V,Emax=66,vertexCap=11,degMin=9,maxnodes=0,fac=1,minEdges=62;
long long nodes=0,dead=0,unit=0,leaf=0,matchings=0; int initialMode=0;
inline int bit(int x){return __builtin_ctz((unsigned)x);} inline int pop(int x){return __builtin_popcount((unsigned)x);}
struct State{
 uint16_t dom[MAXN][MAXN]{},req[MAXN]{},cov[MAXN]{},adj[MAXN]{};
 uint8_t cnt[MAXN][MAXB]{},deg[MAXN]{};
 int8_t col[MAXN][MAXN]{};
 int e=0;
 State(){for(int i=0;i<n;i++)for(int j=0;j<n;j++){dom[i][j]=(i==j?0:full);col[i][j]=-1;}}
};
bool consistent(State& t,int rem,int exposed,int used,int k){
 // Enumerate matchings of required size that contain the just-added edge.
 if(!k){exposed|=rem;assert(pop(exposed)==2);int u=bit(exposed),v=bit(exposed^(1<<u));++matchings;
  if(t.col[u][v]>=0 && !(used>>t.col[u][v]&1))return false;
  t.dom[u][v]&=used;t.dom[v][u]=t.dom[u][v];return true;
 }
 int u=bit(rem);rem^=1<<u;
 if(pop(exposed)<2 && pop(rem)>=2*k){if(!consistent(t,rem,exposed|(1<<u),used,k))return false;}
 int nb=rem&t.adj[u];while(nb){int v=bit(nb);nb^=1<<v;int c=1<<t.col[u][v];if(!(used&c) && !consistent(t,rem^(1<<v),exposed,used|c,k-1))return false;}
 return true;
}
bool allowed(const State&t,int u,int v,int c){
 if(t.col[u][v]>=0 || t.deg[u]>=vertexCap || t.deg[v]>=vertexCap)return false;
 int x=t.cnt[u][c],y=t.cnt[v][c];
 if(x&&y)return false; // every edge has a degree-one end in a minimal cover
 if(x>=3||y>=3)return false;
 if(x && t.deg[u]-pop(t.cov[u])>=2)return false;
 if(y && t.deg[v]-pop(t.cov[v])>=2)return false;
 if(x==1){for(int w=0;w<n;w++)if(t.col[u][w]==c&&t.cnt[w][c]>=2)return false;}
 if(y==1){for(int w=0;w<n;w++)if(t.col[v][w]==c&&t.cnt[w][c]>=2)return false;}
 return true;
}
bool add(State&t,int u,int v,int c){
 if(!(t.dom[u][v]>>c&1)||!allowed(t,u,v,c)||t.e==Emax)return false;
 t.col[u][v]=t.col[v][u]=c;t.dom[u][v]=t.dom[v][u]=0;t.adj[u]|=1<<v;t.adj[v]|=1<<u;
 t.cov[u]|=1<<c;t.cov[v]|=1<<c;++t.cnt[u][c];++t.cnt[v][c];++t.deg[u];++t.deg[v];++t.e;
 return consistent(t,V^(1<<u)^(1<<v),0,1<<c,s-1);
}
bool augment(int c,const int* opt,int* own,int& seen){for(int q=opt[c]&~seen;q;q&=q-1){int v=bit(q);if(seen>>v&1)continue;seen|=1<<v;if(own[v]<0||augment(own[v],opt,own,seen)){own[v]=c;return true;}}return false;}
bool propagate(State&t){bool change=true;while(change){change=false;
 for(int u=0;u<n;u++)for(int v=u+1;v<n;v++){int old=t.dom[u][v],d=old;for(int z=d;z;z&=z-1){int c=bit(z);if(!allowed(t,u,v,c))d^=1<<c;}if(d!=old){change=true;t.dom[u][v]=t.dom[v][u]=d;}}
 int deficits=0,missing[MAXB]{};
 for(int u=0;u<n;u++){
  int need=t.req[u]&~t.cov[u],opt[MAXB]{},slots=0,allopt=0;
  for(int v=0;v<n;v++)if(t.dom[u][v]){slots|=1<<v;for(int z=t.dom[u][v]&~t.cov[u];z;z&=z-1){int c=bit(z);opt[c]|=1<<v;allopt|=1<<c;}}
  int minNew=max(pop(need),degMin-pop(t.cov[u]));
  if(pop(slots)<minNew||vertexCap-t.deg[u]<minNew||pop(allopt)<minNew|| (need&~allopt))return false;
  deficits+=minNew;
  for(int c=0;c<b;c++)if(!(t.cov[u]>>c&1)&&!opt[c])missing[c]++;
  if(!minNew)continue;
  if(pop(allopt)==minNew && (allopt&~t.req[u])){t.req[u]|=allopt;need|=allopt;change=true;}
  int own[MAXN];fill(own,own+n,-1);int matched=0;
  // Match mandatory missing colors first.
  for(int z=need;z;z&=z-1){int seen=0;if(!augment(bit(z),opt,own,seen))return false;++matched;}
  // Optional uncovered colors can extend this matching without unmatching a mandatory color.
  for(int z=allopt&~need;z;z&=z-1){int seen=0;if(augment(bit(z),opt,own,seen))++matched;}
  if(matched<minNew)return false;
  // Exact support filtering for mandatory requirements only (recompute mandatory matching).
  if(!need)continue;
  fill(own,own+n,-1);for(int z=need;z;z&=z-1){int seen=0;bool ok=augment(bit(z),opt,own,seen);assert(ok);}
  int reach[MAXN],loc[MAXB],free=0;fill(loc,loc+b,-1);
  for(int v=0;v<n;v++){reach[v]=1<<v;if(own[v]>=0){loc[own[v]]=v;reach[v]|=opt[own[v]];}else if(slots>>v&1)free|=1<<v;}
  for(int w=0;w<n;w++)for(int v=0;v<n;v++)if(reach[v]>>w&1)reach[v]|=reach[w];
  for(int v=0;v<n;v++)if(t.dom[u][v]){int old=t.dom[u][v],d=old;if(!(reach[v]&free)){d&=need;for(int z=d;z;z&=z-1){int c=bit(z);if(!(reach[v]>>loc[c]&1))d^=1<<c;}}
   if(d!=old){change=true;t.dom[u][v]=t.dom[v][u]=d;}
  }
 }
 if(t.e+(deficits+1)/2>Emax)return false;
 int available=t.e;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)available+=!!t.dom[u][v];
 if(available<minEdges)return false;
 int bound=0;
 for(int c=0;c<b;c++){
   int covered=0,inc=0,pairs=0,canRepeat=0;
   for(int u=0;u<n;u++){
     covered+=t.cnt[u][c]>0;inc+=t.cnt[u][c];
     if(!t.cnt[u][c]){for(int v=0;v<n;v++)if(!t.cnt[v][c]&&(t.dom[u][v]>>c&1)){pairs++;break;}}
     int degc=t.cnt[u][c];for(int v=0;v<n;v++)degc+=!!(t.dom[u][v]>>c&1);if(degc>=2)canRepeat=1;
   }
   int ec=inc/2,missing=n-covered,lower=ec+missing-pairs/2;
   if(c<b-fac){if(covered==n&&ec==n/2)return false;if(!canRepeat)return false;lower=max(lower,n/2+1);}
   bound+=lower;
 }
 if(bound>available)return false;
 // Missing internal color incidences must be supplied by the two frozen vertices.
 // Each has two surplus incidences at most over one occurrence of every color.
 int excess=0;for(int c=0;c<b;c++)excess+=max(0,missing[c]-2);if(excess>4)return false;
 }return true;}
void print(const State&t){cout<<"LEAF nodes="<<nodes<<" edges="<<t.e<<"\n";for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(t.col[u][v]>=0)cout<<u<<" "<<v<<" "<<(int)t.col[u][v]<<"\n";cout.flush();}
bool solve(State t){++nodes;if(maxnodes && nodes>=maxnodes){cerr<<"LIMIT nodes="<<nodes<<" dead="<<dead<<" matchings="<<matchings<<"\n";exit(2);}if(nodes%1000000==0)cerr<<"nodes="<<nodes<<" dead="<<dead<<" matchings="<<matchings<<"\n";
 while(true){if(!propagate(t)){++dead;return false;}
  int bu=-1,bc=-1,bopts=0,bn=n+1;
  for(int u=n-1;u>=0;u--)for(int z=t.req[u]&~t.cov[u];z;z&=z-1){int c=bit(z),opts=0;for(int v=0;v<n;v++)if(t.dom[u][v]>>c&1)opts|=1<<v;int k=pop(opts);assert(k);if(k<bn){bu=u;bc=c;bopts=opts;bn=k;}}
  if(bu>=0){if(bn==1){++unit;if(!add(t,bu,bit(bopts),bc)){++dead;return false;}continue;}
   for(int z=bopts;z;z&=z-1){State u=t;if(add(u,bu,bit(z),bc)&&solve(u))return true;}return false;
  }
  // No mandatory missing color. Complete the min internal color-degree condition.
  int bv=-1;vector<pair<int,int>> choices;for(int u=0;u<n;u++)if(pop(t.cov[u])<degMin){vector<pair<int,int>> z;for(int v=0;v<n;v++)for(int d=t.dom[u][v]&~t.cov[u];d;d&=d-1)z.emplace_back(v,bit(d));if(bv<0||z.size()<choices.size()){bv=u;choices=move(z);}}
  if(bv>=0){for(auto [v,c]:choices){State u=t;if(add(u,bv,v,c)&&solve(u))return true;t.dom[bv][v]&=~(1<<c);t.dom[v][bv]=t.dom[bv][v];}return false;}
  ++leaf;print(t);return true;
 }
}
using Mask=__uint128_t;
int edgeid[12][12];
struct PM{array<int,12> mate; Mask mask=0;}; vector<PM> factors;
void gen(int rem,PM m){if(!rem){factors.push_back(m);return;}int a=bit(rem);rem^=1<<a;for(int q=rem;q;q&=q-1){int v=bit(q);if(v==(a^1))continue;PM z=m;z.mate[a]=v;z.mate[v]=a;z.mask|=Mask(1)<<edgeid[a][v];gen(rem^(1<<v),z);}}
Mask permute(PM const&m,array<int,12>const&g){Mask z=0;for(int a=0;a<12;a++)if(a<m.mate[a])z|=Mask(1)<<edgeid[g[a]][g[m.mate[a]]];return z;}
#include <map>
int main(int argc,char**argv){if(argc>1)fac=atoi(argv[1]);if(argc>2)initialMode=atoi(argv[2]);if(argc>3)maxnodes=atoi(argv[3]);full=(1<<b)-1;V=(1<<n)-1;minEdges=9*7-fac;
 State t;for(int u=0;u<n;u++)t.req[u]=full;for(int i=0;i<s;i++)assert(add(t,2*i,2*i+1,i));
 auto st=chrono::steady_clock::now();bool result=false;
 if(fac){int e=0;for(int a=0;a<n;a++)for(int v=a+1;v<n;v++)edgeid[a][v]=edgeid[v][a]=e++;gen(V,PM{});map<Mask,int> ix;for(int i=0;i<(int)factors.size();i++)ix[factors[i].mask]=i;vector<int> orb(factors.size(),-1);
 array<int,5> p={0,1,2,3,4};vector<array<int,12>> grp;do{for(int f=0;f<64;f++){array<int,12>g;for(int i=0;i<6;i++)for(int j=0;j<2;j++)g[2*i+j]=2*(i==5?5:p[i])+(j^(f>>i&1));grp.push_back(g);}}while(next_permutation(p.begin(),p.end()));
 for(int i=0;i<(int)factors.size();i++)if(orb[i]<0){for(auto&g:grp)orb[ix.at(permute(factors[i],g))]=i;}
 for(int i=0;i<(int)factors.size();i++)if(orb[i]==i&&(initialMode<0||initialMode==i)){
  State u=t;bool ok=true;for(int a=0;a<n;a++)if(a<factors[i].mate[a])if(!add(u,a,factors[i].mate[a],8)){ok=false;break;}if(!ok)continue;
  for(int a=0;a<n;a++)for(int v=0;v<n;v++)u.dom[a][v]&=~(1<<8);
  cerr<<"factor orbit "<<i<<" nodes="<<nodes<<endl;if(solve(u)){result=true;break;}
 }
 }else{
  if(initialMode){int a[4]={0,2,4,6};if(initialMode==2){a[1]=1;a[2]=2;a[3]=4;}if(initialMode==3){a[1]=1;a[2]=2;a[3]=3;}for(int i=0;i<4;i++)assert(add(t,10,a[i],5+i));}
  result=solve(t);
 }
 cout<<"fac="<<fac<<" mode="<<initialMode<<" minEdges="<<minEdges<<" nodes="<<nodes<<" dead="<<dead<<" unit="<<unit<<" leaf="<<leaf<<" matchings="<<matchings<<" sec="<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<" result="<<result<<endl;return result?3:0;}
