#include "CompositePacking25.hpp"
#include <iostream>
struct Option{int d,x;};
std::vector<Option> ops(int h,int f0){std::vector<Option>o;for(int d=1;d<=h;++d)if(h%d==0)o.push_back({d,d==1?f0:d==h?1:(f0+d)/d});return o;}
int main(){using namespace packing25;
 assert(bound(36,24,2,15,ops(36,23),{4,9})==49);
 assert(bound(16,12,2,16,ops(16,6),{8,2})==25);
 assert(bound(12,8,2,8,ops(12,6),{2,2,3})==17);
 assert(bound(27,17,2,18,ops(27,12),{9,3})==37);
 assert(joint_bonus({4,2},{{4,2},{2,0}})==2);
 assert(joint_bonus({4,2},{{2,0}})==LLONG_MAX);
 assert(joint_bonus({4,2},{{4,0},{2,2}},1)==LLONG_MAX);
 assert((relaxed_factors(72,{2})==std::vector<int>{8,3,3}));
 std::cout<<"PASS: four strict bound profiles, exact capacity and count-cap gates\n";
}
