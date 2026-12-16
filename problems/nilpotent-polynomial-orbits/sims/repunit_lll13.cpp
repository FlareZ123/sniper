// Exact integer fraction-free LLL. Generator only: the Python verifier checks
// that returned rows are integer combinations and meet the strict size bound.
#include <gmpxx.h>
#include <iostream>
#include <vector>
#include <cassert>
using Z=mpz_class;
using Mat=std::vector<std::vector<Z>>;
Z divexact(const Z& a,const Z& b){assert(b!=0);Z z;assert(mpz_divisible_p(a.get_mpz_t(),b.get_mpz_t()));mpz_divexact(z.get_mpz_t(),a.get_mpz_t(),b.get_mpz_t());return z;}
Z nearest(const Z& a,const Z& b){assert(b>0);Z u=2*a+b,v=2*b,z;mpz_fdiv_q(z.get_mpz_t(),u.get_mpz_t(),v.get_mpz_t());return z;}
Z dot(const std::vector<Z>& a,const std::vector<Z>& b){Z s=0;for(size_t i=0;i<a.size();i++)mpz_addmul(s.get_mpz_t(),a[i].get_mpz_t(),b[i].get_mpz_t());return s;}
int main(){std::ios::sync_with_stdio(false);std::cin.tie(nullptr);int n;if(!(std::cin>>n))return 1;assert(n>0&&n<=80);
 Mat b(n,std::vector<Z>(n)),T(n,std::vector<Z>(n)),lam(n,std::vector<Z>(n));std::vector<Z>d(n);const Z one=1;
 for(int i=0;i<n;i++){for(int j=0;j<n;j++)std::cin>>b[i][j];T[i][i]=1;}
 for(int i=0;i<n;i++)for(int j=0;j<=i;j++){Z u=dot(b[i],b[j]);for(int l=0;l<j;l++)u=divexact(d[l]*u-lam[i][l]*lam[j][l],l?d[l-1]:one);if(i==j){d[i]=u;assert(u>0);}else lam[i][j]=u;}
 auto reduce=[&](int k,int j){if(abs(2*lam[k][j])<=d[j])return;Z q=nearest(lam[k][j],d[j]);if(q==0)return;for(int z=0;z<n;z++){mpz_submul(b[k][z].get_mpz_t(),q.get_mpz_t(),b[j][z].get_mpz_t());mpz_submul(T[k][z].get_mpz_t(),q.get_mpz_t(),T[j][z].get_mpz_t());}lam[k][j]-=q*d[j];for(int l=0;l<j;l++)lam[k][l]-=q*lam[j][l];};
 int k=1;long steps=0;while(k<n){++steps;reduce(k,k-1);Z A=k>=2?d[k-2]:one,B=d[k-1],C=d[k],L=lam[k][k-1];if(4*A*C>=3*B*B-4*L*L){for(int j=k-2;j>=0;j--)reduce(k,j);k++;continue;}Z Bp=divexact(A*C+L*L,B);d[k-1]=Bp;std::swap(b[k],b[k-1]);std::swap(T[k],T[k-1]);for(int j=0;j<k-1;j++)std::swap(lam[k][j],lam[k-1][j]);for(int i=k+1;i<n;i++){Z p=lam[i][k-1],q=lam[i][k];lam[i][k-1]=divexact(A*q+L*p,B);lam[i][k]=divexact(C*p-L*q,B);}k=std::max(1,k-1);}
 for(int i=0;i<n;i++){for(int j=0;j<n;j++)std::cout<<T[i][j]<<' ';std::cout<<'\n';}
 return 0;
}
