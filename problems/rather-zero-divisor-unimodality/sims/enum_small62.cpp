#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <vector>
using U=uint64_t;
bool coarse(U n,U p,U k,U T){
    U X=64-__builtin_clzll(n),B=(T+X+1)/2+1,h=3*B;
    U J=(5*X+8*(T-2)+9)/10+X+4,L=(5*J+3)/4;
    return n>=std::max({8*p*p*T*B,(k+1)*(k+1)*L*L,8*p*(std::max(h,L)+2)*(std::max(h,L)+2)});
}
int main(int argc,char** argv){
 assert(argc==2);
 constexpr uint32_t cap=(1u<<25)-1;
 std::vector<uint32_t> spf(cap+1);std::vector<uint32_t> primes;
 for(uint32_t n=2;n<=cap;n++){
   if(!spf[n]){spf[n]=n;primes.push_back(n);}
   for(uint32_t p:primes){if(p>spf[n]||U(p)*n>cap)break;spf[p*n]=p;}
 }
 std::ofstream out(argv[1]);assert(out);U cases=0,fail=0,maxfail=0;
 for(uint32_t n=2;n<=cap;n++){
   unsigned X=32-__builtin_clz(n);uint32_t m=n,p0=spf[n];unsigned T=1,k=0,Omega=0;
   std::vector<std::pair<uint32_t,unsigned>> fac;
   while(m>1){uint32_t p=spf[m];unsigned e=0;do{m/=p;e++;}while(m>1&&spf[m]==p);T*=e+1;k++;Omega+=e;fac.emplace_back(p,e);if(T>=X)break;}
   if(m>1||T>=X||k<2||Omega<4)continue;
   cases++;
   if(!coarse(n,p0,k,T)){fail++;maxfail=n;out<<n<<" "<<T<<" "<<k;for(auto [p,e]:fac)out<<" "<<p<<" "<<e;out<<"\n";}
 }
 std::cout<<"case X>T n<2^25: "<<cases<<"; coarse failures "<<fail<<"; max failure "<<maxfail<<"\n";
 assert(cases==10225181&&fail==7696&&maxfail==4391633&&out);
}
