#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>

// Independent literal monomial check, with six ambient variables.  Each bit
// records one quadratic monomial; cubic membership checks all its divisors.
int main() {
  constexpr int n = 6;
  int id[n][n], q = 0;
  std::vector<std::pair<int,int>> pairs;
  for (int i=0;i<n;++i) for (int j=i;j<n;++j) {
    id[i][j]=id[j][i]=q++;
    pairs.push_back({i,j});
  }
  std::vector<uint32_t> cubes;
  for (int i=0;i<n;++i) for (int j=i;j<n;++j) for (int k=j;k<n;++k)
    cubes.push_back((1u<<id[i][j])|(1u<<id[i][k])|(1u<<id[j][k]));
  auto count = [&](uint32_t B) {
    int total=0;
    for (auto C:cubes) total += ((B&C)==C);
    return total;
  };
  auto weight = [&](uint32_t B) {
    int total=0;
    for (int a=0;a<q;++a) if (B&(1u<<a))
      total += pairs[a].first+pairs[a].second;
    return total;
  };
  auto compress = [&](uint32_t B, int i,int j) {
    for (int k=0;k<n;++k) if (k!=i && k!=j) {
      auto low=1u<<id[i][k], high=1u<<id[j][k];
      if ((B&high) && !(B&low)) B=(B&~high)|low;
    }
    std::array<uint32_t,3> inside={1u<<id[i][i],1u<<id[i][j],1u<<id[j][j]};
    int used=0;
    for (auto v:inside) used += !!(B&v);
    for (auto v:inside) B &= ~v;
    for (int a=0;a<used;++a) B |= inside[a];
    return B;
  };
  for (int t=2;t<=5;++t) {
    int b=t*(t+1)/2, M=t*(t+1)*(t+2)/6;
    std::vector<uint32_t> clique;
    for (unsigned V=0;V<(1u<<n);++V) if (__builtin_popcount(V)==t) {
      uint32_t B=0;
      for (int i=0;i<n;++i) for(int j=i;j<n;++j)
        if ((V&(1u<<i))&&(V&(1u<<j))) B |= 1u<<id[i][j];
      clique.push_back(B);
    }
    auto is_clique=[&](uint32_t B) {
      return std::find(clique.begin(),clique.end(),B)!=clique.end();
    };
    uint64_t cases=0, compchecks=0, firststeps=0;
    int max_other=-1;
    uint32_t B=(1u<<b)-1;
    while (B<(1u<<q)) {
      ++cases;
      int C=count(B);
      bool complete=is_clique(B);
      if (!complete) {
        max_other=std::max(max_other,C);
        assert(C<=M-t+1);
      } else assert(C==M);
      for(int i=0;i<n;++i) for(int j=i+1;j<n;++j) {
        auto D=compress(B,i,j);
        assert(__builtin_popcount(D)==b);
        if(D!=B) assert(weight(D)<weight(B));
        int CD=count(D);
        assert(CD>=C);
        if(!complete && is_clique(D)) {
          ++firststeps;
          assert(CD-C>=t-1);
        }
        ++compchecks;
      }
      // Gosper's exact enumeration of all b-element subsets of q positions.
      uint32_t low=B&-B, next=B+low;
      if(next>=(1u<<q)) break;
      B=next|(((next^B)/low)>>2);
    }
    std::cout << "t="<<t<<" b="<<b<<" cases="<<cases
              <<" pair_compressions="<<compchecks
              <<" first_clique_steps="<<firststeps
              <<" max_nonclique="<<max_other
              <<" bound="<<M-t+1<<" PASS\n";
  }
}
