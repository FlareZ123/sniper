// Optional joint-packing variant, leaving pinned HalfBound25.cpp untouched.
#include "CompositeMass25.hpp"
#include "CompositePacking25.hpp"
namespace packing_adapter25 {
using mass25::Option;
inline int bound(int h,int f,int z,int B,const std::vector<Option>&ops,const std::vector<int>&unique){
 return packing25::bound(h,f,z,B,ops,packing25::relaxed_factors(h,unique));
}
}
#define mass25 packing_adapter25
#include "HalfBound25.cpp"
#undef mass25
