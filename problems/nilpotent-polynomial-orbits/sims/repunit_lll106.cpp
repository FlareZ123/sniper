// Approximate LLL generator for triangular row bases. Every output integer
// transformation is checked by the separate exact verifier; no numerical
// decision is part of the mathematical proof.
#include <gmpxx.h>
#include <iostream>
#include <vector>
#include <cstdlib>
#include <algorithm>
using Z=mpz_class;using F=mpf_class;using Mat=std::vector<std::vector<Z>>;
int main(int argc,char**argv){
 std::ios::sync_with_stdio(false);std::cin.tie(nullptr);
 mpf_set_default_prec(argc>1?std::strtoul(argv[1],nullptr,10):512);
 int n;if(!(std::cin>>n)||n<1||n>150)return 1;
 Mat b(n,std::vector<Z>(n)),T(n,std::vector<Z>(n));
 std::vector<std::vector<F>> mu(n,std::vector<F>(n));std::vector<F> B(n);
 for(int i=0;i<n;i++){for(int j=0;j<n;j++){std::cin>>b[i][j];if(j>i&&b[i][j]!=0)return 2;}if(b[i][i]==0)return 3;T[i][i]=1;}
 for(int i=0;i<n;i++){B[i]=F(b[i][i])*F(b[i][i]);for(int j=0;j<i;j++)mu[i][j]=F(b[i][j])/F(b[j][j]);}
 const F half(0.5),delta(0.75);long steps=0;int k=1;
 auto reduce=[&](int i,int j){
  if(abs(mu[i][j])<=half)return;
  F v=mu[i][j];if(v>=0)v+=half;else v-=half;Z z;mpz_set_f(z.get_mpz_t(),v.get_mpf_t());if(z==0)return;
  F f(z);mu[i][j]-=f;for(int l=0;l<j;l++)mu[i][l]-=f*mu[j][l];
  for(int l=0;l<n;l++)mpz_submul(T[i][l].get_mpz_t(),z.get_mpz_t(),T[j][l].get_mpz_t());
 };
 while(k<n){
  if(++steps>2000000){std::cerr<<"iteration limit\n";return 4;}
  reduce(k,k-1);F v=mu[k][k-1],bb=B[k]+v*v*B[k-1];
  if(bb>=delta*B[k-1]){for(int j=k-2;j>=0;j--)reduce(k,j);++k;continue;}
  if(bb<=0||B[k-1]<=0||B[k]<=0)return 5;
  F w=v*B[k-1]/bb;B[k]=B[k-1]*B[k]/bb;B[k-1]=bb;mu[k][k-1]=w;
  std::swap(T[k],T[k-1]);for(int j=0;j<k-1;j++)std::swap(mu[k][j],mu[k-1][j]);
  for(int i=k+1;i<n;i++){F x=mu[i][k];mu[i][k]=mu[i][k-1]-v*x;mu[i][k-1]=x+w*mu[i][k];}
  k=std::max(1,k-1);
 }
 for(int i=0;i<n;i++){for(int j=0;j<n;j++)std::cout<<T[i][j]<<' ';std::cout<<'\n';}
 return 0;
}
