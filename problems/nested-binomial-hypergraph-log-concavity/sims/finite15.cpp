// Exact finite shifted-root signs. Packed nonnegative convolutions and
// adaptive directed dyadic Horner. Floating phase proposals only.
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <cmath>
#include <cassert>
#include <cstdlib>
#include <cstdint>
#include <algorithm>
using Z=mpz_class;
using Poly=std::vector<Z>;
static constexpr unsigned QB=36;
static constexpr unsigned long Q=1UL<<QB;
unsigned bits(const Z&z){return z==0?0:mpz_sizeinbase(z.get_mpz_t(),2);}
Z pack(const Poly&v,size_t words,int parity=-1){
  std::vector<uint64_t> buf(v.size()*words);size_t count;
  for(size_t i=0;i<v.size();i++)if(parity<0||int(i%2)==parity){
    assert(bits(v[i])<=words*64);mpz_export(buf.data()+i*words,&count,-1,8,0,0,v[i].get_mpz_t());assert(count<=words);
  }
  Z z;mpz_import(z.get_mpz_t(),buf.size(),-1,8,0,0,buf.data());return z;
}
void accumulate(Poly&h,const Z&p,const Poly&c,size_t words,int parity){
  Z z=pack(c,words,parity);z*=p;
  mpz_fdiv_r_2exp(z.get_mpz_t(),z.get_mpz_t(),c.size()*words*64);
  std::vector<uint64_t> buf(c.size()*words);size_t count;
  mpz_export(buf.data(),&count,-1,8,0,0,z.get_mpz_t());assert(count<=buf.size());
  Z a;
  for(size_t i=0;i<c.size();i++){
    mpz_import(a.get_mpz_t(),words,-1,8,0,0,buf.data()+i*words);
    if(parity)h[i]-=a;else h[i]+=a;
  }
}
Poly coeffs(unsigned t,unsigned d,unsigned&s){
  const unsigned E=(d-1)*t,M=d*t+1,L=E/2;
  Poly p(L+1),c(L+1),h(E+1);unsigned bp=0,bc=0;
  s=0;
  for(unsigned n=0;n<=L;n++){
    Z b;mpz_bin_uiui(b.get_mpz_t(),t+n,t);mpz_bin_ui(p[n].get_mpz_t(),b.get_mpz_t(),d);
    mpz_bin_uiui(c[n].get_mpz_t(),M,n);bp=std::max(bp,bits(p[n]));bc=std::max(bc,bits(c[n]));
    if(n==s && p[n]==0)s++;
  }
  // Each unsigned convolution coefficient <= (L+1)*max(p)*max(c).
  size_t words=(bp+bc+bits(Z(L+1))+64)/64;
  Z pp=pack(p,words);accumulate(h,pp,c,words,0);accumulate(h,pp,c,words,1);
  // Cross-check literal convolution in the low-degree regime.
  if(t<=20)for(unsigned k=0;k<=L;k++){
    Z a=0;for(unsigned j=0;j<=k;j++)if(j&1)a-=c[j]*p[k-j];else a+=c[j]*p[k-j];assert(a==h[k]);
  }
  for(unsigned k=0;k<=L;k++)h[E-k]=h[k];
  assert(s>=1&&s<=L&&h[s]>0&&h[E-s]>0);
  for(unsigned k=0;k<s;k++)assert(h[k]==0&&h[E-k]==0);
  return h;
}
void align(Z&out,const Z&z,long delta,bool upper){
  if(delta>=0)mpz_mul_2exp(out.get_mpz_t(),z.get_mpz_t(),delta);
  else if(upper)mpz_cdiv_q_2exp(out.get_mpz_t(),z.get_mpz_t(),-delta);
  else mpz_fdiv_q_2exp(out.get_mpz_t(),z.get_mpz_t(),-delta);
}
int interval_sign(const Poly&h,const std::vector<unsigned>&hb,const Z&b,unsigned den,unsigned precision){
  Z lo=0,hi=0,a,c,u,v,cl,ch;long e=0;
  for(long i=long(h.size())-1;i>=0;i--){
    // Exact multiplication by negative dyadic z=-b/2^den; reverse endpoints.
    a=-hi*b;c=-lo*b;long prod=e-long(den);
    long top= -1000000000L;
    if(a!=0)top=std::max(top,long(bits(a))+prod);
    if(c!=0)top=std::max(top,long(bits(c))+prod);
    if(hb[i])top=std::max(top,long(hb[i]));
    if(top==-1000000000L){lo=hi=0;e=0;continue;}
    long next=top-long(precision);
    align(u,a,prod-next,false);align(v,c,prod-next,true);
    align(cl,h[i],-next,false);align(ch,h[i],-next,true);
    lo=u+cl;hi=v+ch;e=next;
  }
  if(lo>0)return 1;if(hi<0)return -1;return 0;
}
int sign_at(const Poly&h,const std::vector<unsigned>&hb,unsigned long q,unsigned d){
  assert(q>0&&q<=Q);
  if(q==Q){Z a=0;for(size_t i=0;i<h.size();i++)if(i&1)a-=h[i];else a+=h[i];return mpz_sgn(a.get_mpz_t());}
  Z b(q);mpz_pow_ui(b.get_mpz_t(),b.get_mpz_t(),d);
  // First a cheap exact 128-bit interval, then double precision if needed.
  // The precision cap is not an acceptance criterion; failure is explicit.
  unsigned maxb=*std::max_element(hb.begin(),hb.end());
  for(unsigned prec=128;prec<=std::max(1024U,4*maxb+1024);prec*=2){
    int a=interval_sign(h,hb,b,d*QB,prec);if(a)return a;
  }
  return 0;
}
int main(int argc,char**argv){
  if(argc!=4&&argc!=5)return 2;
  unsigned d=std::atoi(argv[1]),lo=std::atoi(argv[2]),hi=std::atoi(argv[3]),stride=argc==5?std::atoi(argv[4]):2;
  assert(d>=3&&lo>=4&&lo%2==0&&hi%2==0&&lo<=hi&&stride>=2&&stride%2==0);
  unsigned long cases=0,signs=0;
  const long double pi=acosl(-1.L),alpha=pi/d,p=(d-1)/2.L;
  for(unsigned t=lo;t<=hi;t+=stride){
    unsigned s;auto h=coeffs(t,d,s);std::vector<unsigned> hb;for(const Z&z:h)hb.push_back(bits(z));
    unsigned J=(d-1)*t/2,N=t+1;unsigned long prev=0;
    for(unsigned j=s;j<=J;j++){
      int want=j%2?-1:1;unsigned long q=0;
      if(j==J){q=Q;if(sign_at(h,hb,q,d)!=want)q=0;}
      else if(j==s){if(sign_at(h,hb,1,d)==want)q=1;}
      if(!q&&j<J){
        for(int k=0;k<=256;k++){
          int off=k==0?0:((k+1)/2)*(k%2?-1:1);
          long double phase=j+off/128.L;
          if(j==s&&k==0)phase=j-.75L;
          long double beta=(phase+p/d)*pi/(d*N-d+1);
          if(beta<=0)continue;
          unsigned long candidate=llroundl(Q*sinl(beta)/sinl(alpha+beta));
          if(prev<candidate&&candidate<Q&&sign_at(h,hb,candidate,d)==want){q=candidate;break;}
        }
      }
      if(!q){std::cerr<<"FAIL d="<<d<<" t="<<t<<" j="<<j<<" s="<<s<<" prev="<<prev<<'\n';return 1;}
      assert(prev<q&&q<=Q);prev=q;signs++;
    }
    assert(prev==Q);cases++;std::cout<<"PASS d="<<d<<" t="<<t<<" s="<<s<<" exact signs="<<J-s+1<<std::endl;
  }
  std::cout<<"ALL PASS d="<<d<<" cases="<<cases<<" exact signs="<<signs<<std::endl;
}
