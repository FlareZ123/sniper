#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <queue>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using Mask=unsigned;
using Part=array<unsigned,16>;
int n; Mask adj[16],all; vector<int> ed,ub; int target;
uint64_t nodes=0; unordered_set<uint64_t> seen;
int pc(Mask x){return __builtin_popcount(x);} int low(Mask x){return __builtin_ctz(x);}
// All subgraphs are induced. Bounds are the greedy, tree, cycle, paired
// bipartite, and one-sided-degree-two bounds, combined by block partitioning.
int connected_upper(Mask S){
 int h=pc(S),e=ed[S]; int val=h+e;
 if(h==1)return 1;
 if(e==h-1)return 3*h/2;
 int col[16];fill(col,col+16,-1); queue<int> q; int u=low(S); q.push(u);col[u]=0;
 bool bip=true; int cnt[2]={},deg[2]={};
 while(!q.empty()) {u=q.front();q.pop();cnt[col[u]]++;deg[col[u]]=max(deg[col[u]],pc(adj[u]&S));
  for(Mask z=adj[u]&S;z;z&=z-1){int v=low(z);if(col[v]<0){col[v]=1-col[u];q.push(v);}else if(col[v]==col[u])bip=false;}}
 if(e==h)return bip?3*h/2+1:3*(h+1)/2;
 if(bip){val=min(val,h+min(cnt[0],cnt[1])+(e+1)/2-1);if(min(deg[0],deg[1])<=2)val=min(val,2*h-1);if(h==6&&e==9)val=min(val,12);}
 return val;
}
void prepare(){all=(1u<<n)-1;ed.assign(all+1,0);ub.assign(all+1,0);for(Mask S=1;S<=all;S++){
 Mask x=S&-S,T=S^x;ed[S]=ed[T]+pc(adj[low(x)]&T);
 Mask R=x,front=x;while(front){int v=low(front);front&=front-1;Mask a=adj[v]&S&~R;front|=a;R|=a;}
 ub[S]=pc(S)+ed[S];if(R==S)ub[S]=min(ub[S],connected_upper(S));
 for(Mask B=T;;B=(B-1)&T){Mask X=B|x,Y=S^X;if(Y)ub[S]=min(ub[S],ub[X]+ub[Y]+ed[S]-ed[X]-ed[Y]);if(!B)break;}
 }}
// Compute cheapest fixed-set certificate. An already observed singleton
// color at a residual vertex is reused or charged to its discard budget.
Mask choose(const Part&c){Mask best=0;int bestedges=1<<20;for(Mask F=0;F<=all;F++){
 if(ed[F]>=bestedges)continue;
 Mask U=all^F;int cost=pc(F)+ub[U];if(cost>target)continue;
 bool proper=true;for(Mask z=F;z&&proper;z&=z-1){int v=low(z);for(Mask y=adj[v]&F;y;y&=y-1)if(c[v]==c[low(y)]){proper=false;break;}}
 if(!proper)continue;
 for(Mask z=U;z&&cost<=target;z&=z-1){int v=low(z);Mask colors=0;for(Mask y=adj[v]&F;y;y&=y-1)colors|=1u<<c[low(y)];cost+=pc(colors);}
 if(cost<=target){best=F;bestedges=ed[F];if(!bestedges)break;}}
 return bestedges==(1<<20)?~0u:best;
}
uint64_t key(Part c){array<int,16> ren;ren.fill(-1);int next=0;uint64_t k=0;for(int i=0;i<n;i++){if(ren[c[i]]<0)ren[c[i]]=next++;k=(k<<4)|ren[c[i]];}return k;}
bool certify(Part c){++nodes;if(!seen.insert(key(c)).second)return true;
 Mask F=choose(c);if(F==~0u)return false;
 // Every coarsening that keeps F proper inherits its certificate. Any
 // other coarsening merges the two endpoint classes of some edge in F.
 for(Mask z=F;z;z&=z-1){int v=low(z);for(Mask y=adj[v]&F&~((1u<<(v+1))-1);y;y&=y-1){auto d=c;unsigned a=c[v],b=c[low(y)];assert(a!=b);for(int i=0;i<n;i++)if(d[i]==b)d[i]=a;if(!certify(d))return false;}}
 return true;
}
int main(){string fam;int h,k;uint64_t bits;while(cin>>fam>>h>>k>>target>>n>>bits){assert(n<=11);fill(adj,adj+16,0);int p=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,p++)if(bits>>p&1){adj[i]|=1u<<j;adj[j]|=1u<<i;}for(int i=0;i<n;i++)assert(pc(adj[i])<=3);
 prepare();seen.clear();nodes=0;Part c{};iota(c.begin(),c.end(),0);bool ok=certify(c);cout<<fam<<' '<<h<<' '<<k<<' '<<target<<' '<<n<<' '<<bits<<' '<<ub[all]<<' '<<ok<<' '<<nodes<<'\n';}}
