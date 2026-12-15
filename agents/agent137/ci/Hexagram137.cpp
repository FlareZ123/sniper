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
// Hexagram S=pi. Reflection of complementary sine arguments is exact.
constexpr double PIlo=3.141592653589793, PIhi=3.1415926535897936;
I PI(PIlo,PIhi);
I sinpoint(double x){assert(x>=0&&x<=1);if(x==0||x==1)return I(0);if(x==.5)return I(1);if(x>.5)x=1-x;
 // Absolute binary64 error bound proved separately, including the Taylor tail.
 double y=PIlo*x,z=y*y,term=y,sum=y;
 for(int k=1;k<=10;k++){double v=-z/double((2*k)*(2*k+1));term=term*v;sum=sum+term;}
 constexpr double e=0x1p-39;return clip01({dn(sum-e),up(sum+e)});
}
I sinpi(I x){x=clip01(x);assert(x.l<=x.h);I a=sinpoint(x.l),b=sinpoint(x.h);return {min(a.l,b.l),x.l<=.5&&x.h>=.5?1:max(a.h,b.h)};}
I cospi(I x){x=clip01(x);I a=I(.5)-I(x.h),b=I(.5)-I(x.l);auto cs=[](I y){if(y.l>=0)return sinpi(y);if(y.h<=0)return -sinpi(-y);return I(-sinpi(I(-y.l)).h,sinpi(I(y.h)).h);};I p=cs(a),q=cs(b);return {p.l,q.h};}
I sinfast(I x){x=clip01(x);double a=sin(PIlo*x.l),b=sin(PIlo*x.h);return {max(0.,min(a,b)),x.l<=.5&&x.h>=.5?1:max(a,b)};}
struct Params {I r,s,u,w,Y,Z,X,t,x,z,v,C,h;};
Params params(I r,I s,I u,I om){Params p;p.r=r;p.s=s;p.u=u;p.w=om;I a=comp(r),b=comp(s);p.Y=pos(a*s);p.Z=pos(a*b);p.x=pos(r*u);p.t=pos(r*comp(u));p.z=pos(p.Z*om);p.v=pos(p.Z*comp(om));p.X=pos(p.x+p.z);
 I num=sinpi(r)*sq(sinpi(p.v))*sq(sinpi(p.X))*sinpi(p.Y);
 I den=sq(sinpi(p.t+p.v))*sq(sinpi(p.z))*sq(sinpi(p.Z));p.C=divpos(pos(num),pos(den));return p;
}
I signAt(const Params&p,double h,bool fast,bool lower){I H(h),y=p.Y*H,w=p.Y*comp(H),B=p.t+w;
 auto S=[fast](I x){return fast?sinfast(x):sinpi(x);};I a=S(w),b=S(p.x+y),c=S(y),d=S(B);
 if(fast){double C=lower?p.C.l:p.C.h;return I(lower?C*pow(a.l,4)*b.l-pow(c.h,4)*d.h:C*pow(a.h,4)*b.h-pow(c.l,4)*d.l);}
 return I(lower?p.C.l:p.C.h)*fourth(a)*b-fourth(c)*d;
}
void root_range(Params&p){double l=0,h=1;
 if(p.C.l>0&&isfinite(p.C.l)){double a=0,b=1;for(int j=0;j<20;j++){double m=(a+b)*.5;if(signAt(p,m,true,true).l>0)a=m;else b=m;}double m=(a+b)*.5,eps=1e-6;for(int j=0;j<9;j++,eps*=10){double q=max(0.,m-eps);if(q==0||signAt(p,q,false,true).l>=0){l=q;break;}}}
 if(isfinite(p.C.h)){double a=0,b=1;for(int j=0;j<20;j++){double m=(a+b)*.5;if(signAt(p,m,true,false).h>0)a=m;else b=m;}double m=(a+b)*.5,eps=1e-6;for(int j=0;j<9;j++,eps*=10){double q=min(1.,m+eps);if(q==1||signAt(p,q,false,false).h<=0){h=q;break;}}}
 p.h={l,h};assert(l<=h);
}
constexpr int W[11]={1,1,4,2,2,1,-2,-4,-2,-2,-1};
struct LogD{I l1,l2,l3,l4;};struct Der{array<double,4> c2,c4;bool ok;};
Der derivatives(const Params&p){Der out{};out.ok=false;I r=p.r,s=p.s,u=p.u,w=p.w,h=p.h,a=comp(r),b=comp(s),v=comp(h),Y=p.Y,Z=p.Z,X=p.X,t=p.t,B=pos(t+Y*v);
 I A[11]={r,p.x+Y*h,Y*v,p.v,X,Y,t+p.v,Y*h,p.z,Z,B};
 LogD L[11];for(int j=0;j<11;j++){I sn=sinpi(A[j]),cs=cospi(A[j]);if(sn.l<=0)return out;I q=PI/sn;L[j]={q*cs,-sq(q)/I(2),cube(q)*cs/I(3),-fourth(q)*(I(1)+I(2)*sq(cs))/I(12)};}
 I sg[11]={0,Y,-Y,0,0,0,0,Y,0,0,-Y};I fe(0);for(int j=0;j<11;j++)fe=fe+I(W[j])*L[j].l1*sg[j];
 I alt=-I(3)*PI*Y*sinpi(Y)/(sinpi(Y*h)*sinpi(Y*v));fe=intersect(fe,I(-inf,alt.h));if(!fe.finite()||fe.h>=0)return out;
 I g=I(120)*r*cube(a)*s*b;
 for(int dim=0;dim<4;dim++){I rp(0),sp(0),Yp,Zp,Xp,tp,xp,zp,vp,g1,g2,g3,g4;
  if(dim==0){rp=I(1);Yp=-s;Zp=-b;xp=u;tp=comp(u);zp=-b*w;vp=-b*comp(w);Xp=xp+zp;I c=I(120)*s*b;g1=c*(cube(a)-I(3)*r*sq(a));g2=c*(I(3)*r*a-I(3)*sq(a));g3=c*(I(3)*a-r);g4=-c;}
  if(dim==1){sp=I(1);Yp=a;Zp=-a;zp=-a*w;vp=-a*comp(w);Xp=zp;I c=I(120)*r*cube(a);g1=c*(I(1)-I(2)*s);g2=-c;}
  if(dim==2){xp=r;tp=-r;Xp=r;}
  if(dim==3){zp=Z;vp=-Z;Xp=Z;}
  I base[11]={rp,xp+Yp*h,Yp*v,vp,Xp,Yp,tp+vp,Yp*h,zp,Zp,tp+Yp*v};
  I tau[11]={0,Yp,-Yp,0,0,0,0,Yp,0,0,-Yp};
  I f1(0);for(int j=0;j<11;j++)f1=f1+I(W[j])*L[j].l1*base[j];
  I h1=-f1/fe,xx[11],x2[11],x3[11],f2(0),f3(0),f4(0);
  for(int j=0;j<11;j++){xx[j]=base[j]+sg[j]*h1;f2=f2+I(W[j])*(L[j].l1*tau[j]*h1+L[j].l2*sq(xx[j]));}I h2=-f2/fe;
  for(int j=0;j<11;j++){x2[j]=sg[j]*h2+tau[j]*h1;f3=f3+I(W[j])*(L[j].l1*tau[j]*h2+I(2)*L[j].l2*xx[j]*x2[j]+L[j].l3*cube(xx[j]));}I h3=-f3/fe;
  for(int j=0;j<11;j++){x3[j]=sg[j]*h3+tau[j]*h2;f4=f4+I(W[j])*(L[j].l1*tau[j]*h3+L[j].l2*(I(2)*xx[j]*x3[j]+sq(x2[j]))+I(3)*L[j].l3*sq(xx[j])*x2[j]+L[j].l4*fourth(xx[j]));}I h4=-f4/fe;
  I c2=g*h2+g1*h1+g2*h,c4=g*h4+g1*h3+g2*h2+g3*h1+g4*h;if(!c2.finite()||!c4.finite())return out;out.c2[dim]=mag(c2);out.c4[dim]=mag(c4);
 }
 out.ok=true;return out;
}
inline I density(I r,I s){return I(120)*r*cube(comp(r))*s*comp(s);}
I evaluate(I r,I s,I u,I w){Params p=params(r,s,u,w);root_range(p);return density(r,s)*p.h;}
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
 Params p=params(r,s,u,w);root_range(p);I m=mass(b),cr=m*p.h;I chosen=cr;b.mode=0;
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
 b.low=max(0.,chosen.l);b.high=min(m.h,chosen.h);assert(b.low<=b.high);return b;
}
struct Cmp {bool operator()(const Box&a,const Box&b)const{return a.high-a.low<b.high-b.low;}};
int main(int argc,char**argv){
 assert(numeric_limits<double>::is_iec559&&numeric_limits<double>::digits==53);
 int ns=argc>1?atoi(argv[1]):2000000;double target=argc>2?atof(argv[2]):.4998;assert(ns>0&&ns<=400000000);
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
 constexpr uint64_t scale=UINT64_C(1)<<60;unsigned __int128 L=0,U=0;uint64_t n=q.size();
 while(!q.empty()){Box b=q.top();q.pop();assert(isfinite(b.low)&&isfinite(b.high)&&0<=b.low&&b.low<=b.high&&b.high<=1.00000000001);L+=(uint64_t)floor(ldexp(b.low,60));U+=(uint64_t)ceil(ldexp(b.high,60));}
 assert(n==count+1&&L<=U&&U<2*(unsigned __int128)scale);
 printf("certificate: %llu leaves; %llu / 2^60 <= probability <= %llu / 2^60\n",(unsigned long long)n,(unsigned long long)L,(unsigned long long)U);
 if(U>=scale/2){fprintf(stderr,"INCONCLUSIVE: upper bound not below 1/2\n");return 2;}
 printf("PASS: integer upper numerator %llu < %llu (1/2)\n",(unsigned long long)U,(unsigned long long)(scale/2));
}
