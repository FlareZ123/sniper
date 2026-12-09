#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Mask=unsigned;
int pc(Mask x){return __builtin_popcount(x);}
int first(Mask x){assert(x);return __builtin_ctz(x);}
struct Cert { vector<int> t,nxt,prv; bool ok; };
Cert peel(const vector<Mask>& a,Mask S){
 int n=a.size(); Mask W=((1u<<n)-1)^S; Cert c{vector<int>(n,-1),vector<int>(n,-1),vector<int>(n,-1),false};
 for(int v=0;v<n;++v)if(S>>v&1)c.t[v]=0;
 int k=0;
 while(W){
  int v=-1,w=-1;
  for(int x=0;x<n;++x){Mask z=a[x]&W;if(pc(z)==1){v=x;w=first(z);break;}if(!z&&(W>>x&1)){v=x;break;}}
  if(v<0)return c;
  ++k;
  if(w<0){assert(c.t[v]<0);c.t[v]=k;W^=1u<<v;}
  else{assert(c.nxt[v]<0&&c.prv[w]<0&&c.t[w]<0);c.nxt[v]=w;c.prv[w]=v;c.t[w]=k;W^=1u<<w;if(W>>v&1){c.t[v]=k;W^=1u<<v;}}
 }
 c.ok=true;return c;
}
void verify(const vector<Mask>&a,Mask S,const Cert&c){
 int n=a.size(); vector<int> path(n,-1),deadline(n,n+1),seen(n),position(n,-1);int np=0;
 for(int v=0;v<n;++v)if(c.prv[v]<0){
  int p=0;for(int u=v;u>=0;u=c.nxt[u]){assert(!seen[u]++);path[u]=np;position[u]=p++;assert((c.t[u]==0)==bool(S>>u&1));if(c.nxt[u]>=0){int w=c.nxt[u];assert(a[u]>>w&1);deadline[u]=c.t[w];if(u==v&&!(S>>u&1))assert(c.t[u]==c.t[w]&&c.t[u]>0);else assert(c.t[u]<c.t[w]);}else if(u==v&&!(S>>u&1))deadline[u]=c.t[u];}
  ++np;
 }
 for(int v=0;v<n;++v){assert(seen[v]==1);for(int w=v+1;w<n;++w){bool edge=a[v]>>w&1;if(path[v]==path[w])assert(edge==(abs(position[v]-position[w])==1));else if(edge)assert(c.t[w]<deadline[v]&&c.t[v]<deadline[w]);}}
}
bool extremal(const vector<Mask>&a,int l){
 int n=a.size(),s=n-l;Mask R=(1u<<n)-1;
 while(s--){int u=-1;for(int v=0;v<n;++v)if((R>>v&1)&&pc(a[v]&R)==pc(R)-1){u=v;break;}if(u<0)return false;R^=1u<<u;}
 while(pc(R)>=2){int u=-1,v=-1;for(int x=0;x<n;++x)if((R>>x&1)&&pc(a[x]&R)==pc(R)-1){u=x;break;}if(u<0)return false;for(int x=0;x<n;++x)if(x!=u&&(R>>x&1)&&pc(a[x]&R)==1){v=x;break;}if(v<0)return false;R^=(1u<<u)|(1u<<v);}
 return true;
}
int main(){uint64_t total=0,sets=0,success=0,equalities=0,tf=0;for(int n=1;n<=6;++n){
 vector<pair<int,int>> pairs;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)pairs.push_back({i,j});const Mask all=(1u<<n)-1;
 vector<int> mx(n+1,-1);vector<Mask>a(n),h(n),uni(1u<<n);vector<char> legal(1u<<n),closed(1u<<n);
 for(Mask code=0;code<(1u<<pairs.size());++code){++total;fill(a.begin(),a.end(),0);for(unsigned i=0;i<pairs.size();++i)if(code>>i&1){auto [u,v]=pairs[i];a[u]|=1u<<v;a[v]|=1u<<u;}
  legal[0]=closed[0]=1;uni[0]=0;int l=0,g=0;for(Mask Q=1;Q<=all;++Q){int v=first(Q);uni[Q]=uni[Q^(1u<<v)]|a[v];legal[Q]=closed[Q]=0;for(Mask z=Q;z;z&=z-1){v=first(z);Mask R=Q^(1u<<v);if(legal[R]&&((a[v]|(1u<<v))&~uni[R]))legal[Q]=1;if(closed[R]&&((a[v]|(1u<<v))&~(uni[R]|R)))closed[Q]=1;}if(legal[Q])l=max(l,pc(Q));if(closed[Q])g=max(g,pc(Q));}
  for(Mask S=0;S<=all;++S){++sets;auto c=peel(a,S);assert(c.ok==bool(legal[all^S]));if(c.ok){++success;verify(a,S,c);}}
  int e=pc(code),bound=n*(n-1)/2-l*(l-1)/2+l*l/4;assert(e<=bound);mx[l]=max(mx[l],e);if(e==bound){++equalities;assert(extremal(a,l));}
  bool trianglefree=true, squarefree=true, adjacent2=false;int D=0;for(int v=0;v<n;++v){h[v]=all^(a[v]|(1u<<v));D=max(D,pc(h[v]));}for(int v=0;v<n;++v)for(int w=v+1;w<n;++w){int z=pc(h[v]&h[w]);if(h[v]>>w&1){if(z)trianglefree=false;if(pc(h[v])>=2&&pc(h[w])>=2)adjacent2=true;}if(z>=2)squarefree=false;}
  if(trianglefree&&squarefree){++tf;assert(g==(D==0?1:adjacent2?3:2));if(D<n-1)assert(l==2+min(D,2));}
 }
 for(int l=1;l<=n;++l)if(mx[l]>=0)assert(mx[l]==n*(n-1)/2-l*(l-1)/2+l*l/4);
 cout<<"n="<<n<<" maximum edges by L-length:";for(int l=1;l<=n;++l)if(mx[l]>=0)cout<<" "<<l<<":"<<mx[l];cout<<"\n";
 }cout<<"PASS graphs="<<total<<" seeded subsets="<<sets<<" successful certificates="<<success<<" edge equality cases="<<equalities<<" C3,C4-free complements="<<tf<<"\n";
}
