// Exhaustive subcubic complement certificate. C++17, no external libraries.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint32_t;
constexpr int MAXN=16;
int n; U all; std::array<U,MAXN> adj{}; std::array<int,MAXN> deg{};
uint64_t graphs, extremizers; int best; std::array<U,MAXN> witness{};
int pop(U x){return __builtin_popcount(x);}
int first(U x){assert(x);return __builtin_ctz(x);}
// Independent direct test in H=overline C: minimal dominating and fort-free.
int direct(){
 for(int v=0;v<n;++v)if(deg[v]==n-1)return 0;
 std::vector<uint8_t> dom(all+1),free(all+1); free[0]=1;
 int total=0;
 for(U S=1;S<=all;++S){
  if(pop(S)>4)continue;
  bool dominates=true,fort=true;
  for(U T=all^S;T;T&=T-1){int v=first(T); int h=pop(S&~adj[v]);
   if(h==0)dominates=false;
   if(h==1)fort=false;
  }
  dom[S]=dominates;
  bool minimal=dominates,ff=!fort;
  for(U T=S;T;T&=T-1){U sub=S^(T&-T);minimal&=!dom[sub];ff&=free[sub];}
  free[S]=ff;
  total+=minimal&&ff;
 }
 return total;
}
struct Counts{int z=0,p=0,n1=0,n2=0,n3=0,q=0,E=0,tri=0,T=0,Q=0,k2=0; bool isolatedH=false;};
Counts structural(){
 Counts s;std::array<U,MAXN> D{}; U positive=0;
 for(int v=0;v<n;++v){
  if(deg[v]==n-1){s.isolatedH=true;return s;}
  if(deg[v]==0)++s.z;else{++s.p;positive|=1u<<v;}
  if(deg[v]==1)++s.n1;if(deg[v]==2)++s.n2;if(deg[v]==3)++s.n3;
  if(deg[v]==3){bool unique=true;for(int u=0;u<v;++u)if(adj[u]==adj[v])unique=false;s.q+=unique;}
  for(U T=adj[v];T;T&=T-1){int u=first(T);D[u]|=adj[v]^(1u<<u);}
 }
 auto twins=[&](int u,int v){return ((adj[u]^adj[v])&~((1u<<u)|(1u<<v)))==0;};
 for(int u=0;u<n;++u){s.E+=pop(D[u]);for(int v=u+1;v<n;++v){
  if(deg[u]==1&&deg[v]==1&&(adj[u]&(1u<<v)))++s.k2;
  if(!(D[u]&(1u<<v)))continue;
  for(int w=v+1;w<n;++w)if((D[u]&D[v])&(1u<<w)){
   ++s.tri;U S=(1u<<u)|(1u<<v)|(1u<<w);bool dom=true,external=false;
   for(int x=0;x<n;++x)if(!(S&(1u<<x))){int k=pop(adj[x]&S);if(k==3)dom=false;if(k==2)external=true;}
   if(dom&&external&&!twins(u,v)&&!twins(u,w)&&!twins(v,w))++s.T;
  }
 }}
 s.E/=2;
 U unseen=positive;
 while(unseen){int r=first(unseen);U comp=1u<<r,front=comp;while(front){int v=first(front);front&=front-1;U add=adj[v]&~comp;comp|=add;front|=add;}
  unseen&=~comp;if(pop(comp)!=8)continue;
  bool cubic=true,bipartite=true;std::array<int,MAXN> color{};color.fill(-1);color[r]=0;front=1u<<r;
  while(front){int v=first(front);front&=front-1;cubic&=deg[v]==3;for(U Z=adj[v];Z;Z&=Z-1){int u=first(Z);if(color[u]<0){color[u]=1-color[v];front|=1u<<u;}else if(color[u]==color[v])bipartite=false;}}
  if(cubic&&bipartite)s.Q+=2;
 }
 return s;
}
int formula(Counts s){if(s.isolatedH)return 0;return s.z+s.p*(s.p-1)/2-s.E-s.k2+s.T+s.Q;}
void eval(){++graphs;int a=direct();auto s=structural();assert(a==formula(s));assert(a<=n*(n+1)/2);
 if(a>best){best=a;extremizers=1;witness=adj;}else if(a==best)++extremizers;
}
// Every possible edge i--j with i<j is decided exactly once, in row i.
void dfs(int i){if(i==n){eval();return;} U avail=0;for(int j=i+1;j<n;++j)if(deg[j]<3)avail|=1u<<j;
 for(U S=avail;;S=(S-1)&avail){int k=pop(S);if(k<=3-deg[i]){
  adj[i]|=S;deg[i]+=k;for(U T=S;T;T&=T-1){int j=first(T);adj[j]|=1u<<i;++deg[j];}
  dfs(i+1);
  for(U T=S;T;T&=T-1){int j=first(T);adj[j]^=1u<<i;--deg[j];}adj[i]^=S;deg[i]-=k;
 }if(!S)break;}
}
void reset(int m){n=m;all=(1u<<n)-1;adj.fill(0);deg.fill(0);}
void edge(int x,int y){assert(!(adj[x]&(1u<<y)));adj[x]|=1u<<y;adj[y]|=1u<<x;++deg[x];++deg[y];}
int main(){
 constexpr uint64_t expected_graphs[]={0,1,2,8,64,768,12068,236926,5651384};
 constexpr int expected_max[]={0,0,2,3,4,8,13,18,25};
 for(int m=1;m<=8;++m){reset(m);graphs=extremizers=0;best=-1;dfs(0);
  assert(graphs==expected_graphs[m]&&best==expected_max[m]);
  std::cout<<n<<" graphs "<<graphs<<" max "<<best<<" extremizers "<<extremizers<<" witness";for(int j=0;j<n;++j)std::cout<<" "<<witness[j];std::cout<<std::endl;
 }
 reset(8);for(int i=0;i<4;++i)for(int j=0;j<4;++j)if(i!=j)edge(i,4+j);
 auto s=structural();assert(s.Q==2&&s.T==0&&s.E==12&&direct()==18&&formula(s)==18);
 reset(14);for(int i=0;i<7;++i)for(int k:{0,1,3})edge(i,7+(i+k)%7);
 s=structural();assert(s.E==42&&s.q==14&&s.tri==70&&s.T==56&&s.Q==0);
 assert(direct()==105&&formula(s)==105);
 std::cout<<"Cube and Heawood certificates PASS\n";
}
