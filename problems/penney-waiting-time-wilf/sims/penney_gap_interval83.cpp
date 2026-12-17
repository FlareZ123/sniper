// Exact fixed-gap collision census. MPFR directed rounding only; an
// indeterminate interval comparison falls back to exact GMP arithmetic.
// g++ -O3 -std=c++17 penney_gap_interval83.cpp -lgmpxx -lgmp -l:libmpfr.so.6
#include <gmpxx.h>
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <limits>
#include <set>
#include <stdexcept>
#include <tuple>
#include <vector>
// MPFR public ABI on Linux (or use installed mpfr.h when available).
#if __has_include(<mpfr.h>)
#include <mpfr.h>
#else
extern "C" {
 typedef long mpfr_prec_t; typedef long mpfr_exp_t; typedef int mpfr_sign_t;
 typedef enum {MPFR_RNDN=0,MPFR_RNDZ,MPFR_RNDU,MPFR_RNDD,MPFR_RNDA,MPFR_RNDF} mpfr_rnd_t;
 typedef struct {mpfr_prec_t _mpfr_prec;mpfr_sign_t _mpfr_sign;mpfr_exp_t _mpfr_exp;mp_limb_t *_mpfr_d;} __mpfr_struct;
 typedef __mpfr_struct mpfr_t[1]; typedef __mpfr_struct* mpfr_ptr; typedef const __mpfr_struct* mpfr_srcptr;
 void mpfr_init2(mpfr_ptr,mpfr_prec_t);void mpfr_clear(mpfr_ptr);
 int mpfr_set_ui(mpfr_ptr,unsigned long,mpfr_rnd_t);int mpfr_set(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t);
 int mpfr_lngamma(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t);int mpfr_const_log2(mpfr_ptr,mpfr_rnd_t);
 int mpfr_add(mpfr_ptr,mpfr_srcptr,mpfr_srcptr,mpfr_rnd_t);int mpfr_sub(mpfr_ptr,mpfr_srcptr,mpfr_srcptr,mpfr_rnd_t);
 int mpfr_mul_ui(mpfr_ptr,mpfr_srcptr,unsigned long,mpfr_rnd_t);int mpfr_cmp(mpfr_srcptr,mpfr_srcptr);
 int mpfr_cmp_ui(mpfr_srcptr,unsigned long);long double mpfr_get_ld(mpfr_srcptr,mpfr_rnd_t);
 int mpfr_log(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t);
}
#endif
using namespace std;using U=unsigned long;using Z=mpz_class;
constexpr U LIM=1UL<<60;constexpr int PREC=160;
struct M{mpfr_t v;M(){mpfr_init2(v,PREC);}M(M const&o):M(){mpfr_set(v,o.v,MPFR_RNDN);}M&operator=(M const&o){mpfr_set(v,o.v,MPFR_RNDN);return *this;}~M(){mpfr_clear(v);}};
struct I {M l,h;};
I add(I const&a,I const&b){I c;mpfr_add(c.l.v,a.l.v,b.l.v,MPFR_RNDD);mpfr_add(c.h.v,a.h.v,b.h.v,MPFR_RNDU);return c;}
I sub(I const&a,I const&b){I c;mpfr_sub(c.l.v,a.l.v,b.h.v,MPFR_RNDD);mpfr_sub(c.h.v,a.h.v,b.l.v,MPFR_RNDU);return c;}
I times(I const&a,U n){I c;mpfr_mul_ui(c.l.v,a.l.v,n,MPFR_RNDD);mpfr_mul_ui(c.h.v,a.h.v,n,MPFR_RNDU);return c;}
I gamma(U x){M a;mpfr_set_ui(a.v,x,MPFR_RNDN);I c;mpfr_lngamma(c.l.v,a.v,MPFR_RNDD);mpfr_lngamma(c.h.v,a.v,MPFR_RNDU);return c;}
I logu(U x){M a;mpfr_set_ui(a.v,x,MPFR_RNDN);I c;mpfr_log(c.l.v,a.v,MPFR_RNDD);mpfr_log(c.h.v,a.v,MPFR_RNDU);return c;}
I log4;
I lp(U d,U x){if(x>LIM)throw overflow_error("log argument limit");return sub(sub(sub(gamma(2*x+d+1),gamma(x+1)),gamma(x+d+1)),times(log4,x));}
// Rather than MPFR allocations for every pair, store rigorous outward-rounded
// long-double endpoints. All comparisons remain exact order comparisons of
// bounds. Any subtraction is rounded via nextafterl in both directions.
struct J{long double l,h;};
J narrow(I const&a){return {mpfr_get_ld(a.l.v,MPFR_RNDD),mpfr_get_ld(a.h.v,MPFR_RNDU)};}
J operator-(J a,J b){return {nextafterl(a.l-b.h,-INFINITY),nextafterl(a.h-b.l,INFINITY)};}
J operator+(J a,J b){return {nextafterl(a.l+b.l,-INFINITY),nextafterl(a.h+b.h,INFINITY)};}
int disjoint(J a,J b){return a.l>b.h?1:a.h<b.l?-1:0;}
Z f(U d,U x){Z z;mpz_bin_uiui(z.get_mpz_t(),2*x+d,x);return z;}
Z sh(Z a,U n){mpz_mul_2exp(a.get_mpz_t(),a.get_mpz_t(),n);return a;}
Z prod(U a,U b){if(b-a<24){Z z=1;for(U i=a;i<b;++i)z*=i;return z;}U m=a+(b-a)/2;return prod(a,m)*prod(m,b);}
// Elementary central coefficient bound binom(2b,b)/4^b <= 1/sqrt(3b+1).
// If p_D(b)^2>=p_D(a)^2/2 then 3b+1<=2*4^D/p_D(a)^2.
U bound(U d,U a){Z fa=f(d,a);Z z=(sh(Z(2),2*d+4*a)/ (fa*fa)-1)/3;if(!z.fits_ulong_p()||z>10000000)throw overflow_error("endpoint bound implementation limit");return z.get_ui();}
long double approxLP(U d,U x){long double y=x,D=d;return lgammal(2*y+D+1)-lgammal(y+1)-lgammal(y+D+1)-y*logl(4);}
// Stable asymptotic log p for large x, only used for bracket proposals.
long double proposalLP(U d,U x){if(x<2000)return approxLP(d,x);long double y=x;long double ans=-.5L*logl(acosl(-1.L)*y)-1/(8*y)+1/(192*y*y*y);for(U j=1;j<=d;j++)ans+=logl(2.L)+log1pl(-j/(2*(y+j)));return ans;}
struct Search{
 U d,T,Bmax;vector<J> p;vector<Z> small;U lowTests=0,tailTests=0,crossings=0,intervalCalls=0,mpfrCalls=0,exactCalls=0,fallback=0,maxX=0;set<tuple<U,U,U>> collisions;
 Search(U D):d(D),T(d*(d+1)),Bmax(bound(d,0)){
  // p_D is >= p_D(0)=1 for 0<=a<T? Not assumed: use actual per-a bound.
  for(U a=1;a<T;a++)Bmax=max(Bmax,bound(d,a));
  p.resize(2*Bmax+2*T+1); // exact interval for every table value
  // Compute using MPFR recurrence, checkpoint directly every 1024 values
  // to avoid accumulating excessive interval width.
  I cur;mpfr_set_ui(cur.l.v,0,MPFR_RNDN);mpfr_set_ui(cur.h.v,0,MPFR_RNDN);
  for(U x=0;x<p.size();x++){
   if(!(x%1024))cur=lp(d,x);
   p[x]=narrow(cur);
   if(x+1<p.size()){
    // log(r_D(x)/4) = log((2x+d+1)(2x+d+2)/(4(x+1)(x+d+1))).
    // Arguments fit unsigned long under the explicit Bmax<=10^7 guard.
    cur=add(cur,sub(logu((2*x+d+1)*(2*x+d+2)),logu(4*(x+1)*(x+d+1))));
   }
  }
  small.resize(2*T+1);for(U x=0;x<small.size();x++)small[x]=f(d,x);
 }
 J get(U x){if(x<p.size())return p[x];++mpfrCalls;return narrow(lp(d,x));}
 int exact(U a,U b,U x){++exactCalls;U q=b-a;if(x+q>LIM)throw overflow_error("product limit");Z left=prod(2*x+d+1,2*x+d+2*q+1)*f(d,a);Z right=prod(x+1,x+q+1)*prod(x+d+1,x+d+q+1)*f(d,b);return cmp(left,right);}
 int cmpAt(U a,U b,U x,J target){++intervalCalls;U q=b-a;int z=disjoint(get(x+q)-get(x),target);if(z)return z;
  ++mpfrCalls;I delta=sub(sub(lp(d,x+q),lp(d,x)),sub(lp(d,b),lp(d,a)));if(mpfr_cmp_ui(delta.l.v,0)>0)return 1;if(mpfr_cmp_ui(delta.h.v,0)<0)return -1;return exact(a,b,x);
 }
 int targetSign(U a,U b,J target){if(target.l>0)return 1;if(target.h<0)return -1;I delta=sub(lp(d,b),lp(d,a));if(mpfr_cmp_ui(delta.l.v,0)>0)return 1;if(mpfr_cmp_ui(delta.h.v,0)<0)return -1;++exactCalls;return cmp(f(d,b),sh(f(d,a),2*(b-a)));}
 void solve(U start,U stop){
  for(U a=start;a<min(T,stop);a++){
   U B=bound(d,a);for(U b=a+1;b<=B;b++){
    U q=b-a;J target=p[b]-p[a];
    for(U x=b;x<T;x++){++lowTests;int z=disjoint(p[x+q]-p[x],target);if(!z&&small[x+q]*small[a]==small[x]*small[b])collisions.emplace(a,b,x);}
    if(targetSign(a,b,target)>=0)continue;
    U low=max(b,T);++tailTests;int cl=cmpAt(a,b,low,target);if(cl>0)continue;if(!cl){collisions.emplace(a,b,low);continue;}
    ++crossings;
    // Doubling a rigorous upper bracket is always valid because F_q increases
    // to 4^q while L<4^q. Approximate a root only to accelerate search.
    long double tar=(target.l+target.h)/2,t=-tar;U high=low+1;
    if(t>0){long double h=2*q/t+2; if(h<LIM-q&&h>high)high=(U)h;}
    int ch=cmpAt(a,b,high,target);while(ch<0){if(high>(LIM-q)/2)throw overflow_error("upper bracket limit");high*=2;ch=cmpAt(a,b,high,target);}if(!ch){collisions.emplace(a,b,high);continue;}
    U lo=low,hi=high;while(hi-lo>1){U mid=lo+(hi-lo)/2;long double val;if(mid+q<p.size())val=((p[mid+q].l+p[mid+q].h)-(p[mid].l+p[mid].h))/2;else{long double x=mid,y=x+q;val=-.5L*log1pl(q/x)+q/(8*x*y)+(1/(y*y*y)-1/(x*x*x))/192;for(U j=1;j<=d;j++)val+=log1pl((long double)q*j/((y+j)*(2*x+j)));}if(val<tar)lo=mid;else hi=mid;}
    int cr=cmpAt(a,b,hi,target),cleft=(lo==low?-1:cmpAt(a,b,lo,target));
    if(!cr){collisions.emplace(a,b,hi);maxX=max(maxX,hi);continue;}if(!cleft){collisions.emplace(a,b,lo);maxX=max(maxX,lo);continue;}
    if(cleft>0||cr<0){++fallback;if(cleft>0){hi=lo;lo=low;}else{lo=hi;hi=high;}while(hi-lo>1){U mid=lo+(hi-lo)/2;int c=cmpAt(a,b,mid,target);if(c<0)lo=mid;else{hi=mid;cr=c;}}if(!cr)collisions.emplace(a,b,hi);}
    maxX=max(maxX,hi);
   }
  }
  cout<<"D="<<d<<" a=["<<start<<","<<min(T,stop)<<") Bmax="<<Bmax<<" small="<<lowTests<<" tail="<<tailTests<<" crossings="<<crossings<<" fallback="<<fallback<<" interval="<<intervalCalls<<" mpfr="<<mpfrCalls<<" exact="<<exactCalls<<" maxX="<<maxX<<" collisions="<<collisions.size()<<"\n";
  for(auto[a,b,x]:collisions)cout<<a+d+x+b-a<<" "<<a<<","<<d<<","<<x+b-a<<" = "<<b<<","<<d<<","<<x<<"\n";
 }
};
int main(int argc,char**argv){U d=argc>1?stoul(argv[1]):9,a=argc>2?stoul(argv[2]):0,b=argc>3?stoul(argv[3]):~0UL;if(d<2||d>12)throw invalid_argument("D range 2..12");I l;mpfr_const_log2(l.l.v,MPFR_RNDD);mpfr_const_log2(l.h.v,MPFR_RNDU);log4=times(l,2);Search(d).solve(a,b);}
