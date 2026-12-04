#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <algorithm>
#include <cstdlib>
int main(int argc,char **argv){
 int N=argc>1?atoi(argv[1]):10000;
 int M=20*N+100; std::vector<bool> composite(M+1); std::vector<mpz_class> d;
 for(int i=2;i<=M && (int)d.size()<N;++i) if(!composite[i]){d.emplace_back(i); if(1LL*i*i<=M) for(int j=i*i;j<=M;j+=i) composite[j]=true;}
 if((int)d.size()!=N){std::cerr<<"not enough primes\n";return 1;}
 mpz_class prev=d[0], B=prev, record=abs(B), denom, numerator;
 unsigned recordCount=0, exceptions=0; double maxRatio=0; int maxN=0;
 for(int m=1;m<N;++m){
  for(int j=0;j<N-m;++j) mpz_sub(d[j].get_mpz_t(), d[j+1].get_mpz_t(),d[j].get_mpz_t());
  if(mpz_even_p(d[0].get_mpz_t())) {std::cerr<<"parity failure\n";return 1;}
  if(m%2) B-=d[0]; else B+=d[0];
  if(abs(B)>record){record=abs(B);++recordCount;}
  // 2*m! times the coefficient of x^(m-1).
  denom=2*m*prev; denom-=mpz_class(m)*(m+1)*d[0]; denom=abs(denom);
  numerator=2*mpz_class(m+1)*(m+1)*abs(d[0]);
  if(denom==0 || numerator>4*denom){++exceptions; std::cout<<"top term exceeds 4/n^2 or denominator zero at n="<<m+1<<"\n";}
  if(denom!=0 && m>=3){ mpq_class ratio(numerator,denom); double q=ratio.get_d(); if(q>maxRatio){maxRatio=q;maxN=m+1;}}
  prev=d[0];
 }
 std::cout<<"orders="<<N<<" constant-coefficient strict absolute records="<<recordCount<<" top-term exceptions (all n>=2)="<<exceptions<<" max n^2 top-ratio for n>=4="<<maxRatio<<" at n="<<maxN<<"\n";
}
