// Exact finite-state saturation for circular restricted sums over Z/pZ.
// No bound on cycle length is assumed when the worklist is exhausted.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;

template<int P> struct State {
  array<uint64_t,P> row{};
  uint8_t excess=0, parity=0;
  bool operator==(const State& b) const {
    return row==b.row && excess==b.excess && parity==b.parity;
  }
};
static uint64_t mix(uint64_t x) {
  x ^= x>>30; x *= 0xbf58476d1ce4e5b9ULL;
  x ^= x>>27; x *= 0x94d049bb133111ebULL; return x^(x>>31);
}
template<int P> struct Hash {
  size_t operator()(const State<P>& x) const {
    uint64_t h=x.excess+17*x.parity;
    for(uint64_t v:x.row) h=mix(h^mix(v+0x9e3779b97f4a7c15ULL));
    return h;
  }
};
template<int P> struct Node {
  State<P> key; uint32_t parent; uint16_t last; uint32_t depth;
};
template<int P> constexpr unsigned all=(1u<<P)-1;
template<int P> unsigned rotate_bits(unsigned x,int b) {
  return ((x<<b)|(x>>(P-b)))&all<P>;
}
template<int P> unsigned block(uint64_t row,int b) {
  return (row>>(P*b))&all<P>;
}
template<int P> pair<unsigned,unsigned> union_multi(uint64_t row) {
  unsigned u=0,m=0;
  for(int b=0;b<P;b++){ unsigned v=block<P>(row,b); m|=u&v; u|=v; }
  return {u,m};
}
template<int P> bool robust(const State<P>& x) {
  for(auto row:x.row) if(union_multi<P>(row).second==all<P>) return true;
  return false;
}
template<int P> unsigned close_image(const State<P>& x) {
  unsigned u=0;
  for(int a=0;a<P;a++) for(int b=0;b<P;b++) if(a!=b) u|=block<P>(x.row[a],b);
  return u;
}
template<int P> array<uint64_t,P> advance_full(const State<P>& x) {
  array<uint64_t,P> next{};
  for(int a=0;a<P;a++){
    auto [u,m]=union_multi<P>(x.row[a]);
    for(int b=0;b<P;b++){
      unsigned allowed=u&~(block<P>(x.row[a],b)&~m);
      next[a]|=uint64_t(rotate_bits<P>(allowed,b))<<(P*b);
    }
  }
  return next;
}
template<int P> vector<unsigned> representatives() {
  vector<unsigned> reps;
  for(unsigned A=1;A<=all<P>;A++) if(__builtin_popcount(A)>=2){
    unsigned least=A;
    for(int u=1;u<P;u++) for(int v=0;v<P;v++){
      unsigned B=0;
      for(int a=0;a<P;a++) if(A>>a&1) B|=1u<<((u*a+v)%P);
      least=min(least,B);
    }
    if(A==least) reps.push_back(A);
  }
  return reps;
}
template<int P> vector<unsigned> witness(const vector<Node<P>>& nodes, uint32_t i,unsigned B) {
  vector<unsigned> w={B};
  while(i!=numeric_limits<uint32_t>::max()){
    w.push_back(nodes[i].last); i=nodes[i].parent;
  }
  reverse(w.begin(),w.end()); return w;
}
template<int P> void verify_witness(const vector<unsigned>& w,unsigned image) {
  // Independent literal endpoint DP: explicitly loop predecessor and successor.
  array<array<unsigned,P>,P> s{};
  for(int a=0;a<P;a++) if(w[0]>>a&1) s[a][a]=1u<<a;
  for(size_t i=1;i<w.size();i++){
    array<array<unsigned,P>,P> t{};
    for(int a=0;a<P;a++) for(int b=0;b<P;b++) if(w[i]>>b&1)
      for(int l=0;l<P;l++) if(l!=b) for(int j=0;j<P;j++) if(s[a][l]>>j&1)
        t[a][b]|=1u<<((j+b)%P);
    s=t;
  }
  unsigned c=0;
  for(int a=0;a<P;a++) for(int b=0;b<P;b++) if(a!=b)c|=s[a][b];
  assert(c==image);
}
template<int P> int scan(size_t cap) {
  vector<unsigned> lists; array<uint64_t,1<<P> masks{};
  for(unsigned A=1;A<=all<P>;A++) if(__builtin_popcount(A)>=2){
    lists.push_back(A);
    for(int b=0;b<P;b++) if(A>>b&1) masks[A]|=uint64_t(all<P>)<<(P*b);
  }
  array<array<int,P+3>,2> minima;
  for(auto& row:minima)row.fill(P+1);
  array<int,2> defect{};
  bool complete=true; uint64_t globalStates=0,globalEdges=0,globalPruned=0;
  for(unsigned A:representatives<P>()){
    vector<Node<P>> nodes; nodes.reserve(min<size_t>(cap,1000000));
    unordered_map<State<P>,uint32_t,Hash<P>> seen;
    seen.reserve(min<size_t>(cap,1000000));
    State<P> initial;
    initial.excess=__builtin_popcount(A)-2; initial.parity=1;
    for(int a=0;a<P;a++) if(A>>a&1) initial.row[a]=uint64_t(1u<<a)<<(P*a);
    nodes.push_back({initial,numeric_limits<uint32_t>::max(),uint16_t(A),1});
    seen.emplace(initial,0);
    uint64_t edges=0,pruned=0; bool done=true;
    for(size_t i=0;i<nodes.size();i++){
      State<P> x=nodes[i].key;
      auto full=advance_full<P>(x);
      auto depth=nodes[i].depth;
      for(unsigned B:lists){
        ++edges;
        State<P> y;
        for(int a=0;a<P;a++)y.row[a]=full[a]&masks[B];
        y.parity=x.parity^1;
        y.excess=min<int>(P+2,x.excess+__builtin_popcount(B)-2);
        unsigned image=close_image<P>(y);
        int sz=__builtin_popcount(image);
        int target=min<int>(P,max(0,int(y.excess)+(y.parity?-2:1)));
        minima[y.parity][y.excess]=min(minima[y.parity][y.excess],sz);
        if(target-sz>defect[y.parity]){
          defect[y.parity]=target-sz;
          auto w=witness<P>(nodes,uint32_t(i),B);
          verify_witness<P>(w,image);
          cout<<"WITNESS p="<<P<<" odd="<<int(y.parity)<<" excess="<<int(y.excess)
              <<" size="<<sz<<" target="<<target<<" image_mask="<<image<<" list_masks=";
          for(auto z:w)cout<<z<<",";
          cout<<endl;
        }
        if(robust<P>(y)){assert(sz==P);++pruned;continue;}
        if(seen.find(y)!=seen.end())continue;
        if(nodes.size()>=cap){done=false;break;}
        uint32_t j=nodes.size();
        seen.emplace(y,j); nodes.push_back({y,uint32_t(i),uint16_t(B),depth+1});
      }
      if(!done)break;
    }
    cout<<"START p="<<P<<" list="<<A<<" states="<<nodes.size()<<" edges="<<edges
        <<" pruned="<<pruned<<" complete="<<done<<endl;
    complete &= done; globalStates+=nodes.size(); globalEdges+=edges; globalPruned+=pruned;
  }
  for(int odd=0;odd<2;odd++){
    cout<<"MINIMA p="<<P<<" odd="<<odd<<" observed=";
    for(int e=0;e<=P+2;e++)cout<<minima[odd][e]<<",";
    cout<<" maximum_defect="<<defect[odd]<<endl;
  }
  cout<<"TOTAL p="<<P<<" states="<<globalStates<<" edges="<<globalEdges
      <<" robust_pruned="<<globalPruned<<" COMPLETE="<<complete<<endl;
  return 0;
}
struct Mat { long long a,b,c,d; };
Mat mul(Mat a,Mat b){return {a.a*b.a+a.b*b.c,a.a*b.b+a.b*b.d,a.c*b.a+a.d*b.c,a.c*b.b+a.d*b.d};}
Mat M(int k){return {k,-1,k*(k-1),-k};}
long long coefficient(const array<int,4>& k){
  Mat a={1,0,0,1};for(int v:k)a=mul(a,M(v));return a.a+a.d;
}
bool canonical(const array<int,4>& k){
  for(int s=0;s<4;s++)for(int dir:{-1,1}){
    array<int,4> t;for(int j=0;j<4;j++)t[j]=k[(s+dir*j+8)%4];
    if(t<k)return false;
  }return true;
}
uint64_t intimage(unsigned A,unsigned B,unsigned C,unsigned D,int stop){
  uint64_t image=0;
  for(unsigned X=A;X;X&=X-1){int x=__builtin_ctz(X);
    for(unsigned Z=C;Z;Z&=Z-1){int z=__builtin_ctz(Z);
      unsigned Y=B&~((1u<<x)|(1u<<z)),W=D&~((1u<<x)|(1u<<z));
      for(;Y;Y&=Y-1){int y=__builtin_ctz(Y);image|=uint64_t(W)<<(x+y+z);}
      if(__builtin_popcountll(image)>=stop)return image;
    }
  }return image;
}
int integer_scan(int m){
  assert(m>=2&&m<=16);
  vector<vector<unsigned>> lists(m+1);
  for(unsigned A=1;A<(1u<<m);A++)if(__builtin_popcount(A)>=2)lists[__builtin_popcount(A)].push_back(A);
  uint64_t profiles=0,tuples=0,violations=0;
  for(int a=1;a<m;a++)for(int b=1;b<m;b++)for(int c=1;c<m;c++)for(int d=1;d<m;d++){
    array<int,4> k={a,b,c,d};if(!canonical(k)||coefficient(k)!=0)continue;
    int target=a+b+c+d-3;if(target<=1)continue;++profiles;
    for(unsigned A:lists[a+1])for(unsigned B:lists[b+1])for(unsigned C:lists[c+1])for(unsigned D:lists[d+1]){
      if(!((A|B|C|D)&1))continue;++tuples;
      auto I=intimage(A,B,C,D,target);int sz=__builtin_popcountll(I);
      if(sz<target){
        ++violations;
        if(violations<=10)cout<<"INT_WITNESS m="<<m<<" masks="<<A<<","<<B<<","<<C<<","<<D
            <<" image="<<I<<" size="<<sz<<" target="<<target<<endl;
        assert(sz>=target-1);
      }
    }
  }
  cout<<"INT_TOTAL m="<<m<<" zero_coefficient_profiles="<<profiles<<" tuples="<<tuples
      <<" violations="<<violations<<" COMPLETE=1"<<endl;return 0;
}
int main(int argc,char**argv){
  if(argc>=3&&string(argv[1])=="integer")return integer_scan(atoi(argv[2]));
  if(argc!=3)return 2;
  size_t cap=stoull(argv[2]);int p=atoi(argv[1]);
  if(p==3)return scan<3>(cap);
  if(p==5)return scan<5>(cap);
  if(p==7)return scan<7>(cap);
  return 2;
}
