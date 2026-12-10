// Exact three-variable transfer DP for the two-lobe odd-degree obstruction.
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <cassert>
#include <algorithm>
using namespace std;using Z=mpz_class;
Z powz(Z const&a,unsigned n){Z r;mpz_pow_ui(r.get_mpz_t(),a.get_mpz_t(),n);return r;}
Z choose(int n,int k){Z a;mpz_bin_uiui(a.get_mpz_t(),n,k);return a;}
int main(int argc,char**argv){
 int d=argc>1?atoi(argv[1]):101,k=argc>2?atoi(argv[2]):35;
 Z a(argc>3?argv[3]:"179"),b(argc>4?argv[4]:"20");
 assert(d%2&&k%2&&k<=d&&a>0&&b>0);
 int N=d+2,M=N/2,m=(d-k)/2,L=(k+2)/2;
 int size=(k+1)*(L+1)*(L+1);
 auto ix=[&](int t,int i,int j){return (t*(L+1)+i)*(L+1)+j;};
 vector<vector<Z>>dp(4,vector<Z>(size));dp[0][0]=1;
 for(int v=0;v<k+2;++v){
   vector<vector<Z>>next(4,vector<Z>(size));
   for(int mask=0;mask<4;++mask)for(int t=0;t<=k;++t)
    for(int i=0;i<=L;++i)for(int j=0;j<=L;++j){
     auto const&x=dp[mask][ix(t,i,j)];if(x==0)continue;
     // Choose the interlobe edge at this port, or independently
     // choose allowed outgoing forbidden edges in the two paths.
     if(mask==0&&1<=v&&v<=k&&t<k)next[0][ix(t+1,i,j)]+=x;
     for(int out=0;out<(v<k+1?4:1);++out){
       if(out&mask)continue;int p=i+(out&1),q=j+(out>>1);
       if(p<=L&&q<=L)next[out][ix(t,p,q)]+=x;
     }
   }dp.swap(next);
 }
 auto iy=[&](int t,int i,int j){return (t*(M+1)+i)*(M+1)+j;};
 vector<Z>A((k+1)*(M+1)*(M+1)),B(A.size()),bin(m+1);
 for(int q=0;q<=m;++q)bin[q]=choose(m,q);
 for(int t=0;t<=k;++t)for(int i=0;i<=L;++i)for(int j=0;j<=L;++j)
   if(dp[0][ix(t,i,j)]!=0)for(int q=0;q<=m&&i+q<=M;++q)
     A[iy(t,i+q,j)]+=dp[0][ix(t,i,j)]*bin[q];
 for(int t=0;t<=k;++t)for(int i=0;i<=M;++i)for(int j=0;j<=L;++j)
   if(A[iy(t,i,j)]!=0)for(int q=0;q<=m&&j+q<=M;++q)
     B[iy(t,i,j+q)]+=A[iy(t,i,j)]*bin[q];
 // K_n(a/b)*b^floor(n/2), via clique deletion recurrence.
 vector<Z>K(N+1);K[0]=K[1]=1;
 for(int n=2;n<=N;++n)K[n]=(n%2?K[n-1]:b*K[n-1])+(n-1)*a*K[n-2];
 vector<Z>powers(N+1);powers[0]=1;
 for(int i=1;i<=N;++i)powers[i]=powers[i-1]*a;
 Z S=0;
 for(int t=0;t<=k;++t)for(int i=0;i<=M;++i)for(int j=0;j<=M;++j){
   auto const&x=B[iy(t,i,j)];if(x==0)continue;
   assert(N-t-2*i>=0&&N-t-2*j>=0&&t+i+j<=N);
   Z term=x*powers[t+i+j]*K[N-t-2*i]*K[N-t-2*j];
   if(t%2==0)term*=b;if((i+j)%2)S-=term;else S+=term;
 }
 Z Q=b*K[d]*K[d-2]-K[d-1]*K[d-1];
 bool below=Q>0,viol=S>0&&powz(S,(d+1)/2)<powz(K[d+1],N);
 cout<<"d="<<d<<" k="<<k<<" z="<<a<<"/"<<b<<" below="<<below<<" violation="<<viol<<"\n";
 if(viol&&below)cout<<"Z_scaled="<<S<<"\nK_scaled="<<K[d+1]<<"\nQ_scaled="<<Q<<"\n";
 return !(below&&viol);
}
