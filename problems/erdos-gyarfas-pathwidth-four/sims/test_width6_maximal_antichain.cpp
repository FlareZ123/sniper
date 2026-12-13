#include "rare_pivot_maximal_antichain.hpp"
#include <chrono>
#include <cstdint>
#include <iostream>
#include <set>
#include <utility>
#include <vector>
using Profile=std::vector<std::uint32_t>;
int main(){
 std::size_t n;std::cin>>n;sniper_math::RarePivotMaximalAntichain idx(1u<<18);
 auto start=std::chrono::steady_clock::now();
 for(std::size_t i=0;i<n;++i){std::size_t k;std::cin>>k;Profile p{0};for(std::size_t j=0;j<k;++j){std::uint32_t x;std::cin>>x;p.push_back(x);}idx.insert(std::move(p));}
 auto stop=std::chrono::steady_clock::now();
 std::size_t m;std::cin>>m;std::set<Profile>expected;
 for(std::size_t i=0;i<m;++i){std::size_t k;std::cin>>k;Profile p{0};for(std::size_t j=0;j<k;++j){std::uint32_t x;std::cin>>x;p.push_back(x);}expected.insert(std::move(p));}
 auto v=idx.liveProfiles();std::set<Profile>actual(v.begin(),v.end());
 std::cout<<"inputs="<<n<<" maximal="<<actual.size()<<" expected="<<expected.size()<<" elapsed="<<std::chrono::duration<double>(stop-start).count()<<"s\n";
 if(actual!=expected){std::cerr<<"maximal-antichain mismatch\n";return 1;}
 std::cout<<"PASS: full width-six signature universe agrees with independent extension-DP maxima\n";
}
