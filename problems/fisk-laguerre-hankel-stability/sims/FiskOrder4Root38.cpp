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
#error Assertions must be enabled for this certificate.
#endif
static_assert(numeric_limits<double>::is_iec559 && numeric_limits<double>::digits==53 && numeric_limits<double>::radix==2, "IEEE binary64 required");
static constexpr double INF=std::numeric_limits<double>::infinity();
inline double dn(double x){return nextafter(x,-INF);} inline double up(double x){return nextafter(x,INF);}
struct I{double l,h; I(double x=0):l(x),h(x){} I(double a,double b):l(a),h(b){} bool ok()const{return isfinite(l)&&isfinite(h)&&l<=h;} };
inline I operator+(I a,I b){return {dn(a.l+b.l),up(a.h+b.h)};} inline I operator-(I a,I b){return {dn(a.l-b.h),up(a.h-b.l)};}
inline I operator-(I a){return {-a.h,-a.l};}
inline I operator*(I a,I b){double p=a.l*b.l,q=a.l*b.h,r=a.h*b.l,s=a.h*b.h;return {dn(min(min(p,q),min(r,s))),up(max(max(p,q),max(r,s)))};}
inline I operator*(I a,double b){return b>=0?I(dn(a.l*b),up(a.h*b)):I(dn(a.h*b),up(a.l*b));} inline I operator*(double b,I a){return a*b;}
inline I operator/(I a,I b){assert(b.l>0);return a*I(dn(1/b.h),up(1/b.l));}
inline I operator/(I a,double b){assert(b>0);return {dn(a.l/b),up(a.h/b)};}
inline I sq(I a){if(a.l>=0)return {dn(a.l*a.l),up(a.h*a.h)};if(a.h<=0)return {dn(a.h*a.h),up(a.l*a.l)};return {0,up(max(a.l*a.l,a.h*a.h))};}
inline I pos(I a){return {max(0.,a.l),max(0.,a.h)};}
inline I pmul(I a,I b){assert(a.l>=0&&b.l>=0);return {max(0.,dn(a.l*b.l)),up(a.h*b.h)};}
inline I pdiv(I a,I b){assert(a.l>=0&&b.l>0);return {max(0.,dn(a.l/b.h)),up(a.h/b.l)};}
inline I invSigned(I a){assert(a.l>0||a.h<0);return {dn(1/a.h),up(1/a.l)};}
inline I hull(I a,I b){return {min(a.l,b.l),max(a.h,b.h)};}
struct Roots{vector<I> b;};
constexpr int KMAX=512;
map<int,Roots> cache;
uint64_t rootCount=0;
int guessCount(const vector<double>&d,const vector<double>&e,double x){double p=d[0]-x;int k=p<0;for(size_t j=1;j<d.size();j++){if(abs(p)<1e-200)p=-1e-200;p=d[j]-x-e[j]/p;k+=p<0;}return k;}
int verifiedCount(const vector<double>&d,const vector<double>&e,double x){I p=I(d[0])-I(x);int k=0;for(size_t j=0;j<d.size();j++){if(p.l<=0&&p.h>=0)return -1;k+=p.h<0;if(j+1<d.size())p=I(d[j+1])-I(x)-invSigned(p)*e[j+1];}return k;}
Roots& roots(int n){auto it=cache.find(n);if(it!=cache.end())return it->second;assert(n>=1&&n<=5000);vector<double>d(n),e(n);for(int j=0;j<n;j++){uint64_t a=uint64_t(n+2)*(2*j+4),b=uint64_t(n+2)*(n+2)*j*(j+3);assert(a<(1ULL<<53)&&b<(1ULL<<53));d[j]=double(a);e[j]=double(b);}Roots z;int K=min(n,KMAX);double bound=4.*(n+2)*(n+2);for(int i=1;i<=K;i++){double lo=i==1?0:z.b.back().l,hi=bound;for(int t=0;t<45;t++){double mid=(lo+hi)*.5;if(guessCount(d,e,mid)<i)lo=mid;else hi=mid;}double m=(lo+hi)*.5,w=max(1e-7*m,1e-5);bool ok=false;for(int t=0;t<24;t++){lo=max(0.,m-w);hi=m+w;if(verifiedCount(d,e,lo)==i-1&&verifiedCount(d,e,hi)==i){ok=true;break;}w*=2;}if(!ok){fprintf(stderr,"root verify FAIL N=%d i=%d approx %.17g w %.17g\n",n,i,m,w);exit(2);}assert(lo>0 && hi>lo);z.b.emplace_back(lo,hi);rootCount++;}return cache.emplace(n,move(z)).first->second;}
// All critical points of the six rational component functions, enclosed in
// exact dyadic intervals. A sign-change check for the derivative polynomial
// and its degree show exhaustiveness. The U2 imaginary critical point is 1.
struct Crit{I x,val;};
array<vector<Crit>,6> crit;
array<I,6> values(I x){I a=pos(sq(x)),b=I(1)+a,b2=sq(b),b3=b2*b,b4=sq(b2),a2=sq(a);return {x*(a-I(1))/b2,(-2*a)/b2,a*(a-I(3))/b3,x*(I(1)-3*a)/b3,x*(a2-6*a+I(1))/b4,4*a*(I(1)-a)/b4};}
I derivativeNumerator(int j,I x){I a=sq(x);switch(j){case 0:return sq(a)-6*a+I(1);case 1:return a-I(1);case 2:return sq(a)-8*a+I(3);case 3:return 9*sq(a)-14*a+I(1);case 4:return ((3*a-I(35))*a+I(25))*a-I(1);default:return 2*sq(a)-5*a+I(1);}}
void initCrit(){const vector<vector<double>> approximations={{.414213562373095,2.414213562373095},{1.},{.628051530159756,2.757816396257008},{.273951471708898,1.216760513290962},{.206209024119312,.847837406538036,3.302319826593618},{.468213192462136,1.510223959022110}};for(int j=0;j<6;j++){for(double x:approximations[j]){if(j==1){crit[j].push_back({I(1),I(-.5)});continue;}double l=ldexp(floor(ldexp(x,24)),-24),h=l+ldexp(1.,-24);I a=derivativeNumerator(j,I(l)),b=derivativeNumerator(j,I(h));assert((a.h<0&&b.l>0)||(a.l>0&&b.h<0));assert(l>0&&h>l&&(crit[j].empty()||crit[j].back().x.h<l));crit[j].push_back({I(l,h),values(I(l,h))[j]});}}assert(crit[0].size()==2&&crit[1].size()==1&&crit[2].size()==2&&crit[3].size()==2&&crit[4].size()==3&&crit[5].size()==2);}
array<I,6> ranges(I x){assert(x.l>=0&&x.h>=x.l);auto a=values(I(x.l));array<I,6> b;if(isfinite(x.h))b=values(I(x.h));else b.fill(I(0));for(int j=0;j<6;j++){a[j]=hull(a[j],b[j]);for(const Crit& c:crit[j])if(c.x.h>=x.l&&c.x.l<=x.h)a[j]=hull(a[j],c.val);}return a;}
struct Box{int A,B;double yl,yh;int dep;}; // B=0 means infinity
struct Res{I re,im;};
Res eval(Box box){int A=box.A,B=box.B;I Y(box.yl,box.yh),h(B?dn(1./(B+2)):0.,up(1./(A+2)));int K=min(KMAX,int(ceil(3*sqrt(box.yh)+16)));int L=B?min(B,K):K;auto &ra=roots(A);auto &rb=roots(B?B:A);array<I,6> U{};I invFirst(0);
 for(int i=0;i<L;i++){I b;if(B){b.l=rb.b[i].l;b.h=i<A?ra.b[i].h:INF;}else{I at=ra.b[i];I fac=I(1)-I(at.h)/(4.*(A+2)*(A+2));b={ (I(at.l)*fac).l,at.h};assert(b.l>0);}
  assert(b.l>0&&b.h>=b.l);I t={max(0.,dn(b.l/Y.h)),isfinite(b.h)?up(b.h/Y.l):INF};auto f=ranges(t);for(int j=0;j<6;j++)U[j]=U[j]+f[j];if(i<A||!B)invFirst=invFirst+I(dn(1/b.h),up(1/b.l));else invFirst=invFirst+I(0,up(1/b.l));
 }
 if(!B||B>K){I total=(I(1)-2*h)*.25;I tail=total-invFirst;assert(tail.h>=0);tail=pos(tail);I sy2=sq(Y),sy3=sy2*Y; // i>K => b_i>=(3i/2)^2
  I m2=I(16)/(I(243)*double(K)*double(K)*double(K));
  I m3=I(64)/(I(3645)*double(K)*double(K)*double(K)*double(K)*double(K));
  I r=3*sy3*m3,im=2*sy2*m2,t3=sy2*m2,t4=sy3*m3;
  U[0]=U[0]+Y*tail+I(-r.h,0);U[1]=U[1]+I(-im.h,0);for(int j=2;j<4;j++)U[j]=U[j]+I(-t3.h,t3.h);for(int j=4;j<6;j++)U[j]=U[j]+I(-t4.h,t4.h);
 }
 // Y^4 J_scaled = (hY+U2)U4-U3^2.
 I a=Y*h+U[0],b=U[1],c=U[2],d=U[3],e=U[4],f=U[5];return {a*e-b*f-sq(c)+sq(d),a*f+b*e-2*c*d};
}
int main(int argc,char**argv){assert(fegetround()==FE_TONEAREST);assert(nextafter(0.,1.)>0);initCrit();int A=argc>1?atoi(argv[1]):100,B=argc>2?atoi(argv[2]):500;double yl=argc>3?atof(argv[3]):12,yh=argc>4?atof(argv[4]):25600;int kind=argc>5?atoi(argv[5]):2;assert(A>=1&&A<=5000&&(!B?A==5000:(B>=A&&B<=5000))&&yl>0&&yh<=(B&&B<=99?102010:25600)&&kind>=0&&kind<=2);vector<Box>todo{{A,B,yl,yh,0}};uint64_t good=0,bad=0,analytic=0;int md=0;double worst=INF;auto start=chrono::steady_clock::now();while(!todo.empty()){Box box=todo.back();todo.pop_back();if(kind==2&&box.B&&box.yl>=10.*(box.B+2)*(box.B+2)){analytic++;continue;}Res r=eval(box);double m=kind==0?-r.im.h:kind==1?-r.re.h:r.im.l;if(m>0&&r.im.ok()&&r.re.ok()){good++;worst=min(worst,m);md=max(md,box.dep);if(good%10000==0)fprintf(stderr,"good %llu splits %llu pending %zu roots %llu depth %d time %.1f N %d-%d Y %.8g\n",(unsigned long long)good,(unsigned long long)bad,todo.size(),(unsigned long long)rootCount,md,chrono::duration<double>(chrono::steady_clock::now()-start).count(),box.A,box.B,box.yl);continue;}
 bad++;double mid=(box.yl+box.yh)*.5;if(box.dep>=60||mid<=box.yl||mid>=box.yh){fprintf(stderr,"FAIL N %d-%d Y %.17g %.17g re %.17g %.17g im %.17g %.17g\n",box.A,box.B,box.yl,box.yh,r.re.l,r.re.h,r.im.l,r.im.h);return 1;}
 bool splitY=!box.B||box.A==box.B||(box.yh-box.yl)/(box.yh+box.yl)>.05;
 if(!splitY){Res z=eval({box.A,box.B,mid,mid,box.dep});double t=kind==0?-z.im.h:kind==1?-z.re.h:z.im.l;splitY=t>0;}
 if(splitY){if(!box.B&&(box.yh-box.yl)/(box.yh+box.yl)<1e-6){fprintf(stderr,"TAIL FAIL Y %.17g %.17g im %.17g %.17g\n",box.yl,box.yh,r.im.l,r.im.h);return 3;}todo.push_back({box.A,box.B,mid,box.yh,box.dep+1});todo.push_back({box.A,box.B,box.yl,mid,box.dep+1});}else{int m=(box.A+box.B)/2;todo.push_back({m+1,box.B,box.yl,box.yh,box.dep+1});todo.push_back({box.A,m,box.yl,box.yh,box.dep+1});}
 }
 assert(good+analytic==bad+1);printf("PASS N=%d..%d kind %d Y=[%.17g,%.17g] leaves %llu analytic %llu splits %llu root brackets %llu cache %zu depth %d min margin %.17g time %.1f\n",A,B,kind,yl,yh,(unsigned long long)good,(unsigned long long)analytic,(unsigned long long)bad,(unsigned long long)rootCount,cache.size(),md,worst,chrono::duration<double>(chrono::steady_clock::now()-start).count());}
