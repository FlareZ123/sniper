// Exact polynomial coefficient certificate, Agent 112.
// g++ -O3 -std=c++17 missing_matching_blocks.cpp -lgmpxx -lgmp -o check
// ./check 4 34  (even degrees; use short disjoint batches for large d)
#include <gmpxx.h>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <algorithm>
using Z=mpz_class;
using V=std::vector<std::vector<Z>>;
Z powz(const Z& a,unsigned n){Z r;mpz_pow_ui(r.get_mpz_t(),a.get_mpz_t(),n);return r;}
Z choose(unsigned n,unsigned k){Z a;mpz_bin_uiui(a.get_mpz_t(),n,k);return a;}
// H[n][k] = matching generating polynomial of K_n minus k disjoint edges.
V table(int d,const Z& x){V H(d+2);for(int n=0;n<=d+1;++n){H[n].resize(n/2+1);H[n][0]=n<2?Z(1):Z(H[n-1][0]+(n-1)*x*H[n-2][0]);for(int k=1;k<=n/2;++k)H[n][k]=H[n][k-1]-x*H[n-2][k-1];}return H;}
size_t width(const Z& a){return (mpz_sizeinbase(a.get_mpz_t(),2)+GMP_NUMB_BITS-1)/GMP_NUMB_BITS*GMP_NUMB_BITS;}
bool ge(const Z& a,const Z& b,size_t bits,bool strict=false){assert(a>=0&&b>=0&&bits%GMP_NUMB_BITS==0);size_t words=bits/GMP_NUMB_BITS,la=mpz_size(a.get_mpz_t()),lb=mpz_size(b.get_mpz_t()),n=(std::max(la,lb)+words-1)/words;auto A=mpz_limbs_read(a.get_mpz_t()),B=mpz_limbs_read(b.get_mpz_t());bool some=false;for(size_t i=0;i<n;++i){int c=0;for(size_t j=words;j>0;--j){size_t k=i*words+j-1;auto x=k<la?A[k]:0,y=k<lb?B[k]:0;if(x!=y){c=x>y?1:-1;break;}}if(c<0){std::cerr<<"negative coefficient "<<i<<"\n";return false;}if(c>0)some=true;}return !strict||some;}
// All polynomial sides below have nonnegative coefficients. For evaluations
// at X=2^bits, choose bits strictly large enough for each side's value at 1.
std::vector<Z> powers(const Z&a,int d){std::vector<Z>p(d+1,Z(1));for(int i=1;i<=d;++i)p[i]=p[i-1]*a;return p;}
std::vector<Z> near_sums(int d,const Z&x,const V&H){Z B=H[d][d/2-1],C=H[d-1][d/2-1];auto U=powers(x*C,d),W=powers(B,d);std::vector<Z>S(d/2+1);for(int k=0;k<=d/2;++k)for(int a=0;a<=k;++a)for(int b=0;b<=k-a;++b){int j=2*a+b;S[k]+=choose(k,a)*choose(k-a,b)*(Z(1)<<b)*U[j]*W[2*k-j]*H[d+1-j][k-a-b];}return S;}
Z complete_sum(int d,const Z&x,const V&H){Z B=H[d][d/2-1],C=H[d-1][d/2-1],S=0;auto U=powers(x*C,d),W=powers(B,d);for(int j=0;j<=d;++j)S+=choose(d,j)*U[j]*W[d-j]*H[d-j][0];return S;}
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):4,hi=argc>2?atoi(argv[2]):20;assert(lo>=4&&lo%2==0&&hi>=lo&&hi%2==0);for(int d=lo;d<=hi;d+=2){auto h=table(d,Z(1));Z B1=h[d][d/2-1],C1=h[d-1][d/2-1],D1=B1*B1+C1*C1,K1=h[d+1][0];
 // The universal monotonicity comparisons: all relevant H <= K_(d+1).
 size_t w=width(K1*std::max(B1,C1));Z x=Z(1)<<w;auto H=table(d,x);Z B=H[d][d/2-1],C=H[d-1][d/2-1];unsigned mon=0,special=0;
 for(int j=1;j<=d;++j){assert(ge(H[j-1][0]*B,H[j][0]*C,w));++mon;}
 for(int k=1;k<=d/2;++k)for(int a=0;a<=k;++a)for(int b=0;b<=k-a;++b){int n=d+1-2*a-b,l=k-a-b;if(l>0){assert(ge(H[n-1][l-1]*B,H[n][l]*C,w));++mon;}if(b>0){if(d==6&&k==3&&a==0&&b==2){ // unique signed but positive polynomial: 20 z^5-2 z^4+20 z^3+7 z^2+z.
   // Check literal identity by two nonnegative coefficient sides (width guard above also exceeds 2).
   assert(h[n-1][l]*B1+2<(Z(1)<<w)&&h[n][l]*C1+48<(Z(1)<<w));Z p=20*powz(x,5)+20*powz(x,3)+7*x*x+x;assert(H[n-1][l]*B+2*powz(x,4)==H[n][l]*C+p);++special;
  }else assert(ge(H[n-1][l]*B,H[n][l]*C,w));++mon;}}
 // Near-clique block factors for every number of deleted edges.
 auto s1=near_sums(d,Z(1),h);Z max1=0;for(int k=1;k<=d/2;++k){max1=std::max(max1,s1[k]);Z r=K1*powz(D1,k);max1=std::max(max1,r);}w=width(max1);x=Z(1)<<w;H=table(d,x);B=H[d][d/2-1];C=H[d-1][d/2-1];Z D=B*B+x*C*C,K=H[d+1][0];auto S=near_sums(d,x,H);for(int k=1;k<=d/2;++k)assert(ge(S[k],K*powz(D,k),w,true));
 // Complete K_d block, raise the normalized inequality to d(d+1).
 Z L1=powz(complete_sum(d,Z(1),h),d+1),R1=powz(K1,d)*powz(D1,d*(d+1)/2);w=width(std::max(L1,R1));x=Z(1)<<w;H=table(d,x);B=H[d][d/2-1];C=H[d-1][d/2-1];D=B*B+x*C*C;K=H[d+1][0];Z L=powz(complete_sum(d,x,H),d+1),R=powz(K,d)*powz(D,d*(d+1)/2);assert(ge(L,R,w,true));
 std::cout<<"PASS d="<<d<<" monotone="<<mon<<" signed="<<special<<" near="<<d/2<<" complete width="<<w<<" bits="<<mpz_sizeinbase(L.get_mpz_t(),2)<<std::endl;
 }}
