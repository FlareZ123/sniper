#include <gmpxx.h>
#include <cassert>
#include <iostream>
#include <vector>
using Z=mpz_class;
using Poly=std::vector<Z>;
Z power(unsigned n,unsigned e){Z z;mpz_ui_pow_ui(z.get_mpz_t(),n,e);return z;}
Z binom(unsigned n,unsigned k){Z z;mpz_bin_uiui(z.get_mpz_t(),n,k);return z;}
Z fact(unsigned n){Z z;mpz_fac_ui(z.get_mpz_t(),n);return z;}
int main(int argc,char**argv){
 int N=argc>1?std::stoi(argv[1]):170;assert(N>=1);
 std::vector<Z> fac(2*N+2),v(N+1),T1(N+1),T2(N+1),mu(2*N+1);
 for(int i=0;i<=2*N+1;i++)fac[i]=fact(i);
 for(int i=0;i<=2*N;i++)mu[i]=power(i+1,i);
 for(int n=1;n<=N;n++){
  v[n]=(n%2?1:-1)*2*n;
  T1[n]=2*n*power(n+1,n-1)*(fac[2*n]/fac[n+1]);
  if(n>=2)T2[n]=2*(n-1)*power(n,n-2)*(fac[2*n]/fac[n]);
 }
 std::vector<Poly>D(N+1);D[0]={1};std::cout<<0<<'\n';
 for(int r=1;r<=N;r++){
  D[r].resize(2*r+1);Poly E(2*r);
  for(int n=1;n<=r;n++){
   Z b=binom(2*r,2*n),coef=b*2*v[n]; const Poly& P=D[r-n];
   for(int m=0;m<(int)P.size();m++){
    mpz_addmul(D[r][m+1].get_mpz_t(),coef.get_mpz_t(),P[m].get_mpz_t());
    mpz_addmul(E[m].get_mpz_t(),coef.get_mpz_t(),P[m].get_mpz_t());
   }
   if(n==1){Z dcoef=-2*b;Z ecoef=-4*b;
    for(int m=0;m<(int)P.size();m++){
     mpz_addmul(D[r][m+2].get_mpz_t(),dcoef.get_mpz_t(),P[m].get_mpz_t());
     mpz_addmul(E[m+1].get_mpz_t(),ecoef.get_mpz_t(),P[m].get_mpz_t());
    }
   }
   Z a=b*T1[n],c=-b*T2[n];
   for(int m=0;m<(int)P.size();m++){
    mpz_addmul(E[m+n].get_mpz_t(),a.get_mpz_t(),P[m].get_mpz_t());
    if(n>=2)mpz_addmul(E[m+n+1].get_mpz_t(),c.get_mpz_t(),P[m].get_mpz_t());
   }
  }
  Z num=0;for(int m=0;m<(int)E.size();m++){Z s=mu[m]*(fac[2*r]/fac[m+1]);mpz_addmul(num.get_mpz_t(),E[m].get_mpz_t(),s.get_mpz_t());}
  mpq_class q(num,fac[2*r]*fac[2*r]);q.canonicalize();std::cout<<q<<'\n';
 }
}
