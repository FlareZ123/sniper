// Exact q-coefficient scan of consecutive-row leading-column q-SGS minors.
// Build: g++ -O3 -std=c++17 triangle-scan-agent23.cpp -lgmpxx -lgmp -o triangle_scan
// Usage: triangle_scan N y a b (nonnegative integers).
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <cstdlib>
#include <algorithm>
using namespace std;
int main(int argc,char**argv){
 if(argc!=5){cerr<<"N y a b\n";return 1;}
 int N=atoi(argv[1]); long y=atol(argv[2]),a=atol(argv[3]),b=atol(argv[4]);
 if(N<1||y<0||a<0||b<0){cerr<<"invalid parameters\n";return 1;}
 mpz_class bound=1;for(int n=1;n<=N;n++)for(int i=1;i<n;i++)bound*=1+y+i*a+(n-i)*b;
 mp_bitcnt_t bits=((mpz_sizeinbase(bound.get_mpz_t(),2)+1+63)/64)*64;
 cout<<"N="<<N<<" y="<<y<<" a="<<a<<" b="<<b<<" bits="<<bits<<endl;
 vector<mpz_class> qp(N+1),qi(N+1);qp[0]=1;for(int i=1;i<=N;i++){qp[i]=qp[i-1]<<bits;qi[i]=qi[i-1]+qp[i-1];}
 vector<vector<mpz_class>> A(N+1,vector<mpz_class>(N+1));
 for(int n=1;n<=N;n++){
  A[n][1]=1;
  for(int i=1;i<n;i++){
   mpz_class c=y+qi[i]*a+qp[i]*qi[n-i]*b;
   for(int k=i+1;k>=1;k--){A[n][k]*=c;if(k>1)A[n][k]+=A[n][k-1]*qp[i];}
  }
  for(int k=1;k<=n;k++){mp_bitcnt_t shift=(mp_bitcnt_t)k*(k-1)/2*bits; if(shift){if(!mpz_divisible_2exp_p(A[n][k].get_mpz_t(),shift)){cerr<<"bad monomial\n";return 2;}A[n][k]>>=shift;}}
 }
 vector<mpz_class> den(N+1,1), nextden(N+1,1);size_t scanned=0;
 for(int k=1;k<=N;k++){
  for(int i=k;i<=N;i++){
   long D=(long)k*(i-k)*(i-1);
   for(long d=0;d<=D;d++)if(mpz_tstbit(A[i][k].get_mpz_t(),(d+1)*bits-1)){
    mpz_class coeff;mpz_fdiv_q_2exp(coeff.get_mpz_t(), A[i][k].get_mpz_t(),d*bits);mpz_fdiv_r_2exp(coeff.get_mpz_t(),coeff.get_mpz_t(),bits);coeff-=mpz_class(1)<<bits;
    cout<<"NEGATIVE n="<<i<<" k="<<k<<" degree="<<d<<" coeff="<<coeff<<endl;return 3;
   }
   scanned++;nextden[i]=A[i][k];
  }
  cout<<"stage "<<k<<" checked "<<scanned<<endl;
  for(int i=N;i>=k+1;i--)for(int j=k+1;j<=i;j++){
   mpz_class z=A[i-1][k]*A[i][j]-A[i][k]*A[i-1][j];
   if(den[i-1]==0){cerr<<"zero denominator i="<<i<<" k="<<k<<endl;return 4;}
   if(!mpz_divisible_p(z.get_mpz_t(),den[i-1].get_mpz_t())){cerr<<"inexact division i="<<i<<" k="<<k<<" j="<<j<<endl;return 5;}
   mpz_divexact(A[i][j].get_mpz_t(),z.get_mpz_t(),den[i-1].get_mpz_t());
  }
  den.swap(nextden);for(int i=k;i<=N;i++)A[i][k]=0;
 }
 cout<<"PASS "<<scanned<<endl;
}
