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
struct VecHash { size_t operator()(const std::vector<I>& a) const {size_t h=0x9e3779b97f4a7c15ULL;for(I x:a)h^=(size_t(x)+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2));return h;} };
int main(int argc,char** argv){
 int n=argc>1?std::stoi(argv[1]):9; assert(n>=2&&n<=10);
 const uint64_t expected[]={1,1,2,4,11,34,156,1044,12346,274668,12005168};
 std::vector<U> graphs{0};
 for(int k=2;k<=n;++k){Canon canon(k);std::unordered_set<U> next;next.reserve(expected[k]*11/10);
   int shift=(k-1)*(k-2)/2;
   for(U x:graphs)for(U bits=0;bits<(U(1)<<(k-1));++bits)next.insert(canon(x|(bits<<shift)));
   graphs.assign(next.begin(),next.end());std::sort(graphs.begin(),graphs.end());
   std::cout<<"n="<<k<<" graphs="<<graphs.size()<<std::endl;assert(graphs.size()==expected[k]);
 }
 const I V=graphs.size();int N=n*(n-1)/2;
 std::unordered_map<U,I> ids;ids.reserve(V*11/10);for(I i=0;i<V;++i)ids.emplace(graphs[i],i);
 Canon canon(n);
 std::vector<std::vector<I>> lower(V),upper(V);
 uint64_t edges=0;
 for(I i=0;i<V;++i){U x=graphs[i],t=x;auto& a=lower[i];while(t){U b=t&-t;t-=b;U y=canon(x^b);auto it=ids.find(y);assert(it!=ids.end());a.push_back(it->second);}
   std::sort(a.begin(),a.end());a.erase(std::unique(a.begin(),a.end()),a.end());edges+=a.size();for(I j:a)upper[j].push_back(i);
 }
 std::cout<<"cover edges="<<edges<<std::endl;
 std::vector<I> color(V),next(V);for(I i=0;i<V;++i)color[i]=std::popcount(graphs[i]);I k=N+1;
 for(int iter=1;;++iter){std::unordered_map<std::vector<I>,I,VecHash> classes;classes.reserve(V);std::vector<I> key;
   for(I i=0;i<V;++i){key.clear();key.push_back(color[i]);for(I j:lower[i])key.push_back(color[j]);std::sort(key.begin()+1,key.end());key.push_back(std::numeric_limits<I>::max());auto off=key.size();for(I j:upper[i])key.push_back(color[j]);std::sort(key.begin()+off,key.end());
     auto [it,inserted]=classes.try_emplace(key,classes.size());next[i]=it->second;
   }
   I q=classes.size();std::cout<<"iteration="<<iter<<" colors="<<q<<std::endl;color.swap(next);
   if(q==V){std::cout<<"DISCRETE: automorphism group is trivial"<<std::endl;return 0;}
   if(q==k){std::vector<int> cnt(q);for(I c:color)++cnt[c];for(I i=0;i<V;++i)if(cnt[color[i]]>1)std::cout<<"ambiguous "<<color[i]<<" "<<graphs[i]<<"\n";return 1;}
   k=q;
 }
}
