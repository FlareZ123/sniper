#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <limits>
#include <set>
#include <stdexcept>
#include <vector>

// Exact ordinary integer-product Hamming distance to K_n, n<=6.
// All first factors are reduced only by simultaneous vertex relabelling.
// All labelled second factors, including shared edges, are then enumerated.
struct Solver {
  using Rows=std::array<unsigned,6>;
  int n;
  std::vector<std::pair<int,int>> pairs;
  explicit Solver(int N):n(N) {
    if(n<1 || n>6) throw std::invalid_argument("supported range: 1..6");
    for(int i=0;i<n;++i) for(int j=i+1;j<n;++j) pairs.emplace_back(i,j);
  }
  Rows graph(unsigned mask) const {
    Rows row{};
    for(unsigned k=0;k<pairs.size();++k) if(mask&(1u<<k)) {
      auto[i,j]=pairs[k]; row[i]|=1u<<j; row[j]|=1u<<i;
    }
    return row;
  }
  unsigned canonical(const Rows& row) const {
    std::vector<int> degree(n),sorted(n),perm(n);
    for(int i=0;i<n;++i) degree[i]=sorted[i]=std::popcount(row[i]);
    std::sort(sorted.begin(),sorted.end());
    unsigned best=std::numeric_limits<unsigned>::max();
    auto visit=[&](auto&& self,int k,unsigned used)->void {
      if(k==n) {
        unsigned value=0;
        for(unsigned b=0;b<pairs.size();++b) {
          auto[i,j]=pairs[b];
          if(row[perm[i]]&(1u<<perm[j])) value|=1u<<b;
        }
        best=std::min(best,value); return;
      }
      for(int v=0;v<n;++v) if(!(used&(1u<<v)) && degree[v]==sorted[k]) {
        perm[k]=v; self(self,k+1,used|(1u<<v));
      }
    };
    visit(visit,0,0);
    return best;
  }
  void run() const {
    const unsigned total=1u<<pairs.size();
    std::set<unsigned> representatives;
    std::vector<unsigned> orbit_size(total,0);
    std::vector<Rows> graphs; graphs.reserve(total);
    for(unsigned mask=0;mask<total;++mask) {
      graphs.push_back(graph(mask));
      unsigned representative=canonical(graphs.back());
      representatives.insert(representative);
      ++orbit_size[representative];
    }
    int minimum=n*n+1;
    unsigned best_B=0,best_C=0;
    std::uint64_t cases=0, minimizers=0, labelled_minimizers=0;
    for(unsigned b:representatives) for(unsigned c=0;c<total;++c) {
      ++cases;
      int errors=0;
      // Exact full evaluation: no heuristic bound, solver, or search pruning.
      for(int i=0;i<n;++i) for(int j=0;j<n;++j)
        errors+=(std::popcount(graphs[b][i]&graphs[c][j])!=(i==j?0:1));
      if(errors<minimum) {
        minimum=errors; best_B=b; best_C=c; minimizers=1;
        labelled_minimizers=orbit_size[b];
      } else if(errors==minimum) {
        ++minimizers; labelled_minimizers+=orbit_size[b];
      }
    }
    std::cout<<"n="<<n<<" labelled_graphs="<<total
             <<" first_factor_orbits="<<representatives.size()
             <<" evaluated_pairs="<<cases<<" minimum="<<minimum
             <<" minimizing_representative_pairs="<<minimizers
             <<" minimizing_labelled_pairs="<<labelled_minimizers
             <<" B_mask="<<best_B<<" C_mask="<<best_C<<"\n";
    for(auto [name,mask]:std::vector<std::pair<char,unsigned>>{{'B',best_B},{'C',best_C}}) {
      std::cout<<name<<" edges:";
      for(unsigned k=0;k<pairs.size();++k) if(mask&(1u<<k))
        std::cout<<" "<<pairs[k].first<<"-"<<pairs[k].second;
      std::cout<<"\n";
    }
    std::cout<<"errors:";
    for(int i=0;i<n;++i) for(int j=0;j<n;++j) {
      int value=std::popcount(graphs[best_B][i]&graphs[best_C][j]);
      if(value!=(i==j?0:1)) std::cout<<" ("<<i<<","<<j<<"):"<<value;
    }
    std::cout<<"\n";
  }
};
int main(int argc,char**argv) {
  int top=argc>1?std::stoi(argv[1]):6;
  if(top<1 || top>6) throw std::invalid_argument("supported range: 1..6");
  for(int n=1;n<=top;++n) Solver(n).run();
}
