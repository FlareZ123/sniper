// Directed fixed-point absorbing-path certificate for prime cyclic quotient curvature.
// g++ -O3 -std=c++17 -Wall -Wextra -fsanitize=undefined -fno-sanitize-recover=all PrimeHeatSharp114.cpp -o primeheat
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
using U=__uint128_t;
constexpr uint64_t D=25600,S=uint64_t(1)<<56;
// Exact posterior compensation gate at p=u/D for length n, d odd and C=cnum/cden.
bool endpoint(int d,uint64_t cn,uint64_t cd,uint64_t u,uint64_t n){
 if(12*u>D)return false;
 // A=2(1+p)/(1-3p)+3/2+2p.
 U an=U(4)*D*(D+u)+U(3)*D*(D-3*u)+U(4)*u*(D-3*u),ad=U(2)*D*(D-3*u);
 U mn=U(d-1)*cd*(D-u)+U(cn)*n*u,md=U(cd)*(D-u);
 U tn=U(D)*D-U(4)*D*u-U(u)*u,td=U(u)*(D+u);
 // Both products fit 128 bits for the asserted input range (see proof).
 assert(n<=20001&&d<=13&&cn<=33&&cd<=10);
 return an*mn*td*td < (tn*tn+2*td*td)*ad*md;
}
void run(int d,uint64_t cn,uint64_t cd){
 uint64_t rows=0,covered=0,cut=0,at=0,maxsteps=0,totalsteps=0;
 // Cover [1/512,p_d] exactly with D=25600; each closed row has l>0.
 for(uint64_t l=D/512;l<(d==11?10800:11200);l++){
  uint64_t u=l+1,m=0;std::array<uint64_t,14> h{},g{};h[d]=S;g[d]=S;
  while((U(D-u)*(D-u)*(D-u)*(D-u)+U(u)*u*u*u)*h[1] < U(2)*u*u*(D-u)*(D-u)*(S-h[d-1])){
   assert(m<20000);
   for(int k=1;k<d;k++)g[k]=uint64_t((U(D-2*l)*h[k]+U(l)*(U(h[k-1])+h[k+1]))/D);
   for(int k=1;k<d;k++)assert(g[k]>=h[k]&&g[k]<=S);
   h=g;++m;
  }
  ++rows;maxsteps=std::max(maxsteps,m);totalsteps+=m;
  if(endpoint(d,cn,cd,u,m+1)){++covered;continue;}
  if(m+2>cut){cut=m+2;at=l;}
 }
 if(d==11)assert(rows==10750&&covered==1594&&cut==90&&at==10766&&maxsteps==878&&totalsteps==842743);
 else assert(d==13&&rows==11150&&covered==1435&&cut==138&&at==11193&&maxsteps==1342&&totalsteps==1249815);
 std::cout<<"PASS d="<<d<<" rows="<<rows<<" endpoint-bridged="<<covered<<" cutoff="<<cut<<" worst-row="<<at<<"/"<<D<<" max-heat-steps="<<maxsteps<<" total-steps="<<totalsteps<<std::endl;
}
int main(){run(11,31,10);run(13,33,10);}
