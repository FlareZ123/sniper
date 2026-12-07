#include <array>
#include <cstdlib>
#include <iostream>
#include <string>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <unordered_set>
using U=uint32_t;
const std::vector<std::pair<int,int>> T0={{0,2},{0,3},{0,6},{0,7},{1,2},{1,3},{1,4},{1,5},{1,6},{2,3},{2,5},{2,7},{3,4},{4,5},{4,6},{4,7},{5,7},{6,7}};
const std::vector<std::pair<int,int>> T1={{0,1},{0,5},{0,6},{0,7},{1,2},{1,5},{1,6},{2,3},{2,4},{2,5},{2,6},{3,4},{3,5},{3,7},{4,6},{4,7},{5,7},{6,7}};
int a[8]; uint64_t tot[9],sat[9];
std::unordered_set<U> expected[9],obs[9];
int idx(int i,int j){if(i>j)std::swap(i,j);return j*(j-1)/2+i;}
void dfs(int n,U g){
 ++tot[n]; bool good=true;
 for(int i=0;i<n&&good;++i)for(int j=i+1;j<n;++j)if(!(a[i]>>j&1)){
  int x=a[i]&a[j];bool e=false;
  for(int z=x;z;z&=z-1){int k=__builtin_ctz(z);if(a[k]&x){e=true;break;}}
  if(!e){good=false;break;}
 }
 if(good){++sat[n];assert(expected[n].count(g));obs[n].insert(g);}
 if(n==8)return;
 bool tf[256]; tf[0]=true;
 for(int s=1;s<(1<<n);++s){int i=__builtin_ctz(s), rest=s&(s-1);bool ok=tf[rest];int r=a[i]&rest;
  if(ok)for(int z=r;z;z&=z-1){int k=__builtin_ctz(z);if(a[k]&r){ok=false;break;}}
  tf[s]=ok;
 }
 for(int s=0;s<(1<<n);++s)if(tf[s]){
  a[n]=s;for(int z=s;z;z&=z-1)a[__builtin_ctz(z)]|=1<<n;
  dfs(n+1,g|(U(s)<<idx(0,n)));
  for(int z=s;z;z&=z-1)a[__builtin_ctz(z)]^=1<<n;a[n]=0;
 }
}
void addTemplate(int k,std::vector<std::pair<int,int>> edges){
 bool m[8][8]={};for(auto [i,j]:edges)m[i][j]=m[j][i]=true;
 int map[8];
 auto rec=[&](auto&& self,int n,int used,U g)->void{
  if(used==(1<<k)-1 && (k>=3||n==k)) expected[n].insert(g);
  if(n==8||__builtin_popcount(used)+8-n<k)return;
  for(int i=0;i<k;++i){U h=g;for(int j=0;j<n;++j)if(m[i][map[j]])h|=U(1)<<idx(j,n);map[n]=i;self(self,n+1,used|(1<<i),h);}
 };
 rec(rec,0,0,0);
}
void classify(){
 addTemplate(1,{});addTemplate(2,{{0,1}});addTemplate(3,{{0,1},{0,2},{1,2}});
 std::vector<std::pair<int,int>> e;for(int i=0;i<5;++i){e.emplace_back(i,(i+1)%5);e.emplace_back(i,5);}addTemplate(6,e);
 e.clear();for(int i=0;i<7;++i)for(int j=i+1;j<7;++j)if(j-i!=1&&j-i!=6)e.emplace_back(i,j);addTemplate(7,e);
 addTemplate(8,T0);addTemplate(8,T1);
 dfs(1,0);
 for(int n=1;n<=8;++n){assert(obs[n]==expected[n]);printf("n=%d K4-free=%llu saturated=%llu template-blowups=%zu\n",n,(unsigned long long)tot[n],(unsigned long long)sat[n],expected[n].size());}
}

// Exact convex-hull certificate.
using I=int64_t;using Z=__int128_t;using W=std::array<I,8>;using S=std::array<W,8>;
struct Cut{int mask,pivot; Z score;};
std::vector<std::pair<int,int>> E;
int adj[8]; uint64_t nodes=0,leaves=0,uniform=0,local=0,fail=0;int maxdepth=0; int maxnodes=1000000;
Z edge2(const W&x,const W&y){Z v=0;for(auto [i,j]:E)v+=Z(x[i])*y[j]+Z(x[j])*y[i];return v;}
W subtract(const W&a,const W&b){W w;for(int i=0;i<8;i++)w[i]=a[i]-b[i];return w;}
// x,y balanced mass D/2. Cross coefficient of quadratic is edge2/2D^2.
bool ok(Z v,I D){return v*6498 <= Z(850)*D*D;}
bool sidebound(const S&X,I D){
 // A triangle-free support gives Mantel without subdivision.
 int support=0;for(auto&x:X)for(int i=0;i<8;i++)if(x[i])support|=1<<i;
 bool tri=false;for(int z=support;z&&!tri;z&=z-1){int i=__builtin_ctz(z),r=adj[i]&support;for(int zz=r;zz;zz&=zz-1)if(adj[__builtin_ctz(zz)]&r){tri=true;break;}}
 if(!tri)return true;
 for(int i=0;i<8;i++)for(int j=0;j<=i;j++)if(!ok(edge2(X[i],X[j]),D))return false;
 return true;
}
bool bound(const S&V,const S&X,I D){
 S Y;
 for(int i=0;i<8;i++){
  I sa=0,sb=0;Y[i]=subtract(V[i],X[i]);
  for(int j=0;j<8;j++){assert(X[i][j]>=0&&Y[i][j]>=0);sa+=X[i][j];sb+=Y[i][j];}
  assert(sa==D/2&&sb==D/2);
 }
 return sidebound(X,D)&&sidebound(Y,D);
}
W greedy(const W&w,I D,int mask,int p,int style){W x={};I left=D/2;assert(D%2==0);
 // Choose exact balanced allocation respecting prefix-pivot-suffix.
 int order[8],n=0;
 for(int k=0;k<8;k++){int i=style==1?7-k:k;if(mask>>i&1)order[n++]=i;}
 order[n++]=p;for(int k=0;k<8;k++){int i=style==1?7-k:k;if(i!=p&&!(mask>>i&1))order[n++]=i;}assert(n==8);
 for(int i:order){I take=std::min(w[i],left);x[i]=take;left-=take;}
 assert(!left);return x;}
bool prove(const S&V,I D){
 // Domination by a wheel whose hub merges h and its two non-neighbors.
 // Separate the two extra classes using the hub capacity in each half.
 for(int h=0;h<8;h++)if(__builtin_popcount(adj[h])==5){
  int R=255^((1<<h)|adj[h]);int u=__builtin_ctz(R),v=__builtin_ctz(R&(R-1));
  // In these templates degree 5 vertices all have C5 neighborhoods; test it explicitly.
  bool c5=true;for(int z=adj[h];z;z&=z-1)if(__builtin_popcount(adj[__builtin_ctz(z)]&adj[h])!=2)c5=false;
  if(!c5)continue;
  bool good=true;for(auto&w:V)if(2*(w[h]+w[u])<D||2*(w[h]+w[v])<D){good=false;break;}
  if(good){++local;return true;}
  for(int z=0;z<2;z++,std::swap(u,v)){
   good=true;for(auto&w:V)if(8*(w[h]+w[v])<3*D||w[v]>w[h]+w[u]){good=false;break;}
   if(good){++local;return true;}
  }
 }

 // uniform allocation x=w/2, but weights may be odd. Equivalent scale 2.
 {S V2;for(int i=0;i<8;i++)for(int j=0;j<8;j++)V2[i][j]=2*V[i][j];if(bound(V2,V,2*D)){++uniform;return true;}}
 W w={};for(auto&v:V)for(int i=0;i<8;i++)w[i]+=v[i];I total=8*D;
 I sums[256]={};Z costs[256]={};
 for(int s=1;s<256;s++){int i=__builtin_ctz(s),r=s&(s-1);sums[s]=sums[r]+w[i];costs[s]=costs[r]+Z(w[i])*sums[r&adj[i]];}
 std::vector<Cut> cuts;cuts.reserve(512);
 for(int s=0;s<256;s++)if(sums[s]<=total/2)for(int j=0;j<8;j++)if(!(s>>j&1)&&sums[s]+w[j]>=total/2){
  // side complement (exclude pivot), x_j=total/2-sums[s].
  int t=255^(s|(1<<j));I u=total/2-sums[s];Z a=costs[s]+Z(u)*sums[s&adj[j]],b=costs[t]+Z(w[j]-u)*sums[t&adj[j]];
  if(2*std::max(a,b)*6498<=Z(850)*total*total)cuts.push_back({s,j,std::max(a,b)});
 }
 std::sort(cuts.begin(),cuts.end(),[](auto&a,auto&b){return a.score<b.score;});
 for(auto c:cuts){
  for(int style=0;style<2;style++){
   S X;for(int i=0;i<8;i++)X[i]=greedy(V[i],D,c.mask,c.pivot,style);
   if(bound(V,X,D))return true;
  }
 }
 return false;
}
bool rec(S V,I D,int depth){++nodes;maxdepth=std::max(maxdepth,depth);if(nodes%100000==0)fprintf(stderr,"nodes=%llu leaves=%llu depth=%d uniform=%llu\n",(unsigned long long)nodes,(unsigned long long)leaves,maxdepth,(unsigned long long)uniform);if(depth>=45||nodes>uint64_t(maxnodes)){++fail;return false;}
 if(prove(V,D)){++leaves;return true;}
 int a=0,b=1;Z best=-1;
 for(int i=0;i<8;i++)for(int j=0;j<i;j++){Z d=0;for(int k=0;k<8;k++){I x=V[i][k]-V[j][k];d+=Z(x)*x;}if(d>best){best=d;a=i;b=j;}}
 assert(best>0);
 W mid;for(int k=0;k<8;k++)mid[k]=V[a][k]+V[b][k];for(auto&v:V)for(auto&x:v)x*=2;
 S left=V;left[a]=mid;V[b]=mid;
 return rec(left,D*2,depth+1)&&rec(V,D*2,depth+1);
}
int cover(int k){
 E=k==0?T0:T1;
 for(auto [i,j]:E){adj[i]|=1<<j;adj[j]|=1<<i;}
 int n;assert(bool(std::cin>>n)&&n>0);
 for(int i=0;i<n;i++){
  S V;for(auto&v:V){I sum=0;for(auto&x:v){assert(bool(std::cin>>x)&&x>=0);sum+=x;}assert(sum==120);}
  if(!rec(V,120,0)){fprintf(stderr,"FAIL simplex %d depth=%d nodes=%llu\n",i,maxdepth,(unsigned long long)nodes);return 1;}
 }
 assert(nodes==2*leaves-n&&fail==0);
 printf("PASS template %d simplices=%d nodes=%llu leaves=%llu uniform=%llu transfer=%llu depth=%d\n",k,n,(unsigned long long)nodes,(unsigned long long)leaves,(unsigned long long)uniform,(unsigned long long)local,maxdepth);
 return 0;
}
int main(int argc,char**argv){
 assert(argc>=2);std::string mode=argv[1];
 if(mode=="classify"){classify();return 0;}
 assert(argc==3);int k=atoi(argv[2]);assert(k==0||k==1);
 if(mode=="template"){for(auto [i,j]:k==0?T0:T1)printf("%d %d\n",i,j);return 0;}
 assert(mode=="cover");return cover(k);
}
