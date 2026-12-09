// Continuous interval certificate for negative-mixed near-unit q-SGS.
// C++17; compile without fast-math or floating contraction.
#include <algorithm>
#include <array>
#include <cassert>
#include <cfenv>
#include <cmath>
#include <cstdlib>
#include <iostream>
#include <iomanip>
#include <limits>
#include <string>
#include <vector>
#include <functional>
#include <stdexcept>
#include <cstdint>
#if __has_include(<mpfr.h>)
#include <mpfr.h>
#else
// Standard MPFR C ABI (only for systems with the shared library but no header).
#include <gmp.h>
extern "C" {
using mpfr_prec_t=long; using mpfr_exp_t=long; using mpfr_sign_t=int;
typedef enum {MPFR_RNDN=0,MPFR_RNDZ,MPFR_RNDU,MPFR_RNDD,MPFR_RNDA,MPFR_RNDF} mpfr_rnd_t;
typedef struct {mpfr_prec_t _mpfr_prec;mpfr_sign_t _mpfr_sign;mpfr_exp_t _mpfr_exp;mp_limb_t* _mpfr_d;} __mpfr_struct;
typedef __mpfr_struct mpfr_t[1]; typedef __mpfr_struct* mpfr_ptr; typedef const __mpfr_struct* mpfr_srcptr;
void mpfr_init2(mpfr_ptr,mpfr_prec_t); void mpfr_clear(mpfr_ptr); int mpfr_set_d(mpfr_ptr,double,mpfr_rnd_t); double mpfr_get_d(mpfr_srcptr,mpfr_rnd_t);
int mpfr_exp(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t); int mpfr_expm1(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t); int mpfr_log(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t); int mpfr_log1p(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t); int mpfr_sqrt(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t); int mpfr_atan(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t); int mpfr_asin(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t); int mpfr_sin(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t); int mpfr_cos(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t); int mpfr_tan(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t); int mpfr_const_pi(mpfr_ptr,mpfr_rnd_t);
}
#endif
using namespace std;
static constexpr double INF=numeric_limits<double>::infinity();
static inline double dn(double x){return nextafter(x,-INF);} static inline double up(double x){return nextafter(x,INF);}
struct I {double l,h; I():l(0),h(0){} I(double x):l(x),h(x){} I(double a,double b):l(a),h(b){if(!(a<=b))throw runtime_error("invalid interval");}};
static inline I operator+(I x,I y){return I(dn(x.l+y.l),up(x.h+y.h));}
static inline I operator-(I x,I y){return I(dn(x.l-y.h),up(x.h-y.l));}
static inline I operator-(I x){return I(-x.h,-x.l);}
static inline I operator*(I x,I y){double a=x.l*y.l,b=x.l*y.h,c=x.h*y.l,d=x.h*y.h;return I(dn(min({a,b,c,d})),up(max({a,b,c,d})));}
static inline I operator/(I x,I y){if(y.l<=0 && y.h>=0)throw runtime_error("zero divisor");return x*I(dn(1/y.h),up(1/y.l));}
static inline I sq(I x){if(x.l>=0)return I(dn(x.l*x.l),up(x.h*x.h));if(x.h<=0)return I(dn(x.h*x.h),up(x.l*x.l));return I(0,up(max(x.l*x.l,x.h*x.h)));}
static inline I hull(I x,I y){return I(min(x.l,y.l),max(x.h,y.h));}
static inline I positive(I x){return I(max(0.,x.l),max(0.,x.h));}
static inline I rat(long n,long d=1){return I(double(n))/I(double(d));}
using MF=int(*)(mpfr_ptr,mpfr_srcptr,mpfr_rnd_t);
struct MP {mpfr_t a,b;MP(){mpfr_init2(a,80);mpfr_init2(b,80);}~MP(){mpfr_clear(a);mpfr_clear(b);}};
static thread_local MP mp;
static inline double mf(double x,MF f,mpfr_rnd_t r){mpfr_set_d(mp.a,x,MPFR_RNDN);f(mp.b,mp.a,r);return mpfr_get_d(mp.b,r);}
static inline I inc(I x,MF f){return I(mf(x.l,f,MPFR_RNDD),mf(x.h,f,MPFR_RNDU));}
static inline I E(I x){return inc(x,mpfr_exp);} static inline I EM(I x){return inc(x,mpfr_expm1);} static inline I L(I x){if(x.l<=0)throw runtime_error("log domain");return inc(x,mpfr_log);} static inline I LP(I x){if(x.l<=-1)throw runtime_error("log1p domain");return inc(x,mpfr_log1p);}
static inline I SQ(I x){if(x.l<0)throw runtime_error("sqrt domain");return inc(x,mpfr_sqrt);} static inline I AT(I x){return inc(x,mpfr_atan);} static inline I AS(I x){if(x.l<0||x.h>1)throw runtime_error("asin domain");return inc(x,mpfr_asin);}
static inline I SI(I x){if(x.l<0||x.h>1.56)throw runtime_error("sin domain");return inc(x,mpfr_sin);} static inline I CO(I x){if(x.l<0||x.h>1.56)throw runtime_error("cos domain");return I(mf(x.h,mpfr_cos,MPFR_RNDD),mf(x.l,mpfr_cos,MPFR_RNDU));} static inline I TA(I x){if(x.l<0||x.h>1.56)throw runtime_error("tan domain");return inc(x,mpfr_tan);}
static I PI(){mpfr_const_pi(mp.a,MPFR_RNDD);double l=mpfr_get_d(mp.a,MPFR_RNDD);mpfr_const_pi(mp.a,MPFR_RNDU);return I(l,mpfr_get_d(mp.a,MPFR_RNDU));}
static const I PIv=PI(), two_pi=I(2)/PIv;
// Exact rational meshes (coordinates are enclosed, never assumed equal to nearest double).
struct V {I v,ev,em;};
static V node(I v){return {v,E(v),EM(v)};}
struct Grid {vector<V> a;vector<I> w;};
static Grid rootgrid(){Grid g;g.a.push_back(node(I(0)));auto add=[&](int from,int to,int step,int denom){for(int j=from+step;j<=to;j+=step){g.a.push_back(node(rat(j,denom)));g.w.push_back(rat(step,denom));}};add(0,2000,1,400);add(500,1000,1,100);add(500,800,1,50);return g;}
static Grid ggrid(){Grid g;for(int j=0;j<=2500;j++){g.a.push_back(node(rat(j,1000)));if(j)g.w.push_back(rat(1,1000));}return g;}
static const Grid VG=rootgrid(), GG=ggrid();
// Parameter C is now the physical B, not B/z.
struct Param {I z,c,B,a,b;Param(I Z,I C):z(Z),c(C/Z),B(C),a(I(1)-B),b(Z-B){} };
static double fpoint(double t,double c,double z){double x=exp(t),B=z*c,a=1-B,b=z*(1-c);return log(x*(x+b)/(a*x+z))+(1+x/z)*(1+x/(x+b))+a*(x+z)/(a*x+z);}
// Numeric proposal only, exact t0 subsequently certified on the entire parameter box.
static I propose(Param P){double B=(P.B.l+P.B.h)/2,z=(P.z.l+P.z.h)/2;return rat(lround((log(B-z)+.5)*10000),10000);}
static I archoose(const Param& P){return rat(long(floor(min(.38,log(.985/P.z.h))*10000)),10000);}
static I F(I t,const Param& P){I x=E(t),Y=P.a*x+P.z;return L(x*(x+P.b)/Y)+(I(1)+x/P.z)*(I(1)+x/(x+P.b))+P.a*(x+P.z)/Y;}
static bool convex(I t0,const Param& P){ // x>=1 is automatic by exact formula.
 if((E(t0)+P.b).l<=0)return false;
 function<bool(double,double,int)> check=[&](double l,double h,int depth){if(F(I(l,h),P).l>0)return true;if(depth>=10)return false;double m=(l+h)/2;return check(l,m,depth+1)&&check(m,h,depth+1);};
 return check(t0.l,0,0);
}
static I curvature_lower(I t0,I T,const Param& P){I x=E(hull(t0,T));I l=I(1)/(I(1)+P.z/x),r=I(1)/(I(1)+x/P.z);double fm=INF;for(int j=0;j<8;j++){I u=t0+(T-t0)*I(rat(j,8).l,rat(j+1,8).h);fm=min(fm,F(u,P).l);}return l*r*I(fm);}
// Stable exact increment Phi'(t+v)-Phi'(t), avoiding cancellation as v->0.
struct Inc {const Param& P;I t,x,Y,D,A;Inc(I T,const Param& p):P(p),t(T),x(E(T)),Y(P.a*x+P.z),D(x+P.b),A(T+L(D)-L(Y)){} I operator()(const V& v)const{if(v.v.h==0)return I(0);I xe=x*v.ev,l=I(1)/(I(1)+P.z/xe),r=I(1)/(I(1)+xe/P.z);I delta=x*P.z*v.em/((xe+P.z)*(x+P.z));return positive(delta*A+l*(v.v+LP(x*v.em/D))+r*LP(P.a*x*v.em/Y));}};
// Exact normalization of root tail: t>=-2.5, Phi'(t+v)>=2(t+v)-1 for v>=16, Phi'(t)<=.5? use .6.
static const I tail=E(rat(33,10)-I(16));
static double integrand_root(double d){double e=E(I(-d)/I(2)).h; e=min(1.,e);return (two_pi*AS(I(e))).h;}
static double qintegrand(double blo,double bhi,double c){double b=(bhi<c?bhi:(blo>c?blo:c));if(b<=0)return 0;return (two_pi*AT((I(1)-I(c))*SQ(I(b))/(I(b)+I(c)))).h;}
struct ProofData{I t0,T;double H,gap;array<double,15> Q;vector<double> G;};
static const array<I,15> UG={I(0),rat(1,40),rat(1,20),rat(3,40),rat(1,10),rat(3,20),rat(1,5),rat(3,10),rat(2,5),rat(11,20),rat(7,10),rat(9,10),rat(6,5),rat(3,2),I(2)};
static bool rootpen(const Param& P,ProofData& R,string& why){
 R.t0=propose(P);R.T=R.t0+rat(2,100);I ar=archoose(P);if(!(R.t0.l>-2.5 && R.T.h<-ar.h && convex(R.t0,P))){why="t0";return false;}
 I curv=curvature_lower(R.t0,R.T,P);if(curv.l<=0){why="curvature";return false;}
 Inc it(R.T,P);I h=R.T;vector<I> d;d.reserve(VG.a.size());
 for(size_t j=0;j<VG.a.size();j++){I dd=it(VG.a[j]);d.push_back(dd);if(j<VG.w.size())h=h+VG.w[j]*I(integrand_root(dd.l));}
 h=h+tail; R.H=h.h;if(!(h.h<-0.001)){why="root";return false;}
 R.gap=(curv*rat(2,100)).l;if(!(R.gap>0)){why="gap";return false;}
 vector<I> be;be.reserve(d.size());for(I dd:d)be.push_back(positive(EM(dd)));
 for(size_t k=0;k<UG.size();k++){double cc=SQ(positive(I(1)-E(-I(R.gap)-UG[k]))).l;if(!(cc>0 && cc<1)){why="cc";return false;}
  I q(0);for(size_t j=0;j<VG.w.size();j++){double lo=be[j].l,hi=be[j+1].h;if(lo>hi){why="increment ordering";return false;}q=q+VG.w[j]*I(qintegrand(lo,hi,cc));}R.Q[k]=(q+tail).h;if(k)R.Q[k]=min(R.Q[k],R.Q[k-1]);}
 if(!(R.Q[0]<-R.t0.h-.01 && R.Q.back()<ar.l-.01)){why="penalty";return false;}
 Inc ig(R.t0,P);R.G.assign(GG.a.size(),0.);I sum(0);for(size_t j=1;j<GG.a.size();j++){sum=sum+GG.w[j-1]*I(ig(GG.a[j]).h);R.G[j]=sum.h;}
 return true;
}
static double penalty(const ProofData& R,double alpha){if(!(alpha>.1))throw runtime_error("alpha");I ans(0);for(size_t j=0;j+1<UG.size();j++){double q=R.Q[j];if(q<=alpha)continue;I m=L(I(q)/I(alpha));I len=UG[j+1]-UG[j];I ell(max(0.,min(m.l,len.l)),max(0.,min(m.h,len.h)));ans=ans+I(q)*positive(-EM(-ell))-I(alpha)*ell;}return max(0.,ans.h);}
static double Gupper(const ProofData& R,I t){double v=(t-R.t0).h;if(v<=0)return 0;int j=int(ceil(up(v*1000)));if(j<0||j>=int(R.G.size()))throw runtime_error("G mesh");return R.G[j];}
// Pure vertical variation upper bound for h in [0,H]. Derivation and monotonicity in report.
static I sinc(I x){if(x.h==0)return I(1);if(x.l<=0){double h=x.h;return I((SI(I(h))/I(h)).l,1);}return SI(x)/x;}
static double pureU(I t,I w,double H,int NH){double A=-t.l,R=(I(1)-I(2)/(I(1)+w)).h;if(R>=1||R<=-1||!(H>0&&H<=.76))throw runtime_error("pure range");
 if(!((I(2)*CO(I(H))-I(A)*I(max(0.,R))).l>0))return 1.;
 I k=I(1)-sq(I(R));double mx=-INF;
 for(int j=0;j<NH;j++){I hl=I(H)*rat(j,NH),hh=I(H)*rat(j+1,NH);I s=SI(hh),v=k*sq(s);double vm=v.h;if(vm>=1)return 1.;I f=vm<=0?I(1):-LP(-I(vm))/I(vm);I sc=sinc(I(max(0.,hl.l)));I h=R>=0?I(hh.h):I(max(0.,hl.l));I at=h.h==0?I(R):AT(I(R)*TA(h))/h;
  I res=I(-.5)+I(A)*k*sq(sc)*f/I(8)+at/I(2);mx=max(mx,res.h);}
 return mx;
}
// Mixed log-modulus variation upper bound for h<=H. We deliberately retain negative K terms.
static double mixedU(const Param& P,I w,double H,int NT){if(w.h<=1)return 0.;
 I si=sinc(I(H)),neg=sq(si),pos=I(1)/sq(CO(I(H)));I sum(0);I w2=sq(w);
 for(int j=0;j<NT;j++){I tau(rat(j,NT).l,rat(j+1,NT).h);I v=I(1)-P.c*tau;
  I K=I(4)*w*P.c*(I(1)+P.z*v)*((w2-P.z)*v-(I(1)-P.z))/(sq(I(1)+w*v)*sq(I(1)-P.z+P.z*v+w));
  I bv=w*v; if((I(1)+bv).l<=0)throw runtime_error("mixed pole"); I kb=I(4)*bv/sq(I(1)+bv); I g=K.h>=0?pos*I(K.h):neg*I(K.h)/(I(1)+positive(-kb)*sq(SI(I(H))));sum=sum+I(g.h);}
 return (sum/I(NT*8)).h;
}
// Sharp subcell bound: convexity in theta gives midpoint lower and trapezoid upper.
static double mixedCell(const Param& P,I w,I h,int NT,int Ntheta){if(w.h<=1)return 0.;
 I S=sq(SI(h));I sc=h.l<=0?I(sinc(I(h.h)).l,1):I(sinc(I(h.h)).l,sinc(I(h.l)).h);I sc2=sq(sc),sum(0),w2=sq(w);
 for(int j=0;j<NT;j++){I tau(rat(j,NT).l,rat(j+1,NT).h);I v=I(1)-P.c*tau;I d=I(1)-P.B*tau;
  I bv=w*v;if((I(1)+bv).l<=0||d.l<=0)throw runtime_error("mixed pole");
  I K=I(4)*w*P.c*(I(1)+P.z*v)*((w2-P.z)*v-(I(1)-P.z))/(sq(I(1)+bv)*sq(d+w));
  I kb=I(4)*bv/sq(I(1)+bv),ka=I(4)*w*d/sq(d+w); kb.h=min(1.,kb.h);ka.h=min(1.,ka.h);
  auto val=[&](I theta){I k=(I(1)-theta)*ka+theta*kb;k.h=min(1.,k.h);return I(1)/(I(1)-k*S);};
  I A(0);
  if(K.h<0){for(int j=0;j<Ntheta;j++)A=A+val(rat(2*j+1,2*Ntheta)); A=A/I(Ntheta);sum=sum+I((I(K.h)*sc2*A).h);}
  else{A=(val(I(0))+val(I(1)))/I(2);for(int j=1;j<Ntheta;j++)A=A+val(rat(j,Ntheta)); A=A/I(Ntheta);sum=sum+I((I(K.h)*sc2*A).h);}
 }
 return (sum/I(8*NT)).h;
}
static double pureCell(I t,I w,I h){double A=-t.l,R=(I(1)-I(2)/(I(1)+w)).h;double H=h.h;if(R>=1||R<=-1||H>.76)return 1.;
 if(!((I(2)*CO(I(H))-I(A)*I(max(0.,R))).l>0))return 1.;
 I k=I(1)-sq(I(R));I v=k*sq(SI(I(H)));double vm=v.h;if(vm>=1)return 1.;I f=vm<=0?I(1):-LP(-I(vm))/I(vm);I sc=sinc(I(max(0.,h.l)));I z=R>=0?I(H):I(max(0.,h.l));I at=z.h==0?I(R):AT(I(R)*TA(z))/z;return (I(-.5)+I(A)*k*sq(sc)*f/I(8)+at/I(2)).h;
}
static double sharpD(const Param& P,I t,I w,I h,int NT,int Ntheta){return up(pureCell(t,w,h)+mixedCell(P,w,h,NT,Ntheta));}
static double sharpV(const Param& P,I t,I w,double H,int NH,int NT,int Ntheta){double mx=-INF;for(int j=0;j<NH;j++){I h(max(0.,(I(H)*rat(j,NH)).l),(I(H)*rat(j+1,NH)).h);mx=max(mx,sharpD(P,t,w,h,NT,Ntheta));}return mx;}
struct Stats{long long cells=0,vertical=0;double H=-INF,gap=INF,vert=-INF,conn=-INF,ray=-INF,pen=-INF;int depth=0;};
static bool contour(const Param& P,const ProofData& R,Stats& st,string& why){
 const I ar=archoose(P);const I Y0=rat(1,2),Y1=rat(13,10); I wm=P.z*E(ar);if(!(wm.h<.99 && (ar*L((I(1)+wm)/(I(1)-wm))).h<1.96)){why="right modulus";return false;}double ray=up(Gupper(R,-ar)+penalty(R,ar.l));if(!(ray<.98)){why="ray";return false;}
 long long cells=0;double vm=-INF,cm=-INF;
 function<bool(double,double,int)> check=[&](double l,double h,int depth){I x(l,h);I t=R.t0+(-ar-R.t0)*x; // interval dependency of t0 only tiny (rounded rational)
  I Y=Y0+(Y1-Y0)*x;double H=(Y/I(2)).h;I w=P.z*E(-t);
  double D=up(pureU(t,w,H,16)+mixedU(P,w,H,128));
  if(D>=-.0002 && depth>=5)D=up(pureU(t,w,H,32)+mixedU(P,w,H,1024));
  double g=Gupper(R,t),a=-t.h;double pen=penalty(R,a);
  double con=(I(g)+I(pen)+I(D)*sq(I(Y.l))).h;
  if(depth>=3 && con>=-.00001){double d=sharpD(P,t,w,Y/I(2),128,2);double c=(I(g)+I(pen)+I(d)*sq(I(Y.l))).h;if(d<0)con=min(con,c);
   if(depth>=6 && con>=-.00001){d=sharpD(P,t,w,Y/I(2),512,4);c=(I(g)+I(pen)+I(d)*sq(I(Y.l))).h;if(d<0)con=min(con,c);}
   if(depth>=9 && con>=-.00001){d=sharpD(P,t,w,Y/I(2),2048,8);c=(I(g)+I(pen)+I(d)*sq(I(Y.l))).h;if(d<0)con=min(con,c);}}
  
  if(depth>=4 && D>=-.0002){D=sharpV(P,t,w,H,8,128,2);if(depth>=6 && D>=-.0002)D=sharpV(P,t,w,H,16,512,4);}

  if(D<-.0002 && con<-.00001){cells++;vm=max(vm,D);cm=max(cm,con);return true;}
  if(depth>=12){why="contour: depth12 x="+to_string(l)+" D="+to_string(D)+" con="+to_string(con);return false;}
  double m=(l+h)/2;return check(l,m,depth+1)&&check(m,h,depth+1);};
 if(!check(0,1,0))return false;
 st.vertical+=cells;st.vert=max(st.vert,vm);st.conn=max(st.conn,cm);st.ray=max(st.ray,ray);st.H=max(st.H,R.H);st.gap=min(st.gap,R.gap);st.pen=max(st.pen,R.Q[0]+R.t0.h);return true;
}
static Stats run(double zl,double zh,double cl,double ch,int maxdepth){Stats st;long long tried=0;function<void(double,double,double,double,int)> check=[&](double zl,double zh,double cl,double ch,int depth){
 Param P(I(zl,zh),I(cl,ch));ProofData R{};string why;tried++;bool ok=false;try{ok=rootpen(P,R,why)&&contour(P,R,st,why);}catch(exception& e){why=e.what();}
 if(ok){st.cells++;st.depth=max(st.depth,depth);if(st.cells%100==0)cerr<<"accepted "<<st.cells<<" tried "<<tried<<" H "<<st.H<<" V "<<st.vert<<" C "<<st.conn<<" depth "<<st.depth<<endl;return;}
 if(depth>=maxdepth){cerr<<setprecision(17)<<"FAILED param "<<zl<<" "<<zh<<" "<<cl<<" "<<ch<<" reason "<<why<<" H="<<R.H<<" gap="<<R.gap<<endl;throw runtime_error("parameter subdivision exhausted");}
 // Split the larger normalized width, with c somewhat more influential in the phase near its turning point.
 if((ch-cl)>.4*(zh-zl)){double m=(cl+ch)/2;check(zl,zh,cl,m,depth+1);check(zl,zh,m,ch,depth+1);}else{double m=(zl+zh)/2;check(zl,m,cl,ch,depth+1);check(m,zh,cl,ch,depth+1);}
 };check(zl,zh,cl,ch,0);cout<<setprecision(17)<<"PASS cells="<<st.cells<<" attempts="<<tried<<" depth="<<st.depth<<" contour="<<st.vertical<<" H="<<st.H<<" gap="<<st.gap<<" vert="<<st.vert<<" connector="<<st.conn<<" ray="<<st.ray<<" leftPenalty="<<st.pen<<endl;return st;}
int main(int argc,char**argv){if(fegetround()!=FE_TONEAREST || !numeric_limits<double>::is_iec559)return 2;
 // Exact rational z boundaries in thousandths; B boundaries in thousandths.
 int zl=argc>1?atoi(argv[1]):675,zh=argc>2?atoi(argv[2]):800,cl=argc>3?atoi(argv[3]):949,ch=argc>4?atoi(argv[4]):950,depth=argc>5?atoi(argv[5]):20;
 if(zl<675||zh>860||zl>=zh||cl<=zh||ch>=1000||cl>=ch)return 2;

 try{run(rat(zl,1000).l,rat(zh,1000).h,rat(cl,1000).l,rat(ch,1000).h,depth);}catch(exception& e){cerr<<e.what()<<endl;return 1;}return 0;
}
