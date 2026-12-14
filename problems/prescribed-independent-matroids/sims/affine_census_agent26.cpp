// Exact orbit generation of subsets of F_2^7 under affine equivalence.
// Every candidate is deduplicated only by an explicit affine isomorphism.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <map>
#include <string>
#include <unordered_map>
#include <vector>
using U=uint64_t;
using Big=__uint128_t;
static constexpr int Q=128;
static uint8_t parity[Q][Q];
U mix(U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
U combine(U a,U b){return mix(a ^ (mix(b)+0x9e3779b97f4a7c15ULL));}
struct ASet {
 std::vector<uint8_t> a; std::array<uint8_t,Q> r{};
 std::array<int8_t,Q> idx{}; std::vector<U> color;
 std::vector<int> basis,coord; U key=0; int d=0,cov=0;
 explicit ASet(std::vector<uint8_t> A):a(std::move(A)){
  const int n=a.size();idx.fill(-1);for(int i=0;i<n;++i)idx[a[i]]=i;
  for(int i=0;i<n;++i)for(int j=0;j<i;++j)cov+=(r[a[i]^a[j]]++==0);
  std::vector<std::array<uint8_t,20>> H(n); // n <= 19
  for(int f=1;f<Q;++f){int w=0;for(int x:a)w+=parity[f][x];
   for(int i=0;i<n;++i)++H[i][parity[f][a[i]]?w:n-w];}
  color.resize(n);for(int i=0;i<n;++i){U h=0x26;for(int k=1;k<=n;++k)h=combine(h,H[i][k]);
   std::array<uint8_t,10> rh{};for(int j=0;j<n;++j)if(i!=j)++rh[r[a[i]^a[j]]];
   for(int x:rh)h=combine(h,x);color[i]=h;}
  // Invariant color refinement with complete edge colors = pair multiplicity.
  for(int k=0;k<2;++k){std::vector<U> nc(n);for(int i=0;i<n;++i){std::vector<U> z;z.reserve(n-1);
    for(int j=0;j<n;++j)if(j!=i)z.push_back(combine(color[j],r[a[i]^a[j]]));std::sort(z.begin(),z.end());
    U h=color[i];for(U x:z)h=combine(h,x);nc[i]=h;}color.swap(nc);}
  std::vector<U> sorted=color;std::sort(sorted.begin(),sorted.end());
  key=combine(n,cov);for(U x:sorted)key=combine(key,x);
  // Pick a basis greedily using rare colors to accelerate exact matching.
  std::vector<int> order(n);for(int i=0;i<n;++i)order[i]=i;
  std::sort(order.begin(),order.end(),[&](int i,int j){int x=std::count(color.begin(),color.end(),color[i]),y=std::count(color.begin(),color.end(),color[j]);return x!=y?x<y:i<j;});
  basis.push_back(order[0]);int o=a[order[0]];
  std::array<int,Q> c;c.fill(-1);c[0]=0;std::vector<int> sp{0};
  for(int i:order){int v=a[i]^o;if(c[v]>=0)continue;basis.push_back(i);int l=sp.size();for(int k=0;k<l;++k){int z=sp[k]^v;c[z]=k+l;sp.push_back(z);}++d;}
  for(int x:a){assert(c[x^o]>=0);coord.push_back(c[x^o]);}key=combine(key,d);
 }
};
struct Iso {
 const ASet &a,&b; std::array<int,Q> img{}; std::vector<int> mapped;
 U count=0;bool all;
 Iso(const ASet&A,const ASet&B,bool All):a(A),b(B),all(All){}
 bool dfs(int depth,int root){ // depth = # assigned independent differences
  if(depth==a.d){++count;return !all;}
  int ai=a.basis[depth+1],sz=1<<depth;
  for(int j=0;j<(int)b.a.size();++j){if(a.color[ai]!=b.color[j])continue;
   int v=b.a[j]^root;bool bad=false;for(int k=0;k<sz;++k)if(img[k]==v){bad=true;break;}if(bad)continue;
   for(int k=0;k<=depth;++k)if(a.r[a.a[ai]^a.a[a.basis[k]]]!=b.r[b.a[j]^b.a[mapped[k]]]){bad=true;break;}if(bad)continue;
   for(int k=0;k<sz;++k)img[k+sz]=img[k]^v;
   for(int i=0;i<(int)a.a.size();++i)if(a.coord[i]>=sz && a.coord[i]<2*sz){int bi=b.idx[root^img[a.coord[i]]];if(bi<0||b.color[bi]!=a.color[i]){bad=true;break;}}
   if(bad)continue;mapped.push_back(j);if(dfs(depth+1,root))return true;mapped.pop_back();
  }return false;
 }
 U run(){if(a.key!=b.key||a.d!=b.d||a.a.size()!=b.a.size())return 0;
  for(int j=0;j<(int)b.a.size();++j)if(a.color[a.basis[0]]==b.color[j]){mapped={j};img[0]=0;if(dfs(0,b.a[j]))break;}return count;}
};
std::string str(Big x){if(!x)return "0";std::string s;while(x){s.push_back('0'+x%10);x/=10;}std::reverse(s.begin(),s.end());return s;}
Big binom(int n,int k){Big x=1;for(int i=1;i<=k;++i)x=x*(n-i+1)/i;return x;}
Big embed(int d){Big x=Q;for(int i=0;i<d;++i)x*=Q-(1<<i);return x;}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):18;assert(maxn>=1&&maxn<=18);for(int f=0;f<Q;++f)for(int x=0;x<Q;++x)parity[f][x]=std::popcount((unsigned)(f&x))&1;
 std::vector<ASet> cur;cur.emplace_back(std::vector<uint8_t>{0});
 for(int n=1;n<=maxn;++n){int best=-1;std::vector<uint8_t>wit;Big orbit=0;std::map<int,int> hist;U autsum=0;for(auto&a:cur){if(a.cov>best){best=a.cov;wit=a.a;}++hist[a.cov];U aut=Iso(a,a,true).run();assert(aut>0&&embed(a.d)%aut==0);orbit+=embed(a.d)/aut;autsum+=aut;}
  std::cout<<"n="<<n<<" classes="<<cur.size()<<" max="<<best<<" orbit_sum="<<str(orbit)<<" expected="<<str(binom(Q,n))<<" autsum="<<autsum<<" witness=";for(int x:wit)std::cout<<x<<',';std::cout<<std::endl;if(orbit!=binom(Q,n))return 2;
  if(n==maxn){
   if(n==18){int mx=-1; U ext=0;std::vector<uint8_t>w;
    for(const ASet&a:cur)for(int x=0;x<Q;++x)if(a.idx[x]<0){++ext;int c=a.cov;for(int y:a.a)c+=a.r[x^y]==0;
      if(c>mx){mx=c;w=a.a;w.push_back(x);std::sort(w.begin(),w.end());}}
    assert(ext==cur.size()*(Q-18));std::cout<<"n=19 max="<<mx<<" extensions="<<ext<<" witness=";for(int x:w)std::cout<<x<<',';std::cout<<std::endl;
   }break;
  }
  std::vector<ASet> next;std::unordered_map<U,std::vector<size_t>> buckets;U comparisons=0,extensions=0;
  for(const ASet&a:cur){for(int x=0;x<Q;++x)if(a.idx[x]<0){++extensions;auto v=a.a;v.push_back(x);std::sort(v.begin(),v.end());ASet b(std::move(v));auto&c=buckets[b.key];bool dup=false;for(size_t i:c){++comparisons;if(Iso(b,next[i],false).run()){dup=true;break;}}if(!dup){c.push_back(next.size());next.push_back(std::move(b));}}}
  std::cout<<"generated "<<n+1<<" extensions="<<extensions<<" comparisons="<<comparisons<<" distinct="<<next.size()<<std::endl;cur.swap(next);
 }
}
