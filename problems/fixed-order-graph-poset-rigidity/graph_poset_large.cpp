// Exact enumeration and color refinement of the graph-subgraph poset P_n.
// C++20, n<=10. Each graph uses the column-major upper-triangular edge mask.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <numeric>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using U=uint64_t; using I=uint32_t;
constexpr int MAX=10;
struct Canon {
 int n; uint16_t adj[MAX]{}; int eu[45],ev[45];
 explicit Canon(int N):n(N){int e=0;for(int v=1;v<n;++v)for(int u=0;u<v;++u){eu[e]=u;ev[e++]=v;}}
 void load(U x){std::fill(adj,adj+n,0);while(x){int e=std::countr_zero(x);x&=x-1;int u=eu[e],v=ev[e];adj[u]|=1u<<v;adj[v]|=1u<<u;}}
 int refine(std::array<uint8_t,MAX>& c,int k)const{
   while(k<n){U sig[MAX];uint8_t order[MAX];
     for(int i=0;i<n;++i){U s=U(c[i])<<40;uint16_t t=adj[i];while(t){int j=std::countr_zero(t);t&=t-1;s+=U(1)<<(4*c[j]);}sig[i]=s;order[i]=i;}
     for(int i=1;i<n;++i){int u=order[i],j=i;while(j&&sig[order[j-1]]>sig[u]){order[j]=order[j-1];--j;}order[j]=u;}
     int q=1;c[order[0]]=0;for(int i=1;i<n;++i){q+=(sig[order[i]]!=sig[order[i-1]]);c[order[i]]=q-1;}
     if(q==k)return q;k=q;
   }return k;
 }
 U leaf(const std::array<uint8_t,MAX>& c)const{
   int inv[MAX];for(int i=0;i<n;++i)inv[c[i]]=i;U x=0;int b=0;
   for(int v=1;v<n;++v)for(int u=0;u<v;++u,++b)if(adj[inv[u]]&(1u<<inv[v]))x|=U(1)<<b;
   return x;
 }
 U ir(std::array<uint8_t,MAX> c,int k)const{
   k=refine(c,k);if(k==n)return leaf(c);
   int count[MAX]{};for(int i=0;i<n;++i)++count[c[i]];
   int chosen=0;while(count[chosen]==1)++chosen;
   U best=std::numeric_limits<U>::max();uint16_t seen=0;
   for(int v=0;v<n;++v)if(c[v]==chosen){
     bool twin=false;uint16_t t=seen;
     while(t){int u=std::countr_zero(t);t&=t-1;if(((adj[u]^adj[v])&~((1u<<u)|(1u<<v)))==0){twin=true;break;}}
     if(twin)continue;seen|=1u<<v;
     auto d=c;for(int i=0;i<n;++i)if(c[i]>chosen||(c[i]==chosen&&i!=v))++d[i];
     best=std::min(best,ir(d,k+1));
   }return best;
 }
 U operator()(U x){load(x);std::array<uint8_t,MAX> c{};int seen[MAX]{};for(int i=0;i<n;++i)seen[std::popcount(adj[i])]=1;
   int k=0;for(int i=0;i<n;++i)if(seen[i])seen[i]=k++;
   for(int i=0;i<n;++i)c[i]=seen[std::popcount(adj[i])];return ir(c,k);}
};
// Color hashing is used only as a coarsening of exact invariant signatures:
// collisions can merge classes but cannot invalidate a discrete result.
static U mix(U x){x+=0x9e3779b97f4a7c15ULL;x=(x^(x>>30))*0xbf58476d1ce4e5b9ULL;x=(x^(x>>27))*0x94d049bb133111ebULL;return x^(x>>31);}
int main(int argc,char** argv){
 int n=argc>1?std::stoi(argv[1]):10;assert(n>=2&&n<=10);
 const uint64_t expected[]={1,1,2,4,11,34,156,1044,12346,274668,12005168};
 std::vector<U> graphs{0};
 for(int k=2;k<=n;++k){Canon canon(k);std::unordered_set<U> next;next.reserve(expected[k]*11/10);
   int shift=(k-1)*(k-2)/2, N=k*(k-1)/2;
   bool half=(k==n && N%2==1);
   uint64_t done=0;
   for(U x:graphs){for(U bits=0;bits<(U(1)<<(k-1));++bits){U y=x|(bits<<shift);if(!half||std::popcount(y)<=N/2)next.insert(canon(y));}if(++done%50000==0)std::cerr<<"generation n="<<k<<" parents="<<done<<" found="<<next.size()<<std::endl;}
   graphs.assign(next.begin(),next.end());next.clear();next.rehash(0);
   if(half){const size_t sz=graphs.size();graphs.reserve(2*sz);U full=(U(1)<<N)-1;for(size_t i=0;i<sz;++i)graphs.push_back(canon(full^graphs[i]));}
   std::sort(graphs.begin(),graphs.end());assert(std::adjacent_find(graphs.begin(),graphs.end())==graphs.end());
   std::cout<<"n="<<k<<" graphs="<<graphs.size()<<std::endl;assert(graphs.size()==expected[k]);
 }
 const I V=graphs.size();int N=n*(n-1)/2;
 std::unordered_map<U,I> ids;ids.reserve(V*11/10);for(I i=0;i<V;++i)ids.emplace(graphs[i],i);
 Canon canon(n);std::vector<I> comp(V);U full=(U(1)<<N)-1;
 for(I i=0;i<V;++i)if(2*std::popcount(graphs[i])<N){auto it=ids.find(canon(full^graphs[i]));assert(it!=ids.end());comp[i]=it->second;comp[it->second]=i;}
 // Only exploit complement symmetry for odd N. Otherwise enumerate directly.
 std::vector<I> off(V+1), indeg(V);std::vector<I> low;low.reserve(size_t(V)*N/4+100);
 // For odd N, store direct lower covers at ranks <= (N+1)/2, and derive
 // the remaining lower covers by reversing and complementing those below the middle.
 std::vector<I> mirrorCount(V);std::vector<I> temp;temp.reserve(N);
 for(I i=0;i<V;++i){U x=graphs[i];int r=std::popcount(x);off[i]=low.size();
  if(N%2==0||r<=(N+1)/2){temp.clear();U t=x;while(t){U b=t&-t;t-=b;auto it=ids.find(canon(x^b));assert(it!=ids.end());temp.push_back(it->second);}std::sort(temp.begin(),temp.end());temp.erase(std::unique(temp.begin(),temp.end()),temp.end());
   low.insert(low.end(),temp.begin(),temp.end());for(I j:temp){++indeg[j];if(N%2&&r<=(N-1)/2)++mirrorCount[comp[j]];}
  }
  if(i && i%1000000==0)std::cerr<<"direct covers at "<<i<<" / "<<V<<" edges="<<low.size()<<std::endl;
 }off[V]=low.size();
 ids.clear();ids.rehash(0);
 // Materialize the complete CSR. Keep direct and mirrored rows disjoint.
 std::vector<I> start(V+1);for(I i=0;i<V;++i){uint64_t a=uint64_t(start[i])+off[i+1]-off[i]+mirrorCount[i];assert(a<UINT32_MAX);start[i+1]=a;}
 std::vector<I> lower(start[V]);std::vector<I> cursor=start;
 for(I i=0;i<V;++i)for(I t=off[i];t<off[i+1];++t){I j=low[t];lower[cursor[i]++]=j;if(N%2&&std::popcount(graphs[i])<=(N-1)/2){I hi=comp[j],lo=comp[i];lower[cursor[hi]++]=lo;++indeg[lo];}}
 for(I i=0;i<V;++i)assert(cursor[i]==start[i+1]);
 std::vector<I>().swap(low);std::vector<I>().swap(off);std::vector<I>().swap(mirrorCount);std::vector<I>().swap(comp);
 std::vector<I> upstart(V+1);for(I i=0;i<V;++i)upstart[i+1]=upstart[i]+indeg[i];assert(upstart[V]==start[V]);
 std::vector<I> upper(upstart[V]);cursor=upstart;
 for(I i=0;i<V;++i)for(I t=start[i];t<start[i+1];++t)upper[cursor[lower[t]]++]=i;
 for(I i=0;i<V;++i)assert(cursor[i]==upstart[i+1]);std::vector<I>().swap(cursor);std::vector<I>().swap(indeg);
 std::cout<<"cover edges="<<lower.size()<<std::endl;
 std::vector<I> color(V),next(V);for(I i=0;i<V;++i)color[i]=std::popcount(graphs[i]);I k=N+1;
 std::vector<U> value(V);std::vector<std::pair<U,I>> order(V);
 for(int iter=1;iter<=15;++iter){std::vector<U> token(k);for(I i=0;i<k;++i)token[i]=mix(i);
  for(I i=0;i<V;++i){U a=0,b=0;for(I t=start[i];t<start[i+1];++t)a+=token[color[lower[t]]];for(I t=upstart[i];t<upstart[i+1];++t)b+=token[color[upper[t]]];
   U h=mix(color[i])^mix(a+0x9e3779b97f4a7c15ULL*(start[i+1]-start[i]+1))^std::rotl(mix(b+0xd1b54a32d192ed03ULL*(upstart[i+1]-upstart[i]+1)),23);value[i]=h;order[i]={h,i};}
  std::sort(order.begin(),order.end());I q=0;for(I i=0;i<V;++i){if(!i||order[i].first!=order[i-1].first)++q;next[order[i].second]=q-1;}
  std::cout<<"iteration="<<iter<<" colors="<<q<<std::endl;color.swap(next);
  if(q==V){std::cout<<"DISCRETE: automorphism group is trivial"<<std::endl;return 0;}
  if(q==k){std::vector<int> cnt(q);for(I c:color)++cnt[c];for(I i=0;i<V;++i)if(cnt[color[i]]>1)std::cout<<"ambiguous "<<color[i]<<" "<<graphs[i]<<"\n";return 1;}k=q;
 }return 2;
}
