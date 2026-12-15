#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using u64=std::uint64_t;
using i64=std::int64_t;
static i64 mod(i64 x,i64 m){x%=m;return x<0?x+m:x;}
// All arguments are residues; maximum modulus is 293. Horner intermediate
// magnitudes are < 10^12, so signed 64-bit arithmetic is exact.
static i64 poly(i64 k,i64 b,i64 m){
 i64 k2=k*k%m,k3=k2*k%m,k4=k3*k%m,k5=k4*k%m,k6=k5*k%m,k7=k6*k%m;
 i64 A=mod(12*k4-12*k3-72*k2+36*k-28,m);
 i64 B=mod(12*k5+24*k4-24*k3-28*k2+72*k-56,m);
 i64 C=mod(3*k7+3*k6-6*k5-12*k4+21*k3-3*k2-18*k+12,m);
 return mod((((16*b+32*(k2-1))*b+A)*b-B)*b-C,m);
}
static std::vector<uint8_t> permitted(int m){
 std::vector<uint8_t> a(m);
 for(int k=0;k<m;++k)for(int b=0;b<m;++b)if(poly(k,b,m)==0){a[k]=1;break;}
 return a;
}
template<int M> static const std::vector<uint8_t> allowed=permitted(M);
template<int M> static inline bool passes(u64 k){return allowed<M>[k%M];}
static std::vector<uint32_t> wheel(u64 &period){
 std::vector<uint32_t> residues{0};period=1;
 for(int m:{128,25,7,11,13,17}){
  assert(std::gcd(period,u64(m))==1);auto a=permitted(m);
  std::vector<uint32_t> next;
  for(int j=0;j<m;++j)for(uint32_t r:residues){
    u64 v=r+period*j;if(a[v%m])next.push_back(v);
  }
  period*=m;residues.swap(next);
  std::cout<<"wheel "<<period<<" residues "<<residues.size()<<std::endl;
 }
 assert(std::is_sorted(residues.begin(),residues.end()));
 assert(period==54454400 && residues.size()==6070272);return residues;
}
static inline bool filter(u64 k){
 return passes<19>(k)&&passes<23>(k)&&passes<29>(k)&&passes<31>(k)&&passes<37>(k)&&passes<41>(k)&&passes<43>(k)&&passes<47>(k)&&passes<53>(k)&&passes<59>(k)&&passes<61>(k)&&passes<67>(k)&&passes<71>(k)&&passes<73>(k)&&passes<79>(k)&&passes<83>(k)&&passes<89>(k)&&passes<97>(k)&&passes<101>(k)&&passes<103>(k)&&passes<107>(k)&&passes<109>(k)&&passes<113>(k)&&passes<127>(k)&&passes<131>(k)&&passes<137>(k)&&passes<139>(k)&&passes<149>(k)&&passes<151>(k)&&passes<157>(k)&&passes<163>(k)&&passes<167>(k)&&passes<173>(k)&&passes<179>(k)&&passes<181>(k)&&passes<191>(k)&&passes<193>(k)&&passes<197>(k)&&passes<199>(k)&&passes<211>(k)&&passes<223>(k)&&passes<227>(k)&&passes<229>(k)&&passes<233>(k)&&passes<239>(k)&&passes<241>(k)&&passes<251>(k)&&passes<257>(k)&&passes<263>(k)&&passes<269>(k)&&passes<271>(k)&&passes<277>(k)&&passes<281>(k)&&passes<283>(k)&&passes<293>(k);
}
int main(){
 const u64 lo=3,hi=4000000000ULL;
 u64 period=0;auto residues=wheel(period);u64 checked=0,survivors=0;
 for(u64 offset=0;offset<hi;offset+=period){
  auto it=std::lower_bound(residues.begin(),residues.end(),lo>offset?lo-offset:0);
  auto end=std::lower_bound(residues.begin(),residues.end(),hi-offset);
  checked+=end-it;
  for(;it!=end;++it){u64 k=offset+*it;if(filter(k)){++survivors;std::cout<<"survivor "<<k<<std::endl;}}
 }
 std::cout<<"interval [3, 4000000000) wheel candidates "<<checked<<" survivors "<<survivors<<std::endl;
 assert(checked==445897622 && survivors==0);
}
