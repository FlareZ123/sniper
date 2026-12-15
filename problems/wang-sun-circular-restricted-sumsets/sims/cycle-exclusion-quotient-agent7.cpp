// Exact quotient automaton for all-length circular restricted sums.
// Start-exclusion unions are sufficient statistics; simultaneous affine
// color transforms and independent global sum translations are symmetries.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <tuple>
#include <unordered_map>
#include <vector>
using namespace std;
template<int P> constexpr unsigned all=(1u<<P)-1;
template<int P> struct State {
  array<uint64_t,P> row{};
  uint8_t excess=0,parity=0;
  bool operator==(const State& b)const{return row==b.row&&excess==b.excess&&parity==b.parity;}
};
static uint64_t mix(uint64_t x){
  x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);
}
template<int P> struct Hash{
  size_t operator()(const State<P>& x)const{
    uint64_t h=x.excess+17*x.parity;
    for(auto v:x.row)h=mix(h^mix(v+0x9e3779b97f4a7c15ULL));return h;
  }
};
template<int P> unsigned block(uint64_t r,int b){return (r>>(P*b))&all<P>;}
template<int P> unsigned rot(unsigned x,int b){return ((x<<b)|(x>>(P-b)))&all<P>;}
template<int P> pair<unsigned,unsigned> union_multi(uint64_t row){
  unsigned u=0,m=0;
  for(int b=0;b<P;b++){auto v=block<P>(row,b);m|=u&v;u|=v;}return {u,m};
}
template<int P> bool robust_future(const State<P>& x){
  int good=0;for(auto row:x.row)good+=union_multi<P>(row).second==all<P>;
  return good>=P-1;
}
template<int P> unsigned close_image(const State<P>& x){
  unsigned u=0;for(int b=0;b<P;b++)u|=block<P>(x.row[b],b);return u;
}
template<int P> array<uint64_t,P> advance_full(const State<P>& x){
  array<uint64_t,P> next{};
  for(int a=0;a<P;a++){
    auto [u,m]=union_multi<P>(x.row[a]);
    for(int b=0;b<P;b++)
      next[a]|=uint64_t(rot<P>(u&~(block<P>(x.row[a],b)&~m),b))<<(P*b);
  }return next;
}
template<int P> struct Canonicalizer{
  array<array<array<unsigned,1<<P>,P>,P> masks{};
  array<array<array<int,P>,P>,P> labels{};
  array<vector<pair<int,int>>,1<<P> endMaps;
  array<array<unsigned,1<<P>,P> sumMin{};
  array<array<vector<int>,1<<P>,P> sumShifts;
  Canonicalizer(){
    for(int u=1;u<P;u++)for(int v=0;v<P;v++){
      for(int a=0;a<P;a++)labels[u][v][a]=(u*a+v)%P;
      for(unsigned A=0;A<=all<P>;A++){
        unsigned B=0;for(int a=0;a<P;a++)if(A>>a&1)B|=1u<<labels[u][v][a];masks[u][v][A]=B;
      }
    }
    for(unsigned A=0;A<=all<P>;A++){
      unsigned best=all<P>+1;
      for(int u=1;u<P;u++)for(int v=0;v<P;v++)best=min(best,masks[u][v][A]);
      for(int u=1;u<P;u++)for(int v=0;v<P;v++)if(masks[u][v][A]==best)endMaps[A].push_back({u,v});
      for(int u=1;u<P;u++){
        unsigned m=all<P>+1;
        for(int w=0;w<P;w++)m=min(m,masks[u][w][A]);sumMin[u][A]=m;
        for(int w=0;w<P;w++)if(masks[u][w][A]==m)sumShifts[u][A].push_back(w);
      }
    }
  }
  tuple<State<P>,int,int> canonical(const State<P>& x)const{
    unsigned ends=0,sums=0;
    for(auto row:x.row)for(int b=0;b<P;b++){
      unsigned m=block<P>(row,b);if(m)ends|=1u<<b;sums|=m;
    }
    unsigned bestS=all<P>+1;
    for(auto [u,v]:endMaps[ends])bestS=min(bestS,sumMin[u][sums]);
    State<P> best;best.row.fill(numeric_limits<uint64_t>::max());
    best.excess=x.excess;best.parity=x.parity;
    int bu=1,bv=0;
    for(auto [u,v]:endMaps[ends])if(sumMin[u][sums]==bestS)
      for(int w:sumShifts[u][sums]){
        array<uint64_t,P> y{};
        for(int a=0;a<P;a++)for(int b=0;b<P;b++){
          unsigned m=block<P>(x.row[a],b);
          if(m)y[labels[u][v][a]]|=uint64_t(masks[u][w][m])<<(P*labels[u][v][b]);
        }
        if(y<best.row){best.row=y;bu=u;bv=v;}
      }
    return {best,bu,bv};
  }
  unsigned color(unsigned A,int u,int v)const{return masks[u][v][A];}
  bool is_first_rep(unsigned A)const{
    for(int u=1;u<P;u++)for(int v=0;v<P;v++)if(masks[u][v][A]<A)return false;
    return true;
  }
};
template<int P> struct Node{
  State<P> key; uint32_t parent;uint16_t last;uint8_t u,v;uint32_t depth;
};
template<int P> vector<unsigned> path(const vector<Node<P>>& nodes,uint32_t i,const Canonicalizer<P>& canon){
  vector<uint32_t> ids;
  while(i!=numeric_limits<uint32_t>::max()){ids.push_back(i);i=nodes[i].parent;}
  reverse(ids.begin(),ids.end());vector<unsigned> w;
  for(auto j:ids){auto& n=nodes[j];w.push_back(n.last);for(auto& A:w)A=canon.color(A,n.u,n.v);}
  return w;
}
template<int P> unsigned literal(const vector<unsigned>& w){
  array<array<unsigned,P>,P> s{};
  for(int a=0;a<P;a++)if(w[0]>>a&1)s[a][a]=1u<<a;
  for(size_t i=1;i<w.size();i++){
    array<array<unsigned,P>,P> t{};
    for(int a=0;a<P;a++)for(int b=0;b<P;b++)if(w[i]>>b&1)
      for(int l=0;l<P;l++)if(l!=b)for(int j=0;j<P;j++)if(s[a][l]>>j&1)t[a][b]|=1u<<((j+b)%P);
    s=t;
  }
  unsigned C=0;for(int a=0;a<P;a++)for(int b=0;b<P;b++)if(a!=b)C|=s[a][b];return C;
}
template<int P> int scan(size_t cap){
  Canonicalizer<P> canon;
  vector<unsigned> lists;array<uint64_t,1<<P> masks{};
  vector<Node<P>> nodes;nodes.reserve(min<size_t>(cap,1000000));
  unordered_map<State<P>,uint32_t,Hash<P>> seen;seen.reserve(min<size_t>(cap,1000000));
  for(unsigned A=1;A<=all<P>;A++)if(__builtin_popcount(A)>=2){
    lists.push_back(A);
    for(int b=0;b<P;b++)if(A>>b&1)masks[A]|=uint64_t(all<P>)<<(P*b);
    if(canon.is_first_rep(A)){
      State<P> x;x.excess=__builtin_popcount(A)-2;x.parity=1;
      for(int a=0;a<P;a++)for(int b=0;b<P;b++)if(a!=b&&(A>>b&1))x.row[a]|=uint64_t(1u<<b)<<(P*b);
      auto [y,u,v]=canon.canonical(x);
      if(seen.emplace(y,nodes.size()).second)nodes.push_back({y,numeric_limits<uint32_t>::max(),uint16_t(A),uint8_t(u),uint8_t(v),1});
    }
  }
  array<array<int,P+3>,2> minima;
  for(auto& row:minima)row.fill(P+1);
  array<int,2> defect{};
  bool complete=true;uint64_t edges=0,pruned=0;size_t processed=0;uint32_t maxDepth=0;
  for(size_t i=0;i<nodes.size();i++){
    auto x=nodes[i].key;auto depth=nodes[i].depth;auto full=advance_full<P>(x);
    for(unsigned B:lists){
      ++edges;State<P> y;
      for(int a=0;a<P;a++)y.row[a]=full[a]&masks[B];
      y.parity=x.parity^1;y.excess=min<int>(P+2,x.excess+__builtin_popcount(B)-2);
      int sz=__builtin_popcount(close_image<P>(y));
      int target=min<int>(P,max(0,int(y.excess)+(y.parity?-2:1)));
      minima[y.parity][y.excess]=min(minima[y.parity][y.excess],sz);
      if(target-sz>defect[y.parity]){
        defect[y.parity]=target-sz;auto w=path<P>(nodes,uint32_t(i),canon);w.push_back(B);
        unsigned image=literal<P>(w);assert(__builtin_popcount(image)==sz);
        cout<<"WITNESS p="<<P<<" odd="<<int(y.parity)<<" excess="<<int(y.excess)<<" size="<<sz
            <<" target="<<target<<" literal_image_mask="<<image<<" list_masks=";
        for(auto A:w)cout<<A<<",";cout<<endl;
      }
      // This prune guarantees every *strict extension* is full; the
      // current closure has already been checked and need not be full.
      if(robust_future<P>(y)){++pruned;continue;}
      auto [z,u,v]=canon.canonical(y);
      if(seen.find(z)!=seen.end())continue;
      if(nodes.size()>=cap){complete=false;break;}
      uint32_t j=nodes.size();seen.emplace(z,j);nodes.push_back({z,uint32_t(i),uint16_t(B),uint8_t(u),uint8_t(v),depth+1});
      maxDepth=max(maxDepth,depth+1);
    }
    if(!complete)break;++processed;
    if(processed%100000==0)cout<<"PROGRESS p="<<P<<" processed="<<processed<<" states="<<nodes.size()<<endl;
  }
  for(int odd=0;odd<2;odd++){
    cout<<"MINIMA p="<<P<<" odd="<<odd<<" observed=";
    for(int e=0;e<=P+2;e++)cout<<minima[odd][e]<<",";cout<<" maximum_defect="<<defect[odd]<<endl;
  }
  cout<<"TOTAL p="<<P<<" states="<<nodes.size()<<" processed="<<processed<<" edges="<<edges
      <<" robust_pruned="<<pruned<<" max_shortest_depth="<<maxDepth<<" COMPLETE="<<complete<<endl;
  return 0;
}
int main(int argc,char**argv){
  if(argc!=3)return 2;int p=atoi(argv[1]);size_t cap=stoull(argv[2]);
  if(p==3)return scan<3>(cap);
  if(p==5)return scan<5>(cap);
  if(p==7)return scan<7>(cap);
  return 2;
}
