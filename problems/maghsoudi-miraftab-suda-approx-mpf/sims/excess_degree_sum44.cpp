// Exact exploration of the new degree-sum constant, not a classification
// of all one-error targets. Enumerates all disjoint simple factor pairs
// through the requested n (at most 6 by default), using integer products.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <limits>
#include <string>
#include <vector>

struct Witness {
  int n, u, v, k, D, r, s, gap;
  std::uint64_t red, blue, target;
};

int main(int argc, char **argv) {
  const int maximum = argc > 1 ? std::atoi(argv[1]) : 6;
  const std::string destination = argc > 2 ? argv[2] : "excess_degree_sum44_extrema.csv";
  if (maximum < 2 || maximum > 7) return 2;
  std::ofstream out(destination);
  out << "n,u,v,k,D,r,s,gap,red_mask,blue_mask,target_mask\n";
  std::uint64_t totalAssignments = 0, totalExcess = 0;
  for (int n=2; n<=maximum; ++n) {
    std::vector<std::pair<int,int>> pairs;
    for (int i=0;i<n;++i) for (int j=i+1;j<n;++j) pairs.emplace_back(i,j);
    const int m = static_cast<int>(pairs.size());
    std::vector<unsigned> B(n), C(n);
    std::vector<int> trit(m), degree(n);
    std::uint64_t red=0, blue=0, assignments=0, excess=0;
    int best=std::numeric_limits<int>::min();
    std::vector<Witness> extrema;
    bool done=false;
    while (!done) {
      ++assignments;
      bool valid=true;
      int u=-1,v=-1,k=-1;
      std::uint64_t target=0;
      std::fill(degree.begin(),degree.end(),0);
      for (int e=0;e<m;++e) {
        const auto [i,j]=pairs[e];
        const int a=__builtin_popcount(B[i]&C[j]);
        const int b=__builtin_popcount(B[j]&C[i]);
        bool edge=false;
        if (a==b && a<=1) edge=(a==1);
        else if (u==-1 && ((a>=2 && b==1)||(b>=2 && a==1))) {
          u=(a>b?i:j); v=(a>b?j:i); k=std::max(a,b)-1; edge=true;
        } else { valid=false; break; }
        if (edge) { ++degree[i]; ++degree[j]; target|=(std::uint64_t(1)<<e); }
      }
      if (valid && u>=0) {
        ++excess;
        const int D=n-1-*std::min_element(degree.begin(),degree.end());
        const int r=__builtin_popcount(B[v]),s=__builtin_popcount(C[u]);
        const int gap=r+s-D;
        assert(D<2 || gap<=2);
        const unsigned reverse=B[v]&C[u];
        assert(__builtin_popcount(reverse)==1);
        const int w=__builtin_ctz(reverse);
        const int bw=__builtin_popcount(B[w]),cw=__builtin_popcount(C[w]);
        assert(degree[u]==(bw+k)*s-k);
        assert(degree[v]==r*(cw+k)-k);
        assert(degree[w]==bw*cw+k);
        if (gap>best) { best=gap; extrema.clear(); }
        if (gap==best) extrema.push_back({n,u,v,k,D,r,s,gap,red,blue,target});
      }
      for (int e=0;;++e) {
        if (e==m) { done=true; break; }
        const auto [i,j]=pairs[e];
        const unsigned bi=1u<<i,bj=1u<<j;
        const std::uint64_t mask=std::uint64_t(1)<<e;
        if (trit[e]==0) {
          trit[e]=1; B[i]|=bj; B[j]|=bi; red|=mask; break;
        }
        if (trit[e]==1) {
          trit[e]=2; B[i]&=~bj; B[j]&=~bi; red&=~mask;
          C[i]|=bj; C[j]|=bi; blue|=mask; break;
        }
        trit[e]=0; C[i]&=~bj; C[j]&=~bi; blue&=~mask;
      }
    }
    for (const auto &w: extrema)
      out << w.n << ',' << w.u << ',' << w.v << ',' << w.k << ',' << w.D << ','
          << w.r << ',' << w.s << ',' << w.gap << ',' << w.red << ',' << w.blue << ',' << w.target << '\n';
    std::cout << "n=" << n << " assignments=" << assignments << " excess=" << excess;
    if (excess) std::cout << " max_gap=" << best << " extremal_factor_pairs=" << extrema.size();
    std::cout << '\n';
    totalAssignments+=assignments; totalExcess+=excess;
  }
  std::cout << "TOTAL assignments=" << totalAssignments << " excess=" << totalExcess << '\n';
}
