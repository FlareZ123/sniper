// Rigorous uniform-exponent interval certificate (MPFR directed logs/powers, outward binary64 arithmetic).
// Build: g++ -O3 -std=c++17 -ffp-contract=off -fno-fast-math file.cpp -lmpfr -lgmp
#include <algorithm>
#include <array>
#include <cassert>
#include <cfenv>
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
// Public MPFR ABI for environments with runtime library but no development header.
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
 double width()const{return up(h-l);} double mid()const{return l+(h-l)*0.5;}
 bool pt()const{return l==h;}
};
inline I operator+(I a,I b){return {dn(a.l+b.l),up(a.h+b.h)};}
inline I operator-(I a){return {-a.h,-a.l};}
inline I operator-(I a,I b){return a+(-b);}
inline I operator*(I a,I b){double x=a.l*b.l,y=a.l*b.h,z=a.h*b.l,w=a.h*b.h;return {dn(min(min(x,y),min(z,w))),up(max(max(x,y),max(z,w)))};}
inline I operator/(I a,I b){if(b.l<=0&&b.h>=0)throw std::runtime_error("division by zero interval");return a*I(dn(1/b.h),up(1/b.l));}
inline I hull(I a,I b){return {min(a.l,b.l),max(a.h,b.h)};}
inline I inter(I a,I b){return {max(a.l,b.l),min(a.h,b.h)};}
inline I ab(I a){if(a.l>=0)return a;if(a.h<=0)return -a;return {0,max(-a.l,a.h)};}
inline double maxabs(I a){return max(-a.l,a.h);}
struct MP {
 mpfr_t x,a,z;
 MP(){mpfr_init2(x,80);mpfr_init2(a,80);mpfr_init2(z,80);}
 ~MP(){mpfr_clear(x);mpfr_clear(a);mpfr_clear(z);}
 double pow(double v,double e,mpfr_rnd_t r){if(v==0&&e>0)return 0;if(v==1||e==0)return 1;if(v<=0)throw std::runtime_error("power domain");mpfr_set_d(x,v,MPFR_RNDN);mpfr_set_d(a,e,MPFR_RNDN);mpfr_pow(z,x,a,r);return mpfr_get_d(z,r);}
 I log(double v){mpfr_set_d(x,v,MPFR_RNDN);mpfr_log(z,x,MPFR_RNDD);double l=mpfr_get_d(z,MPFR_RNDD);mpfr_log(z,x,MPFR_RNDU);return {l,mpfr_get_d(z,MPFR_RNDU)};}
} mp;
// Exponent interval has fixed sign. All inputs are exact binary64 endpoints.
I pw(I x,I a){if(x.l<0)throw std::runtime_error("negative power base");if(a.l>=0)return {x.l==0?0:mp.pow(x.l,x.l<=1?a.h:a.l,MPFR_RNDD),x.h==0?1:mp.pow(x.h,x.h<=1?a.l:a.h,MPFR_RNDU)};if(a.h<=0)return {mp.pow(x.h,x.h<=1?a.h:a.l,MPFR_RNDD),mp.pow(x.l,x.l<=1?a.l:a.h,MPFR_RNDU)};throw std::runtime_error("power exponent straddles zero");}
I sp(I x,I a){if(a.l<=0)throw std::runtime_error("signed power exponent");if(x.l>=0)return pw(x,a);if(x.h<=0)return -pw(-x,a);return {-pw(I(-x.l),a).h,pw(I(x.h),a).h};}
I ap(I x,I a){return pw(ab(x),a);}
I Q,R,P,RM,QM,QM2,RM2,CQ;
const double T0=1.0/64;
using Box=std::array<I,4>; // T,kappa,z,r; t=T0+T*(1/(2+kappa)-T0)
struct Eval {I H; std::array<I,4> G;};
// Enclose x^a log(x), continuous at x=0, for x>=0,a>0.
I plog(I x,I a){
 if(x.l<0||a.l<=0)throw std::runtime_error("power-log domain");
 auto val=[&](double v,double e){return v==0?I(0):pw(I(v),I(e))*mp.log(v);};
 I l0=val(x.l,a.l),l1=val(x.h,a.l),h0=val(x.l,a.h),h1=val(x.h,a.h);
 double lo=min(l0.l,l1.l),hi=max(h0.h,h1.h);
 // For fixed exponent the only interior extremum is a minimum at exp(-1/a).
 // Across exponents x^a log x is nondecreasing. 1/e < 3/8.
 bool maybe=(x.l==0||(I(1)+I(a.l)*mp.log(x.l)).l<=0)
          &&(x.h>0&&(I(1)+I(a.l)*mp.log(x.h)).h>=0);
 if(maybe)lo=min(lo,(-I(3.0/8)/I(a.l)).l);
 return {lo,hi};
}
I splog(I x,I a){if(x.l>=0)return plog(x,a);if(x.h<=0)return -plog(-x,a);return hull(-plog(I(0,-x.l),a),plog(I(0,x.h),a));}
I t_at(I T,I k){return I(T0)+T*(I(1)/(I(2)+k)-I(T0));}
Eval eval(const Box& b,int chart,bool grads){
 I T=b[0], k=b[1], z=b[2];
 R=b[3];P=R+I(1);QM=I(1)/R;Q=I(1)+QM;RM=inter(R-I(1),I(0,1));QM2=inter(Q-I(2),I(-1,0));RM2=inter(R-I(2),I(-1,0));CQ=pw(I(2),-QM2);
 I t=I(t_at(I(T.l),I(k.h)).l,t_at(I(T.h),I(k.l)).h); t=inter(t,I(T0,0.5));
 I x,u,v,duv,xtk,xtz;
 if(chart==0){x=I(1)+k*z;u=z+t;v=z-t;duv=I(2)*t;xtk=z;xtz=k;}
 else{x=k+z;u=I(1)+t*z;v=I(1)-t*z;duv=I(2)*t*z;xtk=I(1);xtz=I(1);}
 I tu=pw(t,RM),lam=I(2)*t*tu,mu=k*(I(1)-tu);
 I X=sp(x,R),U=sp(u,R),V=sp(v,R),D=U-V;
 I UV=hull(u,v),upow=ap(u,RM),vpow=ap(v,RM),S=upow+vpow;
 D=inter(D,duv*R*ap(UV,RM));
 I px=ap(x,P),pu=ap(u,P),pv=ap(v,P),g=(pu+pv)*I(0.5),h=pu-pv;
 h=inter(h,duv*P*sp(UV,R));
 I W=X-D,F=ap(W,Q);
 I H=(I(1)-lam)*px+lam*g-mu*h-F-I(1.0/64)*t*tu*(I(1)-k);
 Eval out{H,{I(),I(),I(),I()}};
 if(!grads || H.l>0)return out;
 I phi=sp(W,QM), delta=x-phi;
 I XW=hull(X,W);
 if(XW.l>0||XW.h<0) delta=inter(delta,D*QM*ap(XW,QM2));
 else {I bnd=CQ*ap(D,QM); I dlim(-bnd.h,bnd.h); if(D.l>=0)dlim.l=0; if(D.h<=0)dlim.h=0;delta=inter(delta,dlim);}
 I xpart=P*ap(x,RM)*(delta-lam*x);
 I lamt=I(2)*R*tu, mut=-k*RM*pw(t,RM2), muk=I(1)-tu;
 // Common derivative for changing u and v oppositely: d/da, u_a=1,v_a=-1.
 I anti=lam*P*D*I(0.5)+P*((phi-mu*u)*upow+(phi-mu*v)*vpow);
 I Ht=lamt*(g-px)-mut*h+(chart==0?anti:z*anti)-I(1.0/64)*R*tu*(I(1)-k);
 I Hk=xpart*xtk-muk*h+I(1.0/64)*t*tu;
 I Hz;
 if(chart==0){
   I dpow=upow-vpow;
   // Refine difference of |u|^(r-1) by MVT when the segment avoids zero.
   if(UV.l>0||UV.h<0){I dd=RM*ap(UV,RM2);if(UV.h<0)dd=-dd;dpow=inter(dpow,duv*dd);}
   Hz=xpart*xtz+lam*P*(U+V)*I(0.5)-mu*P*D+P*phi*dpow;
 }else Hz=xpart+t*anti;
 I dtT=I(1)/(I(2)+k)-I(T0), dtk=-T/((I(2)+k)*(I(2)+k));
 I logt=hull(mp.log(t.l),mp.log(t.h));
 I pxr=plog(ab(x),P), pur=plog(ab(u),P), pvr=plog(ab(v),P);
 I Wr=splog(x,R)-splog(u,R)+splog(v,R);
 I Hr=(I(1)-lam)*pxr+lam*(pur+pvr)*I(0.5)-mu*(pur-pvr)-Q*phi*Wr
      +plog(ab(W),Q)/(R*R)+lam*logt*(g-px)+k*tu*logt*h
      -I(1.0/64)*t*tu*logt*(I(1)-k);
 out.G={Ht*dtT,Hk+Ht*dtk,Hz,Hr};
 return out;
}
struct Node{Box b;int depth;};
uint64_t nodes=0,accepted=0,analytic=0,collapses=0,splits=0,centered=0,direct=0;
int maxdepth=0; double mincert=INF;
void report(int chart,size_t pending){std::cout<<"chart "<<chart<<" nodes "<<nodes<<" accepted "<<accepted<<" analytic "<<analytic<<" collapse "<<collapses<<" split "<<splits<<" direct "<<direct<<" centered "<<centered<<" pending "<<pending<<" maxdepth "<<maxdepth<<" mincert "<<std::setprecision(15)<<mincert<<std::endl;}
bool special(const Box& b,int chart){return chart==1&&b[1].l>=15.0/16&&b[2].l>=-1.0/32&&b[2].h<=1.0/32;}
bool run(int chart,uint64_t limit){
 std::vector<Node> st{{{I(0,1),I(0,1),I(-1,1),I(1,1751.0/1024)},0}};
 while(!st.empty()){
  Node n=st.back();st.pop_back();Box b=n.b; ++nodes;maxdepth=max(maxdepth,n.depth);
  if(nodes>limit){report(chart,st.size());std::cout<<"LIMIT\n";return false;}
  if(nodes%100000==0)report(chart,st.size());
  bool done=false;
  for(int pass=0;pass<5;pass++){
   if(special(b,chart)){++analytic;++accepted;done=true;break;}
   Eval E=eval(b,chart,true);
   if(E.H.l>0){++direct;++accepted;mincert=min(mincert,E.H.l);done=true;break;}
   int collapse=-1; double score=-1; bool useLo=false;
   for(int j=0;j<4;j++)if(!b[j].pt()&&(E.G[j].l>0||E.G[j].h<0)){
    double s=b[j].width()*maxabs(E.G[j]);if(s>score){collapse=j;score=s;useLo=E.G[j].l>0;}}
   if(collapse>=0){b[collapse]=I(useLo?b[collapse].l:b[collapse].h);++collapses;continue;}
   Box center=b; for(int j=0;j<4;j++)center[j]=I(b[j].mid());
   I HC=eval(center,chart,false).H;
   I lb=HC;
   for(int j=0;j<4;j++)lb=lb+E.G[j]*(b[j]-center[j]);
   if(lb.l>0){++centered;++accepted;mincert=min(mincert,lb.l);done=true;break;}
   if(HC.h<0){std::cout<<"NEGATIVE center chart "<<chart<<" "<<std::setprecision(17)<<center[0].l<<" "<<center[1].l<<" "<<center[2].l<<" H "<<HC.l<<" "<<HC.h<<std::endl;return false;}
   int jbest=-1;double best=-1;
   for(int j=0;j<4;j++)if(!b[j].pt()){
    double s=b[j].width()*maxabs(E.G[j]);if(s>best){best=s;jbest=j;}}
   if(jbest<0||n.depth>=100){std::cout<<"FAIL chart "<<chart<<" depth "<<n.depth<<" Hc "<<HC.l<<" "<<HC.h<<" box ";for(I d:b)std::cout<<"["<<std::setprecision(17)<<d.l<<","<<d.h<<"] ";std::cout<<std::endl;return false;}
   double m=b[jbest].mid();if(!(b[jbest].l<m&&m<b[jbest].h)){std::cout<<"SPLIT PRECISION\n";return false;}
   Box left=b,right=b;left[jbest].h=m;right[jbest].l=m;
   st.push_back({right,n.depth+1});st.push_back({left,n.depth+1});++splits;done=true;break;
  }
  if(!done)throw std::runtime_error("collapse loop");
 }
 report(chart,0);return true;
}
int main(int argc,char**argv){
 assert(std::numeric_limits<double>::is_iec559&&std::fegetround()==FE_TONEAREST);
 std::cout<<std::setprecision(17)<<"r in [1,1751/1024], q=1+1/r, slack coefficient 1/64\n";
 uint64_t lim=argc>1?std::strtoull(argv[1],nullptr,10):10000000;
 int first=argc>2?std::atoi(argv[2]):0,last=argc>2?first:1;
 for(int chart=first;chart<=last;chart++)if(!run(chart,lim))return 1;
 std::cout<<"PASS\n";
}
