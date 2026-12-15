// Interval certificate for MO470132 (random cyclic pentagram).
// Compile: g++ -O3 -std=c++20 -fopenmp -ffp-contract=off -fno-fast-math cert.cpp -o cert
#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <fstream>
#include <iostream>
#include <limits>
#include <queue>
#include <vector>
using namespace std;
constexpr double inf=numeric_limits<double>::infinity();
inline double dn(double x){return nextafter(x,-inf);}
inline double up(double x){return nextafter(x,inf);}
struct I {
 double l,h;
 I(double x=0):l(x),h(x){} I(double l_,double h_):l(l_),h(h_){}
 bool finite()const{return isfinite(l)&&isfinite(h)&&l<=h;}
 double width()const{return h-l;}
};
inline I operator+(I a,I b){if(!a.finite()||!b.finite())return {-inf,inf};return {dn(a.l+b.l),up(a.h+b.h)};}
inline I operator-(I a,I b){if(!a.finite()||!b.finite())return {-inf,inf};return {dn(a.l-b.h),up(a.h-b.l)};}
inline I operator-(I a){return {-a.h,-a.l};}
inline I operator*(I a,I b){
 if(!a.finite()||!b.finite())return {-inf,inf};
 if(a.l>=0&&b.l>=0)return {dn(a.l*b.l),up(a.h*b.h)};
 if(a.h<=0&&b.h<=0)return {dn(a.h*b.h),up(a.l*b.l)};
 if(a.l>=0&&b.h<=0)return {dn(a.h*b.l),up(a.l*b.h)};
 if(a.h<=0&&b.l>=0)return {dn(a.l*b.h),up(a.h*b.l)};
 double x=a.l*b.l,y=a.l*b.h,z=a.h*b.l,w=a.h*b.h;
 return {dn(min(min(x,y),min(z,w))),up(max(max(x,y),max(z,w)))};
}
inline I operator/(I a,I b){if(!a.finite()||!b.finite()||(b.l<=0&&b.h>=0))return {-inf,inf};return a*I(dn(1/b.h),up(1/b.l));}
inline I sq(I x){if(!x.finite())return {0,inf};if(x.l>=0)return {dn(x.l*x.l),up(x.h*x.h)};if(x.h<=0)return {dn(x.h*x.h),up(x.l*x.l)};return {0,up(max(x.l*x.l,x.h*x.h))};}
inline I pow3(I x){return x*sq(x);} inline I pow4(I x){return sq(sq(x));}
inline double mag(I x){return max(abs(x.l),abs(x.h));}
inline I clip01(I x){return {max(0.,x.l),min(1.,x.h)};}
inline I pos(I x){return {max(0.,x.l),max(0.,x.h)};}
inline I comp(I x){return clip01(I(1)-x);}
inline I inter(I a,I b){return {max(a.l,b.l),min(a.h,b.h)};}
// Exact rational pi enclosure (adjacent doubles), e.g. Machin alternating series.
const I PI(3.141592653589793,3.1415926535897936);
I scoef[11],ccoef[11];
void inittrig(){I fac(1);for(int n=0;n<=21;n++){
 if(n>0)fac=fac*I(n);
 if(n%2==0&&n<=20)ccoef[n/2]=I((n/2)%2?-1:1)/fac;
 if(n%2==1)scoef[(n-1)/2]=I(((n-1)/2)%2?-1:1)/fac;
 }}
// sin(pi*t), cos(pi*t) for exact binary64 t in [0,1]. Taylor after symmetry.
inline I sinpt(double t){
 if(t<=0||t>=1)return I(0);if(t==.5)return I(1);
 I x=PI*I(t<=.5?t:1-t),z=sq(x),p=scoef[10];
 for(int j=9;j>=0;j--)p=p*z+scoef[j];
 // |sin x - x*P(x^2)| <= x^23/23! <= x*1e-18 (x <= pi/2).
 return clip01(x*(p+I(-1e-18,1e-18)));
}
inline I cospt(double t){
 if(t<=0)return I(1);if(t>=1)return I(-1);if(t==.5)return I(0);
 I x=PI*I(t<=.5?t:1-t),z=sq(x),p=ccoef[10];
 for(int j=9;j>=0;j--)p=p*z+ccoef[j];
 // |cos x - P(x^2)| <= (pi/2)^22/22! < 1e-16.
 p=p+I(-1e-16,1e-16); if(t>.5)p=-p;
 return {max(-1.,p.l),min(1.,p.h)};
}
inline I sinpi(I t){t=clip01(t);I a=sinpt(t.l),b=sinpt(t.h);return {min(a.l,b.l),t.l<=.5&&t.h>=.5?1:max(a.h,b.h)};}
inline I cospi(I t){t=clip01(t);return {cospt(t.h).l,cospt(t.l).h};}
// A convex combination a+(1-a)*b, monotone in both on [0,1].
inline I blend(I a,I b){return clip01({(I(a.l)+comp(I(a.l))*I(b.l)).l,(I(a.h)+comp(I(a.h))*I(b.h)).h});}
inline I divpos(I a,I b){return {b.h>0?max(0.,dn(a.l/b.h)):0,b.l>0?up(a.h/b.l):inf};}

struct Box {array<double,3> lo,hi;double low,high;int axis;int mode;};
struct Params {I u,v,w,a,b,c,r,ac,bc,alpha,beta,lambda,ql,sl;};
Params params(I u,I v,I w){
 Params p; p.u=u;p.v=v;p.w=w;p.a=u;
 I x=comp(u),y=comp(v),z=comp(w);
 p.b=clip01(x*v);p.c=clip01(x*y*w);p.r=clip01(x*y*z);
 p.ac=blend(u,clip01(y*w));p.bc=clip01(x*blend(v,w));
 I A=sinpi(p.ac),B=sinpi(p.b),D=sinpi(p.a),E=sinpi(p.bc),R=sinpi(p.r);
 p.alpha=divpos(B,A);p.beta=divpos(E,D);p.lambda=divpos(pos(pow3(B)),pos(A*sq(R)));
 return p;
}
inline double Rfast(double q,double a,double b,double l){return l*q*(1+a*q)*(1+b*q)*(1+b*q)/(1+q/a);}
inline I Rex(double q,double a,double b,double l){I Q(q),A(a),B(b),L(l);return L*Q*(I(1)+A*Q)*sq(I(1)+B*Q)/(I(1)+Q/A);}
// Certified bracket for positive root of R(q)=1 at exact scalar parameters.
I qroot(double a,double b,double l){
 if(!(a>0&&l>0&&b>=0&&isfinite(a)&&isfinite(b)&&isfinite(l)))return {0,inf};
 double lo=1,hi=1,v=Rfast(1,a,b,l);
 if(v>1){for(int i=0;i<1020&&Rfast(lo,a,b,l)>1;i++){hi=lo;lo*=.5;}}
 else {for(int i=0;i<1020&&Rfast(hi,a,b,l)<1;i++){lo=hi;hi*=2;}}
 if(!(lo>0&&isfinite(hi)))return {0,inf};
 for(int i=0;i<43;i++){double m=lo+(hi-lo)*.5;if(Rfast(m,a,b,l)>1)hi=m;else lo=m;}
 double q=lo+(hi-lo)*.5,eps=1e-11;
 for(int i=0;i<12;i++,eps*=10){double ql=max(0.,q*(1-eps)),qh=q*(1+eps);
  if(ql==0||Rex(ql,a,b,l).h<=1){if(isfinite(qh)&&Rex(qh,a,b,l).l>=1)return {ql,qh};}
 }
 return {0,inf};
}
inline I ratio_diff(double r,double q,double s){return sinpi(I(r)*comp(I(s)))-I(q)*sinpi(I(r)*I(s));}
// s=e/r for q=sin(pi*r*(1-s))/sin(pi*r*s), exact r,q.
I s_at(double r,double q){
 if(q<=0)return I(1);if(!isfinite(q))return I(0);if(q==1)return I(.5);
 if(r<=0)return clip01(I(1)/(I(1)+I(q)));
 if(r>=1)return I(q<1?1:0);
 double s=atan2(sin(3.141592653589793*r),q+cos(3.141592653589793*r))/(3.141592653589793*r);
 double eps=1e-12;
 for(int i=0;i<12;i++,eps*=10){double l=max(0.,s-eps),h=min(1.,s+eps);
  if((l==0||ratio_diff(r,q,l).l>=0)&&(h==1||ratio_diff(r,q,h).h<=0))return {l,h};
 }
 return {0,1};
}
void root_range(Params &p){
 auto A=p.alpha,B=p.beta,L=p.lambda;
 double qlo=0,qhi=inf;
 if(isfinite(A.h)&&isfinite(B.h)&&isfinite(L.h))qlo=qroot(A.h,B.h,L.h).l;
 if(A.l>0&&L.l>0)qhi=qroot(A.l,B.l,L.l).h;
 p.ql={qlo,qhi};
 // For fixed q, s is increasing in r for q<1 and decreasing for q>1.
 double smin=s_at(qhi<=1?p.r.l:p.r.h,qhi).l;
 double smax=s_at(qlo<=1?p.r.h:p.r.l,qlo).h;
 p.sl=clip01({smin,smax});assert(p.sl.l<=p.sl.h);
}

struct LDer {I a,b,c,d;};
bool logsin_der(I t,LDer &L){
 I s=sinpi(t),c=cospi(t);if(s.l<=0)return false;
 I cot=c/s,cs=I(1)/sq(s),p2=sq(PI);
 L.a=PI*cot;L.b=-p2*cs/I(2);L.c=PI*p2*cs*cot/I(3);L.d=-sq(p2)*cs*(I(1)+I(3)*sq(cot))/I(12);
 return L.d.finite();
}
constexpr int W[8]={1,4,1,2,-2,-3,-2,-1};
constexpr int SG[8]={-1,0,1,-1,0,1,0,-1};
struct Der {array<double,3> c2,c4;bool ok;};
Der derivatives(const Params &p){
 Der out{};out.ok=false;
 I u=p.u,v=p.v,w=p.w,s=p.sl,r=p.r;
 if(s.l<=0||s.h>=1||p.ql.l<=0||!isfinite(p.ql.h))return out;
 I x=comp(u),y=comp(v),z=comp(w),d=clip01(r*comp(s)),e=clip01(r*s);
 I angles[8]={d,p.b,clip01(x*blend(v,clip01(z*s))),
 clip01(blend(u,clip01(y*z*comp(s)))),p.a,e,p.ac,clip01(x*blend(v,clip01(z*comp(s))))};
 LDer L[8];for(int j=0;j<8;j++)if(!logsin_der(angles[j],L[j]))return out;
 I aq=p.alpha*p.ql,bq=p.beta*p.ql;
 if(!p.alpha.finite()||!p.beta.finite()||!aq.finite()||!bq.finite())return out;
 // Each term is >=0. More accurate monotonic interval evaluation for t/(1+t).
 auto frac=[](I t){return I((I(t.l)/(I(1)+I(t.l))).l,(I(t.h)/(I(1)+I(t.h))).h);};
 I factor=frac(p.alpha/p.ql)+frac(aq)+I(2)*frac(bq);
 I fe=-factor*PI*sinpi(r)/(sinpi(d)*sinpi(e));
 I direct(0);for(int j=0;j<8;j++)direct=direct+I(W[j]*SG[j])*L[j].a;
 fe=inter(fe,direct);if(!fe.finite()||fe.h>=0)return out;
 I g=I(24)*sq(x)*y;
 for(int dim=0;dim<3;dim++){
  I ap,bp,cp,rp,gp,gpp;
  if(dim==0){ap=I(1);bp=-v;cp=-y*w;rp=-y*z;gp=-I(48)*x*y;gpp=I(24)*y;}
  if(dim==1){ap=I(0);bp=x;cp=-x*w;rp=-x*z;gp=-I(24)*sq(x);gpp=I(0);}
  if(dim==2){ap=I(0);bp=I(0);cp=x*y;rp=-x*y;gp=I(0);gpp=I(0);}
  I base[8]={rp,bp,bp,ap+rp,ap,I(0),ap+cp,bp+rp};
  I f1(0);for(int j=0;j<8;j++)f1=f1+I(W[j])*L[j].a*base[j];
  I e1=-f1/fe,xx[8],x2[8],x3[8];I f2(0),f3(0),f4(0);
  for(int j=0;j<8;j++){xx[j]=base[j]+I(SG[j])*e1;f2=f2+I(W[j])*L[j].b*sq(xx[j]);}
  I e2=-f2/fe;
  for(int j=0;j<8;j++){x2[j]=I(SG[j])*e2;f3=f3+I(W[j])*(I(2)*L[j].b*xx[j]*x2[j]+L[j].c*pow3(xx[j]));}
  I e3=-f3/fe;
  for(int j=0;j<8;j++){x3[j]=I(SG[j])*e3;f4=f4+I(W[j])*(L[j].b*(I(2)*xx[j]*x3[j]+sq(x2[j]))+I(3)*L[j].c*sq(xx[j])*x2[j]+L[j].d*pow4(xx[j]));}
  I e4=-f4/fe;
  I c2=g*e2+gp*e1+gpp*e,c4=g*e4+gp*e3+gpp*e2;
  if(!c2.finite()||!c4.finite())return out;
  out.c2[dim]=mag(c2);out.c4[dim]=mag(c4);
 }
 out.ok=true;return out;
}
inline I mass1(double l,double h,int p){ // integral (1-x)^p, factored difference for accuracy
 I a=comp(I(l)),b=comp(I(h)),sum(0);
 for(int i=0;i<=p;i++){I z(1);for(int j=0;j<i;j++)z=z*a;for(int j=i;j<p;j++)z=z*b;sum=sum+z;}
 return (I(h)-I(l))*sum/I(p+1);
}
inline I mass(const Box &b){return I(24)*mass1(b.lo[0],b.hi[0],3)*mass1(b.lo[1],b.hi[1],2)*mass1(b.lo[2],b.hi[2],1);}
I evaluate(I u,I v,I w){Params p=params(u,v,w);root_range(p);return I(24)*pow3(comp(u))*sq(comp(v))*comp(w)*p.sl;}
atomic<uint64_t> modes[3]{};
Box assess(Box b){
 I u(b.lo[0],b.hi[0]),v(b.lo[1],b.hi[1]),w(b.lo[2],b.hi[2]);
 Params p=params(u,v,w);root_range(p);I m=mass(b),cr=m*p.sl;I chosen=cr;b.mode=0;
 double widths[3],scores[3];I vol(1);
 for(int j=0;j<3;j++){widths[j]=b.hi[j]-b.lo[j];vol=vol*(I(b.hi[j])-I(b.lo[j]));double mid=(b.hi[j]+b.lo[j])*.5;
  scores[j]=widths[j]/max(.005,min(mid,1-mid));}
 b.axis=max_element(scores,scores+3)-scores;
 Der der=derivatives(p);
 if(der.ok){I er2(0),er4(0);double err2[3],err4[3];
  for(int j=0;j<3;j++){I h=I(b.hi[j])-I(b.lo[j]);I v2=sq(h)*I(der.c2[j])/I(12),v4=pow4(h)*I(der.c4[j])/I(180);err2[j]=v2.h;err4[j]=v4.h;er2=er2+v2;er4=er4+v4;}
  er2=er2*vol;er4=er4*vol;
  bool fourth=er4.h<er2.h;double er=fourth?er4.h:er2.h;
  if(isfinite(er)&&2*er<cr.width()){
   I mid[3],off[3];for(int j=0;j<3;j++){mid[j]=(I(b.lo[j])+I(b.hi[j]))/I(2);off[j]=(I(b.hi[j])-I(b.lo[j]))*I(0.28867513459481287,0.28867513459481292);}
   I q(0);
   if(fourth){for(int bits=0;bits<8;bits++){I a[3];for(int j=0;j<3;j++)a[j]=mid[j]+I((bits>>j)&1?1:-1)*off[j];q=q+evaluate(a[0],a[1],a[2]);}q=q*vol/I(8);}
   else q=evaluate(mid[0],mid[1],mid[2])*vol;
   I bound=q+I(-er,er);I both=inter(cr,bound);assert(both.l<=both.h);
   if(both.width()<chosen.width()){chosen=both;b.mode=fourth?2:1;b.axis=fourth?(max_element(err4,err4+3)-err4):(max_element(err2,err2+3)-err2);}
  }else{
   // Even if derivative estimate is worse than crude, use its anisotropy.
   double *ee=fourth?err4:err2;
   if(isfinite(ee[0])&&isfinite(ee[1])&&isfinite(ee[2]))b.axis=max_element(ee,ee+3)-ee;
  }
 }
 b.low=max(0.,chosen.l);b.high=min(m.h,chosen.h);assert(b.low<=b.high);modes[b.mode].fetch_add(1,memory_order_relaxed);return b;
}
struct Cmp {bool operator()(const Box&a,const Box&b)const{return a.high-a.low<b.high-b.low;}};
int main(int argc,char**argv){
 inittrig();assert(numeric_limits<double>::is_iec559&&numeric_limits<double>::digits==53);
 int ns=argc>1?atoi(argv[1]):2000000;
 assert(ns>0&&ns<=100000000);
 priority_queue<Box,vector<Box>,Cmp> q;uint64_t count=0;long double low=0,high=0;
#ifdef CHECKPOINT_LOCAL
 // Optional trusted local continuation only; the ordinary build always starts
 // with the entire cube and never reads a certificate or saved state.
 string file=argc>2?argv[2]:"local.state";
 ifstream in(file,ios::binary);
 if(in){uint64_t n;in.read((char*)&count,sizeof count);in.read((char*)&low,sizeof low);in.read((char*)&high,sizeof high);in.read((char*)&n,sizeof n);for(uint64_t j=0;j<n;j++){Box b;in.read((char*)&b,sizeof b);q.push(b);}assert(in.good());}
 else
#endif
 {Box initial=assess(Box{{0,0,0},{1,1,1},0,0,0,0});q.push(initial);low=initial.low;high=initial.high;}
 for(int i=0;i<ns;){
  int nb=min({ns-i,(int)q.size(),256});vector<Box> parents(nb),children(2*nb);
  for(int j=0;j<nb;j++){Box b=q.top();q.pop();parents[j]=b;int ax=b.axis;double mid=(b.lo[ax]+b.hi[ax])*.5;assert(b.lo[ax]<mid&&mid<b.hi[ax]);Box a=b,c=b;a.hi[ax]=mid;c.lo[ax]=mid;children[2*j]=a;children[2*j+1]=c;}
  #pragma omp parallel for schedule(dynamic,8)
  for(int j=0;j<2*nb;j++)children[j]=assess(children[j]);
  for(int j=0;j<nb;j++){Box b=parents[j],a=children[2*j],c=children[2*j+1];q.push(a);q.push(c);count++;
   low=nextafterl(nextafterl(nextafterl(low-b.low,-numeric_limits<long double>::infinity())+a.low,-numeric_limits<long double>::infinity())+c.low,-numeric_limits<long double>::infinity());
   high=nextafterl(nextafterl(nextafterl(high-b.high,numeric_limits<long double>::infinity())+a.high,numeric_limits<long double>::infinity())+c.high,numeric_limits<long double>::infinity());
  }
  i+=nb;
  if(i/100000!=(i-nb)/100000||i==ns||high<.49999L)printf("splits %llu lower %.15Lf upper %.15Lf width %.12Lf top %.8g modes %llu/%llu/%llu\n",(unsigned long long)count,low,high,high-low,q.top().high-q.top().low,(unsigned long long)modes[0].load(),(unsigned long long)modes[1].load(),(unsigned long long)modes[2].load()),fflush(stdout);
  if(high<.49999L)break;
 }
#ifdef CHECKPOINT_LOCAL
 if(high>=.49999L){ofstream out(file,ios::binary|ios::trunc);uint64_t n=q.size();out.write((char*)&count,sizeof count);out.write((char*)&low,sizeof low);out.write((char*)&high,sizeof high);out.write((char*)&n,sizeof n);while(!q.empty()){Box b=q.top();q.pop();out.write((char*)&b,sizeof b);}assert(out.good());return 0;}
#endif
 // The final decision is an integer sum, not a floating-point summation.
 // Every stored bound is a binary64 number; ldexp(x,60) is exact here.
 constexpr uint64_t scale=UINT64_C(1)<<60;
 unsigned __int128 L=0,U=0;uint64_t n=q.size();
 while(!q.empty()){
  Box b=q.top();q.pop();assert(isfinite(b.low)&&isfinite(b.high)&&0<=b.low&&b.low<=b.high&&b.high<=1);
  L+=(uint64_t)floor(ldexp(b.low,60));U+=(uint64_t)ceil(ldexp(b.high,60));
 }
 assert(n==count+1&&L<=U&&U<2*(unsigned __int128)scale);
 printf("certificate: %llu leaves; %llu / 2^60 <= probability <= %llu / 2^60\n",(unsigned long long)n,(unsigned long long)L,(unsigned long long)U);
 if(U>=scale/2){fprintf(stderr,"INCONCLUSIVE: upper bound not below 1/2\n");return 2;}
 printf("PASS: integer upper numerator %llu < %llu (1/2)\n",(unsigned long long)U,(unsigned long long)(scale/2));
}
