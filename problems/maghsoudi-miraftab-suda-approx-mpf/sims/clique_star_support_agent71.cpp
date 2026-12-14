#include <bit>
#include <cstdint>
#include <iostream>
#include <limits>
#include <vector>

// Exhaustive corroboration of the analytic star-support theorem.
// A zero product diagonal is equivalent, for simple undirected factors,
// to edge disjointness. Thus the three colours (unused,B,C) enumerate
// every factor pair whose error support has no diagonal entries.
struct Census {
  int n;
  std::vector<std::pair<int,int>> pairs;
  std::vector<unsigned> B,C;
  std::uint64_t leaves=0, star=0, nonzero_star=0, clean_star=0;
  int minimum=1000;
  explicit Census(int N):n(N),B(N),C(N) {
    for (int i=0;i<n;++i) for(int j=i+1;j<n;++j) pairs.emplace_back(i,j);
  }
  bool inspect() {
    ++leaves;
    unsigned centres=(1u<<n)-1, endpoints=0;
    int e=0;
    for (auto [i,j]:pairs) {
      bool a=std::popcount(B[i]&C[j])!=1;
      bool b=std::popcount(B[j]&C[i])!=1;
      if(a||b) {
        e+=int(a)+int(b);
        centres&=(1u<<i)|(1u<<j);
        if(!centres) return true;
        endpoints|=(1u<<i)|(1u<<j);
      }
    }
    ++star;
    if(e) ++nonzero_star;
    minimum=std::min(minimum,e);
    bool clean=endpoints!=((1u<<n)-1);
    if(clean) ++clean_star;
    if(n%4!=1 && (clean || e<n)) {
      std::cerr<<"COUNTEREXAMPLE n="<<n<<" e="<<e<<"\n";
      for(int i=0;i<n;++i) std::cerr<<B[i]<<" "<<C[i]<<"\n";
      return false;
    }
    if(n%4!=1 && e==n) {
      if(n%4!=2) return false;
      for(int h=0;h<n;++h)
        if((centres&(1u<<h)) && B[h] && C[h]) return false;
    }
    return true;
  }
  bool rec(int k) {
    if(k==int(pairs.size())) return inspect();
    auto[i,j]=pairs[k];
    if(!rec(k+1)) return false;
    B[i]|=1u<<j; B[j]|=1u<<i;
    if(!rec(k+1)) return false;
    B[i]^=1u<<j; B[j]^=1u<<i;
    C[i]|=1u<<j; C[j]|=1u<<i;
    if(!rec(k+1)) return false;
    C[i]^=1u<<j; C[j]^=1u<<i;
    return true;
  }
};
int main(int argc,char**argv) {
  int top=argc>1?std::stoi(argv[1]):6;
  if(top<2||top>6) return 2;
  for(int n=2;n<=top;++n) {
    Census q(n);
    if(!q.rec(0)) return 1;
    std::cout<<"n="<<n<<" all="<<q.leaves<<" star="<<q.star
             <<" nonzero_star="<<q.nonzero_star<<" clean_star="<<q.clean_star
             <<" min_e="<<(q.minimum==1000?-1:q.minimum)<<" PASS\n";
  }
}
