// Rigorous outward interval certificate: positive-mixed bent-contour band.
// Build: g++ -O3 -std=c++17 -fno-fast-math -ffp-contract=off poscert.cpp -lmpfr -lgmp -o poscert
#include <algorithm>
#include <array>
#include <cassert>
#include <cfenv>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <utility>
#include <vector>
#if __has_include(<mpfr.h>)
#include <mpfr.h>
#else
// Public MPFR 4.x ABI declarations for systems with runtime but no dev header.
#include <gmp.h>
extern "C" {
using mpfr_prec_t=long; using mpfr_exp_t=long; using mpfr_sign_t=int;
struct __mpfr_struct {mpfr_prec_t _mpfr_prec;mpfr_sign_t _mpfr_sign;mpfr_exp_t _mpfr_exp;mp_limb_t* _mpfr_d;};
using mpfr_ptr=__mpfr_struct*; using mpfr_srcptr=const __mpfr_struct*;
using mpfr_t=__mpfr_struct[1];
enum mpfr_rnd_t {MPFR_RNDN=0,MPFR_RNDZ,MPFR_RNDU,MPFR_RNDD,MPFR_RNDA,MPFR_RNDF};
void mpfr_init2(mpfr_ptr,mpfr_prec_t);void mpfr_clear(mpfr_ptr);
int mpfr_set_d(mpfr_ptr,double,mpfr_rnd_t);double mpfr_get_d(mpfr_srcptr,mpfr_rnd_t);
int mpfr_exp(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t);int mpfr_log(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t);
int mpfr_log1p(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t);int mpfr_sin(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t);
int mpfr_cos(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t);int mpfr_atan(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t);
int mpfr_li2(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t);int mpfr_const_pi(mpfr_ptr,mpfr_rnd_t);
}
#endif
using std::min;using std::max;
static_assert(std::numeric_limits<double>::is_iec559);
const double INF=std::numeric_limits<double>::infinity();
inline double dn(double x){return std::nextafter(x,-INF);}inline double up(double x){return std::nextafter(x,INF);}
struct I {
 double l,h;
 I(double x=0):l(x),h(x){} I(double a,double b):l(a),h(b){if(!(a<=b))throw std::domain_error("empty interval");}
 double mid()const{return l+(h-l)/2;}double width()const{return h-l;}
};
std::ostream& operator<<(std::ostream& o,I x){return o<<'['<<x.l<<','<<x.h<<']';}
I operator+(I a,I b){return {dn(a.l+b.l),up(a.h+b.h)};}I operator-(I a){return {-a.h,-a.l};}
I operator-(I a,I b){return a+-b;}
I operator*(I a,I b){auto [lo,hi]=std::minmax({a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h});return {dn(lo),up(hi)};}
I operator/(I a,I b){if(b.l<=0&&b.h>=0)throw std::domain_error("division");return a*I(dn(1/b.h),up(1/b.l));}
I sq(I a){double l=(a.l<=0&&a.h>=0)?0:min(a.l*a.l,a.h*a.h);return {max(0.,dn(l)),up(max(a.l*a.l,a.h*a.h))};}
I R(int n,int d=1){return I(n)/I(d);} // exact rational enclosure
I intersect(I a,I b){return {max(a.l,b.l),min(a.h,b.h)};}I hull(I a,I b){return {min(a.l,b.l),max(a.h,b.h)};}
I imin(I a,I b){return {min(a.l,b.l),min(a.h,b.h)};}I clip(I a,double l,double h){return intersect(a,I(l,h));}
struct MP {mpfr_t a,b;MP(){mpfr_init2(a,80);mpfr_init2(b,80);}~MP(){mpfr_clear(a);mpfr_clear(b);}};
thread_local MP mp;
using Fp=int(*)(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t);
double trans(Fp f,double x,mpfr_rnd_t r){mpfr_set_d(mp.a,x,MPFR_RNDN);f(mp.b,mp.a,r);return mpfr_get_d(mp.b,r);}
I mono(Fp f,I a){return {trans(f,a.l,MPFR_RNDD),trans(f,a.h,MPFR_RNDU)};}
I exp(I a){return mono(mpfr_exp,a);}I log(I a){if(a.l<=0)throw std::domain_error("log");return mono(mpfr_log,a);}
I atan(I a){return mono(mpfr_atan,a);}I li2(I a){a=clip(a,0,1);return mono(mpfr_li2,a);}
I pi(){mpfr_const_pi(mp.b,MPFR_RNDD);double l=mpfr_get_d(mp.b,MPFR_RNDD);mpfr_const_pi(mp.b,MPFR_RNDU);return {l,mpfr_get_d(mp.b,MPFR_RNDU)};}
const I PI=pi();
I sinp(I a){ // 0 <= a <= pi (endpoint overhang only by interval rounding)
 a=clip(a,0,PI.h); double l=min(trans(mpfr_sin,a.l,MPFR_RNDD),trans(mpfr_sin,a.h,MPFR_RNDD));
 double h=max(trans(mpfr_sin,a.l,MPFR_RNDU),trans(mpfr_sin,a.h,MPFR_RNDU));if(a.l<=(PI/2).h&&a.h>=(PI/2).l)h=1;
 return {max(0.,l),min(1.,h)};
}
I cosp(I a){a=clip(a,0,PI.h);return {max(-1.,trans(mpfr_cos,a.h,MPFR_RNDD)),min(1.,trans(mpfr_cos,a.l,MPFR_RNDU))};}
I sincpoint(double x){if(x==0)return I(1);return sinp(I(x))/I(x);}
I sinc(I a){a=clip(a,0,PI.h);return {sincpoint(a.h).l,sincpoint(a.l).h};}
I logquot(I a){ // -log(1-a)/a, nonnegative argument below one
 a=clip(a,0,1);if(a.h>=1)throw std::domain_error("logquot");
 auto point=[](double x)->I{if(x==0)return I(1);if(x<1e-8)return {1, (I(1)/(1-I(x))).h};return -mono(mpfr_log1p,I(-x))/I(x);};
 return {point(a.l).l,point(a.h).h};
}
// Finite dimensional interval AD; centered enclosure along line segments.
template<size_t N> struct AD {
 I v;std::array<I,N> g{};
 AD(I x=I(0)):v(x){} AD(double x):v(x){}
 static AD var(I x,size_t j){AD a(x);a.g[j]=I(1);return a;}
 friend AD operator+(AD a,AD b){AD z(a.v+b.v);for(size_t i=0;i<N;i++)z.g[i]=a.g[i]+b.g[i];return z;}
 friend AD operator-(AD a){AD z(-a.v);for(size_t i=0;i<N;i++)z.g[i]=-a.g[i];return z;}
 friend AD operator-(AD a,AD b){return a+-b;}
 friend AD operator*(AD a,AD b){AD z(a.v*b.v);for(size_t i=0;i<N;i++)z.g[i]=a.g[i]*b.v+a.v*b.g[i];return z;}
 friend AD operator/(AD a,AD b){AD z(a.v/b.v);for(size_t i=0;i<N;i++)z.g[i]=(a.g[i]-z.v*b.g[i])/b.v;return z;}
 friend AD sq(AD a){AD z(sq(a.v));for(size_t i=0;i<N;i++)z.g[i]=2*a.v*a.g[i];return z;}
 friend AD exp(AD a){AD z(exp(a.v));for(size_t i=0;i<N;i++)z.g[i]=z.v*a.g[i];return z;}
 friend AD log(AD a){AD z(log(a.v));for(size_t i=0;i<N;i++)z.g[i]=a.g[i]/a.v;return z;}
 friend AD li2(AD a){AD z(li2(a.v));I d=logquot(a.v);for(size_t i=0;i<N;i++)z.g[i]=d*a.g[i];return z;}
 friend AD imin(AD a,AD b){if(a.v.h<=b.v.l)return a;if(b.v.h<=a.v.l)return b;AD z(imin(a.v,b.v));for(size_t i=0;i<N;i++)z.g[i]=hull(a.g[i],b.g[i]);return z;}
};
template<size_t N,typename Fn> I centered(Fn f,std::array<I,N> const& box){
 std::array<AD<N>,N> a,m;for(size_t i=0;i<N;i++){a[i]=AD<N>::var(box[i],i);m[i]=AD<N>::var(I(box[i].mid()),i);}auto full=f(a);I val=f(m).v;for(size_t i=0;i<N;i++)val=val+full.g[i]*(box[i]-I(box[i].mid()));return intersect(val,full.v);
}
// Stable phase identity valid also at B=0; c>=1/20.
template<typename T> struct P {T A,a,Y,V,M;};
template<typename T> P<T> params(T B,T c){
 T A=T(R(190,100))+T(R(8,10))*B+T(R(98,100))*sq(B)+T(R(1,2))*(c-T(R(3,10)));
 T a=imin(A-T(R(15,100)),log(T(R(9,10))/c));
 T Y=T(R(103,100))+T(R(53,100))*B;
 T V=T(R(75,100))-T(R(22,100))*B-T(R(13,100))*sq(B)-T(R(8,100))*(c-T(R(3,10)));
 T M=T(R(55,100))-T(R(95,1000))*sq(B)+T(R(45,100))*(c-T(R(3,10)));
 return {A,a,Y,V,M};
}
template<typename T> T phi(T B,T c,T t){
 T D=1-B,r=exp(t),w=c/r,d=D*r;
 T a1=B+c+d,a0=1+w,L1=log(a1),L0=log(a0),L=log(D+w);
 T R1=B/a1,R0=B/a0;
 return sq(t)/2+li2(R0)-li2(R1)+t*L1+(L1-L0)*L-(L1-L0)*(L1+L0)/2;
}
template<typename T> T phip(T B,T c,T t){T D=1-B,r=exp(t),w=c/r,d=D*r,U=d/(c+d);return t+U*log(B+c+d)+(1-U)*log(1+w);}
// Horner with exact integer coefficients.
template<typename T> T P20(T X,bool deriv=false){static std::array<I,20> const co=[](){std::array<I,20> c;int64_t b=1;for(int k=1;k<=20;k++){b=b*(4*k-2)/k;c[k-1]=I(double(b))/I(2*k*k);}return c;}();T a=0;for(int k=20;k>=1;k--)a=a*X+T(co[k-1])*(deriv?k:1);return X*a;}
template<typename T> std::array<T,4> cuts(T B,T c,P<T> p){T ph=phi(B,c,-p.A),xi=phip(B,c,-p.A),II=-ph-p.A*xi,X=exp(xi-p.M),C=II-(T(R(823,1000))-P20(X))/p.V;return {ph,xi,X,C};}
template<typename T> T H(T B,T c,T t,P<T> p){T xi=phip(B,c,t);return phi(B,c,t)-t*xi+sq(xi-p.M)/(4*p.V);}
// theta(a,y)/y is increasing in a, and monotone in y with sign a-1.
// Here y <= 1.56 < pi/2. Evaluate only endpoints, with exact y=0 limit.
I theta_point(double a,double y){if(y==0)return I(a)/(1+I(a));I Y(y),A(a);return atan(A*sinp(Y)/(1+A*cosp(Y)))/Y;}
I theta_ratio(I a,I y){a=clip(a,0,INF);y=clip(y,0,R(156,100).h);double yl=a.l<=1?y.h:y.l,yh=a.h<=1?y.l:y.h;return {theta_point(a.l,yl).l,theta_point(a.h,yh).h};}
I K(I a){return 4*a/sq(1+a);}
I Jlocal(I B,I c,I t,I y){ // Im Phi'(t+iy)/y, y=0 by continuity
 I D=clip(1-B,0,1),r=exp(t),w=c/r,d=D*r;
 I U=clip(d/(d+c),0,1),S=clip(sq(sinp(y/2)),0,1),co=cosp(y);
 I ku=clip(1-sq(2*U-1),0,1); I den=1-ku*S;
 I Re=clip(U*(U+(1-U)*co)/den,0,1),Im=ku*sinc(y)/(4*den);
 I a1=d/(B+c),k1=clip(K(a1),0,1),k0=clip(K(w),0,1);
 I L=log(r+B*(1-r)/(1+w))+(log(1-k1*S)-log(1-k0*S))/2;
 // 1-Re*theta1 etc; algebraic stable when Re near zero.
 return 1+Re*theta_ratio(a1,y)-(1-Re)*theta_ratio(w,y)+Im*L;
}
// Right normalized positive-part integral. L=(k(v)-k(u))/(x(1-x))
// after b=(1-x)/x. The sign reduction is exact, not a quadrature guess.
struct Qcell {I L,ku,kv;};
std::vector<Qcell> qcells(I B,I c,P<I> p,int n){
 I D=clip(1-B,0,1),r=exp(-p.a),w=clip(c/r,0,R(9,10).h),len=1/(1+B);std::vector<Qcell> out;out.reserve(n);
 const I kmax=K(R(9,10));
 for(int j=0;j<n;j++){
  I x=I(double(j)/n,double(j+1)/n)*len; // n is a power of 2
  I Pv=1+(D+w-1)*x,Pu=1+(c+D*r-1)*x,Pm=1+(D+c-1)*x;
  I T=(1-x)*(c-D*sq(r))+x*(sq(c)-sq(D*r));
  I L=4*Pm*T/(r*sq(Pv)*sq(Pu));if(L.h<=0){out.push_back({0,0,0});continue;}
  // v and u are positive; on the positive part u<=v<=.9.
  I v=w*x/(1-B*x);v=clip(v,0,R(9,10).h);
  I u=D*r*x/(1+(c-1)*x);
  // If the natural enclosure misses [0,.9] we have no positive part.
  if(u.l>R(9,10).h){out.push_back({0,0,0});continue;}
  u=clip(u,0,R(9,10).h);I kv=clip(K(v),0,kmax.h),ku=clip(K(u),0,kmax.h);
  // k is increasing on [0,.9]; use monotonic endpoint evaluations.
  kv=I(K(I(v.l)).l,K(I(v.h)).h);ku=I(K(I(u.l)).l,K(I(u.h)).h);
  if(ku.l>kv.h){out.push_back({0,0,0});continue;}
  out.push_back({I(0,L.h),I(0,min(ku.h,kv.h)),I(0,kv.h)});
 }
 return out;
}
I qnorm(std::vector<Qcell> const& cs,I B,I y){
 I h=y/2,S=clip(sq(sinp(h)),0,1),si=sq(sinc(h));double total=0;
 // The mean integral of 1/(1-k S) increases in both endpoint k's and S.
 // Evaluate at outward upper endpoints, using log1p exactly via MPFR.
 for(auto const& a:cs){if(a.L.h<=0)continue;I ku(a.ku.h),kv(a.kv.h),ss(S.h),den=1-ku*ss;
  I x=(kv-ku)*ss/den;x=clip(x,0,1);I av=logquot(x)/den;
  total=up(total+(a.L*av).h);
 }
 return I(0,((I(total)*I(si.h))/(8*I(double(cs.size()))*(1+B))).h);
}
struct Stats {uint64_t param=0,ref=0,hor=0,right=0,local=0;int depth=0;};
// dyadic subdivision of one dimension, callback may use nested checks.
template<typename Fn> bool one(Fn test,int depth,uint64_t &cnt){std::vector<std::pair<I,int>> s{{I(0,1),0}};uint64_t n=0;while(!s.empty()){auto [x,d]=s.back();s.pop_back();bool ok=false;try{ok=test(x);}catch(std::domain_error const&){}if(ok){++n;continue;}if(d>=depth)return false;double m=x.mid();s.push_back({I(x.l,m),d+1});s.push_back({I(m,x.h),d+1});}cnt+=n;return true;}
// A positive margin comparison for the unbounded right real saddle range.
bool realtail(I B,I c,P<I> p){
 // t>=10, B<=.93: D>=.07, U>=1-.3 e^-10/.07, L1>=t+log(.07).
 if(B.h<=R(93,100).l){I U=1-R(3,10)*exp(I(-10))/R(7,100),coef=1-2*p.V+U;
  return coef.l>0&&(10*coef+U*log(R(7,100))-p.M).l>0;
 }
 // B>=.93: use Phi'>=t at t>=0.
 if(B.l>=R(93,100).h)return (1-2*p.V).l>0&&(10*(1-2*p.V)-p.M).l>0;
 // The two estimates may be used separately on the sub-box; global V max
 // in the first estimate and high-B V max in the second are sufficient.
 I U=1-R(3,10)*exp(I(-10))/R(7,100),coef=1-2*p.V+U;
 auto pp=params(I(R(93,100).l,B.h),c);
 return coef.l>0&&(10*coef+U*log(R(7,100))-p.M).l>0&&(1-2*pp.V).l>0&&(10*(1-2*pp.V)-pp.M).l>0;
}
// Main rectangle test. Use centered enclosures only after natural ones fail.
bool cert(I B,I c,Stats& st,int verbose=0){
 try {
  auto p=params(B,c);if(!(p.A.l>p.a.h-1e-12&&p.a.l>0&&p.Y.h<1.57&&p.V.l>0&&p.V.h<1)){
    // A-a >= .15 by construction; natural interval can overlap.
    if(p.a.l<=0||p.Y.h>=1.57||p.V.l<=0||p.V.h>=1)return false;
  }
  std::array<I,2> box{B,c};
  I X=centered<2>([](auto a){auto p=params(a[0],a[1]);return exp(phip(a[0],a[1],-p.A)-p.M);},box);
  if(X.h>=R(24,100).l||X.l<=0)return false;
  if((p.a-P20(X,true)/p.V).l<=R(1,100).h||((-log(X)/2-P20(X,true))/p.V).l<=R(1,10).h)return false;
  I C=centered<2>([](auto a){auto p=params(a[0],a[1]);return cuts(a[0],a[1],p)[3];},box);
  if(C.l<=R(5,1000).h||!realtail(B,c,p))return false;
  if(verbose)std::cerr<<"cuts "<<X<<' '<<C<<'\n';
  // Uniform reference bound H+C>.004 on [-A,10].  H'=Phi'' psi/(2V).
  uint64_t refs=0,hs=0,rs=0,ls=0;
  for(bool pos:{false,true}){
   auto ref_fn=[&](I x){
    I t=pos?10*x:-p.A*(1-x);
    // Phi(t) >= t^2/2 and Phi'(t)>=t on t>=0.  This avoids
    // near-B=1 interval cancellation at large positive saddle t.
    if(pos){I v=I(.5)-p.V,tt=I(max(0.,t.l),t.h),F=v*sq(tt)-p.M*tt+C;
     if(F.l>R(4,1000).h)return true;
     if((2*v*tt-p.M).l>=0&&(v*sq(I(tt.l))-p.M*I(tt.l)+C).l>R(4,1000).h)return true;
    }
    I psi=phip(B,c,t)-p.M-2*p.V*t;
    if(pos)psi=intersect(psi,I(((1-2*p.V)*t-p.M).l,INF));
    I xx=x;if(psi.l>=0)xx=I(x.l);else if(psi.h<=0)xx=I(x.h);
    t=pos?10*xx:-p.A*(1-xx);
    try{if((H(B,c,t,p)+C).l>R(4,1000).h)return true;}catch(std::domain_error const&){}
    return centered<3>([pos](auto a){auto p=params(a[0],a[1]);auto t=pos?10*a[2]:-p.A*(1-a[2]);return H(a[0],a[1],t,p)+cuts(a[0],a[1],p)[3];},{B,c,xx}).l>R(4,1000).h;
   };
   if(!one(ref_fn,11,refs)){if(verbose)std::cerr<<"reference fail "<<pos<<'\n';return false;}
  }
  if(verbose)std::cerr<<"reference "<<refs<<'\n';
  // Local vertical plus horizontal connector. Jlocal > .008, and
  // integrate lambda*Jlocal on dyadic cells; exact cell weights.
  auto horiz_fn=[&](I x){
   I t=-p.A+(p.A-p.a)*x;
   I G=centered<3>([](auto a){auto p=params(a[0],a[1]);auto d=(p.A-p.a)*a[2];auto u=d-p.A;return phi(a[0],a[1],u)-phi(a[0],a[1],-p.A)-d*phip(a[0],a[1],-p.A);},{B,c,x});
   for(int N:{8,16,32,64}){
    double lower=0;bool ok=true;
    for(int j=0;j<N;j++){
     I y=I(double(j)/N,double(j+1)/N)*p.Y;
     I J=Jlocal(B,c,t,y);if(J.l<=R(8,1000).h){ok=false;break;}
     I wt=I(2*j+1)/I(2*N*N);lower=dn(lower+(wt*J).l);
    }
    if(ok&&(G-sq(p.Y)*I(lower)).h < -R(3,1000).h){ls+=N;return true;}
   }
   return false;
  };
  if(!one(horiz_fn,10,hs)){if(verbose)std::cerr<<"horizontal fail\n";return false;}
  if(verbose)std::cerr<<"horizontal "<<hs<<' '<<ls<<'\n';
  I G=centered<2>([](auto a){auto p=params(a[0],a[1]);return phi(a[0],a[1],-p.a)-phi(a[0],a[1],-p.A)-(p.A-p.a)*phip(a[0],a[1],-p.A);},box);
  if((G-sq(2*PI-p.Y)/2+R(48,100)*sq(p.Y)).h>=-R(3,1000).h)return false;
  // Right global: normalized positive-part integral for y in [0,Y]
  // and [Y,pi].  Periodicity handles the rest.  Adapt quadrature depth.
  bool right=false;
  for(int N:{32,64,128,256,512}){
   auto cs=qcells(B,c,p,N);uint64_t n1=0,n2=0;
   if(!one([&](I x){I y=p.Y*x;return qnorm(cs,B,y).h<R(48,100).l;},8,n1))continue;
   if(!one([&](I x){I y=p.Y+(PI-p.Y)*x,Q=qnorm(cs,B,y);return Q.h<R(48,100).l&&(G-sq(y)*(I(.5)-Q)).h<-R(3,1000).h;},9,n2))continue;
   rs=n1+n2;right=true;break;
  }
  if(!right){if(verbose)std::cerr<<"right fail "<<G<<'\n';return false;}
  if(verbose)std::cerr<<"right "<<rs<<'\n';
  st.param++;st.ref+=refs;st.hor+=hs;st.right+=rs;st.local+=ls;return true;
 }catch(std::domain_error const& e){if(verbose)std::cerr<<"domain "<<e.what()<<'\n';return false;}
}
int main(int argc,char**argv){
 assert(std::fegetround()==FE_TONEAREST);assert((sq(PI)/12).h<R(823,1000).l);assert(R(156,100).h<(PI/2).l);
 if(argc==5&&std::string(argv[1])=="point") {Stats st;I B(std::atof(argv[2])),c(std::atof(argv[3]));double rad=std::atof(argv[4]);B=clip(B+I(-rad,rad),0,1);c=clip(c+I(-rad,rad),R(1,20).l,R(3,10).h);std::cout<<cert(B,c,st,1)<<'\n';return 0;}
 int n=argc>1?std::atoi(argv[1]):16,j0=argc>2?std::atoi(argv[2]):0,j1=argc>3?std::atoi(argv[3]):n;assert(n>0&&!(n&(n-1))&&0<=j0&&j0<j1&&j1<=n);
 Stats st;for(int j=j0;j<j1;j++){
  struct Box{I B,c;int depth;};std::vector<Box> s{{I(double(j)/n,double(j+1)/n),I(R(1,20).l,R(3,10).h),0}};
  while(!s.empty()) {auto [B,c,d]=s.back();s.pop_back();if(cert(B,c,st)){st.depth=max(st.depth,d);if(st.param%100==0)std::cout<<"progress "<<j<<' '<<st.param<<' '<<st.ref<<' '<<st.hor<<' '<<st.right<<' '<<st.local<<' '<<st.depth<<std::endl;continue;}if(d>=32){std::cerr<<"FAIL "<<B<<' '<<c<<'\n';cert(B,c,st,1);return 1;}
   if(B.width()>=3*c.width()){double m=B.mid();s.push_back({I(B.l,m),c,d+1});s.push_back({I(m,B.h),c,d+1});}else{double m=c.mid();s.push_back({B,I(c.l,m),d+1});s.push_back({B,I(m,c.h),d+1});}
  }
  std::cout<<"slab "<<j<<" cumulative "<<st.param<<' '<<st.ref<<' '<<st.hor<<' '<<st.right<<' '<<st.local<<' '<<st.depth<<std::endl;
 }
 std::cout<<"PASS "<<n<<' '<<j0<<' '<<j1<<' '<<st.param<<' '<<st.ref<<' '<<st.hor<<' '<<st.right<<' '<<st.local<<' '<<st.depth<<std::endl;
}
