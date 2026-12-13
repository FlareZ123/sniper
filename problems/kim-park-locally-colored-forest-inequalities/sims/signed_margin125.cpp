// Independent exact Euler-product enumeration for signed rooted forests/trees.
// GMP, no floating-point arithmetic or unproved search cutoffs.
#include <gmpxx.h>
#include <cassert>
#include <iostream>
#include <vector>
using Z=mpz_class;
int main(){
  constexpr int N=2000;
  std::vector<Z> f(N+1),t(N+1); f[0]=1;
  for(int n=1;n<=N;++n){
    Z s=0;
    for(int j=0;j<n;++j) mpz_addmul(s.get_mpz_t(),f[j].get_mpz_t(),f[n-1-j].get_mpz_t());
    if(n%2) s+=f[(n-1)/2];
    assert(mpz_even_p(s.get_mpz_t())); t[n]=s/2;
    // Multiply by (1-x^n)^(-t[n]) in decreasing output degree.
    // All lower-degree input coefficients used in each sum are unchanged.
    std::vector<Z> b(N/n+1); b[0]=1;
    for(int j=1;j<=N/n;++j){Z a=b[j-1]*(t[n]+j-1);assert(mpz_divisible_ui_p(a.get_mpz_t(),j));b[j]=a/j;}
    for(int s=N;s>=n;--s)
      for(int j=1;j<=s/n;++j)
        mpz_addmul(f[s].get_mpz_t(),b[j].get_mpz_t(),f[s-j*n].get_mpz_t());
  }
  const int tf[]={0,1,1,3,7,21,60,189,595,1948,6455};
  const int ff[]={1,1,2,5,13,37,111,345,1105,3624,12099};
  for(int n=0;n<=10;++n){assert(t[n]==tf[n]);assert(f[n]==ff[n]);}
  int fs=0,ts=0,neg=0,feq=0,teq=0;
  for(int n=1;n<N;++n){
    Z D=f[n-1]*f[n+1]-f[n]*f[n], lhs=25*n*n*D, rhs=9*f[n]*f[n];
    assert(lhs>=rhs);assert((lhs==rhs)==(n==3));fs++;feq+=(lhs==rhs);
    if(n>=2){
      D=t[n-1]*t[n+1]-t[n]*t[n];
      if(n==3||n==5||n==7){assert(D==(n==3?-2:-21));neg++;}
      else{
        lhs=Z(3794704)*n*n*D;rhs=Z(3727701)*t[n]*t[n];
        assert(lhs>=rhs);assert((lhs==rhs)==(n==9));ts++;teq+=(lhs==rhs);
      }
    }
  }
  // Deterministic independent modular comparison fingerprint for the tables.
  const unsigned long prime=1000000007UL;
  unsigned long hash=0;
  for(int n=0;n<=N;++n){
    hash=(hash*1000003UL+mpz_fdiv_ui(f[n].get_mpz_t(),prime))%prime;
    hash=(hash*1000003UL+mpz_fdiv_ui(t[n].get_mpz_t(),prime))%prime;
  }
  std::cout<<fs<<" forest sharp margins, "<<ts<<" tree sharp margins, "<<neg<<" exact tree exceptions PASS\n";
  std::cout<<"unique equalities "<<feq<<" and "<<teq<<"; fingerprint "<<hash<<"\n";
  std::cout<<"f_2000 bits "<<mpz_sizeinbase(f[N].get_mpz_t(),2)<<", t_2000 bits "<<mpz_sizeinbase(t[N].get_mpz_t(),2)<<"\n";
}
