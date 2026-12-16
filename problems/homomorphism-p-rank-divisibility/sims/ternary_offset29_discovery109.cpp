#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <vector>

int main() {
  constexpr int n=6;
  int index[n][n]{};
  std::vector<std::array<int,2>> quadrics;
  for(int i=0;i<n;++i) for(int j=i;j<n;++j) {
    index[i][j]=index[j][i]=static_cast<int>(quadrics.size());
    quadrics.push_back({i,j});
  }
  std::vector<uint32_t> cubic_divisors;
  for(int i=0;i<n;++i) for(int j=i;j<n;++j) for(int k=j;k<n;++k)
    cubic_divisors.push_back((1u<<index[i][j])|(1u<<index[i][k])|(1u<<index[j][k]));
  std::vector<uint32_t> looped_four_cliques;
  for(uint32_t s=0;s<(1u<<n);++s) if(std::popcount(s)==4) {
    uint32_t mask=0;
    for(int i=0;i<n;++i) for(int j=i;j<n;++j)
      if((s&(1u<<i)) && (s&(1u<<j))) mask|=1u<<index[i][j];
    looped_four_cliques.push_back(mask);
  }
  const auto print_quadrics=[&](uint32_t mask) {
    std::cout << '[';
    bool first=true;
    for(std::size_t z=0;z<quadrics.size();++z) if(mask&(1u<<z)) {
      if(!first) std::cout << ',';
      first=false;
      std::cout << "\"x" << quadrics[z][0]+1 << "*x" << quadrics[z][1]+1 << "\"";
    }
    std::cout << ']';
  };
  std::cout << "{\"ambient_variables\":6,\"quadratic_monomials\":21,\"cubic_monomials\":56,\"runs\":[";
  for(int b=14;b<=15;++b) {
    uint64_t checked=0,h29=0,h31=0,h31_without_four=0;
    uint32_t witness29=0,witness31_without_four=0;
    int maximum_without_four=-1;
    uint32_t mask=(1u<<b)-1;
    while(mask<(1u<<21)) {
      ++checked;
      int capacity=0;
      for(uint32_t divisors:cubic_divisors) capacity+=(mask&divisors)==divisors;
      bool has_four=false;
      for(uint32_t clique:looped_four_cliques) if((mask&clique)==clique) {has_four=true;break;}
      if(!has_four && capacity>maximum_without_four) maximum_without_four=capacity;
      if(capacity==29) {++h29;if(!witness29) witness29=mask;}
      if(capacity==31) {
        ++h31;
        if(!has_four) {++h31_without_four;if(!witness31_without_four)witness31_without_four=mask;}
      }
      const uint32_t low=mask&(~mask+1u), next=mask+low;
      mask=next+(((mask^next)/low)>>2);
    }
    if(b!=14)std::cout << ',';
    std::cout << "{\"actor_dimension\":" << b << ",\"sets_checked\":" << checked
              << ",\"capacity_29_count\":" << h29 << ",\"capacity_31_count\":" << h31
              << ",\"capacity_31_without_looped_4_clique_count\":" << h31_without_four
              << ",\"maximum_capacity_without_looped_4_clique\":" << maximum_without_four
              << ",\"first_capacity_29_witness\":";
    if(witness29)print_quadrics(witness29);else std::cout << "null";
    std::cout << ",\"first_capacity_31_without_looped_4_clique_witness\":";
    if(witness31_without_four)print_quadrics(witness31_without_four);else std::cout << "null";
    std::cout << '}';
  }
  std::cout << "]}\n";
}
