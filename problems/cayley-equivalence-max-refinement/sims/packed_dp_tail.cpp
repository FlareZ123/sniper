#include <array>
#include <vector>
#include <unordered_map>
#include <cstdint>
#include <iostream>
#include <chrono>
#include <algorithm>
#include <cstdlib>
#include <cassert>
#include <string>
#include <string_view>
#include <cstring>
#include <immintrin.h>
#include <stdexcept>
using U=uint64_t;
constexpr int M=7,KMAX=15,MAXWORDS=256;
struct TransparentHash { using is_transparent=void; size_t operator()(std::string_view x)const noexcept{return std::hash<std::string_view>{}(x);} };
using Map=std::unordered_map<std::string,U,TransparentHash,std::equal_to<>>;
struct Block{uint16_t si,di;U sm,dm;};
using Plan=std::vector<Block>;
struct UnionBlock{uint16_t si;U sm;std::array<uint32_t,256> table;};
using UnionPlan=std::vector<UnionBlock>;
struct Step{std::array<Plan,M> copy,advance;UnionPlan tail;};
struct Layout{std::array<int,M> off{},nw{};int total=0;Layout(){off.fill(-1);}};
int n,m;std::string p;
int a[M],rr[M];bool repeat[M];
std::array<std::array<std::vector<unsigned>,M>,KMAX+1> combos;
std::array<std::array<std::vector<int>,M>,KMAX+1> idx;
std::array<std::array<std::array<Step,KMAX+1>,2>,KMAX+1> steps;
std::array<std::array<Layout,KMAX+1>,KMAX+1> layouts;
std::array<UnionPlan,KMAX+1> forbid;
std::array<std::vector<uint32_t>,KMAX+1> finalmasks;
uint32_t slotmask(unsigned b,int k){
 if(repeat[m]){int r=rr[m];while(r--)b&=b-1;assert(b);return 1u<<(2*__builtin_ctz(b)+1);}
 int lo=0,hi=2*k;int r=rr[m];for(int j=0;j<a[m-1];++j){assert(b);int x=__builtin_ctz(b);b&=b-1;if(j==r-1)lo=2*x+2;if(j==r)hi=2*x;}
 assert(lo<=hi);return ((1u<<(hi+1))-1)^((1u<<lo)-1);
}
UnionPlan make_union(const std::vector<uint32_t>&vals){
 UnionPlan z;int L=vals.size();for(int off=0;off<L;off+=64){int stop=std::min(L,off+64);for(int i=off;i<stop;){UnionBlock b{};b.si=off/64;uint32_t v[8];int c=0;while(i<stop&&c<8){if(vals[i]){b.sm|=1ull<<(i-off);v[c++]=vals[i];}++i;}if(!c)continue;b.table[0]=0;for(int j=1;j<(1<<c);++j)b.table[j]=b.table[j&(j-1)]|v[__builtin_ctz(j)];z.push_back(b);}}return z;
}
inline uint32_t eval(const UnionPlan&p,const U*src){uint32_t r=0;for(auto&b:p)r|=b.table[_pext_u64(src[b.si],b.sm)];return r;}
inline uint32_t insertmask(uint32_t mask,int x){int t=2*x;uint32_t lo=(1u<<t)-1;return (mask&lo)|((mask&~((1u<<(t+1))-1))<<2)|(((mask>>t)&1u)?(7u<<t):0u);}

void add(Plan&z,int si,int di){if(!z.empty()&&z.back().si==si/64&&z.back().di==di/64){z.back().sm|=1ull<<(si%64);z.back().dm|=1ull<<(di%64);}else z.push_back({uint16_t(si/64),uint16_t(di/64),1ull<<(si%64),1ull<<(di%64)});}
unsigned shift(unsigned mask,int x){unsigned lo=(1u<<x)-1;return (mask&lo)|((mask&~lo)<<1);}
void prepare(){
 unsigned seen=0;for(int j=1;j<=m;++j){int x=p[j-1]-'1';rr[j]=__builtin_popcount(seen&((1u<<x)-1));repeat[j]=bool(seen&(1u<<x));seen|=1u<<x;a[j]=__builtin_popcount(seen);}
 for(int k=0;k<=n;++k){for(int r=0;r<=m;++r){auto&v=combos[k][r];v.clear();auto&iv=idx[k][r];iv.assign(1u<<k,-1);for(unsigned b=0;b<(1u<<k);++b)if(__builtin_popcount(b)==r){iv[b]=v.size();v.push_back(b);}}}
 for(int k=0;k<=n;++k){auto&v=finalmasks[k];v.clear();for(unsigned b:combos[k][a[m-1]])v.push_back(slotmask(b,k));forbid[k]=make_union(v);}
 for(int k=0;k<n;++k){for(int nw=0;nw<=1;++nw){int nk=k+nw;for(int x=0;x<nk;++x){auto&s=steps[k][nw][x];
   for(int j=1;j<m;++j){s.copy[j].clear();if(nw){const auto&v=combos[k][a[j]];for(int i=0;i<(int)v.size();++i){int dest=idx[nk][a[j]][shift(v[i],x)];assert(dest>=0);add(s.copy[j],i,dest);}}}
   for(int j=2;j<=m;++j){s.advance[j].clear();const auto&v=combos[k][a[j-1]];for(int i=0;i<(int)v.size();++i){unsigned b=v[i],d;
     if(repeat[j]){if(nw||!(b&(1u<<x))||__builtin_popcount(b&((1u<<x)-1))!=rr[j])continue;d=b;}
     else{if((!nw&&(b&(1u<<x)))||__builtin_popcount(b&((1u<<x)-1))!=rr[j])continue;d=(nw?shift(b,x):b)|(1u<<x);}
     int dest=idx[nk][a[j]][d];assert(dest>=0);add(s.advance[j],i,dest);
   }}
   std::vector<uint32_t> vals(combos[k][a[m-2]].size(),0);for(const Block&b:s.advance[m-1]){U sm=b.sm,dm=b.dm;while(sm){int i=64*b.si+__builtin_ctzll(sm),j=64*b.di+__builtin_ctzll(dm);sm&=sm-1;dm&=dm-1;vals[i]=finalmasks[nk][j];}assert(!dm);}s.tail=make_union(vals);
  }}}
 for(int d=0;d<=n;++d)for(int k=0;k<=d;++k){Layout l;for(int j=std::max(1,m-(n-d));j<=std::min(m-1,d);++j){int w=(combos[k][a[j]].size()+63)/64;if(w){l.off[j]=l.total;l.nw[j]=w;l.total+=w;}}assert(l.total<=MAXWORDS);layouts[d][k]=l;}
}
inline void transfer(const Plan&p,const U*src,U*dst){for(const Block&b:p){dst[b.di]|=_pdep_u64(_pext_u64(src[b.si],b.sm),b.dm);}}
inline bool reject(const Step&s,const Layout&l,const U*src){if(l.off[m-1]<0)return false;const U*sp=src+l.off[m-1];for(const Block&b:s.advance[m])if(sp[b.si]&b.sm)return true;return false;}
inline void construct(const Step&s,const Layout&l,const Layout&nl,const U*src,U*dst,bool nw,int x){
 std::fill(dst,dst+nl.total,0);
 for(int j=1;j<m;++j){if(nl.off[j]<0)continue;U*dp=dst+nl.off[j];
   if(l.off[j]>=0){const U*sp=src+l.off[j];if(nw)transfer(s.copy[j],sp,dp);else std::copy(sp,sp+l.nw[j],dp);}
   if(j==1)dp[x/64]|=1ull<<(x%64);
   else if(l.off[j-1]>=0)transfer(s.advance[j],src+l.off[j-1],dp);
 }
}
std::vector<U> count(){
 std::array<Map,KMAX+1> cur,next;cur[0][""]=1;std::vector<U> ans(n+1);auto t=std::chrono::steady_clock::now();
 for(int d=0;d<n;++d){for(auto&a:next)a.clear();size_t states=0;
  for(int k=0;k<=d;++k){const Layout&l=layouts[d][k];states+=cur[k].size();
    for(auto&[key,c]:cur[k]){std::array<U,MAXWORDS> src,dst;assert(key.size()==sizeof(U)*l.total);std::memcpy(src.data(),key.data(),key.size());
      if(d==n-2){
        uint32_t f0=l.off[m-1]>=0?eval(forbid[k],src.data()+l.off[m-1]):0;
        for(int nw=0;nw<=1;++nw){int nk=k+nw;for(int x=0;x<nk;++x){int slot=2*x+(nw?0:1);if(f0>>slot&1)continue;
          uint32_t f=nw?insertmask(f0,x):f0;
          if(l.off[m-2]>=0)f|=eval(steps[k][nw][x].tail,src.data()+l.off[m-2]);
          uint32_t allowed=((1u<<(2*nk+1))-1)&~f;
          ans[nk]+=c*__builtin_popcount(allowed&0xaaaaaaaau);
          ans[nk+1]+=c*__builtin_popcount(allowed&0x55555555u);
        }}continue;
      }
      for(int nw=0;nw<=1;++nw){int nk=k+nw;const Layout&nl=layouts[d+1][nk];for(int x=0;x<nk;++x){const Step&s=steps[k][nw][x];if(reject(s,l,src.data()))continue;
        if(d==n-1){ans[nk]+=c;continue;}
        construct(s,l,nl,src.data(),dst.data(),nw,x);std::string_view v(reinterpret_cast<const char*>(dst.data()),sizeof(U)*nl.total);
        auto it=next[nk].find(v);if(it!=next[nk].end())it->second+=c;else next[nk].emplace(std::string(v),c);
      }}
    }
  }
  std::cerr<<p<<" n="<<n<<" depth="<<d<<" states="<<states<<" seconds="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count()<<std::endl;
  if(d==n-2)break;
  cur.swap(next);
  size_t after=0;for(auto&x:cur)after+=x.size();if(after>14000000)throw std::runtime_error("too many states");
 }
 return ans;
}
int main(int argc,char**argv){assert(argc>=3);n=atoi(argv[1]);assert(n>0&&n<=KMAX);for(int arg=2;arg<argc;++arg){p=argv[arg];m=p.size();assert(m>=3&&m<M);prepare();auto z=count();U total=0;for(U x:z)total+=x;std::cout<<p<<" "<<n<<" "<<total;for(int k=1;k<=n;++k)std::cout<<" "<<z[k];std::cout<<std::endl;}}
