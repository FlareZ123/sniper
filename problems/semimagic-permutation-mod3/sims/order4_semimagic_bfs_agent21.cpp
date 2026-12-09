#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
// Coordinates: first (n-1)^2 entries in row-major order, then common residue.
// Two-bit group symbols: XOR for C2^2, lane-wise mod-four addition for C4.
int main() {
  for(int cyclic=0;cyclic<=1;++cyclic) for(int n=1;n<=4;++n) {
    int b=(n-1)*(n-1), bits=2*(b+1);
    uint32_t N=1u<<bits;
    std::vector<uint32_t> gens;
    std::vector<int> perm(n); std::iota(perm.begin(),perm.end(),0);
    do {
      for(uint32_t c=1;c<=3;++c) {
        uint32_t mask=c<<(2*b);
        for(int i=0;i<n-1;++i) if(perm[i]<n-1)
          mask|=c<<(2*(i*(n-1)+perm[i]));
        gens.push_back(mask);
      }
    } while(std::next_permutation(perm.begin(),perm.end()));
    std::sort(gens.begin(),gens.end());
    gens.erase(std::unique(gens.begin(),gens.end()),gens.end());
    std::vector<int8_t> dist(N,-1);
    std::vector<uint32_t> Q; Q.reserve(N); Q.push_back(0); dist[0]=0;
    for(size_t h=0;h<Q.size();++h) {
      auto x=Q[h];
      for(auto g:gens) {
        uint32_t y=x^g;
        if(cyclic) y^=(x & g & 0x55555555u)<<1;
        if(dist[y]<0) { dist[y]=dist[x]+1; Q.push_back(y); }
      }
    }
    assert(Q.size()==N);
    std::array<std::vector<uint64_t>,4> hist;
    for(auto &v:hist) v.resize(20);
    std::array<int,4> diam{};
    std::array<uint32_t,4> wit{};
    for(uint32_t x=0;x<N;++x) {
      auto s=x>>(2*b); int d=dist[x]; ++hist[s][d];
      if(d>diam[s]) {diam[s]=d;wit[s]=x;}
    }
    assert(diam[1]==diam[3]);
    if(!cyclic) assert(diam[1]==diam[2]);
    std::cout<<(cyclic?"C4":"C2^2")<<" n="<<n<<" states="<<N<<" gens="<<gens.size()<<"\n";
    for(int s=0;s<4;++s){
      std::cout<<"s="<<s<<" D="<<diam[s]<<" witness="<<wit[s]<<" hist";
      for(int d=0;d<=diam[s];++d) std::cout<<" "<<hist[s][d];
      std::cout<<"\n";
    }
  }
}
