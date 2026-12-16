#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cfenv>
#include <cfloat>
#include <boost/multiprecision/cpp_int.hpp>
#include <cstdint>
#include <cstdio>
#include <limits>
#include <vector>
#include <mpfr.h>
using namespace std;
#ifdef NDEBUG
#error Assertions must remain enabled for this certificate.
#endif
static_assert(FLT_EVAL_METHOD==0,"Require binary64 arithmetic without excess precision");
static constexpr double inf=numeric_limits<double>::infinity();
inline double dn(double x){return nextafter(x,-inf);}
inline double up(double x){return nextafter(x,inf);}
struct I{
 double l,h;
 I(double x=0):l(x),h(x){} I(double l_,double h_):l(l_),h(h_){assert(l<=h);}
 double mid()const{return l+(h-l)*.5;} double wid()const{return h-l;}
};
I operator+(I a,I b){return I(dn(a.l+b.l),up(a.h+b.h));}
I operator-(I a,I b){return I(dn(a.l-b.h),up(a.h-b.l));}
I operator-(I a){return I(-a.h,-a.l);}
I operator*(I a,I b){double p=a.l*b.l,q=a.l*b.h,r=a.h*b.l,s=a.h*b.h;return I(dn(min({p,q,r,s})),up(max({p,q,r,s})));}
I operator/(I a,I b){assert(b.l>0);return a*I(dn(1/b.h),up(1/b.l));}
I clip(I a,double l,double h){assert(a.h>=l&&a.l<=h);return I(max(a.l,l),min(a.h,h));}
I sq(I a){if(a.l>=0)return I(dn(a.l*a.l),up(a.h*a.h));if(a.h<=0)return I(dn(a.h*a.h),up(a.l*a.l));return I(0,up(max(a.l*a.l,a.h*a.h)));}
I rat(int n,int d){return I(n)/I(d);}
struct PowRound{mpfr_t a,b,c;PowRound(){mpfr_init2(a,53);mpfr_init2(b,53);mpfr_init2(c,53);}~PowRound(){mpfr_clear(a);mpfr_clear(b);mpfr_clear(c);} double f(double x,double y,mpfr_rnd_t rnd){if(x==0)return 0;mpfr_set_d(a,x,MPFR_RNDN);mpfr_set_d(b,y,MPFR_RNDN);mpfr_pow(c,a,b,rnd);return mpfr_get_d(c,rnd);}} pr;
I powi(I a,I q){assert(a.l>=0&&a.h<=1&&q.l>0);return I(pr.f(a.l,q.h,MPFR_RNDD),pr.f(a.h,q.l,MPFR_RNDU));}
constexpr int N=5;
struct AD{I v;array<I,N>d;AD(I x=I(0)):v(x){d.fill(I(0));} AD(double x):AD(I(x)){} static AD var(I x,int i){AD a(x);a.d[i]=I(1);return a;}};
AD operator+(AD a,AD b){AD c(a.v+b.v);for(int i=0;i<N;i++)c.d[i]=a.d[i]+b.d[i];return c;}
AD operator-(AD a,AD b){AD c(a.v-b.v);for(int i=0;i<N;i++)c.d[i]=a.d[i]-b.d[i];return c;}
AD operator*(AD a,AD b){AD c(a.v*b.v);for(int i=0;i<N;i++)c.d[i]=a.d[i]*b.v+a.v*b.d[i];return c;}
template<class T>T det(array<T,5> w){auto [A,B,X,Y,Z]=w;T U=T(1)-X,V=T(1)-Y,W=T(1)-Z,P=T(1)-X*Y,R=T(1)-Y*Z,S=T(1)-X*Y*Z,AB=A*B;
 return U*V*W-A*P*P*W-B*R*R*U+AB*(Y*S*U*W-S*S*V+T(2)*P*R*S)-AB*AB*Y*S*S*S;}
AD deriv(array<I,5> w){array<AD,5> a;for(int i=0;i<5;i++)a[i]=AD::var(w[i],i);return det(a);}
I centered(array<I,5> w){array<I,5> m;for(int i=0;i<5;i++)m[i]=I(w[i].mid());I r=det(m);AD a=deriv(w);for(int i=0;i<5;i++)r=r+a.d[i]*(w[i]-m[i]);return r;}
using Box=array<I,4>;
static const double capA=rat(1,3).h,cutA=rat(8,25).l;
static const double delta=ldexp(1.0,-24);
static const I qr(rat(36907,100000).l,rat(52,125).h);
array<I,5> ranges(Box b){auto[A,B,t,q]=b;
 double ulo=t.l<=0?0:(I(t.l)/(I(t.l)+I(A.h))).l;
 double uhi=A.l<=0?1:(I(t.h)/(I(t.h)+I(A.l))).h;
 I u(max(0.,ulo),min(1.,uhi));
 I r0=I(u.l)*(I(1)-I(u.l)),r1=I(u.h)*(I(1)-I(u.h));
 I uprod(min(r0.l,r1.l),u.l<=.5&&u.h>=.5?.25:max(r0.h,r1.h));
 I X=clip(uprod*(I(1)+t),0,rat(3,8).h);
 I y1(((I(t.l)+I(A.l))/(I(1)+I(t.l))).l,((I(t.h)+I(A.h))/(I(1)+I(t.h))).h);
 I y2(((I(1)+I(B.l)*I(t.h))/(I(1)+I(t.h))).l,((I(1)+I(B.h)*I(t.l))/(I(1)+I(t.l))).h);
 I Y=clip(y1*y2,0,rat(4,9).h);
 auto zbase=[](double B,double t){return I(B)*(I(1)+I(t))/sq(I(1)+I(B)*I(t));};
 I Z=clip(I(zbase(B.l,t.l).l,zbase(B.h,t.h).h),0,rat(3,8).h);
 return {A,B,powi(X,q),powi(Y,q),powi(Z,q)};
}
struct Node{Box b;int depth;};
bool skip(Box b){auto[A,B,t,q]=b;return (I(4)*A-I(1)-B).l>0||(I(4)*B-I(1)-A).l>0;}
bool corner(){
 vector<Node> stack{{{I(cutA,capA),I(cutA,capA),I(0,rat(1,250).h),qr},0}};
 uint64_t n=0;int md=0;double lower=1;
 while(!stack.empty()){
  Node nd=stack.back();stack.pop_back();auto [A,B,X,q]=nd.b;auto Y=powi(A,q)+I(-4*delta,4*delta),Z=powi(B,q)+I(-4*delta,4*delta);
  AD a=deriv({A,B,X,Y,Z});n++;md=max(md,nd.depth);
  if(a.d[2].l>rat(3,1000).h && a.d[3].l>-1&&a.d[3].h<1&&a.d[4].l>-1&&a.d[4].h<1){lower=min(lower,a.d[2].l);continue;}
  if(nd.depth>=45){fprintf(stderr,"corner failed at depth %d: dx [%g,%g] dy [%g,%g] dz [%g,%g]\n",nd.depth,a.d[2].l,a.d[2].h,a.d[3].l,a.d[3].h,a.d[4].l,a.d[4].h);return false;}
  double weights[4]={1.,1.,1.,.2};int j=0;for(int i=1;i<4;i++)if(nd.b[i].wid()*weights[i]>nd.b[j].wid()*weights[j])j=i;
  auto b1=nd.b,b2=nd.b;double m=nd.b[j].mid();b1[j].h=m;b2[j].l=m;stack.push_back({b1,nd.depth+1});stack.push_back({b2,nd.depth+1});
 }
 printf("corner derivative PASS nodes=%llu depth=%d minlower=%.17g\n",(unsigned long long)n,md,lower);fflush(stdout);return true;
}
bool verify(){
 vector<Node> stack; vector<I> ts{I(0,delta)};for(double a=delta;a<1;a*=2)ts.emplace_back(a,min(1.,2*a));
 for(auto t:ts)for(auto A:{I(0,cutA),I(cutA,capA)})for(auto B:{I(0,cutA),I(cutA,capA)})stack.push_back({{A,B,t,qr},0});
 uint64_t n=0,ok=0,skipn=0,corn=0;int md=0;double minlo=1;
 while(!stack.empty()){
  Node nd=stack.back();stack.pop_back();Box b=nd.b;n++;md=max(md,nd.depth);
  if(skip(b)){skipn++;continue;}
  if(b[0].l>=cutA&&b[1].l>=cutA&&b[2].h<=delta){corn++;continue;}
  auto w=ranges(b);I v=det(w);if(v.l<=0)v=centered(w);
  if(v.l>0){ok++;minlo=min(minlo,v.l);continue;}
  if(n%1000000==0){printf("nodes=%llu accepted=%llu skip=%llu stack=%zu depth=%d\n",(unsigned long long)n,(unsigned long long)ok,(unsigned long long)skipn,stack.size(),md);fflush(stdout);}
  if(nd.depth>=70){fprintf(stderr,"FAIL depth %d det [%g,%g]\n",nd.depth,v.l,v.h);for(auto p:b)fprintf(stderr,"[%0.17g,%0.17g] ",p.l,p.h);fprintf(stderr,"\n");return false;}
  int j=0;double best=-1;
  double scores[4]={b[0].wid(),b[1].wid(), b[2].wid()/max(1e-6,b[2].h)*.03, b[3].wid()*.8};
  for(int i=0;i<4;i++){if(scores[i]>best){best=scores[i];j=i;}}
  auto b1=b,b2=b;double m=b[j].mid();assert(b[j].l<m&&m<b[j].h);b1[j].h=m;b2[j].l=m;stack.push_back({b1,nd.depth+1});stack.push_back({b2,nd.depth+1});
 }
 printf("determinant PASS nodes=%llu accepted=%llu skipped=%llu corner=%llu depth=%d minlower=%.17g\n",(unsigned long long)n,(unsigned long long)ok,(unsigned long long)skipn,(unsigned long long)corn,md,minlo);return true;
}
using boost::multiprecision::cpp_int;
cpp_int ipow(unsigned b,unsigned e){cpp_int r=1,a=b;while(e){if(e&1)r*=a;a*=a;e>>=1;}return r;}
int main(){
 assert(numeric_limits<double>::is_iec559 && sizeof(double)==8);
 assert(fesetround(FE_TONEAREST)==0 && fegetround()==FE_TONEAREST);
 // q0 > 36907/100000, q1 < 52/125, by exact integer comparisons.
 assert(ipow(3,63093)>ipow(2,100000));
 assert(ipow(16,125)<ipow(9,125)*ipow(4,52));
 assert(cutA>rat(3,10).h);
 if(!corner())return 1;return verify()?0:2;
}
