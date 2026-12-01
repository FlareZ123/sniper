// Rigorous zero-face inward collar, q=log_2(3), dual power derivative certificate.
// g++ -O3 -std=c++17 -ffp-contract=off -fno-fast-math zero_collar.cpp -lmpfr -lgmp
#include <algorithm>
#include <array>
#include <cassert>
#include <cfenv>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iomanip>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <vector>
#include <gmp.h>
#if __has_include(<mpfr.h>)
#include <mpfr.h>
#else
extern "C" {
using mpfr_prec_t=long; using mpfr_exp_t=long; using mpfr_sign_t=int;
typedef struct { mpfr_prec_t _mpfr_prec; mpfr_sign_t _mpfr_sign; mpfr_exp_t _mpfr_exp; mp_limb_t* _mpfr_d; } __mpfr_struct;
typedef __mpfr_struct mpfr_t[1]; typedef __mpfr_struct* mpfr_ptr; typedef const __mpfr_struct* mpfr_srcptr;
enum mpfr_rnd_t {MPFR_RNDN=0,MPFR_RNDZ=1,MPFR_RNDU=2,MPFR_RNDD=3,MPFR_RNDA=4};
void mpfr_init2(mpfr_ptr,mpfr_prec_t); void mpfr_clear(mpfr_ptr);
int mpfr_set_d(mpfr_ptr,double,mpfr_rnd_t); int mpfr_pow(mpfr_ptr,mpfr_srcptr,mpfr_srcptr,mpfr_rnd_t);
int mpfr_log(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t); double mpfr_get_d(mpfr_srcptr,mpfr_rnd_t);
}
#endif
using std::min;using std::max;
static constexpr double INF=std::numeric_limits<double>::infinity();
inline double dn(double x){return std::nextafter(x,-INF);} inline double up(double x){return std::nextafter(x,INF);}
struct I {
 double l,h;
 I(double x=0):l(x),h(x){} I(double l_,double h_):l(l_),h(h_){if(!(l<=h))throw std::runtime_error("bad interval");}
 double width()const{return up(h-l);} double mid()const{return l+(h-l)*.5;}
};
inline I operator+(I a,I b){return {dn(a.l+b.l),up(a.h+b.h)};}
inline I operator-(I a){return {-a.h,-a.l};}
inline I operator-(I a,I b){return a+(-b);}
inline I operator*(I a,I b){double x=a.l*b.l,y=a.l*b.h,z=a.h*b.l,w=a.h*b.h;return {dn(min(min(x,y),min(z,w))),up(max(max(x,y),max(z,w)))};}
inline I operator/(I a,I b){if(b.l<=0&&b.h>=0)throw std::runtime_error("division by zero interval");return a*I(dn(1/b.h),up(1/b.l));}
inline I ab(I a){if(a.l>=0)return a;if(a.h<=0)return -a;return {0,max(-a.l,a.h)};}
inline I sq(I a){a=ab(a);return {max(0.,dn(a.l*a.l)),up(a.h*a.h)};}
inline I cube(I a){return sq(a)*a;}
inline double maxabs(I a){return max(-a.l,a.h);}
inline I hull(I a,I b){return {min(a.l,b.l),max(a.h,b.h)};}
struct MP {
 mpfr_t x,a,z;
 MP(){mpfr_init2(x,96);mpfr_init2(a,96);mpfr_init2(z,96);}
 ~MP(){mpfr_clear(x);mpfr_clear(a);mpfr_clear(z);}
 double pow(double v,double e,mpfr_rnd_t r){if(v==0&&e>0)return 0;if(v==1||e==0)return 1;if(v<=0)throw std::runtime_error("power domain");mpfr_set_d(x,v,MPFR_RNDN);mpfr_set_d(a,e,MPFR_RNDN);mpfr_pow(z,x,a,r);return mpfr_get_d(z,r);}
 I log(double v){mpfr_set_d(x,v,MPFR_RNDN);mpfr_log(z,x,MPFR_RNDD);double l=mpfr_get_d(z,MPFR_RNDD);mpfr_log(z,x,MPFR_RNDU);return {l,mpfr_get_d(z,MPFR_RNDU)};}
 I power(double v,I e){return {pow(v,v<1?e.h:e.l,MPFR_RNDD),pow(v,v<1?e.l:e.h,MPFR_RNDU)};}
} mp;
I Q,P,R,S;
static constexpr int NG=4096,KLO=-1074,KHI=16;
struct FastPower {
 I exponent,c2,c3;std::array<I,NG> tab;std::array<I,KHI-KLO+1> factor;
 void init(I a){exponent=a;c2=a*(a-I(1))/I(2);c3=a*(a-I(1))*(a-I(2))/I(6);
  for(int j=0;j<NG;j++){double b=1.+double(j)/NG;tab[j]=mp.power(b,a);}
  for(int k=KLO;k<=KHI;k++)factor[k-KLO]=mp.power(2,I(k)*a);
 }
 I endpoint(double x) const {
  if(x==0)return I(0);if(x==1)return I(1);if(x<0||!std::isfinite(x))throw std::runtime_error("nonpositive power base");
  int k;double m=std::frexp(x,&k)*2;--k;
  if(k<KLO||k>KHI)return mp.power(x,exponent);
  int j=int((m-1)*NG);assert(0<=j&&j<NG);double b=1.+double(j)/NG;
  double z0=(m-b)/b;I z(max(0.,dn(z0)),up(z0));
  I poly=I(1)+z*(exponent+z*(c2+z*c3));
  double rem=sq(sq(z)).h; // exponents in (0,2): absolute fourth derivative <= 12, so remainder <= z^4
  I res=factor[k-KLO]*tab[j]*(poly+I(-rem,rem));res.l=max(0.,res.l);return res;
 }
 I eval(I x)const{if(x.l<0)throw std::runtime_error("negative power base");I lo=endpoint(x.l);if(x.l==x.h)return lo;return {lo.l,endpoint(x.h).h};}
} FR,FS;
I fr(I x){return FR.eval(ab(x));}
I fs(I x){return FS.eval(ab(x));}
I fp(I x){return ab(x)*fr(x);}
I phi(I x){if(x.l>=0)return FR.eval(x);if(x.h<=0)return -FR.eval(-x);return {-FR.endpoint(-x.l).h,FR.endpoint(x.h).h};}
using Box=std::array<I,4>;
struct AD { I v;std::array<I,4> g;AD(I x=I(0)):v(x){g.fill(I(0));} AD(double x):AD(I(x)){} static AD var(I x,int i){AD a(x);a.g[i]=I(1);return a;} };
AD operator+(AD a,AD b){AD z(a.v+b.v);for(int i=0;i<4;i++)z.g[i]=a.g[i]+b.g[i];return z;}
AD operator-(AD a){AD z(-a.v);for(int i=0;i<4;i++)z.g[i]=-a.g[i];return z;}
AD operator-(AD a,AD b){return a+(-b);}
AD operator*(AD a,AD b){AD z(a.v*b.v);for(int i=0;i<4;i++)z.g[i]=a.g[i]*b.v+a.v*b.g[i];return z;}
AD operator/(AD a,AD b){AD z(a.v/b.v);for(int i=0;i<4;i++)z.g[i]=(a.g[i]-z.v*b.g[i])/b.v;return z;}
AD chain(AD x,I val,I deriv){AD a(val);for(int i=0;i<4;i++)a.g[i]=deriv*x.g[i];return a;}
AD ar(AD x){return chain(x,fr(x.v),R*fs(x.v));} // positive x only
AD as(AD x){return chain(x,fs(x.v),S*fs(x.v)/x.v);} // positive x only
AD ap(AD x){return chain(x,fp(x.v),P*phi(x.v));}
AD aph(AD x){return chain(x,phi(x.v),R*fs(x.v));}
bool high_mode=false;
struct Data{std::array<I,3>w,b,z;I u;};
AD first(const Box& box,int chart,Data* data=nullptr){
 AD a=AD::var(box[0],0),k=AD::var(box[1],1);AD t=a/(1-a),v=ar(t),mu=k*(1-as(t));
 std::array<AD,3> row;row[chart]=AD(1);row[(chart+1)%3]=AD::var(box[2],2);row[(chart+2)%3]=AD::var(box[3],3);
 AD e=row[0],y=row[1],u=row[2];
 std::array<AD,3> w={a,(1-a-a*k)*.5,(1-a+a*k)*.5},b={1-2*v,v+mu,v-mu},z={e+k*y,y-t*e,-y-t*e};
 if(high_mode){b[0]=b[0]+AD(I(3)/I(25))*k;b[1]=b[1]+AD(I(9)/I(50))*k;b[2]=b[2]-AD(I(3)/I(10))*k;}
 AD h=ap(u);for(int i=0;i<3;i++){h=h-AD(P)*u*aph(z[i])+AD(R)*b[i]*ap(z[i]);if(data){data->w[i]=w[i].v;data->b[i]=b[i].v;data->z[i]=z[i].v;}}
 if(data)data->u=u.v;return h;
}
// Exact range enclosure of H''/(p*r), using endpoint hulls for fractional-linear quantities.
I second(const Data& d,I ep){
 I out(0),om=I(1)-ep;I inv=I(1)/cube(om);
 for(int i=0;i<3;i++){
  I w=d.w[i],b=d.b[i],z=d.z[i],u=d.u;
  I delta=(I(1)-w)*u-b*z;
  I wl=w+I(ep.l)*(b-w),wh=w+I(ep.h)*(b-w),alpha=hull(wl,wh);
  if(alpha.l<=0||w.l<=0)return I(-INF,INF);
  I ui=hull(z-I(ep.l)/(I(1)-I(ep.l))*u,z-I(ep.h)/(I(1)-I(ep.h))*u);
  // v=z+eps*delta/alpha: avoids subtracting two large numerator terms.
  I vi=hull(z+I(ep.l)*delta/wl,z+I(ep.h)*delta/wh);
  out=out+w*sq(u)*inv*fs(ui)-sq(w*delta)/cube(alpha)*fs(vi);
 }
 return out;
}
struct Node{Box b;int depth;};
uint64_t nodes=0,accepted=0,discarded=0,hpos=0,split=0;int maxdepth=0;double mincert=INF;
double Emax;I Ei;
// A positive lower bound is sufficient; when second derivative is nonnegative,
// the previously proved first derivative gradient inequality gives H'(0)>=0.
bool accept(const Box& b,int chart,std::array<double,4>& score,double& lb){
 Data d;AD h=first(b,chart,&d);Box c;for(int i=0;i<4;i++)c[i]=I(b[i].mid());
 I mv=first(c,chart).v;for(int i=0;i<4;i++){I dx=b[i]-c[i];mv=mv+h.g[i]*dx;score[i]=maxabs(h.g[i])*b[i].width();}
 double low=max(h.v.l,mv.l);if(!high_mode)low=max(0.,low); // exact prior theorem H'(0)>=0 on sorted-face domain
 // Uniformly over 0<=eps<=Emax, use H(eps)/eps >= H'(0)+(eps/2)*min H''.
 for(int parts: {1,4,16,64}){
  double min2=INF;bool fail=false;I remainder(0);
  for(int j=0;j<parts;j++){
   I ep=Ei*I(double(j)/parts,double(j+1)/parts);ep.l=max(0.,ep.l);
   double lower=(P*R*second(d,ep)).l;min2=min(min2,lower);
   if(min2==-INF){fail=true;break;}
   // For s<=eps<=Emax, (1-s/eps)<=(1-s/Emax). Use only negative lower bounds.
   I weight=I(1)/I(parts)*(I(1)-I(2*j+1)/I(2*parts));
   remainder=remainder+weight*I(min(0.,lower));
  }
  if(fail)continue;
  if(min2>=0&&low>=0){++hpos;lb=low;return true;}
  lb=(I(low)+Ei*remainder).l;if(lb>=0)return true;
 }
 return false;
}
void stats(const char* type,int chart,size_t pending){std::cout<<type<<" chart "<<chart<<" nodes "<<nodes<<" accepted "<<accepted<<" discarded "<<discarded<<" positiveH2 "<<hpos<<" split "<<split<<" pending "<<pending<<" maxdepth "<<maxdepth<<" mincert "<<std::setprecision(17)<<mincert<<std::endl;}
bool run(int chart,I alo,I ahi,I e,uint64_t limit){
 Ei=e;Emax=e.h;std::vector<Node> st{{{I(alo.l,ahi.h),I(0,1),I(-1,1),I(-1,1)},0}};
 while(!st.empty()){
  Node n=st.back();st.pop_back();++nodes;maxdepth=max(maxdepth,n.depth);
  if(nodes>limit){stats("LIMIT",chart,st.size()+1);return false;}
  // sorted w0<=w1, w2<=1/2 by k<=1; a(3+k)<=1
  if((n.b[0]*(I(3)+n.b[1])).l>1){++discarded;continue;}
  std::array<double,4> score;double lb=0;
  if(accept(n.b,chart,score,lb)){++accepted;mincert=min(mincert,lb);continue;}
  // Largest normalized width avoids starvation from small derivative scores of H1.
  int j=0;double best=-1;
  for(int i=0;i<4;i++){
   double scale=(i==0?.25:(i==1?1.:2.));double s=n.b[i].width()/scale;
   // mild derivative weighting; Hessian variation matters even if H1 nearly stationary.
   s*=1.+std::min(4.,score[i]);if(s>best){best=s;j=i;}
  }
  double m=n.b[j].mid();if(n.depth>100||!(n.b[j].l<m&&m<n.b[j].h)){
   stats("FAIL",chart,st.size());for(I x:n.b)std::cerr<<'['<<x.l<<','<<x.h<<"] ";std::cerr<<"lb "<<lb<<'\n';return false;}
  Node l=n,r=n;l.b[j].h=m;r.b[j].l=m;l.depth=r.depth=n.depth+1;st.push_back(r);st.push_back(l);++split;
  if(nodes%100000==0)stats("PROGRESS",chart,st.size());
 }
 stats("PASS",chart,0);return true;
}
int main(int argc,char** argv){assert(std::numeric_limits<double>::is_iec559&&std::fegetround()==FE_TONEAREST);Q=mp.log(3)/mp.log(2);R=I(1)/(Q-I(1));P=R+I(1);S=R-I(1);FR.init(R);FS.init(S);assert(R.l>1&&R.h<2);int chart=argc>1?std::atoi(argv[1]):0;high_mode=argc>2?std::atoi(argv[2])!=0:false;uint64_t lim=argc>3?std::strtoull(argv[3],nullptr,10):10000000;I cut=I(13)/I(50);return run(chart,high_mode?cut:I(1)/I(24),high_mode?I(1)/I(3):cut,I(1)/I(80),lim)?0:1;}
