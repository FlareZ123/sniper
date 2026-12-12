// Rigorous m=6 compact certificate. IEEE binary64 nearest, gradual underflow,
// no fast-math, excess precision or contraction. Approximate basis and root
// guesses affect efficiency only; every accepted rank and box is enclosed.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <complex>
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
I sqrtI(I a){assert(a.h>=0);return {max(0.,dn(sqrt(max(0.,a.l)))),up(sqrt(a.h))};}
I hull(I a,I b){return {min(a.l,b.l),max(a.h,b.h)};}
struct Z{I r,i;}; Z operator+(Z a,Z b){return {a.r+b.r,a.i+b.i};}
Z operator-(Z a,Z b){return {a.r-b.r,a.i-b.i};}
Z operator-(Z a){return {-a.r,-a.i};}
Z operator*(Z a,Z b){return {a.r*b.r-a.i*b.i,a.r*b.i+a.i*b.r};}
Z operator*(I b,Z a){return {b*a.r,b*a.i};}
Z operator*(double b,Z a){return {b*a.r,b*a.i};}
Z conjZ(Z a){return {a.r,-a.i};}
Z pow3(Z a){return a*a*a;}
Z pow6(Z a){Z b=pow3(a);return b*b;}
Z pow7(Z a){return pow6(a)*a;}
Z pow8(Z a){Z b=a*a;b=b*b;return b*b;}
I mag(Z a){return sqrtI(sq(a.r)+sq(a.i));}
constexpr int KMAX=3200, DM=8000;
struct Roots{vector<I> b;vector<double>d,e;};
map<int,Roots> cache;
uint64_t rootCount=0;
int guessCount(const vector<double>&d,const vector<double>&e,double x){double p=d[0]-x;int k=p<0;for(size_t j=1;j<d.size();j++){if(abs(p)<1e-200)p=-1e-200;p=d[j]-x-e[j]/p;k+=p<0;}return k;}
int verifiedCount(const vector<double>&d,const vector<double>&e,double x){I p=I(d[0])-I(x);int k=0;for(size_t j=0;j<d.size();j++){if(!p.ok()||(p.l<=0&&p.h>=0))return -1;k+=p.h<0;if(j+1<d.size())p=I(d[j+1])-I(x)-inv(p)*e[j+1];}return k;}
Roots& roots(int n,int wanted){
 assert(n>=2&&n<=DM);int K=min(n,wanted);assert(K<=KMAX);
 auto it=cache.find(n);if(it==cache.end()){
  Roots z;z.d.resize(n);z.e.resize(n);
  for(int j=0;j<n;j++){
   uint64_t a=uint64_t(n+3)*(2*j+6),b=uint64_t(n+3)*(n+3)*j*(j+5);
   assert(a<(1ULL<<53)&&b<(1ULL<<53));z.d[j]=double(a);z.e[j]=double(b);
  }
  it=cache.emplace(n,move(z)).first;
 }
 auto &z=it->second;auto &d=z.d;auto &e=z.e;double bound=4.*double(n+3)*(n+3);
 for(int i=int(z.b.size())+1;i<=K;i++){
  double lo=i==1?0:z.b.back().l,hi=bound;
  for(int t=0;t<45;t++){double mid=(lo+hi)*.5;if(guessCount(d,e,mid)<i)lo=mid;else hi=mid;}
  double m=(lo+hi)*.5,w=max(1e-8*m,1e-5);bool ok=false;
  for(int t=0;t<24;t++){lo=max(0.,m-w);hi=m+w;if(verifiedCount(d,e,lo)==i-1&&verifiedCount(d,e,hi)==i){ok=true;break;}w*=2;}
  if(!ok){fprintf(stderr,"ROOT FAIL N=%d i=%d approx %.17g w %.17g\n",n,i,m,w);exit(2);}
  assert(lo>0&&hi>lo&&hi<bound);z.b.emplace_back(lo,hi);rootCount++;
 }
 return z;
}
// u=i/(t+i), g=t/(t+i)^2, with exact t>=0. Values at infinity are zero.
array<I,4> endpoint(double t){
 if(!isfinite(t))return {I(0),I(0),I(0),I(0)};
 if(t<=1){I x(t),a=sq(x),b=I(1)+a,b2=sq(b);return {inv(b),x/b,x*(a-I(1))/b2,-2*a/b2};}
 I x=inv(I(t)),a=sq(x),b=I(1)+a,b2=sq(b);return {a/b,x/b,x*(I(1)-a)/b2,-2*a/b2};
}
array<I,4> ranges(I t){
 assert(t.l>=0&&t.h>=t.l);
 auto a=endpoint(t.l),b=endpoint(t.h);for(int j=0;j<4;j++)a[j]=hull(a[j],b[j]);
 if(t.l<=1&&t.h>=1){a[1]=hull(a[1],I(.5));a[3]=hull(a[3],I(-.5));}
 // sqrt(2)-1 and sqrt(2)+1 are inside these exact dyadic intervals;
 // their g-real extrema are -1/4 and +1/4, respectively.
 if(t.l<=425./1024&&t.h>=424./1024)a[2]=hull(a[2],I(-.25));
 if(t.l<=2473./1024&&t.h>=2472./1024)a[2]=hull(a[2],I(.25));
 return a;
}
struct Box{int A,B;double yl,yh;int dep;}; // B=0 means N>=A=DM
using Mat=array<array<Z,3>,3>;
struct Basis{Z a;array<Z,3> c0,c1,c2;};
Z point(complex<double> x){return {I(x.real()),I(x.imag())};}
Basis basis(double z0,const array<complex<double>,5>& h){
 // The approximate coefficients are only free choices of an exact binary
 // triangular polynomial basis, so their accuracy is not a proof premise.
 complex<double> A(4,4*z0),d0=-h[1]/h[0],den=h[0]*h[2]-h[1]*h[1];
 complex<double> d1=(h[1]*h[2]-h[0]*h[3])/den,d2=(h[1]*h[3]-h[2]*h[2])/den;
 auto valid=[](complex<double> x){return isfinite(x.real())&&isfinite(x.imag())&&abs(x)<1e6;};
 if(!valid(d0)||!valid(d1)||!valid(d2)){d0=d1=d2=0;}
 Basis t;t.a=point(A);Z one{I(1),I(0)},zero{};
 t.c0={one,point(d0),point(d2)};t.c1={zero,t.a,t.a*point(d1)};t.c2={zero,zero,t.a*t.a};
 return t;
}
Z determinant(Mat H){
 return H[0][0]*H[1][1]*H[2][2]+2*(H[0][1]*H[0][2]*H[1][2])-H[0][0]*H[1][2]*H[1][2]-H[1][1]*H[0][2]*H[0][2]-H[2][2]*H[0][1]*H[0][1];
}
Z eval(Box box,int mult){
 int A=box.A,B=box.B;I Y(box.yl,box.yh),h(B?dn(1./(B+3.)):0.,up(1./(A+3.)));
 I y=Y*h,z=Y*sq(h)/4.;double z0=(z.l+z.h)*.5; if(z0<0)z0=0;
 // Analytic discharges ensure relevant z not enormous, but a box straddling
 // the far boundary may be wider; split it cheaply instead of unstable work.
 if(z.h>20)return {I(-1,1),I(-1,1)};
 int K=min(KMAX,int(ceil(mult*sqrt(box.yh)+24))),L=B?min(B,K):K;
 auto &ra=roots(A,L);auto &rb=roots(B?B:A,L);
 Mat H{};I invsum(0);
 bool tail=!B||B>K; vector<I> br; br.reserve(L);
 array<complex<double>,5> mh{};double ym=(Y.l+Y.h)*.5,hm=(h.l+h.h)*.5; double mis=0;
 for(int i=0;i<L;i++){
  I b;
  if(B){b.l=rb.b[i].l;b.h=i<A?ra.b[i].h:INF;}
  else{I at=ra.b[i],fac=I(1)-I(at.h)/(4.*double(A+3)*(A+3));b={(I(at.l)*fac).l,at.h};}
  assert(b.l>0&&b.h>=b.l); br.push_back(b);
  double bm=isfinite(b.h)?(b.l+b.h)*.5:b.l*2;
  double t=bm/ym; complex<double> u=complex<double>(0,1)/complex<double>(t,1),v=complex<double>(4,4*z0)*u,g=t/pow(complex<double>(t,1),2);
  for(int j=0;j<5;j++){mh[j]+=g;g*=v;}mis+=1/bm;
 }
 mh[0]+=ym*hm;
 if(tail)mh[0]+=ym*max(0.,(1-3*hm)/6.-mis);
 auto P=basis(z0,mh);
 for(I b:br){
  I t(max(0.,dn(b.l/Y.h)),isfinite(b.h)?up(b.h/Y.l):INF);
  auto f=ranges(t);Z u{f[0],f[1]},g{f[2],f[3]};
  array<Z,3> r{{{I(1),I(0)},P.c0[1]+P.c1[1]*u,P.c0[2]+u*(P.c1[2]+P.c2[2]*u)}};
  for(int j=0;j<3;j++){Z gr=g*r[j];for(int k=j;k<3;k++)H[j][k]=H[j][k]+gr*r[k];}
  if(tail){I iv(isfinite(b.h)?dn(1/b.h):0.,up(1/b.l));invsum=invsum+iv;}
 }
 I mass=y;
 if(tail){
  // Sum 1/b_i = N/(6(N+3)), exactly. Omitted mass times the constant
  // coefficient is handled explicitly; the rest is O(t^-2).
  I rsum=(I(1)-3*h)/6.-invsum;assert(rsum.h>=0);rsum.l=max(0.,rsum.l);mass=mass+Y*rsum;
  I invT=4*Y/(9.*double(K+1)*(K+1));
  I X=4*Y/9.,E=sq(X)/(3.*double(K)*K*K);
  array<I,3> a,d,c;
  for(int j=0;j<3;j++){c[j]=mag(P.c0[j]);I c1=mag(P.c1[j]),c2=mag(P.c2[j]);d[j]=c1+c2*invT;a[j]=c[j]+d[j]*invT;}
  for(int j=0;j<3;j++)for(int k=j;k<3;k++){
   I err=(2*a[j]*a[k]+d[j]*a[k]+c[j]*d[k])*E;
   H[j][k]=H[j][k]+Z{I(-err.h,err.h),I(-err.h,err.h)};
  }
 }
 for(int j=0;j<3;j++)for(int k=j;k<3;k++){H[j][k]=H[j][k]+mass*(P.c0[j]*P.c0[k]);H[k][j]=H[j][k];}
 // det(H) = x^6 y^3 (4(1+i z0))^6 J = -y^9 (4(1+i z0))^6 J.
 // E/C = 1/2+iz+sqrt(iz(1+iz)), use stable real sqrt expressions.
 I zz=sqrtI(I(1)+sq(z))+z;
 I dp=sqrtI(z/(2*zz)),dq=sqrtI(z*zz/2.);
 Z E{I(.5)+dp,z+dq};
 // Positive normalization of the two linear factors; monotonicity of
 // c/(c+t), t/(c+t) avoids dependency on the denominator.
 I a1=I(14)/(I(14)+Y), b1=I(1)-a1;
 I a2=inv(I(1)+z), b2=I(1)-a2;
 Z m1{a1,b1},m2{a2,b2},basisPhase{I(1),I(-z0)};
 return -determinant(H)*pow8(m1)*pow7(m2)*pow3(conjZ(E))*pow6(basisPhase);
}
int main(int argc,char**argv){
 assert(fegetround()==FE_TONEAREST&&nextafter(0.,1.)>0);
 // dyadic critical point isolation, checked by squares of shifted endpoints.
 assert((1.+424./1024)*(1.+424./1024)<2 && (1.+425./1024)*(1.+425./1024)>2);
 assert((2472./1024-1.)*(2472./1024-1.)<2 && (2473./1024-1.)*(2473./1024-1.)>2);
 int A=argc>1?atoi(argv[1]):450,B=argc>2?atoi(argv[2]):DM;
 double yl=argc>3?atof(argv[3]):1,yh=argc>4?atof(argv[4]):250000;
 int mult=argc>5?atoi(argv[5]):5;
 assert(A>=6&&A<=DM&&(!B?A==DM:B>=A&&B<=DM)&&yl>=1&&yh>=yl&&mult>=1&&mult<=20);
 vector<Box> todo{{A,B,yl,yh,0}};uint64_t good=0,bad=0,analytic=0;int md=0;double worst=INF;auto start=chrono::steady_clock::now();
 while(!todo.empty()){
  Box box=todo.back();todo.pop_back();
  if((box.A>=450&&box.yl>=250000)||(box.B&&box.yl>=6.*double(2*box.B+6)*(2*box.B+6))){analytic++;continue;}
  Z r=eval(box,mult);double m=r.r.l;
  if(m>0&&r.r.ok()&&r.i.ok()){
   good++;worst=min(worst,m);md=max(md,box.dep);
   if(good%2000==0)fprintf(stderr,"good %llu splits %llu pending %zu roots %llu depth %d time %.1f N %d-%d Y %.8g\n",(unsigned long long)good,(unsigned long long)bad,todo.size(),(unsigned long long)rootCount,md,chrono::duration<double>(chrono::steady_clock::now()-start).count(),box.A,box.B,box.yl);
   continue;
  }
  bad++;double mid=(box.yl+box.yh)*.5;
  if(box.dep>=60||mid<=box.yl||mid>=box.yh){fprintf(stderr,"FAIL N %d-%d Y %.17g %.17g re %.17g %.17g im %.17g %.17g\n",box.A,box.B,box.yl,box.yh,r.r.l,r.r.h,r.i.l,r.i.h);return 1;}
  bool splitY=!box.B||box.A==box.B||(box.yh-box.yl)/(box.yh+box.yl)>.05;
  if(!splitY)splitY=eval({box.A,box.B,mid,mid,box.dep},mult).r.l>0;
  if(splitY){
   if(!box.B&&(box.yh-box.yl)/(box.yh+box.yl)<1e-8){fprintf(stderr,"TAIL FAIL Y %.17g %.17g re %.17g %.17g\n",box.yl,box.yh,r.r.l,r.r.h);return 3;}
   todo.push_back({box.A,box.B,mid,box.yh,box.dep+1});todo.push_back({box.A,box.B,box.yl,mid,box.dep+1});
  }else{int m=(box.A+box.B)/2;todo.push_back({m+1,box.B,box.yl,box.yh,box.dep+1});todo.push_back({box.A,m,box.yl,box.yh,box.dep+1});}
 }
 assert(good+analytic==bad+1);
 printf("PASS N=%d..%d Y=[%.17g,%.17g] leaves %llu analytic %llu splits %llu root brackets %llu cache %zu depth %d min margin %.17g time %.1f\n",A,B,yl,yh,(unsigned long long)good,(unsigned long long)analytic,(unsigned long long)bad,(unsigned long long)rootCount,cache.size(),md,worst,chrono::duration<double>(chrono::steady_clock::now()-start).count());
}
