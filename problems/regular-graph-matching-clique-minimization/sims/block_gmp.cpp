// No-carry Kronecker encoding of the exact mixed-block polynomial certificate.
// Build with g++ -O3 -std=c++17 block_gmp.cpp -lgmpxx -lgmp -o block_gmp.
#include <gmpxx.h>
#include <vector>
#include <cstdint>
#include <cassert>
#include <iostream>
#include <algorithm>
using namespace std;
using Z=mpz_class;
Z powz(Z const&a,unsigned n){Z r;mpz_pow_ui(r.get_mpz_t(),a.get_mpz_t(),n);return r;}
Z choose(int n,int k){Z a;mpz_bin_uiui(a.get_mpz_t(),n,k);return a;}
vector<Z> cliques(int d,Z const&x){vector<Z>K(d+2);K[0]=K[1]=1;for(int j=2;j<=d+1;++j)K[j]=K[j-1]+(j-1)*x*K[j-2];return K;}
pair<Z,Z> pq(int d,Z const&x,vector<Z>const&K){
 Z B=K[d],C=K[d-1],A=B+(d-1)*x*C,L=K[d+1],S=0;
 for(int k=0;k<=d;++k)S+=choose(d,k)*powz(x*C,k)*powz(B,d-k)*K[d-k];
 Z P=S*powz(B*B+A*C+2*x*C*C,d)*powz(B,d)*powz(A,d/2),
 Q=powz(B*B+A*C,d)*powz(B*B+x*C*C,d)*powz(L,d/2);return {P,Q};
}
bool coeffge(Z const&a,Z const&b,size_t words,bool strict=false){
 size_t la=mpz_size(a.get_mpz_t()),lb=mpz_size(b.get_mpz_t()),n=(max(la,lb)+words-1)/words;
 auto A=mpz_limbs_read(a.get_mpz_t()),B=mpz_limbs_read(b.get_mpz_t());bool some=false;
 for(size_t i=0;i<n;++i){int c=0;for(size_t j=words;j>0;--j){
  size_t k=i*words+j-1;auto x=k<la?A[k]:0,y=k<lb?B[k]:0;
  if(x!=y){c=x>y?1:-1;break;}
 }if(c<0){cerr<<"negative coeff "<<i<<endl;return false;}if(c>0)some=true;}
 return !strict||some;
}
int main(int argc,char**argv){
 int lo=argc>1?atoi(argv[1]):14,hi=argc>2?atoi(argv[2]):24;
 assert(lo>=4&&lo%2==0&&hi>=lo&&hi%2==0);
 for(int d=lo;d<=hi;d+=2){
  auto K1=cliques(d,Z(1));auto [p1,q1]=pq(d,Z(1),K1);
  Z L=powz(p1,d+1),R=powz(q1,d+1)*powz(K1[d+1],d);
  size_t bits=max(mpz_sizeinbase(L.get_mpz_t(),2),mpz_sizeinbase(R.get_mpz_t(),2));
  size_t words=(bits+GMP_NUMB_BITS-1)/GMP_NUMB_BITS;bits=words*GMP_NUMB_BITS;
  cerr<<"d "<<d<<" bits/coeff "<<bits<<" total MiB est "<<(double)(d+1)*(2*d*d+3*d)*bits/8/(1<<20)<<endl;
  Z x=Z(1)<<bits;auto K=cliques(d,x);Z B=K[d],C=K[d-1],A=B+(d-1)*x*C;
  assert(coeffge(B*B,A*C,words));
  for(int m=1;m<=d;++m)assert(coeffge(K[m-1]*B,K[m]*C,words));
  auto [P,Q]=pq(d,x,K);L=powz(P,d+1);R=powz(Q,d+1)*powz(K[d+1],d);
  assert(coeffge(L,R,words,true));
  cout<<"PASS "<<d<<" width "<<bits<<" actual bits "<<mpz_sizeinbase(L.get_mpz_t(),2)<<endl;
 }
}
