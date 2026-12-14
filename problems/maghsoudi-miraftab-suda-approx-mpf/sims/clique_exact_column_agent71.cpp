#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <vector>

// Exhaustive exact distance to K_n for n<=8.
// Orbit marking and exact column-assignment branch-and-bound.
// Every pruning bound is a sum of independent, prefix-compatible column minima.
struct Solver {
  using Rows=std::array<unsigned,8>;
  using Costs=std::array<std::array<unsigned char,256>,8>;
  struct First { unsigned mask, orbit; int lower; Costs cost; };
  int n;
  std::vector<std::pair<int,int>> pairs;
  explicit Solver(int N):n(N) {
    if(n<1 || n>8) throw std::invalid_argument("supported range: 1..8");
    for(int i=0;i<n;++i) for(int j=i+1;j<n;++j) pairs.emplace_back(i,j);
  }
  Rows graph(unsigned mask) const {
    Rows row{};
    for(unsigned k=0;k<pairs.size();++k) if(mask&(1u<<k)) {
      auto[i,j]=pairs[k]; row[i]|=1u<<j; row[j]|=1u<<i;
    }
    return row;
  }
  std::vector<First> first_factors() const {
    std::array<std::array<int,8>,8> edge_index{};
    for(unsigned k=0;k<pairs.size();++k) {
      auto[i,j]=pairs[k]; edge_index[i][j]=edge_index[j][i]=int(k);
    }
    std::vector<std::vector<unsigned>> maps;
    std::vector<int> p(n); std::iota(p.begin(),p.end(),0);
    do {
      std::vector<unsigned> image;
      for(auto[i,j]:pairs) image.push_back(1u<<edge_index[p[i]][p[j]]);
      maps.push_back(std::move(image));
    } while(std::next_permutation(p.begin(),p.end()));
    const unsigned total=1u<<pairs.size();
    std::vector<unsigned char> covered(total,0);
    std::vector<First> out;
    for(unsigned b=0;b<total;++b) if(!covered[b]) {
      unsigned orbit=0;
      for(const auto& image:maps) {
        unsigned value=0,remaining=b;
        while(remaining) {
          unsigned bit=std::countr_zero(remaining);
          value|=image[bit]; remaining&=remaining-1;
        }
        if(!covered[value]) { covered[value]=1; ++orbit; }
      }
      First f{}; f.mask=b; f.orbit=orbit; f.lower=0;
      Rows B=graph(b);
      for(int j=0;j<n;++j) {
        unsigned column_min=n+1;
        for(unsigned v=0;v<(1u<<n);++v) {
          unsigned errors=0;
          for(int i=0;i<n;++i)
            errors+=(std::popcount(B[i]&v)!=(i==j?0:1));
          f.cost[j][v]=static_cast<unsigned char>(errors);
          if(!(v&(1u<<j))) column_min=std::min(column_min,errors);
        }
        f.lower+=int(column_min);
      }
      out.push_back(std::move(f));
    }
    std::sort(out.begin(),out.end(),[](const First&a,const First&b) {
      return a.lower!=b.lower?a.lower<b.lower:a.mask<b.mask;
    });
    return out;
  }
  void run() const {
    auto start=std::chrono::steady_clock::now();
    const unsigned total=1u<<pairs.size();
    auto first=first_factors();
    std::cout<<"PREPARED n="<<n<<" first_factor_orbits="<<first.size()<<std::endl;
    int minimum=n*n+1;
    unsigned best_B=0,best_C=0;
    std::uint64_t nodes=0, completed=0, skipped=0, minimizers=0, labelled_minimizers=0;
    for(const First& f:first) {
      if(f.lower>minimum) { ++skipped; continue; }
      ++completed;
      std::array<std::array<std::array<unsigned char,256>,9>,8> lower{};
      for(int k=0;k<n;++k) {
        for(unsigned v=0;v<(1u<<n);++v)
          lower[k][n][v]=(v&(1u<<k))?static_cast<unsigned char>(n+1):f.cost[k][v];
        for(int d=n-1;d>=0;--d) for(unsigned v=0;v<(1u<<d);++v)
          lower[k][d][v]=std::min(lower[k][d+1][v],lower[k][d+1][v|(1u<<d)]);
      }
      Rows C{};
      auto search=[&](auto&& self,int j,int errors)->void {
        ++nodes;
        int bound=errors;
        for(int k=j;k<n;++k) bound+=lower[k][j][C[k]];
        if(bound>minimum) return;
        if(j==n) {
          if(errors<minimum) {
            minimum=errors; best_B=f.mask; best_C=0;
            for(unsigned bit=0;bit<pairs.size();++bit) {
              auto[a,b]=pairs[bit];
              if(C[a]&(1u<<b)) best_C|=1u<<bit;
            }
            minimizers=1; labelled_minimizers=f.orbit;
          } else if(errors==minimum) {
            ++minimizers; labelled_minimizers+=f.orbit;
          }
          return;
        }
        unsigned prefix=C[j];
        std::vector<std::pair<int,unsigned>> choices;
        for(unsigned free=0;free<(1u<<(n-j-1));++free) {
          unsigned v=prefix|(free<<(j+1));
          choices.emplace_back(int(f.cost[j][v]),v);
        }
        std::sort(choices.begin(),choices.end());
        for(auto[cost,v]:choices) if(errors+cost<=minimum) {
          C[j]=v;
          for(int k=j+1;k<n;++k) if(v&(1u<<k)) C[k]|=1u<<j;
          self(self,j+1,errors+cost);
          for(int k=j+1;k<n;++k) C[k]&=~(1u<<j);
          C[j]=prefix;
        }
      };
      search(search,0,0);
    }
    double seconds=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();
    std::cout<<"RESULT n="<<n<<" labelled_graphs="<<total
             <<" first_factor_orbits="<<first.size()
             <<" search_nodes="<<nodes<<" first_factors_searched="<<completed
             <<" first_factors_excluded_by_column_bound="<<skipped
             <<" certified_representative_pairs="<<(std::uint64_t(first.size())*total)
             <<" minimum="<<minimum
             <<" minimizing_representative_pairs="<<minimizers
             <<" minimizing_labelled_pairs="<<labelled_minimizers
             <<" B_mask="<<best_B<<" C_mask="<<best_C
             <<" seconds="<<seconds<<std::endl;
    for(auto[name,mask]:std::vector<std::pair<char,unsigned>>{{'B',best_B},{'C',best_C}}) {
      std::cout<<name<<" edges:";
      for(unsigned k=0;k<pairs.size();++k) if(mask&(1u<<k))
        std::cout<<" "<<pairs[k].first<<"-"<<pairs[k].second;
      std::cout<<"\n";
    }
    Rows B=graph(best_B),C=graph(best_C);
    int literal_errors=0;
    std::cout<<"errors:";
    for(int i=0;i<n;++i) for(int j=0;j<n;++j) {
      int value=std::popcount(B[i]&C[j]);
      if(value!=(i==j?0:1)) { ++literal_errors; std::cout<<" ("<<i<<","<<j<<"):"<<value; }
    }
    if(literal_errors!=minimum) throw std::logic_error("Column search and literal witness disagree");
    std::cout<<std::endl;
  }
};
int main(int argc,char**argv) {
  int top=argc>1?std::stoi(argv[1]):8;
  if(top<1 || top>8) throw std::invalid_argument("supported range: 1..8");
  for(int n=1;n<=top;++n) Solver(n).run();
}
