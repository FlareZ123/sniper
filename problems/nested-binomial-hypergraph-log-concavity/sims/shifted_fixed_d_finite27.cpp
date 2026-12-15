// Exact rational phase sign certificates. For d>=3, t even and t+1>=d.
// Floating point only proposes rational nodes; it never certifies a sign.
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <cmath>
#include <cassert>
#include <cstdlib>
using Z=mpz_class;
using Poly=std::vector<Z>;
static constexpr unsigned QB=36, FB=192;
static constexpr unsigned long Q=1UL<<QB;
Poly coeffs(unsigned t,unsigned d){
  const unsigned E=(d-1)*t,M=d*t+1;
  Poly p(E/2+1),c(E/2+1),h(E+1);
  for(unsigned n=0;n<=E/2;n++){
    Z b;mpz_bin_uiui(b.get_mpz_t(),t+n,t);
    mpz_bin_ui(p[n].get_mpz_t(),b.get_mpz_t(),d);
    mpz_bin_uiui(c[n].get_mpz_t(),M,n);
  }
  for(unsigned k=0;k<=E/2;k++){
    Z s=0;for(unsigned j=0;j<=k;j++){
      if(j%2)s-=c[j]*p[k-j];else s+=c[j]*p[k-j];
    }
    h[k]=h[E-k]=s;
  }
  assert(h[0]==0&&h[1]>0&&h[E]==0&&h[E-1]>0);
  return h;
}
int sign_at(const Poly&h,unsigned long q,unsigned d){
  assert(q>0&&q<=Q);
  Z v=0,b(q);mpz_pow_ui(b.get_mpz_t(),b.get_mpz_t(),d);b=-b;
  // Each truncation loses <1 scaled unit, so by |z|<=1 the final
  // absolute error is < h.size() scaled units. No approximate signs.
  for(auto it=h.rbegin();it!=h.rend();++it){
    v*=b;mpz_fdiv_q_2exp(v.get_mpz_t(),v.get_mpz_t(),d*QB);
    v+=(*it)<<FB;
  }
  if(v>Z(h.size()))return 1;
  if(v<-Z(h.size()))return -1;
  return 0;
}
int main(int argc,char**argv){
  if(argc!=4&&argc!=5)return 2;
  unsigned d=std::atoi(argv[1]),lo=std::atoi(argv[2]),hi=std::atoi(argv[3]);
  unsigned stride=argc==5?std::atoi(argv[4]):2;
  assert(d>=3&&lo>=4&&lo+1>=d&&lo%2==0&&hi%2==0&&lo<=hi&&stride>=2&&stride%2==0);
  unsigned long cases=0,signs=0;
  const long double pi=acosl(-1.L),alpha=pi/d,p=(d-1)/2.L;
  for(unsigned t=lo;t<=hi;t+=stride){
    auto h=coeffs(t,d);unsigned J=(d-1)*t/2,N=t+1;unsigned long prev=0;
    for(unsigned j=1;j<=J;j++){
      int want=j%2?-1:1;unsigned long q=0;
      if(j==J){q=Q;if(sign_at(h,q,d)!=want)q=0;}
      else{
        for(int k=0;k<=128;k++){
          int off=k==0?0:((k+1)/2)*(k%2?-1:1);
          long double phase=j+off/128.L;
          if(j==1&&k==0)phase=0.25L;
          long double beta=(phase+p/d)*pi/(d*N-d+1);
          unsigned long candidate=llroundl(Q*sinl(beta)/sinl(alpha+beta));
          if(prev<candidate&&candidate<Q&&sign_at(h,candidate,d)==want){q=candidate;break;}
        }
      }
      if(!q){std::cerr<<"FAIL d="<<d<<" t="<<t<<" j="<<j<<" prev="<<prev<<'\n';return 1;}
      assert(prev<q&&q<=Q);prev=q;signs++;
    }
    assert(prev==Q);cases++;std::cout<<"PASS d="<<d<<" t="<<t<<" exact signs="<<J<<std::endl;
  }
  std::cout<<"ALL PASS d="<<d<<" cases="<<cases<<" exact signs="<<signs<<std::endl;
}
