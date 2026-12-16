// Exact shifted Domb and little-Domb leading principal Hankel scan.
// Compile: g++ -O3 -std=c++17 shifted_principal136.cpp -lgmpxx -lgmp -o scan
// Run: ./scan 0 26 1 ; ./scan 1 26 1
// Parameters: little (0=Domb, 1=little), maximum order, shift.
// For shift 0 or 1, the l1 norm of each moment polynomial is H_n(shift+1)
// <=32^n by binom(2k,k)<=4^k and Vandermonde. Thus every determinant
// coefficient has absolute value <=m! 32^N, N=sum row and column indices.
// The chosen power-of-two base exceeds twice that bound. Balanced digits
// are therefore exact, including negative coefficients; Bareiss is integer exact.
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <string>
#include <algorithm>
#include <ctime>
#include <stdexcept>
using Z=mpz_class;
using V=std::vector<Z>;
Z bin(unsigned n,unsigned k){Z z; if(k>n)return 0;mpz_bin_uiui(z.get_mpz_t(),n,k);return z;}
Z moment(unsigned n,const Z& x,bool little){
  Z v=0;
  for(unsigned k=n+1;k-->0;){Z c=bin(n,k);c*=c;c*=bin(2*k,k);if(!little)c*=bin(2*(n-k),n-k);v*=x;v+=c;}
  return v;
}
unsigned bits(unsigned m,unsigned N){Z f;mpz_fac_ui(f.get_mpz_t(),m);return 5*N+mpz_sizeinbase(f.get_mpz_t(),2)+2;}
bool decode(Z p,unsigned b,unsigned degree,unsigned m,bool little){
  Z base=Z(1)<<b,half=base>>1,r;
  unsigned neg=0,zeros=0;int first=-1,last=-1;Z firstVal=0;
  for(unsigned k=0;k<=degree;++k){
    mpz_fdiv_r_2exp(r.get_mpz_t(),p.get_mpz_t(),b);
    mpz_fdiv_q_2exp(p.get_mpz_t(),p.get_mpz_t(),b);
    if(r>=half){r-=base;++p;}
    if(r<0){if(first<0){first=k;firstVal=r;}last=k;++neg;}else if(r==0)++zeros;
  }
  if(p!=0)throw std::runtime_error("degree/base failure");
  std::cout<<(little?"L":"D")<<" m="<<m<<" N="<<degree<<" neg="<<neg<<" zeros="<<zeros<<" first="<<first<<" last="<<last;
  if(neg)std::cout<<" firstVal="<<firstVal;
  std::cout<<std::endl;
  return neg==0;
}
int main(int argc,char**argv){
  if(argc!=4)throw std::runtime_error("expected little, max order, shift");
  bool little=std::stoi(argv[1]);unsigned m=std::stoul(argv[2]);
  unsigned shift=std::stoul(argv[3]);
  if(m<2||shift>1)throw std::runtime_error("need m>=2 and shift 0 or 1");
  unsigned N=m*(m-1),b=bits(m,N);Z x=(Z(1)<<b)+shift;
  std::vector<V>A(m,V(m));V h(2*m-1);
  for(unsigned n=0;n<h.size();++n)h[n]=moment(n,x,little);
  for(unsigned i=0;i<m;++i)for(unsigned j=0;j<m;++j)A[i][j]=h[i+j];
  Z prev=1;
  for(unsigned k=0;k<m;++k){
    Z piv=A[k][k];if(piv<=0)throw std::runtime_error("nonpositive pivot");
    if(k>0)decode(piv,b,k*(k+1),k+1,little);
    for(unsigned i=k+1;i<m;++i)for(unsigned j=i;j<m;++j){
      Z z=A[i][j]*piv-A[i][k]*A[k][j];
      if(!mpz_divisible_p(z.get_mpz_t(),prev.get_mpz_t()))throw std::runtime_error("nonexact");
      mpz_divexact(A[i][j].get_mpz_t(),z.get_mpz_t(),prev.get_mpz_t());
      if(i!=j)A[j][i]=A[i][j];
    }
    prev=piv;
  }
}
