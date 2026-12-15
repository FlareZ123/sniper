#include <gmpxx.h>
#if __has_include(<mpfr.h>)
#include <mpfr.h>
#else
#include "mpfr_min.h"
#endif
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdio>
#include <fstream>
#include <iostream>
#include <iomanip>
#include <vector>
using namespace std;
constexpr int PREC=2304,N=384,K=104,J=18,T=30,TILES=58;
struct I {
 mpfr_t l,h;
 I(long a=0){mpfr_init2(l,PREC);mpfr_init2(h,PREC);mpfr_set_si(l,a,MPFR_RNDD);mpfr_set_si(h,a,MPFR_RNDU);}
 I(const I&a):I(){mpfr_set(l,a.l,MPFR_RNDD);mpfr_set(h,a.h,MPFR_RNDU);}
 I(I&&a) noexcept:I(){mpfr_swap(l,a.l);mpfr_swap(h,a.h);}
 ~I(){mpfr_clear(l);mpfr_clear(h);}
 I&operator=(const I&a){if(this!=&a){mpfr_set(l,a.l,MPFR_RNDD);mpfr_set(h,a.h,MPFR_RNDU);}return *this;}
 I&operator=(I&&a) noexcept {mpfr_swap(l,a.l);mpfr_swap(h,a.h);return *this;}
 static I rat(long a,unsigned long b){I r(a);mpfr_div_ui(r.l,r.l,b,MPFR_RNDD);mpfr_div_ui(r.h,r.h,b,MPFR_RNDU);return r;}
 static I z(const mpz_class& a){I r;mpfr_set_z(r.l,a.get_mpz_t(),MPFR_RNDD);mpfr_set_z(r.h,a.get_mpz_t(),MPFR_RNDU);return r;}
 static I pi(){I r;mpfr_const_pi(r.l,MPFR_RNDD);mpfr_const_pi(r.h,MPFR_RNDU);return r;}
 static I zeta(unsigned n){I r;mpfr_zeta_ui(r.l,n,MPFR_RNDD);mpfr_zeta_ui(r.h,n,MPFR_RNDU);return r;}
 bool pos()const{return mpfr_cmp_si(l,0)>=0;} bool neg()const{return mpfr_cmp_si(h,0)<=0;}
 long double lo()const{return mpfr_get_ld(l,MPFR_RNDD);} long double hi()const{return mpfr_get_ld(h,MPFR_RNDU);}
 I operator-()const{I r;mpfr_neg(r.l,h,MPFR_RNDD);mpfr_neg(r.h,l,MPFR_RNDU);return r;}
 I& operator+=(const I&b){mpfr_add(l,l,b.l,MPFR_RNDD);mpfr_add(h,h,b.h,MPFR_RNDU);return *this;}
 I& operator-=(const I&b){mpfr_sub(l,l,b.h,MPFR_RNDD);mpfr_sub(h,h,b.l,MPFR_RNDU);return *this;}
 friend I operator+(const I&a,const I&b){I r;mpfr_add(r.l,a.l,b.l,MPFR_RNDD);mpfr_add(r.h,a.h,b.h,MPFR_RNDU);return r;}
 friend I operator-(const I&a,const I&b){I r;mpfr_sub(r.l,a.l,b.h,MPFR_RNDD);mpfr_sub(r.h,a.h,b.l,MPFR_RNDU);return r;}
 friend I operator*(const I&a,const I&b){I r;
  if(a.pos()){if(b.pos()){mpfr_mul(r.l,a.l,b.l,MPFR_RNDD);mpfr_mul(r.h,a.h,b.h,MPFR_RNDU);}else if(b.neg()){mpfr_mul(r.l,a.h,b.l,MPFR_RNDD);mpfr_mul(r.h,a.l,b.h,MPFR_RNDU);}else{mpfr_mul(r.l,a.h,b.l,MPFR_RNDD);mpfr_mul(r.h,a.h,b.h,MPFR_RNDU);}return r;}
  if(a.neg())return (-a)*(-b);
  if(b.pos()||b.neg())return b*a;
  I t;mpfr_mul(r.l,a.l,b.h,MPFR_RNDD);mpfr_mul(t.l,a.h,b.l,MPFR_RNDD);if(mpfr_cmp(t.l,r.l)<0)mpfr_set(r.l,t.l,MPFR_RNDD);
  mpfr_mul(r.h,a.l,b.l,MPFR_RNDU);mpfr_mul(t.h,a.h,b.h,MPFR_RNDU);if(mpfr_cmp(t.h,r.h)>0)mpfr_set(r.h,t.h,MPFR_RNDU);return r;
 }
 friend I operator*(const I&a,long b){I r;mpfr_mul_si(r.l,b>=0?a.l:a.h,b,MPFR_RNDD);mpfr_mul_si(r.h,b>=0?a.h:a.l,b,MPFR_RNDU);return r;}
 friend I operator*(long b,const I&a){return a*b;}
 friend I operator/(const I&a,unsigned long b){assert(b);I r;mpfr_div_ui(r.l,a.l,b,MPFR_RNDD);mpfr_div_ui(r.h,a.h,b,MPFR_RNDU);return r;}
 friend I operator/(const I&a,const I&b){assert(mpfr_cmp_si(b.l,0)>0||mpfr_cmp_si(b.h,0)<0);I r,one(1);mpfr_div(r.l,one.l,b.h,MPFR_RNDD);mpfr_div(r.h,one.h,b.l,MPFR_RNDU);return a*r;}
 I mulz(const mpz_class&b)const{I r;mpfr_mul_z(r.l,b>=0?l:h,b.get_mpz_t(),MPFR_RNDD);mpfr_mul_z(r.h,b>=0?h:l,b.get_mpz_t(),MPFR_RNDU);return r;}
 I abs()const{if(pos())return *this;if(neg())return -*this;I r;mpfr_neg(r.h,l,MPFR_RNDU);if(mpfr_cmp(h,r.h)>0)mpfr_set(r.h,h,MPFR_RNDU);return r;}
 I exp()const{I r;mpfr_exp(r.l,l,MPFR_RNDD);mpfr_exp(r.h,h,MPFR_RNDU);return r;}
 I log()const{assert(mpfr_cmp_si(l,0)>0);I r;mpfr_log(r.l,l,MPFR_RNDD);mpfr_log(r.h,h,MPFR_RNDU);return r;}
 I cos0pi()const{I r;assert(mpfr_cmp_si(l,0)>0 && mpfr_cmp(h,I::pi().l)<0);mpfr_cos(r.l,h,MPFR_RNDD);mpfr_cos(r.h,l,MPFR_RNDU);return r;}
 I pow(unsigned n)const{I r(1),a=*this;while(n){if(n&1)r=r*a;n>>=1;if(n)a=a*a;}return r;}
 static I pow2(long n){I r(1);mpfr_mul_2si(r.l,r.l,n,MPFR_RNDD);mpfr_mul_2si(r.h,r.h,n,MPFR_RNDU);return r;}
 void widen(const I& b){assert(b.pos());mpfr_sub(l,l,b.h,MPFR_RNDD);mpfr_add(h,h,b.h,MPFR_RNDU);}
};
using V=vector<I>;
I M,M1;
V small_series(){
 constexpr int L=700, U=L+6;
 V w(U),e(U),c(U),a(U),b(U),f(L);
 e[0]=I(1);for(int j=1;j<U;j++)e[j]=-e[j-1]/j;
 for(int j=0;j<U;j++)w[j]=e[j]/(j+1);
 c[0]=I(2);for(int j=1;j<U;j++){c[j]=e[j];for(int k=1;k<=j;k++)c[j]-=w[k]*c[j-k];}
 c[0]=I(0);for(int j=1;j<U;j++)a[j]=c[j-1]/((j+1)*j); // coefficient of u/t at index j, j>=1
 a[0]=I(0);for(int j=0;j<U;j++){b[j]=a[j];for(int k=1;k<=j;k++)b[j]-=w[k]*b[j-k];}
 for(int j=0;j<L;j++){int n=j+3;I r=e[n]*I::rat(25,6)+e[n-1]*I::rat(13,12);if(n==3)r+=I::rat(1,6);f[j]=(b[n]-r)*(long)n*(n-1)*(n-2);}
 assert(f[0].lo()<=0 && f[0].hi()>=0);assert(mpfr_cmp(f[1].l,I::rat(1,3).h)<=0 && mpfr_cmp(f[1].h,I::rat(1,3).l)>=0);
 return f;
}
I evaluate(const V&a,const I&x){I r;for(int j=(int)a.size()-1;j>=0;j--)r=r*x+a[j];return r;}
pair<I,I> fg(const I&t,const V&small){
 I z=(-t).exp(),g=t*z;
 if(t.hi()<=1){I f=evaluate(small,t);f.widen(I(2000000000L)*I::pow2(-2*(long)small.size()));return {f,g};}
 I w=1-z,li2,li3,zz=z;int n=1;
 for(;n<=2000;n++){I q=zz/(unsigned long)(n*n);li2+=q;li3+=q/n;zz=zz*z;if(n>10&&mpfr_cmp(zz.h,I::pow2(-1850).l)<0)break;}
 assert(n<=2000);I rem=zz/w;li2.widen(rem);li3.widen(rem);
 I t2=t*t,t3=t2*t,P=t3/6-t2+2*t-I::rat(25,3),Q=I::rat(25,6)+t*I::rat(13,12);
 I v=M*t-M1+2*t*li2+4*li3+z*P+z*z*Q;
 I vp=M-2*li2+2*t*w.log()+z*(t2/2-2*t+2-P)+z*z*(I::rat(13,12)-2*Q);
 I P0=t3/6-2*t2+7*t-I::rat(43,3),Q1=t*I::rat(13,3)+I::rat(37,3);
 I sigma=2*t*z/w+z*P0+z*z*Q1;
 I sigp=2*z/w-2*t*z/(w*w)+z*(t2/2-4*t+7-P0)+z*z*(I::rat(13,3)-2*Q1);
 I f=(w*w*w*sigp-3*z*w*w*sigma+3*z*(1-z*z)*vp-z*(1+4*z+z*z)*v)/w.pow(4);
 return {f,g};
}
array<V,2> cheb(){V s=small_series();array<V,2> out{V(N),V(N)};I pi=I::pi();
 for(int j=0;j<N;j++){I x=(pi*(2*j+1)/(2*N)).cos0pi(),t=(1+x)*T/2;auto [f,g]=fg(t,s);I a(1),b=x;
 for(int k=0;k<N;k++){I v;if(k==0)v=a;else if(k==1)v=b;else{I c=2*x*b-a;a=move(b);b=move(c);v=b;}out[0][k]+=f*v;out[1][k]+=g*v;}if(j%64==0)cerr<<"samples "<<j<<"/"<<N<<"\n";}
 for(auto&v:out){v[0]=v[0]/N;for(int k=1;k<N;k++)v[k]=v[k]*2/N;}return out;
}
V chebder(const V&c){int n=c.size()-1;V d(n);if(n==0)return d;d[n-1]=c[n]*(2*n);if(n>=2)d[n-2]=c[n-1]*(2*(n-1));for(int k=n-3;k>=0;k--)d[k]=d[k+2]+c[k+1]*(2*(k+1));d[0]=d[0]/2;for(auto&r:d)r=r*2/T;return d;}
I sumabs(const V&c){I r;for(const I&a:c)r+=a.abs();return r;}
array<V,2> monomial(const array<V,2>&c){array<V,2>p{V(N),V(N)};vector<mpz_class>a(N),b(N);a[0]=1;b[0]=-1;b[1]=2;
 for(int j=0;j<N;j++){const auto&u=j==0?a:b;for(int k=0;k<=j;k++)if(u[k]!=0)for(int z=0;z<2;z++)p[z][k]+=c[z][j].mulz(u[k]);if(j>=1&&j+1<N){vector<mpz_class>d(N);for(int k=0;k<=j+1;k++)d[k]=-2*b[k]-a[k]+(k?4*b[k-1]:mpz_class(0));a=move(b);b=move(d);}}
 return p;
}
int main(){
 M=I::pi().pow(2)/3-I::rat(37,12);M1=4*I::zeta(3)-I::rat(25,6);
 auto c=cheb();array<V,2> norms{V(J+5),V(J+5)};
 for(int z=0;z<2;z++){V d=c[z];for(int j=0;j<J+5;j++){norms[z][j]=sumabs(d);cerr<<"norm "<<z<<" "<<j<<" "<<norms[z][j].hi()<<"\n";d=chebder(d);}}
 auto p=monomial(c);cerr<<"monomial complete\n";
 // Check analytic interpolation errors from A53 ellipse bound 10^9, rho=13/10, Markov estimate.
 array<I,5> errs;for(int j=0;j<5;j++){I rho=I::rat(13,10),r=I::rat(N+1,N).pow(2*j)/rho;errs[j]=I(4000000000L)*I::rat(2,T).pow(j)*I(N).pow(2*j)/rho.pow(N)/(1-r);cerr<<"interp err "<<j<<" "<<errs[j].hi()<<"\n";}
 // Small-time exclusion. Source Maclaurin f(0)=0,f'(0)=1/3.
 // With |f''|<2, Taylor proves f(t)>0 for 0<t<=1/8.
 assert((norms[0][2]+errs[2]).hi()<2);
 // Cover [1/8,1] by closed rational intervals of width <=1/128.
 // At midpoint the interpolation value minus E0 and derivative radius is positive.
 for(int j=16;j<128;j++){
   I center=I::rat(2*j+1,256), pv=evaluate(p[0],center/T);
   I lower=pv-errs[0]-(norms[0][1]+errs[1])/256;
   assert(mpfr_cmp_si(lower.l,0)>0);
 }
 cerr<<"PASS small-time positivity 112 rational intervals plus Taylor origin\n";
 // Precompute truncated Taylor coefficients in w=2nu-1; recurrence exact.
 array<vector<V>,2> a;for(auto&aa:a)aa.assign(K+1,V(N));V mu(K+1);mu[0]=I(1);
 for(int m=0;m<N;m++){if(m){V v(K+1);v[0]=mu[0]*(2*m)/(2*m+1);for(int k=1;k<=K;k++)v[k]=(mu[k]*(2*m)-v[k-1])/(2*m+1);mu=move(v);}for(int k=0;k<=K;k++)for(int z=0;z<2;z++)a[z][k][m]=p[z][m]*mu[k];}
 // Coefficients in physical dt about 1.25,1.75,...,29.75. Taylor remainder from norm bound in next output.
 // Binary long doubles transferred with outward MPFR rounding; same host ABI for verifier.
 ofstream file("corner_coeffs.bin",ios::binary);int hdr[4]={K,J,TILES,(int)sizeof(long double)};file.write((char*)hdr,sizeof hdr);
 auto put=[&](const I&v){long double x[2]={v.lo(),v.hi()};file.write((char*)x,sizeof x);};
 for(int z=0;z<2;z++)for(int j=0;j<J+5;j++)put(norms[z][j]);for(auto&e:errs)put(e);
 // Parallel independent tile computations; keep output deterministic by buffering in memory.
 vector<vector<array<long double,2>>> tiles(TILES);
 #pragma omp parallel for schedule(dynamic)
 for(int i=0;i<TILES;i++){I x=I::rat(5+2*i,4*T);auto&v=tiles[i];v.reserve(2*(J+1)*(K+1));
 for(int z=0;z<2;z++)for(int k=0;k<=K;k++){V b(J+1);for(int m=N-1;m>=0;m--){for(int j=J;j>=1;j--)b[j]=x*b[j]+b[j-1]/T;b[0]=x*b[0]+a[z][k][m];}for(int j=0;j<=J;j++)v.push_back({b[j].lo(),b[j].hi()});}
 #pragma omp critical
 cerr<<"tile "<<i<<" complete\n";
 }
 for(auto&v:tiles)file.write((char*)v.data(),v.size()*sizeof(v[0]));file.close();cerr<<"done\n";
}
