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
static constexpr unsigned FB=192;
static constexpr Word MANT=1UL<<62;
static_assert(sizeof(Word)*8>=64,"64-bit words required");
struct Hpoly{Poly h;unsigned s;};
struct Node{Word m;unsigned e;};
bool less(Node a,Node b){return a.m==0?b.m!=0:(b.m!=0&&(a.e>b.e||(a.e==b.e&&a.m<b.m)));}
Node propose(long double x){
  if(!(x>0&&x<=1))return {0,0};
  int exp=0;long double f=frexpl(x,&exp);
  Word m=static_cast<Word>(ldexpl(f,63));
  assert(m>=MANT&&m<2*MANT&&exp<=1);
  return {m,static_cast<unsigned>(63-exp)};
}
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
  if(t<=12)for(unsigned k=0;k<L;k++){
    Z v=0;for(unsigned j=0;j<=k;j++){if(j%2)v-=c[j]*p[k-j];else v+=c[j]*p[k-j];}
    assert(v==h[k]);
  }
  for(auto &a:h)a<<=FB;
  return {std::move(h),s};
}
int sign_at(const Hpoly&H,Node q){
  assert(q.m>=MANT&&q.m<2*MANT&&q.e>=62);
  const auto&h=H.h;unsigned s=H.s;
  Z v=0;
  // One-limb exact multiplication, then outward floor at the fixed 2^192 scale.
  for(size_t k=h.size()-1-s;;k--){
    mpz_mul_ui(v.get_mpz_t(),v.get_mpz_t(),q.m);
    mpz_neg(v.get_mpz_t(),v.get_mpz_t());
    mpz_fdiv_q_2exp(v.get_mpz_t(),v.get_mpz_t(),q.e);
    mpz_add(v.get_mpz_t(),v.get_mpz_t(),h[k].get_mpz_t());
    if(k==s)break;
  }
  int z=0;if(v>Z(h.size()))z=1;else if(v<-Z(h.size()))z=-1;
  return s%2?-z:z;
}
long double logterm(unsigned t,unsigned d,unsigned n){
  Z b,c;mpz_bin_uiui(b.get_mpz_t(),t+n,t);mpz_bin_ui(c.get_mpz_t(),b.get_mpz_t(),d);
  if(c==0)return -INFINITY;
  long e; double m=mpz_get_d_2exp(&e,c.get_mpz_t());
  return logl(m)+e*logl(2.L);
}
int main(int argc,char**argv){
  if(argc!=4&&argc!=5)return 2;
  unsigned d=std::atoi(argv[1]),lo=std::atoi(argv[2]),hi=std::atoi(argv[3]);
  unsigned stride=argc==5?std::atoi(argv[4]):2;
  assert(d>=3&&lo>=4&&lo%2==0&&hi%2==0&&lo<=hi&&stride>=2&&stride%2==0);
  unsigned long cases=0,signs=0;
  const long double pi=acosl(-1.L),alpha=pi/d,p=(d-1)/2.L;
  for(unsigned t=lo;t<=hi;t+=stride){
    auto h=coeffs(t,d);unsigned J=(d-1)*t/2,N=t+1;Node prev{0,0},one{MANT,62};
    for(unsigned j=h.s;j<=J;j++){
      int want=j%2?-1:1;Node q{0,0};
      if(j==J){q=one;if(sign_at(h,q)!=want)q={0,0};}
      else{
        // Discrete midpoint proposal when the log-concavity gap is large.
        if(j==h.s){Node tiny{MANT,4096};if(sign_at(h,tiny)==want)q=tiny;}
        else if(j<1000){
          long double lm=logterm(t,d,j-1),lc=logterm(t,d,j),lp=logterm(t,d,j+1);
          if(2*lc-lm-lp>logl(4.L)){Node c=propose(expl((lm-lp)/2));if(less(prev,c)&&less(c,one)&&sign_at(h,c)==want)q=c;}
        }
        for(int k=0;!q.m&&k<=128;k++){
          int off=k==0?0:((k+1)/2)*(k%2?-1:1);
          long double phase=j+off/128.L;
          if(j==h.s&&k==0)phase=j-.75L;
          long double beta=(phase+p/d)*pi/(d*N-d+1);
          Node candidate=propose(powl(sinl(beta)/sinl(alpha+beta),d));
          if(less(prev,candidate)&&less(candidate,one)&&sign_at(h,candidate)==want){q=candidate;break;}
        }
        if(!q.m&&j==h.s){q={MANT,4096};if(sign_at(h,q)!=want)q={0,0};}
      }
      if(!q.m){std::cerr<<"FAIL d="<<d<<" t="<<t<<" j="<<j<<'\n';return 1;}
      assert(less(prev,q)&&!less(one,q));prev=q;signs++;
    }
    assert(prev.m==one.m&&prev.e==one.e);cases++;std::cout<<"PASS d="<<d<<" t="<<t<<" exact signs="<<J-h.s+1<<std::endl;
  }
  std::cout<<"ALL PASS d="<<d<<" cases="<<cases<<" exact signs="<<signs<<std::endl;
}
