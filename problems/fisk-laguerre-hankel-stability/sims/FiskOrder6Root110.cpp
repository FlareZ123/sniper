
// Fisk order six: rigorous compact positive-real multiplier certificate.
// Root brackets and outward interval method adapted from Agent38 order-four checker.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cfenv>
#include <limits>
#include <vector>
#include <map>
#include <utility>
#include <chrono>
using namespace std;
#ifdef NDEBUG
#error Assertions must be enabled.
#endif
static_assert(numeric_limits<double>::is_iec559 && numeric_limits<double>::digits==53 && numeric_limits<double>::radix==2);
constexpr double INF=numeric_limits<double>::infinity();
double dn(double x){return nextafter(x,-INF);} double up(double x){return nextafter(x,INF);}
struct I {double l,h; I(double x=0):l(x),h(x){} I(double a,double b):l(a),h(b){} bool ok()const{return isfinite(l)&&isfinite(h)&&l<=h;}};
I operator+(I a,I b){return {dn(a.l+b.l),up(a.h+b.h)};}
I operator-(I a,I b){return {dn(a.l-b.h),up(a.h-b.l)};}
I operator-(I a){return {-a.h,-a.l};}
I operator*(I a,I b){double p=a.l*b.l,q=a.l*b.h,r=a.h*b.l,s=a.h*b.h;return {dn(min(min(p,q),min(r,s))),up(max(max(p,q),max(r,s)))};}
I operator*(double b,I a){return b>=0?I(dn(a.l*b),up(a.h*b)):I(dn(a.h*b),up(a.l*b));}
I operator*(I a,double b){return b*a;}
I inv(I a){assert(a.l>0||a.h<0);return {dn(1/a.h),up(1/a.l)};}
I operator/(I a,I b){return a*inv(b);}
I operator/(I a,double b){assert(b>0);return {dn(a.l/b),up(a.h/b)};}
I sq(I a){if(a.l>=0)return {max(0.,dn(a.l*a.l)),up(a.h*a.h)};if(a.h<=0)return {max(0.,dn(a.h*a.h)),up(a.l*a.l)};return {0,up(max(a.l*a.l,a.h*a.h))};}
I hull(I a,I b){return {min(a.l,b.l),max(a.h,b.h)};}
struct Z{I r,i;}; Z operator+(Z a,Z b){return {a.r+b.r,a.i+b.i};}
Z operator-(Z a,Z b){return {a.r-b.r,a.i-b.i};}
Z operator*(Z a,Z b){return {a.r*b.r-a.i*b.i,a.r*b.i+a.i*b.r};}
Z pow5(Z a){Z b=a*a;return b*b*a;}
constexpr int KMAX=3000, DM=6000;
struct Roots{vector<I> b;};
map<int,Roots> cache;
uint64_t rootCount=0;
int guessCount(const vector<double>&d,const vector<double>&e,double x){double p=d[0]-x;if(abs(p)<1e-200)p=-1e-200;int k=p<0;for(size_t j=1;j<d.size();j++){if(abs(p)<1e-200)p=-1e-200;p=d[j]-x-e[j]/p;if(abs(p)<1e-200)p=-1e-200;k+=p<0;}return k;}
int verifiedCount(const vector<double>&d,const vector<double>&e,double x){I p=I(d[0])-I(x);int k=0;for(size_t j=0;j<d.size();j++){if(!p.ok()||(p.l<=0&&p.h>=0))return -1;k+=p.h<0;if(j+1<d.size())p=I(d[j+1])-I(x)-inv(p)*e[j+1];}return k;}
Roots& roots(int n){
 auto it=cache.find(n);if(it!=cache.end())return it->second;
 assert(n>=2&&n<=DM);vector<double>d(n),e(n);
 for(int j=0;j<n;j++){
  uint64_t a=uint64_t(2*n+6)*(2*j+6),b=uint64_t(2*n+6)*(2*n+6)*j*(j+5);
  assert(a<(1ULL<<53)&&b<(1ULL<<53));d[j]=double(a)*.5;e[j]=double(b)*.25;
 }
 Roots z;int K=min(n,KMAX);double bound=double(2*n+6)*(2*n+6);
 for(int i=1;i<=K;i++){
  double lo=i==1?0:z.b.back().l,hi=bound;
  for(int t=0;t<45;t++){double mid=(lo+hi)*.5;if(guessCount(d,e,mid)<i)lo=mid;else hi=mid;}
  double m=(lo+hi)*.5,w=max(1e-8*m,1e-5);bool ok=false;
  for(int t=0;t<24;t++){lo=max(0.,m-w);hi=m+w;if(verifiedCount(d,e,lo)==i-1&&verifiedCount(d,e,hi)==i){ok=true;break;}w*=2;}
  if(!ok){fprintf(stderr,"ROOT FAIL N=%d i=%d approx %.17g w %.17g\n",n,i,m,w);exit(2);}
  assert(lo>0&&hi>lo);z.b.emplace_back(lo,hi);rootCount++;
 }
 return cache.emplace(n,move(z)).first->second;
}
struct Box{int A,B;double yl,yh;int dep;}; // B=0 means N>=A
Z scale(Z a,I b){return {a.r*b,a.i*b};}
Z neg(Z a){return {I(0)-a.r,I(0)-a.i};}
Z pow7(Z a){Z b=a*a;return b*b*b*a;}
Z divide(Z a,Z b){I d=sq(b.r)+sq(b.i);return scale(a*Z{b.r,I(0)-b.i},inv(d));}
Z zsq(Z a){return {sq(a.r)-sq(a.i),2*a.r*a.i};}
// Well-scaled raw inverse moments for the hard edge.
Z evalraw(Box box){
 int A=box.A,B=box.B; I Y(box.yl,box.yh),h(B?dn(1./(B+3.)):0.,up(1./(A+3.))),z=Y*sq(h)/4.,c=Y+I(20);
 int K=min(KMAX,int(ceil(3*sqrt(box.yh)+16))),L=B?min(B,K):K;
 auto &ra=roots(A);auto &rb=roots(B?B:A);array<Z,5> g{}; I seen(0);
 for(int i=0;i<L;i++){
  I b;
  if(B){b.l=rb.b[i].l;b.h=i<A?ra.b[i].h:INF;}
  else{I at=ra.b[i],fac=I(1)-I(at.h)/(double(2*A+6)*(2*A+6));b={(I(at.l)*fac).l,at.h};}
  assert(b.l>0&&b.h>=b.l);
  I u(isfinite(b.h)?max(0.,dn(1./b.h)):0.,up(1./b.l)),a=Y*u,d=I(1)+sq(a);seen=seen+u;
  Z t{c*u/d,I(0)-c*u*a/d},f=scale(zsq(Z{inv(d),I(0)-a/d}),c*u);
  Z pw{I(1),I(0)};for(int j=0;j<5;j++){g[j]=g[j]+f*pw;pw=pw*t;}
 }
 if(!B||B>K){
  I tail=(I(1)-3*h)/6.-seen;tail.l=max(0.,tail.l);tail.h=max(0.,tail.h);
  g[0].r=g[0].r+c*tail;
  I err=2*c*Y*I(16)/(I(81)*I(3)*I(K)*I(K)*I(K));g[0].r=g[0].r+I(-err.h,err.h);g[0].i=g[0].i+I(-err.h,err.h);
  I X=4*c/I(9),xp=sq(X),kp=I(K)*I(K)*I(K);
  for(int j=1;j<5;j++){
   I E=xp/(double(2*j+1)*kp);g[j].r=g[j].r+I(-E.h,E.h);g[j].i=g[j].i+I(-E.h,E.h);xp=xp*X;kp=kp*sq(I(K));
  }
 }
 g[0].r=g[0].r+c*h;
 Z det=g[0]*(g[2]*g[4]-zsq(g[3]))-g[1]*(g[1]*g[4]-g[2]*g[3])+g[2]*(g[1]*g[3]-zsq(g[2]));
 I den=I(12)+Y; Z m1{I(12)/den,Y/den},m2{I(1),z};return pow7(m1)*pow5(m2)*det;
}
Z eval(Box box){
 if(box.yh<=128)return evalraw(box);
 int A=box.A,B=box.B; I Y(box.yl,box.yh),h(B?dn(1./(B+3.)):0.,up(1./(A+3.))),z=Y*sq(h)/4.;
 int K=min(KMAX,int(ceil(3*sqrt(box.yh)+16))),L=B?min(B,K):K;
 auto &ra=roots(A);auto &rb=roots(B?B:A);
 array<Z,5> g{}; I seen(0);
 Z xi0{I(-1),I(0)-2*z};
 for(int i=0;i<L;i++){
  I b;
  if(B){b.l=rb.b[i].l;b.h=i<A?ra.b[i].h:INF;}
  else{I at=ra.b[i],fac=I(1)-I(at.h)/(double(2*A+6)*(2*A+6));b={(I(at.l)*fac).l,at.h};}
  assert(b.l>0&&b.h>=b.l);
  I u(isfinite(b.h)?max(0.,dn(Y.l/b.h)):0.,up(Y.h/b.l));seen=seen+u;
  // Stable reciprocal form when t>=1; direct form otherwise.
  Z f,xi;
  if(u.h<=1.){I a=sq(u),d=I(1)+a; f={u*(I(1)-a)/sq(d),I(0)-2*a/sq(d)};xi={(a-I(1)-2*z*u)/d,(2*u-2*z)/d};}
  else {I t(max(0.,dn(b.l/Y.h)),isfinite(b.h)?up(b.h/Y.l):INF);if(!isfinite(t.h))return {I(-INF,INF),I(-INF,INF)}; I a=sq(t),d=I(1)+a;f={t*(a-I(1))/sq(d),I(0)-2*a/sq(d)};xi={(I(1)-a-2*z*t)/d,(2*t-2*z*a)/d};}
  // xi lies in the unit disk; clip components before complex products.
  xi.r={max(-1.,xi.r.l),min(1.,xi.r.h)};xi.i={max(-1.,xi.i.l),min(1.,xi.i.h)};
  Z pw{I(1),I(0)};
  for(int j=0;j<5;j++){g[j]=g[j]+f*pw;pw=pw*xi;}
 }
 // Tail leading term f~u, xi~xi0; exact inverse first sum, residual bound.
 I y=Y*h;Z pw{I(1),I(0)};
 if(!B||B>K){
  I total=Y*(I(1)-3*h)/6.;I tail=total-seen;tail.l=max(0.,tail.l);tail.h=max(0.,tail.h);
  I err=sq(4*Y/I(9))/(3.*double(K)*double(K)*double(K));
  I R=I(1)+2*z,W2=I(1)+z;I Rj(1);
  for(int j=0;j<5;j++){
   // |f-u|<=2u^2, |xi^j-xi0^j|<=2j W^2 R^(j-1)u, R>=1.
   I E=err*(2*Rj+2*j*W2*Rj);
   g[j]=g[j]+scale(pw,tail);g[j].r=g[j].r+I(-E.h,E.h);g[j].i=g[j].i+I(-E.h,E.h);
   pw=pw*xi0;Rj=Rj*R;
  }
 }
 pw={I(1),I(0)};for(int j=0;j<5;j++){g[j]=g[j]+scale(pw,y);pw=pw*xi0;}
 // Monomial centered determinant. Its ratio to y^9 J is -64(1+iz)^6.
 Z det=g[0]*(g[2]*g[4]-zsq(g[3]))-g[1]*(g[1]*g[4]-g[2]*g[3])+g[2]*(g[1]*g[3]-zsq(g[2]));
 I den=I(12)+Y;Z m1{I(12)/den,Y/den};
 return neg(divide(pow7(m1)*det,Z{I(1),z}));
}
int main(int argc,char**argv){
 assert(fegetround()==FE_TONEAREST&&nextafter(0.,1.)>0);
 int A=argc>1?atoi(argv[1]):497,B=argc>2?atoi(argv[2]):6000;
 double yl=argc>3?atof(argv[3]):1,yh=argc>4?atof(argv[4]):1000000;
 assert(A>=2&&A<=DM&&(!B?A==DM:B>=A&&B<=DM)&&yl>=1&&yh>=yl);
 vector<Box> todo{{A,B,yl,yh,0}};uint64_t good=0,bad=0,analytic=0;int md=0;double worst=INF;auto start=chrono::steady_clock::now();
 while(!todo.empty()){
  Box box=todo.back();todo.pop_back();
  if((box.A>=497&&box.yl>=1000000)||(box.B&&box.yl>=6.*double(2*box.B+6)*(2*box.B+6))){analytic++;continue;}
  Z r=eval(box);double m=r.r.l;
  if(m>0&&r.r.ok()&&r.i.ok()){
   good++;worst=min(worst,m);md=max(md,box.dep);
   if(good%5000==0)fprintf(stderr,"good %llu splits %llu pending %zu roots %llu depth %d time %.1f N %d-%d Y %.8g\n",(unsigned long long)good,(unsigned long long)bad,todo.size(),(unsigned long long)rootCount,md,chrono::duration<double>(chrono::steady_clock::now()-start).count(),box.A,box.B,box.yl);
   continue;
  }
  bad++;double mid=(box.yl+box.yh)*.5;
  if(box.dep>=60||mid<=box.yl||mid>=box.yh){fprintf(stderr,"FAIL N %d-%d Y %.17g %.17g re %.17g %.17g im %.17g %.17g\n",box.A,box.B,box.yl,box.yh,r.r.l,r.r.h,r.i.l,r.i.h);return 1;}
  bool splitY=!box.B||box.A==box.B||(box.yh-box.yl)/(box.yh+box.yl)>.05;
  if(!splitY)splitY=eval({box.A,box.B,mid,mid,box.dep}).r.l>0;
  if(splitY){
   if(!box.B&&(box.yh-box.yl)/(box.yh+box.yl)<1e-7){fprintf(stderr,"TAIL FAIL Y %.17g %.17g re %.17g %.17g\n",box.yl,box.yh,r.r.l,r.r.h);return 3;}
   todo.push_back({box.A,box.B,mid,box.yh,box.dep+1});todo.push_back({box.A,box.B,box.yl,mid,box.dep+1});
  }else{int m=(box.A+box.B)/2;todo.push_back({m+1,box.B,box.yl,box.yh,box.dep+1});todo.push_back({box.A,m,box.yl,box.yh,box.dep+1});}
 }
 assert(good+analytic==bad+1);
 printf("PASS N=%d..%d Y=[%.17g,%.17g] leaves %llu analytic %llu splits %llu root brackets %llu cache %zu depth %d min margin %.17g time %.1f\n",A,B,yl,yh,(unsigned long long)good,(unsigned long long)analytic,(unsigned long long)bad,(unsigned long long)rootCount,cache.size(),md,worst,chrono::duration<double>(chrono::steady_clock::now()-start).count());
}
