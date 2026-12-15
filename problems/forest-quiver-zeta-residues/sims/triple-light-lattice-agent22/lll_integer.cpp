// Fraction-free LLL basis proposal using exact integer Gram minors.
// Output is independently certified by the Python determinant/membership checker.
#include <gmpxx.h>
#include <cassert>
#include <iostream>
#include <vector>
using Z=mpz_class;
Z divexact(const Z&x,const Z&y){assert(y!=0);assert(mpz_divisible_p(x.get_mpz_t(),y.get_mpz_t()));Z z;mpz_divexact(z.get_mpz_t(),x.get_mpz_t(),y.get_mpz_t());return z;}
int main(){
 int n;std::cin>>n;assert(n>0&&n<=500);
 std::vector<std::vector<Z>> b(n,std::vector<Z>(n)),L(n,std::vector<Z>(n));
 for(auto& row:b)for(auto& x:row)std::cin>>x;
 // D[j] is the leading Gram determinant through j-1 (D[0]=1).
 // L[i][j] = mu(i,j)*D[j+1] for i>j.
 std::vector<Z>D(n+1);D[0]=1;
 for(int i=0;i<n;++i){
  for(int j=0;j<=i;++j){
   Z v=0;for(int k=0;k<n;++k)v+=b[i][k]*b[j][k];
   for(int k=0;k<j;++k)v=divexact(D[k+1]*v-L[i][k]*L[j][k],D[k]);
   if(i==j){D[i+1]=v;assert(v>0);}else L[i][j]=v;
  }
 }
 auto reduce=[&](int i,int j){
  if(2*abs(L[i][j])<=D[j+1])return;
  Z x=2*L[i][j]+D[j+1],y=2*D[j+1],z;mpz_fdiv_q(z.get_mpz_t(),x.get_mpz_t(),y.get_mpz_t());
  for(int h=0;h<n;++h)b[i][h]-=z*b[j][h];
  for(int h=0;h<j;++h)L[i][h]-=z*L[j][h];
  L[i][j]-=z*D[j+1];
 };
 int k=1;long long swaps=0,steps=0;
 while(k<n){
  ++steps;reduce(k,k-1);Z a=L[k][k-1];
  Z num=D[k+1]*D[k-1]+a*a;
  if(100*num>=99*D[k]*D[k]){
   for(int j=k-2;j>=0;--j)reduce(k,j);
   ++k;
  }else{
   Z newD=divexact(num,D[k]);
   b[k].swap(b[k-1]);for(int j=0;j<k-1;++j)std::swap(L[k][j],L[k-1][j]);
   for(int i=k+1;i<n;++i){
    Z x=L[i][k-1],y=L[i][k];
    L[i][k]=divexact(x*D[k+1]-a*y,D[k]);
    L[i][k-1]=divexact(a*x+D[k-1]*y,D[k]);
   }
   D[k]=newD;k=std::max(1,k-1);++swaps;
  }
 }
 for(int i=0;i<n;++i)for(int j=0;j<i;++j)assert(2*abs(L[i][j])<=D[j+1]);
 for(int i=1;i<n;++i)assert(100*(D[i+1]*D[i-1]+L[i][i-1]*L[i][i-1])>=99*D[i]*D[i]);
 for(auto& row:b){for(auto& x:row)std::cout<<x<<' ';std::cout<<'\n';}
 std::cerr<<"LLL swaps "<<swaps<<" steps "<<steps<<'\n';
}
