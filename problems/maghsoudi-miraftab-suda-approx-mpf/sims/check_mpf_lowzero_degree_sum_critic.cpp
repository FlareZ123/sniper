// Exact corroboration of the new low-zero degree-sum theorem.
// Compile without -DNDEBUG: g++ -std=c++17 -O3 this.cpp -o check && ./check
// Enumerates every ternary red/blue/absent coloring for n=2,...,6.
// No solver, randomness, floating-point arithmetic, or target-isomorphism filter.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <utility>
#include <vector>

struct Counts {
  std::uint64_t colorings=0, spurious=0, missing=0;
  std::uint64_t unsaturated_spurious=0, unsaturated_missing=0;
};

int main() {
  Counts all;
  for (int n=2; n<=6; ++n) {
    std::vector<std::pair<int,int>> pairs;
    for (int i=0;i<n;++i) for (int j=i+1;j<n;++j) pairs.push_back({i,j});
    std::array<unsigned,6> red{},blue{};
    Counts k;
    auto visit=[&]() {
      ++k.colorings;
      std::array<std::array<int,6>,6> P{},A{};
      int u=-1,v=-1,m=0,unequal=0;
      for (int i=0;i<n;++i) for(int j=0;j<n;++j)
        P[i][j]=__builtin_popcount(red[i]&blue[j]);
      for (int i=0;i<n;++i) assert(P[i][i]==0);
      for (auto [i,j]:pairs) {
        int x=P[i][j],y=P[j][i];
        if (x==y) {
          if(x>1) return;
          A[i][j]=A[j][i]=x;
        } else {
          if (++unequal>1 || std::min(x,y)>0) return;
          u=x>y?i:j;v=x>y?j:i;m=std::max(x,y);
        }
      }
      if (unequal!=1) return;
      const int b=__builtin_popcount(red[v])+1;
      const int c=__builtin_popcount(blue[u])+1;
      const int t=__builtin_popcount(red[u]);
      const int q=__builtin_popcount(blue[v]);
      assert(m==__builtin_popcount(red[u]&blue[v]));
      for (int a=0;a<=(m==1);++a) {
        A[u][v]=A[v][u]=a;
        int errors=0,mindeg=n;
        for (int i=0;i<n;++i) {
          int d=0;
          for(int j=0;j<n;++j){d+=A[i][j];errors+=A[i][j]!=P[i][j];}
          mindeg=std::min(mindeg,d);
        }
        assert(errors==1);
        const int D=n-1-mindeg;
        if (a==0) ++k.spurious; else ++k.missing;
        if (m<t && m<q) {
          if(a==0)++k.unsaturated_spurious;else++k.unsaturated_missing;
          assert(b+c<=D+a+2);
          assert(n<=(D+a+2)*(D+a+2)/4+D);
        }
        if (a==1) assert(n<=(D+3)*(D+3)/4+D);
      }
    };
    std::function<void(int)> search=[&](int e) {
      if (e==static_cast<int>(pairs.size())){visit();return;}
      auto[i,j]=pairs[e];
      search(e+1);
      red[i]|=1u<<j;red[j]|=1u<<i;search(e+1);red[i]^=1u<<j;red[j]^=1u<<i;
      blue[i]|=1u<<j;blue[j]|=1u<<i;search(e+1);blue[i]^=1u<<j;blue[j]^=1u<<i;
    };
    search(0);
    all.colorings+=k.colorings;all.spurious+=k.spurious;all.missing+=k.missing;
    all.unsaturated_spurious+=k.unsaturated_spurious;
    all.unsaturated_missing+=k.unsaturated_missing;
    std::cout<<"n="<<n<<" colorings="<<k.colorings<<" spurious="<<k.spurious
      <<" missing="<<k.missing<<" unsaturated_spurious="<<k.unsaturated_spurious
      <<" unsaturated_missing="<<k.unsaturated_missing<<" PASS\n";
  }
  std::cout<<"TOTAL colorings="<<all.colorings<<" spurious="<<all.spurious
    <<" missing="<<all.missing<<" unsaturated_spurious="<<all.unsaturated_spurious
    <<" unsaturated_missing="<<all.unsaturated_missing<<" PASS\n";
}
