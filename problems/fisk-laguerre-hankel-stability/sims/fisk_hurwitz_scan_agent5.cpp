#include <gmpxx.h>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cassert>
#include <chrono>
#include <cstdlib>
#include <cstring>
#include <limits>
using Z=mpz_class; using P=std::vector<Z>;
// Prefer the official MPFR header. Fallback declarations match the
// MPFR 4.x x86-64 Linux public ABI (used in the header-less test sandbox).
#if __has_include(<mpfr.h>)
#include <mpfr.h>
#else
using mpfr_rnd_t=int;
constexpr int MPFR_RNDU=2,MPFR_RNDD=3;
extern "C" {
 typedef long mpfr_prec_t; typedef long mpfr_exp_t; typedef int mpfr_sign_t;
 typedef struct {mpfr_prec_t _mpfr_prec;mpfr_sign_t _mpfr_sign;mpfr_exp_t _mpfr_exp;mp_limb_t *_mpfr_d;} mpfr_t[1];
 void mpfr_init2(mpfr_t,mpfr_prec_t); void mpfr_clear(mpfr_t);
 int mpfr_set_z(mpfr_t,mpz_srcptr,int); int mpfr_set_ui(mpfr_t,unsigned long,int);
 int mpfr_sub(mpfr_t,const void*,const void*,int); int mpfr_div(mpfr_t,const void*,const void*,int);
 int mpfr_cmp_ui(const void*,unsigned long); void mpfr_swap(mpfr_t,mpfr_t);
 int mpfr_number_p(const void*);
}
#endif
constexpr mpfr_rnd_t RNDU=MPFR_RNDU,RNDD=MPFR_RNDD;
struct I {
 mpfr_t lo,hi; int bits;
 I(int b):bits(b){mpfr_init2(lo,b);mpfr_init2(hi,b);mpfr_set_ui(lo,0,RNDD);mpfr_set_ui(hi,0,RNDU);}
 I(I&& other) noexcept: I(other.bits){mpfr_swap(lo,other.lo);mpfr_swap(hi,other.hi);}
 I& operator=(I&& other) noexcept {mpfr_swap(lo,other.lo);mpfr_swap(hi,other.hi);std::swap(bits,other.bits);return *this;}
 I(const I&)=delete;I& operator=(const I&)=delete;
 ~I(){mpfr_clear(lo);mpfr_clear(hi);}
 void set(const Z&z){mpfr_set_z(lo,z.get_mpz_t(),RNDD);mpfr_set_z(hi,z.get_mpz_t(),RNDU);}
 void one(){mpfr_set_ui(lo,1,RNDD);mpfr_set_ui(hi,1,RNDU);}
 int sign()const {if(!mpfr_number_p(lo)||!mpfr_number_p(hi))return 0;if(mpfr_cmp_ui(lo,0)>0)return 1;if(mpfr_cmp_ui(hi,0)<0)return -1;return 0;}
 static I sub(const I&a,const I&b){I c(a.bits);mpfr_sub(c.lo,a.lo,b.hi,RNDD);mpfr_sub(c.hi,a.hi,b.lo,RNDU);return c;}
 static I div(const I&a,const I&b){assert(b.sign()==1);I c(a.bits);mpfr_div(c.lo,a.lo,mpfr_cmp_ui(a.lo,0)>=0?b.hi:b.lo,RNDD);mpfr_div(c.hi,a.hi,mpfr_cmp_ui(a.hi,0)>=0?b.lo:b.hi,RNDU);return c;}
};
std::pair<int,int> routh_interval(const P&p,int bits){
 int d=(int)p.size()-1;if(d==0)return {1,0};
 std::vector<I> r,s;I zero(bits),a(bits),b(bits);a.set(p[d]);b.set(p[d-1]);if(a.sign()!=1||b.sign()!=1)return {-1,1};
 for(int j=d;j>=0;j-=2){I z(bits);z.set(p[j]);r.emplace_back(I::div(z,a));}r[0].one();
 for(int j=d-1;j>=0;j-=2){I z(bits);z.set(p[j]);s.emplace_back(I::div(z,b));}s[0].one();
 for(int k=2;k<=d;k++){
  int len=(d-k)/2+1;std::vector<I> t;t.reserve(len);
  for(int j=0;j<len;j++)t.emplace_back(I::sub(j+1<(int)r.size()?r[j+1]:zero,j+1<(int)s.size()?s[j+1]:zero));
  int sign=t[0].sign();if(sign!=1)return {sign,k};
  for(int j=1;j<len;j++)t[j]=I::div(t[j],t[0]);t[0].one();
  r=std::move(s);s=std::move(t);
 }
 return {1,d};
}
P mul(const P&a,const P&b){
 int n=a.size(),m=b.size();P c(n+m-1);
 if(std::min(n,m)<16){for(int i=0;i<n;i++)for(int j=0;j<m;j++)mpz_addmul(c[i+j].get_mpz_t(),a[i].get_mpz_t(),b[j].get_mpz_t());return c;}
 size_t ba=0,bb=0;for(auto&z:a){assert(z>=0);ba=std::max(ba,mpz_sizeinbase(z.get_mpz_t(),2));}for(auto&z:b){assert(z>=0);bb=std::max(bb,mpz_sizeinbase(z.get_mpz_t(),2));}
 size_t extra=1;for(int k=std::min(n,m);k;k>>=1)extra++;
 size_t chunk=(ba+bb+extra+sizeof(mp_limb_t)*8-1)/(sizeof(mp_limb_t)*8);
 auto pack=[&](const P&v){std::vector<mp_limb_t> data(chunk*v.size());for(size_t i=0;i<v.size();i++){size_t count=0;mpz_export(data.data()+i*chunk,&count,-1,sizeof(mp_limb_t),0,0,v[i].get_mpz_t());assert(count<=chunk);}Z z;mpz_import(z.get_mpz_t(),data.size(),-1,sizeof(mp_limb_t),0,0,data.data());return z;};
 Z aa=pack(a),ab=pack(b),z=aa*ab;std::vector<mp_limb_t> data(chunk*c.size());size_t count=0;mpz_export(data.data(),&count,-1,sizeof(mp_limb_t),0,0,z.get_mpz_t());assert(count<=data.size());
 for(size_t i=0;i<c.size();i++)mpz_import(c[i].get_mpz_t(),chunk,-1,sizeof(mp_limb_t),0,0,data.data()+i*chunk);
 return c;
}
P divexact_monic(const P&a,const P&b){
 assert(b.back()==1);int D=a.size()-b.size();assert(D>=0);if(b.size()==1)return a;
 size_t bits=0;for(auto&z:a){assert(z>=0);bits=std::max(bits,mpz_sizeinbase(z.get_mpz_t(),2));}for(auto&z:b){assert(z>=0);bits=std::max(bits,mpz_sizeinbase(z.get_mpz_t(),2));}
 size_t chunk=(bits+1+sizeof(mp_limb_t)*8-1)/(sizeof(mp_limb_t)*8);
 auto pack=[&](const P&v){std::vector<mp_limb_t> data(chunk*v.size());for(size_t i=0;i<v.size();i++){size_t count=0;mpz_export(data.data()+i*chunk,&count,-1,sizeof(mp_limb_t),0,0,v[i].get_mpz_t());assert(count<=chunk);}Z z;mpz_import(z.get_mpz_t(),data.size(),-1,sizeof(mp_limb_t),0,0,data.data());return z;};
 Z aa=pack(a),bb=pack(b),z;assert(mpz_divisible_p(aa.get_mpz_t(),bb.get_mpz_t()));mpz_divexact(z.get_mpz_t(),aa.get_mpz_t(),bb.get_mpz_t());
 std::vector<mp_limb_t> data(chunk*(D+1));size_t count=0;mpz_export(data.data(),&count,-1,sizeof(mp_limb_t),0,0,z.get_mpz_t());assert(count<=data.size());
 P q(D+1);for(int i=0;i<=D;i++)mpz_import(q[i].get_mpz_t(),chunk,-1,sizeof(mp_limb_t),0,0,data.data()+i*chunk);
 assert(mul(q,b)==a);return q;
}
P laguerre_reduced(int m,int n){
 if(!m||!n)return P{Z(1)};
 bool direct=m<=n;int K=direct?m:n,N=direct?n:m;
 std::vector<P> D0(2*K+1,P{Z(1)}),D1(2*K-1);
 for(int s=0;s<2*K-1;s++){
  P a(N+1);a[N]=1;
  for(int j=N-1;j>=0;j--){Z t=a[j+1]*(j+1);t*=direct?(j+s+1):(2*N+s-1-j);assert(mpz_divisible_ui_p(t.get_mpz_t(),N-j));mpz_divexact_ui(a[j].get_mpz_t(),t.get_mpz_t(),N-j);}
  D1[s]=std::move(a);
 }
 for(int k=2;k<=K;k++){
  std::vector<P> D2(2*K-2*k+1);
  for(int s=0;s<(int)D2.size();s++){
   P a=mul(D1[s],D1[s+2]),b=mul(D1[s+1],D1[s+1]);assert(a.size()==b.size());
   for(size_t i=0;i<a.size();i++){
    Z t;if(direct)t=b[i]*(N+s+2*k-2)-a[i]*(N+s+k-1);else t=a[i]*(N+s+k-1)-b[i]*(N+s);
    assert(mpz_divisible_ui_p(t.get_mpz_t(),k-1));mpz_divexact_ui(a[i].get_mpz_t(),t.get_mpz_t(),k-1);
   }
   D2[s]=divexact_monic(std::move(a),D0[s+2]);assert(D2[s].back()==1);for(auto&z:D2[s])assert(z>0);
  }
  D0=std::move(D1);D1=std::move(D2);
 }
 return std::move(D1[0]);
}
int main(int argc,char**argv){
 if(argc<3){std::cerr<<"usage: scan m n [dump]\n";return 1;}
 int m=atoi(argv[1]),n=atoi(argv[2]);if(m<0||n<0)return 1;auto start=std::chrono::steady_clock::now();P p=laguerre_reduced(m,n);auto mid=std::chrono::steady_clock::now();
 std::pair<int,int> res;int bits=64;for(;bits<=65536;bits*=2){res=routh_interval(p,bits);if(res.first)break;}
 auto end=std::chrono::steady_clock::now();std::cout<<m<<" "<<n<<" degree="<<p.size()-1<<" bits="<<bits<<" result="<<res.first<<" pivot="<<res.second<<" build_s="<<std::chrono::duration<double>(mid-start).count()<<" routh_s="<<std::chrono::duration<double>(end-mid).count()<<std::endl;
 if(argc>3||res.first!=1){for(auto&z:p)std::cout<<z<<"\n";}
 return res.first==1?0:res.first==-1?2:3;
}
