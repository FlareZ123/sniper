
// Fisk order five: rigorous compact positive-real multiplier certificate.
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
constexpr int KMAX=1600, DM=6000;
struct Roots{vector<I> b;};
map<int,Roots> cache;
uint64_t rootCount=0;
int guessCount(const vector<double>&d,const vector<double>&e,double x){double p=d[0]-x;int k=p<0;for(size_t j=1;j<d.size();j++){if(abs(p)<1e-200)p=-1e-200;p=d[j]-x-e[j]/p;k+=p<0;}return k;}
int verifiedCount(const vector<double>&d,const vector<double>&e,double x){I p=I(d[0])-I(x);int k=0;for(size_t j=0;j<d.size();j++){if(!p.ok()||(p.l<=0&&p.h>=0))return -1;k+=p.h<0;if(j+1<d.size())p=I(d[j+1])-I(x)-inv(p)*e[j+1];}return k;}
Roots& roots(int n){
 auto it=cache.find(n);if(it!=cache.end())return it->second;
 assert(n>=2&&n<=DM);vector<double>d(n),e(n);
 for(int j=0;j<n;j++){
  uint64_t a=uint64_t(2*n+5)*(2*j+5),b=uint64_t(2*n+5)*(2*n+5)*j*(j+4);
  assert(a<(1ULL<<53)&&b<(1ULL<<53));d[j]=double(a)*.5;e[j]=double(b)*.25;
 }
 Roots z;int K=min(n,KMAX);double bound=double(2*n+5)*(2*n+5);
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
struct Crit{I x,val;};array<vector<Crit>,6> crit;
array<I,6> values(I x){
 I a=sq(x),b=I(1)+a,b2=sq(b),b3=b2*b,b4=sq(b2),b5=b4*b,a2=sq(a);
 return {a*(a-I(3))/b3,x*(I(1)-3*a)/b3,x*(a2-6*a+I(1))/b4,4*a*(I(1)-a)/b4,a*(a2-10*a+I(5))/b5,-x*(5*a2-10*a+I(1))/b5};
}
I derivativeNum(int j,I x){I a=sq(x);switch(j){
 case 0:return sq(a)-8*a+I(3);
 case 1:return 9*sq(a)-14*a+I(1);
 case 2:return ((3*a-I(35))*a+I(25))*a-I(1);
 case 3:return 2*sq(a)-5*a+I(1);
 case 4:return ((2*a-I(33))*a+I(40))*a-I(5);
 default:return ((25*a-I(95))*a+I(39))*a-I(1);
}}
void initCrit(){
 const vector<vector<double>> approximations={{.628051530159756,2.757816396257008},{.273951471708898,1.216760513290962},{.206209024119312,.847837406538036,3.302319826593618},{.468213192462136,1.510223959022110},{.375951854990738,1.07893078706725,3.89802110813262},{.165726394879534,.660735561843309,1.82646195672284}};
 for(int j=0;j<6;j++)for(double x:approximations[j]){
  double l=ldexp(floor(ldexp(x,24)),-24),h=l+ldexp(1.,-24);
  I a=derivativeNum(j,I(l)),b=derivativeNum(j,I(h));
  assert((a.h<0&&b.l>0)||(a.l>0&&b.h<0));
  assert(l>0&&h>l&&(crit[j].empty()||crit[j].back().x.h<l));
  crit[j].push_back({I(l,h),values(I(l,h))[j]});
 }
 assert(crit[0].size()==2&&crit[1].size()==2&&crit[2].size()==3&&crit[3].size()==2&&crit[4].size()==3&&crit[5].size()==3);
}
array<I,6> ranges(I x){
 assert(x.l>=0&&x.h>=x.l);auto a=values(I(x.l));array<I,6>b;
 if(isfinite(x.h))b=values(I(x.h));else b.fill(I(0));
 for(int j=0;j<6;j++){a[j]=hull(a[j],b[j]);for(auto c:crit[j])if(c.x.h>=x.l&&c.x.l<=x.h)a[j]=hull(a[j],c.val);}
 return a;
}
struct Box{int A,B;double yl,yh;int dep;}; // B=0 means N>=A
Z eval(Box box){
 int A=box.A,B=box.B;I Y(box.yl,box.yh),h(B?dn(1./(B+2.5)):0.,up(1./(A+2.5)));
 int K=min(KMAX,int(ceil(3*sqrt(box.yh)+16))),L=B?min(B,K):K;
 auto &ra=roots(A);auto &rb=roots(B?B:A);array<I,6> U{};
 for(int i=0;i<L;i++){
  I b;
  if(B){b.l=rb.b[i].l;b.h=i<A?ra.b[i].h:INF;}
  else{I at=ra.b[i],fac=I(1)-I(at.h)/(double(2*A+5)*(2*A+5));b={(I(at.l)*fac).l,at.h};}
  assert(b.l>0&&b.h>=b.l);
  I t(max(0.,dn(b.l/Y.h)),isfinite(b.h)?up(b.h/Y.l):INF);
  auto f=ranges(t);for(int j=0;j<6;j++)U[j]=U[j]+f[j];
 }
 if(!B||B>K){
  I X=4*Y/I(9);I xp=sq(X),kp=I(K)*I(K)*I(K);
  for(int j=0;j<3;j++){
   I e=xp/(double(2*j+3)*kp);
   for(int a=2*j;a<2*j+2;a++)U[a]=U[a]+I(-e.h,e.h);
   xp=xp*X;kp=kp*sq(I(K));
  }
 }
 Z U3{U[0],U[1]},U4{U[2],U[3]},U5{U[4],U[5]};
 I z=Y*sq(h)/4.,den=I(10)+Y;
 Z m1{I(10)/den,Y/den},m2{I(1),z};
 return pow5(m1)*pow5(m2)*(U3*U5-U4*U4);
}
int main(int argc,char**argv){
 assert(fegetround()==FE_TONEAREST&&nextafter(0.,1.)>0);initCrit();
 int A=argc>1?atoi(argv[1]):450,B=argc>2?atoi(argv[2]):6000;
 double yl=argc>3?atof(argv[3]):1,yh=argc>4?atof(argv[4]):62500;
 assert(A>=2&&A<=DM&&(!B?A==DM:B>=A&&B<=DM)&&yl>=1&&yh>=yl);
 vector<Box> todo{{A,B,yl,yh,0}};uint64_t good=0,bad=0,analytic=0;int md=0;double worst=INF;auto start=chrono::steady_clock::now();
 while(!todo.empty()){
  Box box=todo.back();todo.pop_back();
  if((box.A>=450&&box.yl>=62500)||(box.B&&box.yl>=3.5*double(2*box.B+5)*(2*box.B+5))){analytic++;continue;}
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
