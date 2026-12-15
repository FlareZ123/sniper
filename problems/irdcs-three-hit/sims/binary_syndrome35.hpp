#pragma once
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <vector>
#include <utility>
namespace syn35 {
using Cost=__int128_t;
inline constexpr Cost inf=Cost(1)<<100;
template<int B> struct V {
  static constexpr int W=(B+63)/64;
  std::array<uint64_t,W> a{};
  bool get(int p) const{return (a[p/64]>>(p%64))&1;}
  void flip(int p){a[p/64]^=uint64_t(1)<<(p%64);}
  V& operator^=(const V& b){for(int i=0;i<W;++i)a[i]^=b.a[i];return *this;}
  friend V operator^(V a,const V& b){return a^=b;}
  int top()const{for(int i=W-1;i>=0;--i)if(a[i])return i*64+63-__builtin_clzll(a[i]);return -1;}
  bool dot(const V& b)const{unsigned z=0;for(int i=0;i<W;++i)z^=__builtin_parityll(a[i]&b.a[i]);return z&1;}
};
template<int B> struct Basis{
  std::array<V<B>,B> b{};
  std::vector<int> birth;
  bool insert(V<B> v){
    for(int p=v.top();p>=0;p=v.top()){
      if(b[p].top()<0){b[p]=v;birth.push_back(p);return true;}
      v^=b[p];
    }return false;
  }
  std::pair<int,std::vector<int>> reduce(V<B> v)const{
    std::vector<int> use;
    for(int p=v.top();p>=0;p=v.top()){
      if(b[p].top()<0)return {p,use};
      use.push_back(p);v^=b[p];
    }return {-1,use};
  }
  V<B> dual(int pivot)const{
    V<B> u;
    for(int p=0;p<B;++p){
      bool wanted=p==pivot;
      if(b[p].top()<0){if(wanted)u.flip(p);}
      else if(u.dot(b[p])!=wanted)u.flip(p);
    }return u;
  }
};
// Every group is a vector of (mask, nonnegative excess cost). Compress
// identical masks by minimum. The outside table is exact for each listed
// mask, independent of the cost of the particular option being tested.
struct Result{Cost best=inf;std::vector<std::vector<Cost>> outside;};
using Group=std::vector<std::pair<int,Cost>>;
inline Cost plus(Cost a,Cost b,Cost cap){
  if(a==inf||b==inf||a>cap||b>cap||a>cap-b)return inf;
  return a+b;
}
inline Result solve(std::vector<Group> groups,int k,int target,Cost cap){
  assert(k>=0&&k<=12&&cap>=0&&cap<inf);
  const int S=1<<k,n=groups.size();
  assert(target>=0&&target<S);
  for(auto& g:groups){
    std::vector<Cost> c(S,inf);
    for(auto [m,v]:g){assert(m>=0&&m<S&&v>=0);if(v<=cap)c[m]=std::min(c[m],v);}
    g.clear();for(int m=0;m<S;++m)if(c[m]!=inf)g.emplace_back(m,c[m]);
  }
  std::vector<std::vector<Cost>> p(n+1,std::vector<Cost>(S,inf)),s=p;
  p[0][0]=s[n][0]=0;
  auto step=[&](const std::vector<Cost>& src,std::vector<Cost>& dst,const Group& g){
    for(auto [m,c]:g)for(int x=0;x<S;++x)if(src[x]!=inf)
      dst[x^m]=std::min(dst[x^m],plus(src[x],c,cap));
  };
  for(int d=0;d<n;++d)step(p[d],p[d+1],groups[d]);
  Result out;out.best=p[n][target];if(out.best==inf)return out;
  for(int d=n-1;d>=0;--d)step(s[d+1],s[d],groups[d]);
  out.outside.resize(n);
  for(int d=0;d<n;++d){
    auto& o=out.outside[d];o.assign(S,inf);
    for(auto [m,c]:groups[d])for(int x=0;x<S;++x)
      o[m]=std::min(o[m],plus(p[d][x],s[d+1][x^target^m],cap));
  }return out;
}
}
