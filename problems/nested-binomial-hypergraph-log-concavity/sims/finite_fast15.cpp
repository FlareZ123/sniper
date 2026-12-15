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
// A dyadic node x=-u*2^(-den), 0<x magnitude<=1.
struct Node {unsigned long u;unsigned den;};
bool less(Node a,Node b){Z x(a.u),y(b.u);x<<=b.den;y<<=a.den;return x<y;}
void floor_scale(Z&out,const Z&z,long delta){
  if(delta>=0)mpz_mul_2exp(out.get_mpz_t(),z.get_mpz_t(),delta);
  else mpz_fdiv_q_2exp(out.get_mpz_t(),z.get_mpz_t(),-delta);
}
long ceil256(long f){return f>=0?(f+255)/256:f/256;}
// f_i=max(256(bits(h_i)-P), f_{i+1}+ell), e_i=ceil(f_i/256).
// Since |x|^256<2^ell and f_i>=f_j+(j-i)*ell, each local
// rounding unit at stage j has propagated magnitude <2*2^e_i.
// Two floor operations per stage therefore give error <4*n*2^e_i.
int horner_sign(const Poly&h,const std::vector<unsigned>&hb,Node x,long ell,unsigned prec){
  Z v=0,a,c;long f=0,e=0;bool live=false;
  for(long i=long(h.size())-1;i>=0;i--){
    if(!live&&!hb[i])continue;
    long next=live?f+ell:-1000000000L;
    if(hb[i])next=std::max(next,256*(long(hb[i])-long(prec)));
    long en=ceil256(next);
    if(live){mpz_mul_ui(a.get_mpz_t(),v.get_mpz_t(),x.u);mpz_neg(a.get_mpz_t(),a.get_mpz_t());floor_scale(a,a,e-long(x.den)-en);}else a=0;
    floor_scale(c,h[i],-en);v=a+c;f=next;e=en;live=true;
  }
  Z err=4*h.size();if(v>err)return 1;if(v<-err)return -1;return 0;
}
int sign_at(const Poly&h,const std::vector<unsigned>&hb,Node x,unsigned&start){
  assert(x.u>0&&!less(Node{1,0},x));
  if(!less(x,Node{1,0})){Z a=0;for(size_t i=0;i<h.size();i++)if(i&1)a-=h[i];else a+=h[i];return mpz_sgn(a.get_mpz_t());}
  Z b(x.u);mpz_pow_ui(b.get_mpz_t(),b.get_mpz_t(),256);
  long ell=long(bits(b))-256*long(x.den);
  unsigned maxb=*std::max_element(hb.begin(),hb.end());
  for(unsigned prec=start;prec<=std::max(1024U,4*maxb+1024);prec*=2){
    int a=horner_sign(h,hb,x,ell,prec);if(a){start=std::max(128U,prec/2);return a;}
  }
  return 0;
}
Node propose(long double z){
  if(z<=0||z>=1)return {0,0};int e;long double m=frexpl(z,&e);
  unsigned long u=llroundl(ldexpl(m,52));assert(e<=0);
  return {u,unsigned(52-e)};
}
int main(int argc,char**argv){
  if(argc!=4&&argc!=5)return 2;
  unsigned d=std::atoi(argv[1]),lo=std::atoi(argv[2]),hi=std::atoi(argv[3]),stride=argc==5?std::atoi(argv[4]):2;
  assert(d>=3&&lo>=4&&lo%2==0&&hi%2==0&&lo<=hi&&stride>=2&&stride%2==0);
  unsigned long cases=0,signs=0;
  const long double pi=acosl(-1.L),alpha=pi/d,p=(d-1)/2.L;
  for(unsigned t=lo;t<=hi;t+=stride){
    unsigned s;auto h=coeffs(t,d,s);std::vector<unsigned> hb;for(const Z&z:h)hb.push_back(bits(z));
    unsigned J=(d-1)*t/2,N=t+1;Node prev{0,0};unsigned start=128;
    for(unsigned j=s;j<=J;j++){
      int want=j%2?-1:1;Node q{0,0};
      if(j==J){q={1,0};if(sign_at(h,hb,q,start)!=want)q={0,0};}
      else if(j==s){Node x{1,512};if(sign_at(h,hb,x,start)==want)q=x;}
      if(!q.u&&j<J){
        for(int k=0;k<=256;k++){
          int off=k==0?0:((k+1)/2)*(k%2?-1:1);
          long double phase=j+off/128.L;
          if(j==s&&k==0)phase=j-.75L;
          long double beta=(phase+p/d)*pi/(d*N-d+1);
          if(beta<=0)continue;
          Node candidate=propose(powl(sinl(beta)/sinl(alpha+beta),d));
          if(candidate.u&&less(prev,candidate)&&less(candidate,Node{1,0})&&sign_at(h,hb,candidate,start)==want){q=candidate;break;}
        }
      }
      if(!q.u){std::cerr<<"FAIL d="<<d<<" t="<<t<<" j="<<j<<" s="<<s<<'\n';return 1;}
      assert(less(prev,q)&&!less(Node{1,0},q));prev=q;signs++;
    }
    assert(prev.u==1&&prev.den==0);cases++;std::cout<<"PASS d="<<d<<" t="<<t<<" s="<<s<<" exact signs="<<J-s+1<<std::endl;
  }
  std::cout<<"ALL PASS d="<<d<<" cases="<<cases<<" exact signs="<<signs<<std::endl;
}
