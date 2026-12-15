// Exact rational phase signs; fast coefficient convolution by GMP Kronecker substitution.
// Supports zero multiplicity s>=1, all even t>=4,d>=3 with s<=E/2.
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <cmath>
#include <cassert>
#include <cstdlib>
#include <algorithm>
using Z=mpz_class;
using Poly=std::vector<Z>;
using Word=unsigned long;
static constexpr unsigned QB=36, FB=192;
static constexpr unsigned long Q=1UL<<QB;
static_assert(sizeof(Word)*8>=64,"64-bit words required");
struct Hpoly{Poly h;unsigned s;};
Hpoly coeffs(unsigned t,unsigned d){
  const unsigned E=(d-1)*t,M=d*t+1,L=E/2+1;
  Poly p(L),c(L),h(E+1);
  unsigned s=L;
  for(unsigned n=0;n<L;n++){
    Z b;mpz_bin_uiui(b.get_mpz_t(),t+n,t);
    mpz_bin_ui(p[n].get_mpz_t(),b.get_mpz_t(),d);
    mpz_bin_uiui(c[n].get_mpz_t(),M,n);
    if(p[n]>0&&s==L)s=n;
  }
  assert(s>0&&s<L);
  // p and c are nondecreasing on this half. Each convolution coefficient
  // is <=L*p.back()*c.back(), strictly below the base 2^(64*words).
  unsigned logL=0;for(unsigned x=L;x;x>>=1)logL++;
  size_t bits=mpz_sizeinbase(p.back().get_mpz_t(),2)+mpz_sizeinbase(c.back().get_mpz_t(),2)+logL+1;
  size_t words=(bits+8*sizeof(Word)-1)/(8*sizeof(Word));
  std::vector<Word> a(L*words),ce(L*words),co(L*words);
  for(unsigned n=0;n<L;n++){
    size_t cnt=0;mpz_export(a.data()+n*words,&cnt,-1,sizeof(Word),0,0,p[n].get_mpz_t());assert(cnt<=words);
    mpz_export((n%2?co:ce).data()+n*words,&cnt,-1,sizeof(Word),0,0,c[n].get_mpz_t());assert(cnt<=words);
  }
  Z A,Ce,Co;
  mpz_import(A.get_mpz_t(),a.size(),-1,sizeof(Word),0,0,a.data());
  mpz_import(Ce.get_mpz_t(),ce.size(),-1,sizeof(Word),0,0,ce.data());
  mpz_import(Co.get_mpz_t(),co.size(),-1,sizeof(Word),0,0,co.data());
  Ce*=A;Co*=A;
  ce.assign(2*L*words,0);co.assign(2*L*words,0);size_t cnt=0;
  mpz_export(ce.data(),&cnt,-1,sizeof(Word),0,0,Ce.get_mpz_t());assert(cnt<=ce.size());
  mpz_export(co.data(),&cnt,-1,sizeof(Word),0,0,Co.get_mpz_t());assert(cnt<=co.size());
  for(unsigned k=0;k<L;k++){
    Z e,o;mpz_import(e.get_mpz_t(),words,-1,sizeof(Word),0,0,ce.data()+k*words);
    mpz_import(o.get_mpz_t(),words,-1,sizeof(Word),0,0,co.data()+k*words);
    h[k]=h[E-k]=e-o;
  }
  for(unsigned k=0;k<s;k++)assert(h[k]==0&&h[E-k]==0);
  assert(h[s]>0&&h[E-s]>0);
  // Tiny instances cross-check the direct finite difference independently.
  if(t<=12)for(unsigned k=0;k<L;k++){
    Z v=0;for(unsigned j=0;j<=k;j++){if(j%2)v-=c[j]*p[k-j];else v+=c[j]*p[k-j];}
    assert(v==h[k]);
  }
  return {std::move(h),s};
}
int sign_at(const Hpoly&H,unsigned long q,unsigned d){
  assert(q>0&&q<=Q);const auto&h=H.h;unsigned s=H.s;
  Z v=0,b(q);mpz_pow_ui(b.get_mpz_t(),b.get_mpz_t(),d);b=-b;
  // Evaluate h/z^s; the sign of z^s is (-1)^s. Each floor step
  // loses <1 scaled unit and |z|<=1, hence total error < h.size().
  for(size_t k=h.size()-1-s;;k--){
    v*=b;mpz_fdiv_q_2exp(v.get_mpz_t(),v.get_mpz_t(),d*QB);
    v+=h[k]<<FB;if(k==s)break;
  }
  int z=0;if(v>Z(h.size()))z=1;else if(v<-Z(h.size()))z=-1;
  return s%2?-z:z;
}
int main(int argc,char**argv){
  if(argc!=4&&argc!=5)return 2;
  unsigned d=std::atoi(argv[1]),lo=std::atoi(argv[2]),hi=std::atoi(argv[3]);
  unsigned stride=argc==5?std::atoi(argv[4]):2;
  assert(d>=3&&lo>=4&&lo%2==0&&hi%2==0&&lo<=hi&&stride>=2&&stride%2==0);
  unsigned long cases=0,signs=0;
  const long double pi=acosl(-1.L),alpha=pi/d,p=(d-1)/2.L;
  for(unsigned t=lo;t<=hi;t+=stride){
    auto h=coeffs(t,d);unsigned J=(d-1)*t/2,N=t+1;unsigned long prev=0;
    for(unsigned j=h.s;j<=J;j++){
      int want=j%2?-1:1;unsigned long q=0;
      if(j==J){q=Q;if(sign_at(h,q,d)!=want)q=0;}
      else{
        for(int k=0;k<=128;k++){
          int off=k==0?0:((k+1)/2)*(k%2?-1:1);
          long double phase=j+off/128.L;
          if(j==h.s&&k==0)phase=j-.75L;
          long double beta=(phase+p/d)*pi/(d*N-d+1);
          unsigned long candidate=llroundl(Q*sinl(beta)/sinl(alpha+beta));
          if(prev<candidate&&candidate<Q&&sign_at(h,candidate,d)==want){q=candidate;break;}
        }
        if(!q&&j==h.s){q=1;if(sign_at(h,q,d)!=want)q=0;}
      }
      if(!q){std::cerr<<"FAIL d="<<d<<" t="<<t<<" j="<<j<<" prev="<<prev<<'\n';return 1;}
      assert(prev<q&&q<=Q);prev=q;signs++;
    }
    assert(prev==Q);cases++;std::cout<<"PASS d="<<d<<" t="<<t<<" exact signs="<<J-h.s+1<<std::endl;
  }
  std::cout<<"ALL PASS d="<<d<<" cases="<<cases<<" exact signs="<<signs<<std::endl;
}
