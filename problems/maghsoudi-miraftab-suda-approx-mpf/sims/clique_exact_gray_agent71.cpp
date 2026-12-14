#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <vector>

// Exhaustive exact distance to K_n for n<=7.
// Independent implementation: orbit marking and Gray-code second factors.
// A skipped first factor is certified by an explicit independent-column bound.
struct Solver {
  using Rows=std::array<unsigned,7>;
  using Costs=std::array<std::array<unsigned char,128>,7>;
  struct First { unsigned mask, orbit; int lower; Costs cost; };
  int n;
  std::vector<std::pair<int,int>> pairs;
  explicit Solver(int N):n(N) {
    if(n<1 || n>7) throw std::invalid_argument("supported range: 1..7");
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
    std::array<std::array<int,7>,7> edge_index{};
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
    std::uint64_t cases=0, skipped=0, minimizers=0, labelled_minimizers=0;
    for(const First& f:first) {
      if(f.lower>minimum) { ++skipped; continue; }
      Rows C{};
      unsigned c_mask=0;
      int errors=0;
      for(int j=0;j<n;++j) errors+=f.cost[j][0];
      for(unsigned step=0;step<total;++step) {
        if(step) {
          unsigned bit=std::countr_zero(step);
          auto[i,j]=pairs[bit];
          errors-=int(f.cost[i][C[i]])+int(f.cost[j][C[j]]);
          C[i]^=1u<<j; C[j]^=1u<<i; c_mask^=1u<<bit;
          errors+=int(f.cost[i][C[i]])+int(f.cost[j][C[j]]);
        }
        ++cases;
        if(errors<minimum) {
          minimum=errors; best_B=f.mask; best_C=c_mask;
          minimizers=1; labelled_minimizers=f.orbit;
        } else if(errors==minimum) {
          ++minimizers; labelled_minimizers+=f.orbit;
        }
      }
    }
    double seconds=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();
    std::cout<<"RESULT n="<<n<<" labelled_graphs="<<total
             <<" first_factor_orbits="<<first.size()
             <<" evaluated_pairs="<<cases<<" first_factors_excluded_by_column_bound="<<skipped
             <<" certified_representative_pairs="<<(cases+skipped*total)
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
    if(literal_errors!=minimum) throw std::logic_error("Gray-code and literal witness disagree");
    std::cout<<std::endl;
  }
};
int main(int argc,char**argv) {
  int top=argc>1?std::stoi(argv[1]):7;
  if(top<1 || top>7) throw std::invalid_argument("supported range: 1..7");
  for(int n=1;n<=top;++n) Solver(n).run();
}
