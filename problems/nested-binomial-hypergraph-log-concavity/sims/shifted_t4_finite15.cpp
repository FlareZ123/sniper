// Exact rational signs, t=4, variable d. Numerical values only propose nodes.
// Signed coefficient convolution via balanced Kronecker substitution.
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <cmath>
#include <cassert>
#include <cstdlib>
#include <algorithm>
#include <cstdint>
using Z=mpz_class;
using Poly=std::vector<Z>;
static constexpr unsigned FB=128, QB=60;
static constexpr long double pi=3.141592653589793238462643383279502884L;
unsigned long B4(unsigned n){return (unsigned long)(n+1)*(n+2)*(n+3)*(n+4)/24;}
long double logz(const Z&z){long e;double m=mpz_get_d_2exp(&e,z.get_mpz_t());assert(m>0);return logl(m)+e*logl(2);}
Z pack(const Poly&a,size_t L,int parity=-1){
  std::vector<uint64_t>w(a.size()*L,0);
  for(size_t i=0;i<a.size();i++)if(parity<0||(int)(i%2)==parity){
    size_t cnt=0;assert(a[i]>=0);mpz_export(w.data()+i*L,&cnt,-1,sizeof(uint64_t),0,0,a[i].get_mpz_t());assert(cnt<=L);
  }
  Z x;mpz_import(x.get_mpz_t(),w.size(),-1,sizeof(uint64_t),0,0,w.data());return x;
}
struct Data{Poly h;std::vector<long double> lp;unsigned s;};
Data coeffs(unsigned d){
  unsigned E=4*(d-1),M=4*d,H=E/2,s=0;
  Poly p(H+1),c(H+1),h(E+1);std::vector<long double>lp(H+1,0);
  while(B4(s)<d)s++;
  size_t pb=0,cb=0;
  for(unsigned n=0;n<=H;n++){
    mpz_bin_uiui(p[n].get_mpz_t(),B4(n),d);mpz_bin_uiui(c[n].get_mpz_t(),M+1,n);
    if(p[n]>0)lp[n]=logz(p[n]);
    pb=std::max(pb,mpz_sizeinbase(p[n].get_mpz_t(),2));cb=std::max(cb,mpz_sizeinbase(c[n].get_mpz_t(),2));
  }
  unsigned extra=0;for(unsigned i=H+1;i;i>>=1)extra++;
  size_t L=(pb+cb+extra+2+63)/64;mp_bitcnt_t bits=64*L;
  // Every coefficient magnitude <2^(bits-1). Decode modulo the low H+1 blocks.
  Z z=pack(p,L)*(pack(c,L,0)-pack(c,L,1));
  mpz_fdiv_r_2exp(z.get_mpz_t(),z.get_mpz_t(),bits*(H+1));
  std::vector<uint64_t>w((H+1)*L,0);size_t cnt=0;mpz_export(w.data(),&cnt,-1,sizeof(uint64_t),0,0,z.get_mpz_t());assert(cnt<=w.size());
  Z base=Z(1)<<bits;int carry=0;
  for(unsigned k=0;k<=H;k++){
    Z v;mpz_import(v.get_mpz_t(),L,-1,sizeof(uint64_t),0,0,w.data()+k*L);v+=carry;
    if(v>=base/2){v-=base;carry=1;}else carry=0;
    h[k]=h[E-k]=v;
  }
  for(unsigned k=0;k<s;k++)assert(h[k]==0&&h[E-k]==0);
  assert(h[s]==p[s]&&h[s]>0);
  // Small independent direct convolution checks, including middle coefficient.
  for(unsigned k: {s,std::min(s+1,H),H/2,H}){Z v=0;for(unsigned i=0;i<=k;i++){if(i%2)v-=c[i]*p[k-i];else v+=c[i]*p[k-i];}assert(v==h[k]);}
  Poly reduced(h.begin()+s,h.end()-s);for(auto &a:reduced)a<<=FB;
  return {std::move(reduced),lp,s};
}
struct Node{unsigned long m;unsigned b;};
Node node(long double x){
  assert(x>=0);if(x==0)return {1,0};
  // Dyadic q=m/2^b, with m approximately 2^QB. Avoid exp underflow.
  long double y=x/logl(2.L);unsigned k=(unsigned)floorl(y);
  long double f=exp2l(-(y-k));unsigned long m=llroundl(ldexpl(f,QB));
  return {m,k+QB};
}
bool less(Node a,Node b){
  if(a.b>b.b){unsigned shift=a.b-b.b;if(shift>=64)return true;return (__uint128_t)a.m<((__uint128_t)b.m<<shift);}
  unsigned shift=b.b-a.b;if(shift>=64)return false;return ((__uint128_t)a.m<<shift)<b.m;
}
int sign_at(const Poly&h,Node q){
  assert(q.m>0&&q.b>=1? (q.b>=64||q.m<=(1UL<<q.b)):q.m==1);
  Z v=0;
  for(auto it=h.rbegin();it!=h.rend();++it){
    mpz_mul_ui(v.get_mpz_t(),v.get_mpz_t(),q.m);mpz_neg(v.get_mpz_t(),v.get_mpz_t());
    mpz_fdiv_q_2exp(v.get_mpz_t(),v.get_mpz_t(),q.b);v+=*it;
  }
  if(v>Z(h.size()))return 1;
  if(v<-Z(h.size()))return -1;
  return 0;
}
long double cotx(long double a,unsigned d){long double beta=pi*(a+2.5L)/(4*d+1);return pi/tanl(beta);}
long double phase(long double x,unsigned d){return (4*d+1)*atan2l(pi,x)/pi-2.5L;}
bool certify(const Data&D,unsigned d,unsigned &signs,unsigned &failed,int mode){
  unsigned M=4*d,H=2*(d-1),s=D.s,J=(unsigned)ceill(.79L*sqrtl(M));
  J=std::max(J,s+1);J=std::min(J,H);
  long double prevx=1e100L;Node prev={0,0};signs=0;
  for(unsigned j=s;j<=H;j++){
    int want=(j-s)%2?-1:1;Node q={0,0};long double xx=0;
    auto tryx=[&](long double x){
      if(!(x>=0&&x<prevx))return false;
      Node a=node(x);if(!less(prev,a)&&prev.m)return false;
      if(sign_at(D.h,a)!=want)return false;
      q=a;xx=x;return true;
    };
    if(j==H){tryx(0);}
    else if(j==s){tryx(D.lp[s+1]-D.lp[s]+3);}
    else if(j<J){tryx((D.lp[j+1]-D.lp[j-1])/2);}
    if(!q.m&&j<H){
      long double a0=j;
      if(mode==0){
        for(int k=0;k<=48&&!q.m;k++){
          int off=k==0?0:((k+1)/2)*(k%2?-1:1);
          long double a=a0+off/16.L;
          if(a>-2.5L&&a<H)tryx(cotx(a,d));
        }
      }else{
        // Exhaustively sample a much finer phase grid in ascending order.
        // This is a fallback search, not an assumption about root locations.
        long double ap=prev.m?phase(prevx,d):-2.5L;
        long double step=mode==1?1.L/64:1.L/512;
        unsigned long k=(unsigned long)floorl((ap+2.5L)/step)+1;
        for(;!q.m;k++){
          long double a=-2.5L+k*step;if(a>=H)break;
          tryx(cotx(a,d));
        }
      }
    }
    if(!q.m){failed=j;return false;}
    assert(!prev.m||less(prev,q));prev=q;prevx=xx;signs++;
  }
  assert(prev.m==1&&prev.b==0);return true;
}
int main(int argc,char**argv){
  unsigned lo=argc>1?std::atoi(argv[1]):4,hi=argc>2?std::atoi(argv[2]):511,step=argc>3?std::atoi(argv[3]):1;
  assert(lo>=4&&hi<=511&&lo<=hi&&step>=1);
  unsigned cases=0;unsigned long total=0;
  for(unsigned d=lo;d<=hi;d+=step){
    auto D=coeffs(d);unsigned count=0,fail=0;int mode=0;
    for(;mode<=2;mode++)if(certify(D,d,count,fail,mode))break;
    if(mode>2){std::cerr<<"FAIL d="<<d<<" j="<<fail<<" s="<<D.s<<"\n";return 1;}
    cases++;total+=count;std::cout<<"PASS d="<<d<<" s="<<D.s<<" signs="<<count<<" mode="<<mode<<std::endl;
  }
  std::cout<<"ALL PASS cases="<<cases<<" exact signs="<<total<<std::endl;
}
