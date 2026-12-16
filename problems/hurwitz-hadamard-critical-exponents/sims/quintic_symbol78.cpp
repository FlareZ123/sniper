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

struct Box {I a,c,q;int depth;};
I clamp_nonnegative(I a,double cap){assert(a.h>=0&&a.l<=cap);return I(max(0.,a.l),min(cap,a.h));}
I val(I A,I B,I C,I D,I k){I S=powi(B,I(.5));return I(1)-S*(k+I(1)/k)+B*(A/sq(k)+C*sq(k))-D*sq(C)*B*S*sq(k)*k;}
int symbol_main(){
 assert(numeric_limits<double>::is_iec559 && sizeof(double)==8);
 assert(fesetround(FE_TONEAREST)==0 && fegetround()==FE_TONEAREST);
 const double acap=rat(2,5).h,cut=rat(1,200).l;
 vector<Box> st;
 for(I a:{I(0,cut),I(cut,acap)})for(I c:{I(0,cut),I(cut,.5)})st.push_back({a,c,I(.5,1),0});
 uint64_t visited=0,passed=0,corner=0;int maxd=0;double minlo=1;
 while(!st.empty()){
  Box u=st.back();st.pop_back();visited++;maxd=max(maxd,u.depth);
  if(u.a.h<=cut&&u.c.h<=cut){corner++;continue;}
  I A=rat(2,5)*powi(u.a,u.q),C=I(.5)*powi(u.c,u.q),D=rat(2,5)*powi(rat(2,5),u.q);
  I b=I(.25)+I(.25)*u.a+rat(3,10)*u.c;
  b=I(min(.5,b.l),min(.5,b.h));
  I B=I(.5)*powi(b,u.q);
  double best=-inf;
  for(int j=7;j<=13;j++){I v=val(A,B,C,D,rat(j,10));best=max(best,v.l);if(best>0)break;}
  if(best>0){passed++;minlo=min(minlo,best);continue;}
  if(u.depth>=65){fprintf(stderr,"FAIL a [%g,%g] c [%g,%g] q [%g,%g] lower %g\n",u.a.l,u.a.h,u.c.l,u.c.h,u.q.l,u.q.h,best);return 1;}
  // Subdivide according to size of power ranges as well as exponent width.
  double scores[3]={A.wid(),C.wid(),u.q.wid()*.45};int j=max_element(scores,scores+3)-scores;
  Box left=u,right=u;left.depth++;right.depth++;
  I* pl[]={&left.a,&left.c,&left.q};I* prr[]={&right.a,&right.c,&right.q};
  double m=pl[j]->mid();assert(m>pl[j]->l&&m<pl[j]->h);pl[j]->h=m;prr[j]->l=m;
  st.push_back(left);st.push_back(right);
  if(visited%1000000==0){printf("nodes=%llu accepted=%llu depth=%d stack=%zu\n",(unsigned long long)visited,(unsigned long long)passed,maxd,st.size());fflush(stdout);}
 }
 printf("quintic symbol PASS nodes=%llu accepted=%llu corner=%llu depth=%d minlower=%.17g\n",(unsigned long long)visited,(unsigned long long)passed,(unsigned long long)corner,maxd,minlo);return 0;
}

I pow_above_one(double base,I q){assert(base>1&&q.l>0);return I(pr.f(base,q.l,MPFR_RNDD),pr.f(base,q.h,MPFR_RNDU));}
I sqrt_i(I a){assert(a.l>0);return I(pr.f(a.l,.5,MPFR_RNDD),pr.f(a.h,.5,MPFR_RNDU));}
using boost::multiprecision::cpp_int;
cpp_int ipow(unsigned b,unsigned e){cpp_int r=1,a=b;while(e){if(e&1)r*=a;a*=a;e>>=1;}return r;}
int obstruction(){
 assert(ipow(3,63093)>ipow(2,100000)); // log_3(3/2)>36907/100000
 vector<pair<I,int>> st{{I(rat(36907,100000).l,rat(2705,6250).h),0}}; // 2705/6250=0.4328
 uint64_t n=0,passed=0;int depth=0;double maxupper=-inf;
 while(!st.empty()){
  auto [q,d]=st.back();st.pop_back();n++;depth=max(depth,d);
  I u=pow_above_one(4,q),v=pow_above_one(6,q),a=I(4)*u,b=I(6)*v;
  I disc=sq(a)-I(4)*(b-I(2));
  bool ok=false;
  if(disc.l>0){I s=I(2)*(b-I(2))/(a+sqrt_i(disc));
    if(s.l>2){I r=(s+sqrt_i(sq(s)-I(4)))*I(.5);
      I Q=u-I(4)*v*r+I(6)*u*sq(r)-I(4)*sq(r)*r;
      if(Q.h<0){maxupper=max(maxupper,Q.h);ok=true;}
    }
  }
  if(ok){passed++;continue;}
  if(d>=50){fprintf(stderr,"obstruction FAILED q=[%.17g,%.17g]\n",q.l,q.h);return 1;}
  double m=q.mid();assert(q.l<m&&m<q.h);st.push_back({I(q.l,m),d+1});st.push_back({I(m,q.h),d+1});
 }
 printf("degree-ten obstruction PASS nodes=%llu accepted=%llu depth=%d maxupper=%.17g\n",(unsigned long long)n,(unsigned long long)passed,depth,maxupper);return 0;
}
int main(){if(symbol_main())return 1;return obstruction();}
