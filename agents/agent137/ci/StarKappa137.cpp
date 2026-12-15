// Independent certified integration of the limiting consecutive-petal event.
// C++20 binary64 outward intervals; no fast math or fused contraction.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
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
inline I operator*(I a,I b){if(!a.finite()||!b.finite())return {-inf,inf};double x=a.l*b.l,y=a.l*b.h,z=a.h*b.l,w=a.h*b.h;return {dn(min(min(x,y),min(z,w))),up(max(max(x,y),max(z,w)))};}
inline I operator/(I a,I b){if(!a.finite()||!b.finite()||(b.l<=0&&b.h>=0))return {-inf,inf};return a*I(dn(1/b.h),up(1/b.l));}
inline I sq(I x){if(!x.finite())return {0,inf};if(x.l>=0)return {dn(x.l*x.l),up(x.h*x.h)};if(x.h<=0)return {dn(x.h*x.h),up(x.l*x.l)};return {0,up(max(x.l*x.l,x.h*x.h))};}
inline I cube(I x){return x*sq(x);} inline I fourth(I x){return sq(sq(x));}
inline I clip01(I x){return {max(0.,x.l),min(1.,x.h)};}
inline I comp(I x){return clip01(I(1)-x);}
inline I pos(I x){return {max(0.,x.l),max(0.,x.h)};}
inline I divpos(I a,I b){return {b.h>0?max(0.,dn(a.l/b.h)):0,b.l>0?up(a.h/b.l):inf};}
inline I ratio(I a,I b){ // a/(a+b), monotone for nonnegative a,b
 double l=0,h=1;
 if(a.l>0&&isfinite(b.h))l=(I(a.l)/(I(a.l)+I(b.h))).l;
 if(b.l>0&&isfinite(a.h))h=(I(a.h)/(I(a.h)+I(b.l))).h;
 return clip01({l,h});
}
inline I intersect(I a,I b){return {max(a.l,b.l),min(a.h,b.h)};}
inline double mag(I a){return max(abs(a.l),abs(a.h));}
struct Box {array<double,4> lo,hi;double low,high;int axis;int mode;};
struct Params {I r,s,u,w,Y,Z,X,t,C,z,theta,h;};
Params params(I r,I s,I u,I w){
 Params p; p.r=r;p.s=s;p.u=u;p.w=w;I a=comp(r),b=comp(s);
 p.Y=pos(a*s);p.Z=pos(a*b);p.X=pos(r*u+p.Z*w);p.t=pos(r*comp(u));
 I c1=divpos(s,pos(sq(b))),c2=divpos(pos(sq(comp(w))),pos(sq(w)));
 I c3=sq(ratio(p.X,p.Y));
 // Avoid multiplying infinite intervals. A conservative interval is enough.
 p.C=pos(c1*c2*c3);
 if(!p.C.finite()){
  double l=0,h=inf;
  if(isfinite(c1.l)&&isfinite(c2.l)&&isfinite(c3.l))l=max(0.,(I(c1.l)*I(c2.l)*I(c3.l)).l);
  if(isfinite(c1.h)&&isfinite(c2.h)&&isfinite(c3.h))h=(I(c1.h)*I(c2.h)*I(c3.h)).h;
  p.C={l,h};
 }
 p.z=divpos(p.Z,pos(p.t+p.Y)); p.theta=ratio(p.Y,p.t);
 return p;
}
// With h=y/(y+w_original), log-ratio is C*((1-h)/h)^4*(1+z/(1-theta*h)).
// Multiply by the positive denominator to verify the sign without logs or division.
inline I signI(double h,double C,double z,double theta){I H(h),D=I(1)-I(theta)*H;return I(C)*fourth(comp(H))*(D+I(z))-fourth(H)*D;}
inline double signFast(double h,double C,double z,double theta){double a=1-h,d=1-theta*h;return C*a*a*a*a*(d+z)-h*h*h*h*d;}
I root(double C,double z,double theta){
 if(C<=0)return I(0);if(!isfinite(C)||!isfinite(z))return I(1);
 if(!(z>=0&&theta>=0&&theta<=1))return {0,1};
 double l=0,h=1;
 for(int i=0;i<42;i++){double m=(l+h)*.5;if(signFast(m,C,z,theta)>0)l=m;else h=m;}
 double mid=(l+h)*.5,eps=1e-12;
 for(int i=0;i<12;i++,eps*=10){double a=max(0.,mid-eps),b=min(1.,mid+eps);
  if((a==0||signI(a,C,z,theta).l>=0)&&(b==1||signI(b,C,z,theta).h<=0))return {a,b};}
 return {0,1};
}
void root_range(Params &p){
 double l=0,h=1;
 if(p.C.l>0&&isfinite(p.C.l)&&isfinite(p.z.l))l=root(p.C.l,p.z.l,p.theta.l).l;
 if(isfinite(p.C.h)&&isfinite(p.z.h))h=root(p.C.h,p.z.h,p.theta.h).h;
 p.h=clip01({l,h}); assert(p.h.l<=p.h.h);
}
constexpr int W[10]={1,-2,2,-2,2,-2,4,-4,1,-1};
// Arguments of log equation: s, 1-s, 1-w, w, X, X+Y,
// 1-h, h, B+Z, B.  B=t+Y(1-h).
struct LogD {I l1,l2,l3,l4;};
// Kappa coefficient enclosure. All jet entries are Taylor coefficients, not raw derivatives.
struct J {array<I,5> a{}; J(I v=I(0)){a[0]=v;} J(I v,I d){a[0]=v;a[1]=d;}};
J operator+(J a,J b){J c;for(int i=0;i<5;i++)c.a[i]=a.a[i]+b.a[i];return c;}
J operator-(J a,J b){J c;for(int i=0;i<5;i++)c.a[i]=a.a[i]-b.a[i];return c;}
J operator*(J a,J b){J c;for(int i=0;i<5;i++)for(int j=0;j<=i;j++)c.a[i]=c.a[i]+a.a[j]*b.a[i-j];return c;}
J operator/(J a,J b){J c;c.a[0]=a.a[0]/b.a[0];for(int i=1;i<5;i++){I z=a.a[i];for(int j=1;j<=i;j++)z=z-b.a[j]*c.a[i-j];c.a[i]=z/b.a[0];}return c;}
J Jsq(J a){J c=a*a;c.a[0]=sq(a.a[0]);return c;}
J Jcube(J a){return a*Jsq(a);}
J kc(I r,I s,I u,I om,I h,int dim,array<I,4> H){
 J R(r,I(dim==0)),S(s,I(dim==1)),U(u,I(dim==2)),W(om,I(dim==3)),hh(h),one(I(1));for(int i=1;i<5;i++)hh.a[i]=H[i-1];
 J Y=(one-R)*S,Z=(one-R)*(one-S),X=R*U+Z*W,T=R*(one-U),B=T+Y*(one-hh);
 // D = 2YZ+2BZ+4Y^2(1-2h)+2Z^2(1-2omega)-4XY.
 J D=J(I(2))*Y*Z+J(I(2))*B*Z+J(I(4))*Jsq(Y)*(one-J(I(2))*hh)+J(I(2))*Jsq(Z)*(one-J(I(2))*W)-J(I(4))*X*Y;
 J hf=hh*(one-hh),frac=Y*Z*hf/(B*(B+Z));frac.a[0]=intersect(frac.a[0],I(0,1));
 J den=J(I(6))*(J(I(-4))+frac);
 J g=J(I(120))*R*Jcube(one-R)*S*(one-S);
 return g*D*hf/den;
}
I krange(const Params&p){
 I Y=p.Y,Z=p.Z,X=p.X,t=p.t,h=p.h,B=pos(t+Y*comp(h));
 I D=I(2)*Y*Z+I(2)*B*Z+I(4)*sq(Y)*(I(1)-I(2)*h)+I(2)*sq(Z)*(I(1)-I(2)*p.w)-I(4)*X*Y;
 D=intersect(D,I(-6,7)); I hf=intersect(pos(h*comp(h)),I(0,.25));
 I frac=intersect(divpos(pos(Y*Z*hf),pos(B*(B+Z))),I(0,1));
 return D*hf/(I(6)*(I(-4)+frac));
}
struct Der {array<double,4> c2,c4;bool ok;};
Der derivatives(const Params&p){
 Der out{};out.ok=false;I r=p.r,s=p.s,u=p.u,w=p.w,h=p.h,a=comp(r),b=comp(s),v=comp(h),Y=p.Y,Z=p.Z,X=p.X,t=p.t,B=pos(t+Y*v);
 I A[10]={s,b,comp(w),w,X,X+Y,v,h,B+Z,B};
 LogD L[10];for(int j=0;j<10;j++){if(A[j].l<=0||!A[j].finite())return out;I q=I(1)/A[j];L[j]={q,-sq(q)/I(2),cube(q)/I(3),-fourth(q)/I(4)};}
 I fe=-I(4)/h-I(4)/v+Y*Z/(B*(B+Z));
 fe=intersect(fe,I(-inf,-13));if(!fe.finite()||fe.h>=0)return out;
 I sg[10]={0,0,0,0,0,0,-1,1,-Y,-Y};
 for(int dim=0;dim<4;dim++){
  I sp(0),wp(0),Yp,Zp,Xp,tp;
  if(dim==0){Yp=-s;Zp=-b;Xp=u-b*w;tp=comp(u);}
  if(dim==1){sp=I(1);Yp=a;Zp=-a;Xp=-a*w;tp=I(0);}
  if(dim==2){Yp=I(0);Zp=I(0);Xp=r;tp=-r;}
  if(dim==3){wp=I(1);Yp=I(0);Zp=I(0);Xp=Z;tp=I(0);}
  I base[10]={sp,-sp,-wp,wp,Xp,Xp+Yp,0,0,tp+Yp*v+Zp,tp+Yp*v};
  I tau[10]={0,0,0,0,0,0,0,0,-Yp,-Yp};
  I f1(0);for(int j=0;j<10;j++)f1=f1+I(W[j])*L[j].l1*base[j];
  I h1=-f1/fe,xx[10],x2[10],x3[10];I f2(0),f3(0),f4(0);
  for(int j=0;j<10;j++){xx[j]=base[j]+sg[j]*h1;f2=f2+I(W[j])*(L[j].l1*tau[j]*h1+L[j].l2*sq(xx[j]));}
  I h2=-f2/fe;
  for(int j=0;j<10;j++){x2[j]=sg[j]*h2+tau[j]*h1;f3=f3+I(W[j])*(L[j].l1*tau[j]*h2+I(2)*L[j].l2*xx[j]*x2[j]+L[j].l3*cube(xx[j]));}
  I h3=-f3/fe;
  for(int j=0;j<10;j++){x3[j]=sg[j]*h3+tau[j]*h2;f4=f4+I(W[j])*(L[j].l1*tau[j]*h3+L[j].l2*(I(2)*xx[j]*x3[j]+sq(x2[j]))+I(3)*L[j].l3*sq(xx[j])*x2[j]+L[j].l4*fourth(xx[j]));}
  I h4=-f4/fe;J K=kc(r,s,u,w,h,dim,{h1,h2,h3,h4});
  if(!K.a[2].finite()||!K.a[4].finite())return out;
  out.c2[dim]=mag(K.a[2]);out.c4[dim]=mag(K.a[4]);
 }
 out.ok=true;return out;
}
inline I density(I r,I s){return I(120)*r*cube(comp(r))*s*comp(s);}
I evaluate(I r,I s,I u,I w){Params p=params(r,s,u,w);root_range(p);return density(r,s)*krange(p);}
// Positive factored integrals of x(1-x)^p.  Use x=l+h*t and 1-x=(1-l)*(1-t)+(1-h)*t.
// Expand product in Bernstein basis; integral of t^j(1-t)^(p+1-j) is j!(p+1-j)!/(p+2)!.
I mass1(double l,double h,int p){
 const int choose[4][4]={{1,0,0,0},{1,1,0,0},{1,2,1,0},{1,3,3,1}};
 const int fac[]={1,1,2,6,24,120};I a(l),b(h),c=comp(a),d=comp(b),sum(0);
 for(int j=0;j<=p;j++){I m(choose[p][j]);for(int i=0;i<j;i++)m=m*d;for(int i=j;i<p;i++)m=m*c;
  I f0=I(fac[j]*fac[p+1-j])/I(fac[p+2]);I f1=I(fac[j+1]*fac[p-j])/I(fac[p+2]);sum=sum+m*(a*f0+b*f1);}
 return (I(h)-I(l))*sum;
}
inline I mass(const Box &b){return I(120)*mass1(b.lo[0],b.hi[0],3)*mass1(b.lo[1],b.hi[1],1)*(I(b.hi[2])-I(b.lo[2]))*(I(b.hi[3])-I(b.lo[3]));}
Box assess(Box b){
 I r(b.lo[0],b.hi[0]),s(b.lo[1],b.hi[1]),u(b.lo[2],b.hi[2]),w(b.lo[3],b.hi[3]);
 Params p=params(r,s,u,w);root_range(p);I m=mass(b),cr=m*krange(p);I chosen=cr;b.mode=0;
 double scores[4];I vol(1);
 for(int j=0;j<4;j++){double h=b.hi[j]-b.lo[j],mid=(b.hi[j]+b.lo[j])*.5;vol=vol*(I(b.hi[j])-I(b.lo[j]));scores[j]=h/max(.02,min(mid,1-mid));}
 b.axis=max_element(scores,scores+4)-scores;
 Der der=derivatives(p);
 if(der.ok){I er2(0),er4(0);double err2[4],err4[4];
  for(int j=0;j<4;j++){I h=I(b.hi[j])-I(b.lo[j]);I v2=sq(h)*I(der.c2[j])/I(12),v4=fourth(h)*I(der.c4[j])/I(180);err2[j]=v2.h;err4[j]=v4.h;er2=er2+v2;er4=er4+v4;}
  er2=er2*vol;er4=er4*vol;
  bool fourthQ=er4.h<er2.h;double er=fourthQ?er4.h:er2.h;
  if(isfinite(er)&&2*er<cr.width()){
   I mid[4],off[4];for(int j=0;j<4;j++){mid[j]=(I(b.lo[j])+I(b.hi[j]))/I(2);off[j]=(I(b.hi[j])-I(b.lo[j]))*I(0.28867513459481287,0.28867513459481292);}
   I q(0);
   if(fourthQ){for(int bits=0;bits<16;bits++){I a[4];for(int j=0;j<4;j++)a[j]=clip01(mid[j]+I((bits>>j)&1?1:-1)*off[j]);q=q+evaluate(a[0],a[1],a[2],a[3]);}q=q*vol/I(16);}
   else q=evaluate(mid[0],mid[1],mid[2],mid[3])*vol;
   I both=intersect(cr,q+I(-er,er));assert(both.l<=both.h);
   if(both.width()<chosen.width()){chosen=both;b.mode=fourthQ?2:1;b.axis=fourthQ?(max_element(err4,err4+4)-err4):(max_element(err2,err2+4)-err2);}
  }else{
   double *ee=fourthQ?err4:err2;
   if(isfinite(ee[0])&&isfinite(ee[1])&&isfinite(ee[2])&&isfinite(ee[3]))b.axis=max_element(ee,ee+4)-ee;
  }
 }
 b.low=chosen.l;b.high=chosen.h;assert(b.low<=b.high);return b;
}
struct Cmp {bool operator()(const Box&a,const Box&b)const{return a.high-a.low<b.high-b.low;}};
int main(int argc,char**argv){
 assert(numeric_limits<double>::is_iec559&&numeric_limits<double>::digits==53);
 int ns=argc>1?atoi(argv[1]):2000000;double target=argc>2?atof(argv[2]):-0.00001;assert(ns>0&&ns<=100000000);
 priority_queue<Box,vector<Box>,Cmp> q;uint64_t count=0,modes[3]={};long double low=0,high=0;
 Box initial=assess(Box{{0,0,0,0},{1,1,1,1},0,0,0,0});q.push(initial);low=initial.low;high=initial.high;
 for(int i=0;i<ns;){
  int nb=min({ns-i,(int)q.size(),256});vector<Box> parents(nb),children(2*nb);
  for(int j=0;j<nb;j++){Box b=q.top();q.pop();parents[j]=b;int ax=b.axis;double mid=(b.lo[ax]+b.hi[ax])*.5;assert(b.lo[ax]<mid&&mid<b.hi[ax]);Box a=b,c=b;a.hi[ax]=mid;c.lo[ax]=mid;children[2*j]=a;children[2*j+1]=c;}
  #pragma omp parallel for schedule(dynamic,8)
  for(int j=0;j<2*nb;j++)children[j]=assess(children[j]);
  for(int j=0;j<nb;j++){Box b=parents[j],a=children[2*j],c=children[2*j+1];q.push(a);q.push(c);count++;modes[a.mode]++;modes[c.mode]++;
   low=nextafterl(nextafterl(nextafterl(low-b.low,-numeric_limits<long double>::infinity())+a.low,-numeric_limits<long double>::infinity())+c.low,-numeric_limits<long double>::infinity());
   high=nextafterl(nextafterl(nextafterl(high-b.high,numeric_limits<long double>::infinity())+a.high,numeric_limits<long double>::infinity())+c.high,numeric_limits<long double>::infinity());
  }
  i+=nb;
  if(i/25000!=(i-nb)/25000||i==ns||high<target){printf("splits %llu lower %.15Lf upper %.15Lf width %.12Lf top %.8g modes %llu/%llu/%llu\n",(unsigned long long)count,low,high,high-low,q.top().high-q.top().low,(unsigned long long)modes[0],(unsigned long long)modes[1],(unsigned long long)modes[2]);fflush(stdout);}
  if(high<target)break;
 }
 constexpr uint64_t scale=UINT64_C(1)<<60;__int128 L=0,U=0;uint64_t n=q.size();
 while(!q.empty()){Box b=q.top();q.pop();assert(isfinite(b.low)&&isfinite(b.high)&&b.low<=b.high&&abs(b.low)<=1&&abs(b.high)<=1);L+=(int64_t)floor(ldexp(b.low,60));U+=(int64_t)ceil(ldexp(b.high,60));}
 assert(n==count+1&&L<=U&&L>=-(__int128)scale&&U<=(__int128)scale);
 printf("certificate: %llu leaves; %lld / 2^60 <= kappa <= %lld / 2^60\n",(unsigned long long)n,(long long)L,(long long)U);
 if(U>=0){fprintf(stderr,"INCONCLUSIVE: upper bound not below zero\n");return 2;}
 printf("PASS: integer upper numerator %lld < 0\n",(long long)U);
}
