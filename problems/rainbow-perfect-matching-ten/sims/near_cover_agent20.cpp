
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <vector>
#include <cstring>
using namespace std;
constexpr int N=12,C=9,A=(1<<C)-1,V=(1<<N)-1;
using U=uint16_t;
int factorColor=-1; uint64_t cap=0; int maxR[C]; int minR[C]; int coverMode=1; int starMode=1; int seedLow=0,seedHigh=1000000; int seedRank=0;
struct State {
 U dom[N][N]{}; U cov[N]{}; U adj[N]{}; int8_t col[N][N]{};
 U cn[N][C]{}; // neighbors of each color at vertex
 int rep[C]{}, rex=0;
 State(){for(int a=0;a<N;a++)for(int b=0;b<N;b++){dom[a][b]=a==b?0:A;col[a][b]=-1;}}
};
uint64_t nodes=0,steps=0,leaves=0,nhall=0,nunit=0,nprune=0,nrep=0,nminimal=0,ncover=0,ncoverprune=0,ncoverdrop=0,nseed=0;
bool capped=false;
inline int bit(int x){return __builtin_ctz((unsigned)x);}
inline int pop(int x){return __builtin_popcount((unsigned)x);}
void forbid(State& s,int rem,int frees,int used){
 if(!rem){if(pop(frees)==2){int a=bit(frees),b=bit(frees^(1<<a));s.dom[a][b]&=used;s.dom[b][a]=s.dom[a][b];}return;}
 int a=bit(rem);rem^=1<<a;
 if(pop(frees)<2)forbid(s,rem,frees|(1<<a),used);
 int z=rem&s.adj[a];while(z){int b=bit(z);z^=1<<b;int c=1<<s.col[a][b];if(!(used&c))forbid(s,rem^(1<<b),frees,used|c);}
}
bool add(State& s,int a,int b,int c){
 int cb=1<<c;if(!(s.dom[a][b]&cb))return false;
 bool ac=s.cn[a][c],bc=s.cn[b][c];
 if(ac&&bc)return false; // every chosen edge in final minimal cover has a leaf
 if((ac&&c==factorColor)||(bc&&c==factorColor))return false;
 if(ac){int z=s.cn[a][c];while(z){int v=bit(z);z&=z-1;if(pop(s.cn[v][c])>1)return false;}}
 if(bc){int z=s.cn[b][c];while(z){int v=bit(z);z&=z-1;if(pop(s.cn[v][c])>1)return false;}}
 if(ac||bc){if(s.rep[c]>=maxR[c])return false;s.rep[c]++;s.rex++;}
 if(s.rex>24)return false;
 s.cn[a][c]|=1<<b;s.cn[b][c]|=1<<a;
 s.dom[a][b]=s.dom[b][a]=0;s.col[a][b]=s.col[b][a]=c;s.adj[a]|=1<<b;s.adj[b]|=1<<a;s.cov[a]|=cb;s.cov[b]|=cb;forbid(s,V^(1<<a)^(1<<b),0,cb);
 return true;
}
bool matchc(int c,const int* opts,int* owner,int& seen){int z=opts[c]&~seen;while(z){int b=bit(z);z^=1<<b;if(seen>>b&1)continue;seen|=1<<b;if(owner[b]<0||matchc(owner[b],opts,owner,seen)){owner[b]=c;return true;}}return false;}

struct Comp { U vertices; uint8_t ctr; uint8_t r; };
struct ColorDP {
 vector<Comp> list[N];
 int memo[1<<N];
 U seen[1<<N]{};
 U support[N]{};
 int maxr;
 ColorDP(int mr):maxr(mr){fill(memo,memo+(1<<N),-1);memo[0]=1;}
 int dp(int rem){
  int &v=memo[rem];if(v>=0)return v;
  int a=bit(rem);v=0;for(const auto &q:list[a])if((q.vertices&rem)==q.vertices){
   v|=dp(rem^q.vertices)<<q.r;
  }
  v&=(1<<(maxr+1))-1;return v;
 }
 void trace(int rem,int target){
  if(!rem)return;
  target &= ~seen[rem];if(!target)return;seen[rem]|=target;
  int a=bit(rem);
  for(auto &q:list[a])if((q.vertices&rem)==q.vertices){
   int r=rem^q.vertices;int t=(target>>q.r)&dp(r);
   if(t){
    int ctr=q.ctr;int leaves=q.vertices^(1<<ctr);
    support[ctr]|=leaves;
    for(int z=leaves;z;z&=z-1)support[bit(z)]|=1<<ctr;
    trace(r,t);
   }
  }
 }
};
// Enumerate every compatible complete monochromatic star component.
// Edges already assigned this color must be retained, and no new edge
// may consume more degree excess at its center than remaining capacity.
int colorfilter(State& s,int c,int low,int high,bool &changed){
 int cb=1<<c, poss[N],extra[N];
 int um=0;
 for(int a=0;a<N;a++){
  poss[a]=s.cn[a][c];for(int b=0;b<N;b++)if(s.dom[a][b]&cb)poss[a]|=1<<b;
  extra[a]=2-(pop(s.adj[a])-pop(s.cov[a]));
  if(!(s.cov[a]&cb))um++;
 }
 if(!um) return (s.rep[c]>=low&&s.rep[c]<=high)?(1<<s.rep[c]):0;
 // cheap exact test of the maximum number of future 2-covered edges:
 // all vertices initially uncovered that become new component centers
 // need at least one edge among initially uncovered vertices.
 ColorDP d(high);
 for(int a=0;a<N;a++){
  int z=poss[a];int maxdegree=min(3, max(1,pop(s.cn[a][c]))+extra[a]);
  // target R>=d-1 at any star center
  maxdegree=min(maxdegree,high+1);
  // leaf candidate must have no other already assigned neighbor of c.
  int good=0;
  for(int q=z;q;q&=q-1){int b=bit(q);if(!(s.cn[b][c]&~(1<<a)))good|=1<<b;}
  if(s.cn[a][c]&~good)continue;
  // K2, only smaller endpoint as center.
  if(pop(s.cn[a][c])<=1)for(int q=good&~((1<<(a+1))-1);q;q&=q-1){
   int b=bit(q);if(s.cn[a][c]&&s.cn[a][c]!=(1<<b))continue;
   U vertices=(1<<a)|(1<<b);d.list[a].push_back({vertices,(uint8_t)a,0});
  }
  if(maxdegree<2)continue;
  // enumerate all pairs/triples of allowed leaves, retaining the current neighbors.
  for(int q=good;q;q&=q-1){int b=bit(q);
   for(int t=q&(q-1);t;t&=t-1){int f=bit(t);int mask=(1<<b)|(1<<f);
    if(!(s.cn[a][c]&~mask)){U vertices=mask|(1<<a);d.list[bit(vertices)].push_back({vertices,(uint8_t)a,1});}
    if(maxdegree<3)continue;
    for(int h=t&(t-1);h;h&=h-1){int g=bit(h);int mm=mask|(1<<g);
     if(!(s.cn[a][c]&~mm)){U vertices=mm|(1<<a);d.list[bit(vertices)].push_back({vertices,(uint8_t)a,2});}
    }
   }
  }
 }
 int allowed=0;for(int r=low;r<=high;r+=2)allowed|=1<<r;
 int ok=d.dp(V)&allowed;
 ncover++;
 if(!ok){ncoverprune++;return 0;}
 d.trace(V,ok);
 for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)if((s.dom[a][b]&cb)&&!(d.support[a]>>b&1)){
  s.dom[a][b]&=~cb;s.dom[b][a]=s.dom[a][b];changed=true;ncoverdrop++;
 }
 return ok;
}

bool propagate(State& s){
 bool changed=true;while(changed){changed=false;
 int lower[C],upper[C],required=0;
 for(int c=0;c<C;c++){
   lower[c]=max(minR[c],((s.rep[c]+1)/2)*2);
   if(lower[c]>maxR[c]){nrep++;return false;}
   required+=lower[c];
 }
 for(int c=0;c<C;c++)upper[c]=min(maxR[c],24-required+lower[c]);
 if(required>24){nrep++;return false;}
 // Capacity at a vertex: 2 excess incidences minus those already present.
 int extra[N],allowedDup[N];for(int a=0;a<N;a++){
  extra[a]=2-(pop(s.adj[a])-pop(s.cov[a]));if(extra[a]<0)return false;
  allowedDup[a]=s.cov[a];if(!extra[a])allowedDup[a]=0;
  if(factorColor>=0)allowedDup[a]&=~(1<<factorColor);
  for(int z=allowedDup[a];z;z&=z-1){int c=bit(z);bool fail=false;
    for(int q=s.cn[a][c];q;q&=q-1)if(pop(s.cn[bit(q)][c])>1){fail=true;break;}
    if(fail)allowedDup[a]&=~(1<<c);
  }
  // Existing excess may only grow by available unused slots beyond unmet colors.
  int slots=0;for(int b=0;b<N;b++)slots+=s.dom[a][b]!=0;
  int need= C-pop(s.cov[a]);
  if(slots<need)return false;
  extra[a]=min(extra[a],slots-need);
  if(!extra[a])allowedDup[a]=0;
 }
 int capsum=0;for(int a=0;a<N;a++)capsum+=extra[a];if(s.rex+capsum<required){nrep++;return false;}
 // if a color already has spanning support but is nonexceptional contrary to assumption, reject.
 for(int c=0;c<C;c++)if(c!=factorColor&&s.rep[c]<2){
   int avail=0;
   for(int a=0;a<N;a++)if((allowedDup[a]>>c)&1){
     int q=0;for(int b=0;b<N;b++)if(!(s.cov[b]>>c&1)&&(s.dom[a][b]>>c&1))q++;
     avail+=min(extra[a],q);
   }
   // unmet vertices can subsequently become centers; count conservatively
   int um=0;for(int a=0;a<N;a++)if(!(s.cov[a]>>c&1))um++;
   if(um==0 || (um==1&&avail==0)){nrep++;return false;}
 }
 // Drop assignments that cannot occur in a minimal star cover, or violate budget.
 for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)if(s.dom[a][b]){
  int m=s.dom[a][b];
  m&=~(s.cov[a]&s.cov[b]);
  m&=~(s.cov[a]&~allowedDup[a]);
  m&=~(s.cov[b]&~allowedDup[b]);
  for(int z=m&(s.cov[a]|s.cov[b]);z;z&=z-1){
   int c=bit(z),r=s.rep[c]+1;
   int nr=required-lower[c]+max(minR[c],((r+1)/2)*2);
   if(nr>24||r>upper[c])m&=~(1<<c);
  }
  if(m!=s.dom[a][b]){changed=true;s.dom[a][b]=s.dom[b][a]=m;}
 }
 // Hall support
 for(int a=0;a<N;a++){
  int need=A^s.cov[a];if(!need)continue;int opts[C]={},slots=0;for(int b=0;b<N;b++){int m=s.dom[a][b];if(!m)continue;slots|=1<<b;for(int z=m&need;z;z&=z-1)opts[bit(z)]|=1<<b;}
  if(pop(slots)<pop(need))return false;
  int order[C],k=0;for(int z=need;z;z&=z-1){int c=bit(z);if(!opts[c])return false;order[k++]=c;}sort(order,order+k,[&](int a,int b){return pop(opts[a])<pop(opts[b]);});
  int owner[N];fill(owner,owner+N,-1);for(int i=0;i<k;i++){int seen=0;if(!matchc(order[i],opts,owner,seen))return false;}
  int loc[C];fill(loc,loc+C,-1);int reach[N],free=0;for(int b=0;b<N;b++){reach[b]=1<<b;if(owner[b]>=0){loc[owner[b]]=b;reach[b]|=opts[owner[b]];}else if(slots>>b&1)free|=1<<b;}
  for(int j=0;j<N;j++)for(int b=0;b<N;b++)if(reach[b]>>j&1)reach[b]|=reach[j];
  for(int b=0;b<N;b++)if(s.dom[a][b]){int m=s.dom[a][b];if(!(reach[b]&free)){m&=need;for(int z=m;z;z&=z-1){int c=bit(z);if(!(reach[b]>>loc[c]&1))m^=1<<c;}}
   if(m!=s.dom[a][b]){changed=true;s.dom[a][b]=s.dom[b][a]=m;}
  }
 }
 // Exact monochromatic-star completion support. Invoke on sufficiently constrained colors.
 if(coverMode){
  int minPossible=0;int any=0;
  for(int c=0;c<C;c++){
    int um=0;for(int a=0;a<N;a++)um+=!(s.cov[a]>>c&1);
    int threshold=coverMode==1?4:coverMode==2?6:coverMode==3?8:12;
    if(um>threshold){minPossible+=lower[c];continue;}
    int ok=colorfilter(s,c,lower[c],upper[c],changed);
    if(!ok)return false;
    minPossible+=bit(ok);any++;
  }
  if(minPossible>24){nrep++;return false;}
 }
 }return true;
}
void show(const State&s){cerr<<"COUNTEREXAMPLE\n";for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)if(s.col[a][b]>=0)cerr<<a<<" "<<b<<" "<<(int)s.col[a][b]<<"\n";}
bool solve(State s){
 if(capped)return false;
 nodes++;if(cap&&nodes>cap){capped=true;return false;}
 while(true){steps++;if(!propagate(s)){nhall++;return false;}
 int bestn=N+1,ba=-1,bc=-1,bz=0,bscore=-100000;
 for(int a=0;a<N;a++)for(int m=A^s.cov[a];m;m&=m-1){int c=bit(m),z=0;for(int b=0;b<N;b++)if(s.dom[a][b]>>c&1)z|=1<<b;int n=pop(z);if(!n){nprune++;return false;}int score=100*pop(s.adj[a])+10*pop(s.cov[a])+(maxR[c]==2?5:0)+(c>=5?1:0);
 if(n<bestn||(n==bestn&&score>bscore)){bestn=n;ba=a;bc=c;bz=z;bscore=score;}}
 if(ba<0){for(int c=0;c<C;c++)if(s.rep[c]<minR[c]||s.rep[c]>maxR[c])return false;leaves++;show(s);return true;}
 if(bestn==1){nunit++;if(!add(s,ba,bit(bz),bc))return false;continue;}
 int z1=0,z2=0;for(int z=bz;z;z&=z-1){int b=bit(z);if(s.cov[b]>>bc&1)z2|=1<<b;else z1|=1<<b;}
 for(int z:{z1,z2})while(z){int b=bit(z);z^=1<<b;State t=s;if(add(t,ba,b,bc)&&solve(t))return true;if(capped)return false;}
 return false;
 }}
using Mask=__uint128_t;
int edgeid[N][N];
struct PM{array<int,N> mate; Mask mask;};
vector<PM> P;
void gen(int rem,PM m){if(!rem){P.push_back(m);return;}int a=bit(rem);rem^=1<<a;for(int b=a+1;b<N;b++)if((rem>>b&1)&&((a^1)!=b)){PM z=m;z.mate[a]=b;z.mate[b]=a;z.mask|=Mask(1)<<edgeid[a][b];gen(rem^(1<<b),z);}}
vector<array<int,N>> grp;
void group(){array<int,5> p={0,1,2,3,4};do{for(int f=0;f<64;f++){array<int,N> g;for(int i=0;i<6;i++)for(int j=0;j<2;j++)g[2*i+j]=2*(i==5?5:p[i])+(j^(f>>i&1));grp.push_back(g);}}while(next_permutation(p.begin(),p.end()));}
Mask permute(PM const&m,array<int,N>const&g){Mask z=0;for(int i=0;i<N;i++)if(i<m.mate[i])z|=Mask(1)<<edgeid[g[i]][g[m.mate[i]]];return z;}

bool seeds(State base,const vector<int>& stab){
 if(!starMode)return solve(base);
 int u=10;
 vector<int> colors;
 for(int c=5;c<9;c++)if(c!=factorColor)colors.push_back(c);
 int k=colors.size();
 vector<int> cur(k);
 bool found=false;
 // first k-1 colors are indistinguishable fixed-deficiency-one colors; color 8 arbitrary.
 auto rec=[&](auto &&self,int j,int used)->void{
  if(found||capped)return;
  if(j==k){
   vector<int> best=cur;
   for(int gi:stab){
    auto &g=grp[gi];if(g[u]!=u)continue;
    vector<int> t=cur;for(int i=0;i<k;i++)t[i]=g[cur[i]];
    sort(t.begin(),t.end()-1);
    if(t<best)best=t;
   }
   if(best!=cur)return;
   int rank=seedRank++;
   if(rank<seedLow||rank>=seedHigh)return;
   State s=base;
   for(int i=0;i<k;i++)if(!add(s,u,cur[i],colors[i]))return;
   nseed++;
   uint64_t before=nodes; cerr<<"seed="<<rank<<" tuple=";for(int x:cur)cerr<<x<<",";cerr<<"\n";
   if(solve(s))found=true;
   cerr<<"seed="<<rank<<" nodes="<<nodes-before<<" capped="<<capped<<" found="<<found<<"\n";
   return;
  }
  for(int v=0;v<10;v++)if(!(used>>v&1)&&(base.dom[u][v]>>colors[j]&1)){
   if(j>0&&j<k-1&&v<=cur[j-1])continue;
   cur[j]=v;self(self,j+1,used|(1<<v));
  }
 };
 rec(rec,0,0);
 return found;
}
int main(int argc,char**argv){
 factorColor=argc>1?atoi(argv[1]):5;
 int only=argc>2?atoi(argv[2]):-1;
 cap=argc>3?strtoull(argv[3],nullptr,10):0;
 coverMode=argc>4?atoi(argv[4]):1;
 starMode=argc>5?atoi(argv[5]):1;
 seedLow=argc>6?atoi(argv[6]):0; seedHigh=argc>7?atoi(argv[7]):1000000;
 for(int c=0;c<C;c++){minR[c]=c==factorColor?0:2;maxR[c]=c==factorColor?0:(c>=5&&c<=7?2:6);}
 int j=0;for(int a=0;a<N;a++)for(int b=a+1;b<N;b++)edgeid[a][b]=edgeid[b][a]=j++;
 State base;for(int c=0;c<5;c++)assert(add(base,2*c,2*c+1,c));
 group();
 if(factorColor<0){vector<int> stab;for(int i=0;i<(int)grp.size();i++)stab.push_back(i);if(seeds(base,stab))return 1;}
 else {
 gen(V,PM{});map<Mask,int> ix;for(int i=0;i<(int)P.size();i++)ix[P[i].mask]=i;
 vector<int> orb(P.size(),-1);vector<vector<int>> stabs(P.size());
 for(int i=0;i<(int)P.size();i++)if(orb[i]<0){for(int g=0;g<(int)grp.size();g++){auto z=permute(P[i],grp[g]);orb[ix.at(z)]=i;if(z==P[i].mask)stabs[i].push_back(g);}}
 for(int i=0;i<(int)P.size();i++)if(orb[i]==i&&(only<0||only==i)){
  State s=base;bool ok=true;for(int a=0;a<N;a++)if(a<P[i].mate[a])if(!add(s,a,P[i].mate[a],factorColor)){ok=false;break;}if(!ok)continue;
  cerr<<"factor="<<i<<" nodes="<<nodes<<" stab="<<stabs[i].size()<<"\n";
  if(seeds(s,stabs[i]))return 1;
  if(capped)break;
  cerr<<"complete factor="<<i<<" nodes="<<nodes<<" seeds="<<nseed<<"\n";
 }
 }
 cout<<"factorColor="<<factorColor<<" only="<<only<<" coverMode="<<coverMode<<" starMode="<<starMode<<" nodes="<<nodes<<" steps="<<steps<<" seeds="<<nseed<<" hall="<<nhall<<" unit="<<nunit<<" repeat="<<nrep<<" coverCalls="<<ncover<<" coverReject="<<ncoverprune<<" coverDrop="<<ncoverdrop<<" leaves="<<leaves<<" capped="<<capped<<"\n";
 return capped?2:leaves?1:0;
}
