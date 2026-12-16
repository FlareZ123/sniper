// Build: g++ -O3 -std=c++17 check-coeff-minors-agent16.cpp -lgmpxx -lgmp -o coeff
// Reproduce: ./coeff 12 3 1
// Kronecker encoding of D(y)=det P_(i+j+s)(1+y). For n<=N the l1 norm
// of each entry is P_n(2)<=N!*2^binom(N,2), hence that of any M-minor
// is <=M! (N!*2^binom(N,2))^M < 2^(b-1). Balanced base 2^b decoding
// therefore detects any negative coefficient exactly, not numerically.
#include <gmpxx.h>
#include <iostream>
#include <vector>
#include <algorithm>
#include <cstdlib>
using namespace std;
using Z=mpz_class;
vector<Z> eval(int c,int N,const Z&q){
 vector<Z> powq(N+1);powq[0]=1;for(int i=1;i<=N;i++)powq[i]=powq[i-1]*q;
 vector<Z> P(N+1);P[0]=P[1]=1;vector<Z>v(1,Z(1));
 for(int n=2;n<=N;n++){
  vector<Z> pref(n),wpref(n);for(int j=0;j<n-1;j++){pref[j+1]=pref[j]+v[j];if(c==1)wpref[j+1]=wpref[j]+powq[j]*v[j];}
  vector<Z> nv(n);for(int k=0;k<n;k++){if(c==1)nv[k]=wpref[k]+pref[n-1]-pref[k];else nv[k]=pref[k]+powq[k]*(pref[n-1]-pref[k]); P[n]+=nv[k];}v.swap(nv);
 }
 return P;
}
int check(const Z&a,unsigned b,const Z&base){
 Z x=a,low;int d=0;while(x!=0){mpz_fdiv_r_2exp(low.get_mpz_t(),x.get_mpz_t(),b);bool neg=mpz_tstbit(low.get_mpz_t(),b-1);if(neg){low-=base;cerr<<"NEG coefficient degree "<<d<<" = "<<low<<"\n";return -1;}mpz_fdiv_q_2exp(x.get_mpz_t(),x.get_mpz_t(),b);d++;}return d-1;
}
int main(int argc,char**argv){int M=argc>1?atoi(argv[1]):10;int S=argc>2?atoi(argv[2]):2;int c0=argc>3?atoi(argv[3]):1;int N=2*(M-1)+S-1;unsigned b=M*(N*(N-1)/2+N*(32-__builtin_clz((unsigned)N)))+M*(32-__builtin_clz((unsigned)M))+10;Z B=Z(1)<<b;Z q=B+1;cerr<<"M="<<M<<" N="<<N<<" b="<<b<<"\n";for(int c=c0;c<=2;c++){
 auto P=eval(c,N,q);for(int s=0;s<S;s++){
 vector<vector<Z>>A(M,vector<Z>(M));for(int i=0;i<M;i++)for(int j=0;j<M;j++)A[i][j]=P[i+j+s];Z prev=1;
 for(int k=0;k<M;k++){
  Z pivot=A[k][k];int d=check(pivot,b,B);cout<<"class "<<c<<" shift "<<s<<" order "<<k+1<<" degree "<<d<<" bits "<<mpz_sizeinbase(pivot.get_mpz_t(),2)<<endl;if(d<0)return 1;if(k==M-1)break;
  for(int i=k+1;i<M;i++)for(int j=i;j<M;j++){Z x=A[i][j]*pivot-A[i][k]*A[k][j];mpz_divexact(x.get_mpz_t(),x.get_mpz_t(),prev.get_mpz_t());A[i][j]=x;if(i!=j)A[j][i]=x;}
  prev=pivot;
 }
 }
 }
}
