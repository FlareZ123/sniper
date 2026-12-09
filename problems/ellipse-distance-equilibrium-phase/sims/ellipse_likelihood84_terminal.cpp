// Ordinary-angle likelihood-ratio certificate (experimental while being developed).
// A posteriori positive-part and sensitivity solver adapted from A90's
// ellipse_stochastic90.cpp, exact blob 700a0d995584336f214596cb0dd07780f3492016.
#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstring>
#include <cfenv>
#include <cfloat>
#include <cstdio>
#include <cstdlib>
#include <limits>
#include <stdexcept>
#include <vector>
using namespace std;
static_assert(numeric_limits<double>::is_iec559 && numeric_limits<double>::digits==53 && sizeof(double)==8 && FLT_EVAL_METHOD==0);
inline double dn(double x){ if(!isfinite(x)) throw runtime_error("nonfinite"); if(abs(x)<0x1p-900)return -0x1p-900; uint64_t k;memcpy(&k,&x,8);k+=(x<0?1:UINT64_MAX);memcpy(&x,&k,8);return x; }
inline double up(double x){ if(!isfinite(x)) throw runtime_error("nonfinite"); if(abs(x)<0x1p-900)return 0x1p-900; uint64_t k;memcpy(&k,&x,8);k+=(x>0?1:UINT64_MAX);memcpy(&x,&k,8);return x; }
struct I { double l,h; I(double x=0):l(x),h(x){} I(double l_,double h_):l(l_),h(h_){if(l>h)throw runtime_error("empty interval");} };
inline I operator+(I a,I b){return {dn(a.l+b.l),up(a.h+b.h)};}
inline I operator-(I a,I b){return {dn(a.l-b.h),up(a.h-b.l)};}
inline I operator-(I a){return {-a.h,-a.l};}
inline I operator*(I a,I b){double p=a.l*b.l,q=a.l*b.h,r=a.h*b.l,s=a.h*b.h;return {dn(min({p,q,r,s})),up(max({p,q,r,s}))};}
inline I operator/(I a,I b){if(b.l<=0&&b.h>=0)throw runtime_error("division through 0");return a*I(dn(1/b.h),up(1/b.l));}
inline I sq(I a){double lo=a.l<=0&&a.h>=0?0:min(a.l*a.l,a.h*a.h);return {max(0.,dn(lo)),up(max(a.l*a.l,a.h*a.h))};}
inline I rt(I a){if(a.l<0)throw runtime_error("sqrt negative");return {max(0.,dn(sqrt(a.l))),up(sqrt(a.h))};}
inline I ab(I a){return {a.l<=0&&a.h>=0?0:min(abs(a.l),abs(a.h)),max(abs(a.l),abs(a.h))};}
inline I pos(I a){return {max(0.,a.l),max(0.,a.h)};}
inline I hull0(I a){return {min(0.,a.l),max(0.,a.h)};}
inline I meet(I a,I b){return {max(a.l,b.l),min(a.h,b.h)};}
inline I hull(I a,I b){return {min(a.l,b.l),max(a.h,b.h)};}
inline double mag(I a){return max(abs(a.l),abs(a.h));}
inline double mid(I a){return a.l+(a.h-a.l)*.5;}
inline I sym(double x){return I(-x,x);}
struct D { I v,d; D(I a=I(0),I b=I(0)):v(a),d(b){} D(double a):v(a),d(0){} };
inline D operator+(D a,D b){return {a.v+b.v,a.d+b.d};}
inline D operator-(D a,D b){return {a.v-b.v,a.d-b.d};}
inline D operator-(D a){return {-a.v,-a.d};}
inline D operator*(D a,D b){return {a.v*b.v,a.d*b.v+a.v*b.d};}
inline D operator/(D a,D b){I v=a.v/b.v;return {v,(a.d-v*b.d)/b.v};}
inline D sq(D a){return {sq(a.v),I(2)*a.v*a.d};}
inline D rt(D a){I v=rt(a.v);return {v,a.d/(I(2)*v)};}
inline D cubeinv(D a){I v=I(1)/(a.v*rt(a.v));return {v,I(-1.5)*v*a.d/a.v};}
inline D absc(D a){I d=a.v.l>=0?a.d:a.v.h<=0?-a.d:I(-mag(a.d),mag(a.d));return {ab(a.v),d};}
// Two-direction mixed jet used in parameter-sensitivity residual integration.
struct J {I v,a,b,ab;J(I v_=I(0),I a_=I(0),I b_=I(0),I ab_=I(0)):v(v_),a(a_),b(b_),ab(ab_){} J(double x):v(x),a(0),b(0),ab(0){} };
inline J operator+(J x,J y){return {x.v+y.v,x.a+y.a,x.b+y.b,x.ab+y.ab};}
inline J operator-(J x,J y){return {x.v-y.v,x.a-y.a,x.b-y.b,x.ab-y.ab};}
inline J operator-(J x){return {-x.v,-x.a,-x.b,-x.ab};}
inline J operator*(J x,J y){return {x.v*y.v,x.a*y.v+x.v*y.a,x.b*y.v+x.v*y.b,x.ab*y.v+x.a*y.b+x.b*y.a+x.v*y.ab};}
inline J inv(J x){I v=I(1)/x.v,f1=-sq(v),f2=I(2)*sq(v)*v;return {v,f1*x.a,f1*x.b,f2*x.a*x.b+f1*x.ab};}
inline J operator/(J x,J y){return x*inv(y);}
inline J sq(J x){return {sq(x.v),I(2)*x.v*x.a,I(2)*x.v*x.b,I(2)*(x.a*x.b+x.v*x.ab)};}
inline J rt(J x){I v=rt(x.v),f1=I(1)/(I(2)*v),f2=-I(1)/(I(4)*x.v*v);return {v,f1*x.a,f1*x.b,f2*x.a*x.b+f1*x.ab};}
inline J cubeinv(J x){I v=I(1)/(x.v*rt(x.v)),f1=I(-1.5)*v/x.v,f2=I(3.75)*v/sq(x.v);return {v,f1*x.a,f1*x.b,f2*x.a*x.b+f1*x.ab};}
inline J absc(J x){I d=x.v.l>=0?x.b:x.v.h<=0?-x.b:I(-mag(x.b),mag(x.b));return {ab(x.v),I(0),d,I(0)};}
// Regular spatial Taylor jets through order three, coefficients themselves
// dual intervals in ell. The absolute-value jet is regular off the diagonal;
// distributional terms are added explicitly below.
template<int N>struct T {array<D,N+1> c{}; T(D a=D(0)){c[0]=a;} T(double a):T(D(a)){} T(I a):T(D(a)){} T(I a,I d):T(D(a)){c[1]=D(d);} };
template<int N>inline T<N> operator+(T<N>x,T<N>y){T<N>r;for(int i=0;i<=N;i++)r.c[i]=x.c[i]+y.c[i];return r;}
template<int N>inline T<N> operator-(T<N>x,T<N>y){T<N>r;for(int i=0;i<=N;i++)r.c[i]=x.c[i]-y.c[i];return r;}
template<int N>inline T<N> operator-(T<N>x){T<N>r;for(int i=0;i<=N;i++)r.c[i]=-x.c[i];return r;}
template<int N>inline T<N> operator*(T<N>x,T<N>y){T<N>r;for(int i=0;i<=N;i++){D s=x.c[0]*y.c[i];for(int j=1;j<=i;j++)s=s+x.c[j]*y.c[i-j];r.c[i]=s;}return r;}
template<int N>inline T<N> sq(T<N>x){T<N>r;r.c[0]=sq(x.c[0]);if constexpr(N>=1)r.c[1]=D(2)*x.c[0]*x.c[1];if constexpr(N>=2)r.c[2]=sq(x.c[1])+D(2)*x.c[0]*x.c[2];if constexpr(N>=3)r.c[3]=D(2)*(x.c[0]*x.c[3]+x.c[1]*x.c[2]);return r;}
template<int N>inline T<N> power(T<N>x,int p2){double p=p2*.5;D v=p2==-2?D(1)/x.c[0]:p2==1?rt(x.c[0]):cubeinv(x.c[0]);T<N>r(v);if constexpr(N>=1){D d1=D(p)*v/x.c[0];r.c[1]=d1*x.c[1];if constexpr(N>=2){D d2=D((p-1)*.5)*d1/x.c[0];r.c[2]=d1*x.c[2]+d2*sq(x.c[1]);if constexpr(N>=3){D d3=D(p-2)*d2/(D(3)*x.c[0]);r.c[3]=d1*x.c[3]+D(2)*d2*x.c[1]*x.c[2]+d3*sq(x.c[1])*x.c[1];}}}return r;}
template<int N>inline T<N> rt(T<N>x){return power(x,1);}
template<int N>inline T<N> cubeinv(T<N>x){return power(x,-3);}
template<int N>inline T<N> operator/(T<N>x,T<N>y){return x*power(y,-2);}
template<int N>inline T<N> absc(T<N>x){T<N>r;r.c[0]=absc(x.c[0]);I sg=x.c[0].v.l>=0?I(1):x.c[0].v.h<=0?I(-1):I(-1,1);for(int i=1;i<=N;i++)r.c[i]=D(sg)*x.c[i];return r;}
// Scalar overloads for generic formulas: deduction is on the T operand.
template<int N>inline T<N> operator+(double x,T<N>y){return T<N>(x)+y;}
template<int N>inline T<N> operator+(T<N>x,double y){return x+T<N>(y);}
template<int N>inline T<N> operator-(double x,T<N>y){return T<N>(x)-y;}
template<int N>inline T<N> operator-(T<N>x,double y){return x-T<N>(y);}
template<int N>inline T<N> operator*(double x,T<N>y){return T<N>(x)*y;}
template<int N>inline T<N> operator*(T<N>x,double y){return x*T<N>(y);}
template<int N>inline T<N> operator/(double x,T<N>y){return T<N>(x)/y;}
template<int N>inline T<N> operator/(T<N>x,double y){return x/T<N>(y);}
// Regular spatial Taylor jets through order three, coefficients themselves
// dual intervals in ell. The absolute-value jet is regular off the diagonal;
// distributional terms are added explicitly below.
template<int N,class V>struct G {array<V,N+1> c{}; G(V a=V(0)){c[0]=a;} G(double a):G(V(a)){} G(I a):G(V(a)){} G(I a,I d):G(V(a)){c[1]=V(d);} };
template<int N,class V>inline G<N,V> operator+(G<N,V>x,G<N,V>y){G<N,V>r;for(int i=0;i<=N;i++)r.c[i]=x.c[i]+y.c[i];return r;}
template<int N,class V>inline G<N,V> operator-(G<N,V>x,G<N,V>y){G<N,V>r;for(int i=0;i<=N;i++)r.c[i]=x.c[i]-y.c[i];return r;}
template<int N,class V>inline G<N,V> operator-(G<N,V>x){G<N,V>r;for(int i=0;i<=N;i++)r.c[i]=-x.c[i];return r;}
template<int N,class V>inline G<N,V> operator*(G<N,V>x,G<N,V>y){G<N,V>r;for(int i=0;i<=N;i++){V s=x.c[0]*y.c[i];for(int j=1;j<=i;j++)s=s+x.c[j]*y.c[i-j];r.c[i]=s;}return r;}
template<int N,class V>inline G<N,V> sq(G<N,V>x){G<N,V>r;r.c[0]=sq(x.c[0]);if constexpr(N>=1)r.c[1]=V(2)*x.c[0]*x.c[1];if constexpr(N>=2)r.c[2]=sq(x.c[1])+V(2)*x.c[0]*x.c[2];if constexpr(N>=3)r.c[3]=V(2)*(x.c[0]*x.c[3]+x.c[1]*x.c[2]);return r;}
template<int N,class V>inline G<N,V> power(G<N,V>x,int p2){double p=p2*.5;V v=p2==-2?V(1)/x.c[0]:p2==1?rt(x.c[0]):cubeinv(x.c[0]);G<N,V>r(v);if constexpr(N>=1){V d1=V(p)*v/x.c[0];r.c[1]=d1*x.c[1];if constexpr(N>=2){V d2=V((p-1)*.5)*d1/x.c[0];r.c[2]=d1*x.c[2]+d2*sq(x.c[1]);if constexpr(N>=3){V d3=V(p-2)*d2/(V(3)*x.c[0]);r.c[3]=d1*x.c[3]+V(2)*d2*x.c[1]*x.c[2]+d3*sq(x.c[1])*x.c[1];}}}return r;}
template<int N,class V>inline G<N,V> rt(G<N,V>x){return power(x,1);}
template<int N,class V>inline G<N,V> cubeinv(G<N,V>x){return power(x,-3);}
template<int N,class V>inline G<N,V> operator/(G<N,V>x,G<N,V>y){return x*power(y,-2);}
template<int N,class V>inline G<N,V> absc(G<N,V>x){G<N,V>r;r.c[0]=absc(x.c[0]);I sg=x.c[0].v.l>=0?I(1):x.c[0].v.h<=0?I(-1):I(-1,1);for(int i=1;i<=N;i++)r.c[i]=V(sg)*x.c[i];return r;}
// Scalar overloads for generic formulas: deduction is on the T operand.
template<int N,class V>inline G<N,V> operator+(double x,G<N,V>y){return G<N,V>(x)+y;}
template<int N,class V>inline G<N,V> operator+(G<N,V>x,double y){return x+G<N,V>(y);}
template<int N,class V>inline G<N,V> operator-(double x,G<N,V>y){return G<N,V>(x)-y;}
template<int N,class V>inline G<N,V> operator-(G<N,V>x,double y){return x-G<N,V>(y);}
template<int N,class V>inline G<N,V> operator*(double x,G<N,V>y){return G<N,V>(x)*y;}
template<int N,class V>inline G<N,V> operator*(G<N,V>x,double y){return x*G<N,V>(y);}
template<int N,class V>inline G<N,V> operator/(double x,G<N,V>y){return G<N,V>(x)/y;}
template<int N,class V>inline G<N,V> operator/(G<N,V>x,double y){return x/G<N,V>(y);}
template<class U>struct SV{U s,v;};
template<class U>SV<U> sv0(U l,U z){U z2=sq(z),p=l*z2,A=rt(1+z2),B=rt(1+sq(l)*z2),X=1+(2-l)*z2,Y=z*(2-l+sq(l)*z2);return {rt(sq(1-p)+4*z2)/(1+p),(1-p)*sq(1+p)/(2*A*B*(X*B+Y*A))};}
template<class U>U ker0(U l,U z,U w,U ad){U C=1+l*z*w,Q=z+w,P=1-l*z*w,dd=sq(z-w),ll=sq(l);return (1+l*sq(z))/2*(Q*cubeinv(sq(C)+dd)-ad*cubeinv(sq(P)+sq(Q))+l*P*cubeinv(sq(C)+ll*dd)-l*C*cubeinv(sq(P)+ll*sq(Q)));}
template<class U>SV<U> sv(U l,U x,int br){if(br==0)return sv0(l,2.5*x);U x2=sq(x),z=x/rt(l),z2=x2/l,A=rt(1+z2),B=rt(1+l*x2),X=1+(2-l)*z2,Y=z*(2-l+l*x2);return {rt(sq(1-x2)+4*z2)/(1+x2),(1-x2)*sq(1+x2)/(2*A*B*(X*B+Y*A))};}
template<class U>U ker(U l,U x,U y,int br,int side=0){U AD=side>0?x-y:side<0?y-x:absc(x-y);if(br==0)return 2.5*ker0(l,2.5*x,2.5*y,2.5*AD);U C=1+x*y,P=1-x*y,Q=x+y,DD=sq(x-y);return (1+sq(x))/(2*l)*(Q*cubeinv(sq(C)+DD/l)-AD*cubeinv(sq(P)+sq(Q)/l)+P*cubeinv(DD+sq(C)/l)-C*cubeinv(sq(Q)+sq(P)/l));}
template<class U>U coeff(U l,U x,U y,int br){U S=sv(l,x,br).s;if(br==0){U z=2.5*x,w=2.5*y;return 6.25*(1+l*sq(z))/(2*S)*cubeinv(sq(1-l*z*w)+sq(z+w));}return (1+sq(x))/(2*l*S)*cubeinv(sq(1-x*y)+sq(x+y)/l);}
struct MM {I m,m1;};
MM moments(double p,double q,double h){if(p<=0&&q<=0)return {I(0),I(0)};if(p>=0&&q>=0)return {I(h)*(I(p)+I(q))/I(2),sq(I(h))*(I(q)-I(p))/I(12)};if(p>0){MM a=moments(q,p,h);return {a.m,-a.m1};}I f=I(q)/(I(q)-I(p));I m=I(h)*I(q)*f/I(2);return {m,I(h)*m*(I(0.5)-f/I(3))};}
I difference(I p,I e){auto calc=[](double p,double e){return pos(I(p)+I(e))-pos(I(p));};return {calc(e.l>=0?p.l:p.h,e.l).l,calc(e.h>=0?p.h:p.l,e.h).h};}
struct SM {I m,m1,absM;};
SM signedMoments(double p0,double p1,double q0,double q1,double h){if(p0<=0&&p1<=0)return {I(0),I(0),I(0)};I a(0),b(1);if(p0<0)a=-I(p0)/(I(p1)-I(p0));if(p1<0)b=I(p0)/(I(p0)-I(p1));I d1=b-a,d2=sq(b)-sq(a),d3=sq(b)*b-sq(a)*a,dq=I(q1)-I(q0);I m=I(h)*(I(q0)*d1+dq*d2/I(2)),m1=sq(I(h))*(I(q0)*(d2/I(2)-d1/I(2))+dq*(d3/I(3)-d2/I(4)));I am=I(0,(I(h)*pos(d1)*I(max(abs(q0),abs(q1)))).h);if((q0>=0&&q1>=0)||(q0<=0&&q1<=0))am=meet(am,I(0,mag(m)));return {m,m1,am};}
I integrate(I k,SM m){double c=mid(k);I err=I(mag(k-I(c)))*m.absM;return I(c)*m.m+sym(err.h);}
I taylor(I kv,I deriv,SM m,double h){double s=mid(deriv);I err=I(mag(deriv-I(s)))*I(h/2)*m.absM;return kv*m.m+I(s)*m.m1+sym(err.h);}
struct Obstacle{
 int n,br;I ell;double h,lc,rho,E;vector<I> xx,pre,mass,pp,e,errW,qrange,diff,mismatch,activeerr;vector<double>P,Q;vector<MM>mm;vector<SM>sm;
 I uintg(I k,int j)const{return integrate(k,sm[j])+k*mismatch[j]+k*(I(h)*activeerr[j]);}
};
Obstacle solve(int n,I ell,int br){
 if((n&(n-1))!=0)throw runtime_error("n not dyadic"); D l(ell,I(1));double h=1./n,lc=mid(ell);I H(h);D Lc(lc);
 vector<I> xx(n),g(n),gd(n),A(n*n),B(n*n),mass(n),v(n),pre(n),res(n),e(n),pp(n),diff(n);vector<SV<D>> ss(n);
 vector<double> xc(n),G(n),Am(n*n),fm(n),vm(n),P(n+1);vector<MM>mm(n);
 for(int i=0;i<n;++i){xx[i]=I(i*h,(i+1)*h);xc[i]=(i+.5)*h;ss[i]=sv(l,D(xx[i]),br);D gg=ss[i].v/ss[i].s;g[i]=gg.v;gd[i]=gg.d;auto sc=sv(Lc,D(xc[i]),br);G[i]=mid((sc.v/sc.s).v);fm[i]=max(0.,G[i]);for(int j=0;j<n;++j)Am[i*n+j]=h*mid((ker(Lc,D(xc[i]),D((j+.5)*h),br)/sc.s).v);}
 for(int it=0;it<32;++it){for(int i=0;i<n;++i){double q=G[i];for(int j=0;j<n;++j)q-=Am[i*n+j]*fm[j];vm[i]=max(0.,q);}fm.swap(vm);}
 for(int i=0;i<=n;++i){D x(i*h);auto sc=sv(Lc,x,br);double q=mid((sc.v/sc.s).v);for(int j=0;j<n;++j)q-=h*mid((ker(Lc,x,D(xc[j]),br)/sc.s).v)*fm[j];P[i]=q;}
 for(int j=0;j<n;++j){mm[j]=moments(P[j],P[j+1],h);pp[j]=I(min(P[j],P[j+1]),max(P[j],P[j+1]));}
 double rho=0,Rmax=0;
 for(int i=0;i<n;++i){I row(0),rl=gd[i];D x(xx[i],I(1)),L0(ell);auto sx=sv(L0,x,br);I rx=(sx.v/sx.s).d-(I(P[i+1])-I(P[i]))/H;D x0(xc[i]);auto s0=sv(Lc,x0,br);I r0=(s0.v/s0.s).v-(I(P[i])+I(P[i+1]))/I(2);
  for(int j=0;j<n;++j){D k=ker(l,D(xx[i]),D(xx[j]),br)/ss[i].s;A[i*n+j]=pos(k.v);B[i*n+j]=k.d;row=row+H*A[i*n+j];rl=rl-k.d*mm[j].m;D kxx=ker(L0,x,D(xx[j]),br)/sx.s;rx=rx-kxx.d*mm[j].m;D ky=ker(Lc,x0,D(xx[j],I(1)),br)/s0.s;I kv=(ker(Lc,x0,D(xc[j]),br)/s0.s).v;double slope=mid(ky.d);I err=I(mag(ky.d-I(slope)))*I(h/2)*mm[j].m;r0=r0-(kv*mm[j].m+I(slope)*mm[j].m1+sym(err.h));}
  rho=max(rho,row.h);I rad=I(mag(rx))*I(h/2)+I(mag(rl))*I(mag(ell-I(lc)));res[i]=r0+sym(rad.h);Rmax=max(Rmax,mag(res[i]));}
 if(rho>=1)throw runtime_error("row not contractive");double E=(I(Rmax)/(I(1)-I(rho))).h;for(int i=0;i<n;++i)e[i]=sym(E);
 for(int it=0;it<24;++it){for(int j=0;j<n;++j)diff[j]=difference(pp[j],e[j]);for(int i=0;i<n;++i){I q=res[i];for(int j=0;j<n;++j)q=q-A[i*n+j]*(H*diff[j]);v[i]=meet(e[i],q);}e.swap(v);}
 for(int i=0;i<n;++i){pre[i]=pp[i]+e[i];mass[i]=pos(mm[i].m+H*difference(pp[i],e[i]));}
 vector<double> Q(n+1),wm(n),ww(n),Gd(n),Md(n*n);vector<SM>sm(n);
 for(int i=0;i<n;++i){D ll(I(lc),I(1)),x(xc[i]);auto ss0=sv(ll,x,br);Gd[i]=mid((ss0.v/ss0.s).d);for(int j=0;j<n;++j)Md[i*n+j]=h*mid((ker(ll,x,D(xc[j]),br)/ss0.s).d);double r=Gd[i];for(int j=0;j<n;++j)r-=Md[i*n+j]*fm[j];wm[i]=r;Gd[i]=r;}
 for(int it=0;it<32;++it){for(int i=0;i<n;++i){double r=Gd[i];for(int j=0;j<n;++j)if(fm[j]>0)r-=Am[i*n+j]*wm[j];ww[i]=r;}wm.swap(ww);}
 for(int i=0;i<=n;++i){D ll(I(lc),I(1)),x(i*h);auto ss0=sv(ll,x,br);double r=mid((ss0.v/ss0.s).d);for(int j=0;j<n;++j){D k=ker(ll,x,D(xc[j]),br)/ss0.s;r-=h*mid(k.d)*fm[j];if(fm[j]>0)r-=h*mid(k.v)*wm[j];}Q[i]=r;}
 vector<I> mismatch(n),qrange(n),errW(n),rw(n),activeerr(n);
 for(int j=0;j<n;++j){sm[j]=signedMoments(P[j],P[j+1],Q[j],Q[j+1],h);qrange[j]=I(min(Q[j],Q[j+1]),max(Q[j],Q[j+1]));double err=mag(e[j]);I len(0,h);if(pp[j].l>err||pp[j].h<-err)len=I(0);else if(P[j+1]!=P[j])len=meet(len,I(0,(I(2)*I(err)*H/ab(I(P[j+1])-I(P[j]))).h));I m=I(mag(qrange[j]))*len;mismatch[j]=sym(m.h);diff[j]=difference(pp[j],e[j]);}
 double mx=0;
 for(int i=0;i<n;++i){J jl(ell,I(1),I(1)),jx(xx[i]),ja(ell,I(1)),jxb(xx[i],I(0),I(1));auto sl=sv(jl,jx,br),sx=sv(ja,jxb,br);I rL=(sl.v/sl.s).ab,rX=(sx.v/sx.s).ab-(I(Q[i+1])-I(Q[i]))/H;J ll(I(lc),I(1)),x0(xc[i]);auto s0=sv(ll,x0,br);I r0=(s0.v/s0.s).a-(I(Q[i])+I(Q[i+1]))/I(2),pert(0);
  for(int j=0;j<n;++j){J kl=ker(jl,jx,J(xx[j]),br)/sl.s,kxx=ker(ja,jxb,J(xx[j]),br)/sx.s;rL=rL-kl.ab*mm[j].m-integrate(kl.a,sm[j]);rX=rX-kxx.ab*mm[j].m-integrate(kxx.b,sm[j]);J ky=ker(ll,x0,J(xx[j],I(0),I(1)),br)/s0.s,kv=ker(ll,x0,J(xc[j]),br)/s0.s;SM fmom{mm[j].m,mm[j].m1,mm[j].m};r0=r0-taylor(kv.a,ky.ab,fmom,h)-taylor(kv.v,ky.b,sm[j],h);pert=pert-B[i*n+j]*(H*diff[j])-A[i*n+j]*mismatch[j];}
  I rad=I(mag(rX))*I(h/2)+I(mag(rL))*I(mag(ell-I(lc)));rw[i]=r0+sym(rad.h)+pert;mx=max(mx,mag(rw[i]));}
 double M=(I(mx)/(I(1)-I(rho))).h;for(int i=0;i<n;++i)errW[i]=sym(M);
 for(int it=0;it<24;++it){for(int j=0;j<n;++j)activeerr[j]=pre[j].h<0?I(0):pre[j].l>0?errW[j]:hull0(errW[j]);for(int i=0;i<n;++i){I q=rw[i];for(int j=0;j<n;++j)q=q-A[i*n+j]*(H*activeerr[j]);v[i]=meet(errW[i],q);}errW.swap(v);}
 for(int j=0;j<n;++j)activeerr[j]=pre[j].h<0?I(0):pre[j].l>0?errW[j]:hull0(errW[j]);
 return {n,br,ell,h,lc,rho,E,move(xx),move(pre),move(mass),move(pp),move(e),move(errW),move(qrange),move(diff),move(mismatch),move(activeerr),move(P),move(Q),move(mm),move(sm)};
}
struct Der {I q,qx,qxx,w,wx,wxx;};
template<int N> Der deriv(const Obstacle&o,I X,I px,I wx,bool active){
 T<N> L(D(o.ell,I(1))),x(X,I(1));auto s=sv(L,x,o.br);auto g=s.v/s.s;array<I,N+1> p,w;
 for(int k=0;k<=N;k++){p[k]=g.c[k].v;w[k]=g.c[k].d;}
 for(int j=0;j<o.n;j++){if(o.pre[j].h<0)continue;auto v=ker(L,x,T<N>(o.xx[j]),o.br)/s.s;for(int k=1;k<=N;k++){p[k]=p[k]-v.c[k].v*o.mass[j];w[k]=w[k]-v.c[k].d*o.mass[j]-o.uintg(v.c[k].v,j);}}
 T<N> b=coeff(L,x,T<N>(X),o.br),by=coeff(L,T<N>(X),x,o.br);
 I f=pos(px),u=active?wx:hull0(wx);
 p[2]=I(2)*(p[2]+b.c[0].v*f);w[2]=I(2)*(w[2]+b.c[0].d*f+b.c[0].v*u);
 if constexpr(N>=3){p[3]=I(6)*p[3]+(I(6)*b.c[1].v+I(2)*by.c[1].v)*f+I(2)*b.c[0].v*p[1];w[3]=I(6)*w[3]+(I(6)*b.c[1].d+I(2)*by.c[1].d)*f+(I(6)*b.c[1].v+I(2)*by.c[1].v)*u+I(2)*b.c[0].d*p[1]+I(2)*b.c[0].v*w[1];}
 return {p[1],p[2],N>=3?p[N]:I(0),w[1],w[2],N>=3?w[N]:I(0)};
}
template<int N> Der derivT(const Obstacle&o,I X,I px,I wx){
 T<N> L(D(o.ell,I(1))),x(X,I(1));auto s=sv(L,x,o.br);auto g=s.v/s.s;array<I,N+1> p,w;
 G<N,J> LJ(J(o.ell,I(1))),xJ(X,I(1));auto sJ=sv(LJ,xJ,o.br);
 for(int k=0;k<=N;k++){p[k]=g.c[k].v;w[k]=g.c[k].d;}
 for(int j=0;j<o.n;j++){if(o.pre[j].h<0)continue;int side=X.l>=o.xx[j].h?1:X.h<=o.xx[j].l?-1:0;
  if(side==0){auto v=ker(L,x,T<N>(o.xx[j]),o.br)/s.s;for(int k=1;k<=N;k++){p[k]=p[k]-v.c[k].v*o.mass[j];w[k]=w[k]-v.c[k].d*o.mass[j]-o.uintg(v.c[k].v,j);}}
  else{auto v=ker(LJ,xJ,G<N,J>(J(o.xx[j],I(0),I(1))),o.br,side)/sJ.s;auto vc=ker(L,x,T<N>(I((j+.5)*o.h)),o.br,side)/s.s;
   SM fmom{o.mm[j].m,o.mm[j].m1,o.mm[j].m};I fErr=I(o.h)*o.diff[j],uErr=o.mismatch[j]+I(o.h)*o.activeerr[j];
   for(int k=1;k<=N;k++){J a=v.c[k];D c=vc.c[k];I fI=taylor(c.v,a.b,fmom,o.h)+a.v*fErr;I fE=taylor(c.d,a.ab,fmom,o.h)+a.a*fErr;I uI=taylor(c.v,a.b,o.sm[j],o.h)+a.v*uErr;
    p[k]=p[k]-meet(fI,a.v*o.mass[j]);w[k]=w[k]-meet(fE,a.a*o.mass[j])-meet(uI,o.uintg(a.v,j));}}
 }
 T<N> b=coeff(L,x,T<N>(X),o.br),by=coeff(L,T<N>(X),x,o.br);I f=pos(px),u=wx;
 p[2]=I(2)*(p[2]+b.c[0].v*f);w[2]=I(2)*(w[2]+b.c[0].d*f+b.c[0].v*u);
 if constexpr(N>=3){p[3]=I(6)*p[3]+(I(6)*b.c[1].v+I(2)*by.c[1].v)*f+I(2)*b.c[0].v*p[1];w[3]=I(6)*w[3]+(I(6)*b.c[1].d+I(2)*by.c[1].d)*f+(I(6)*b.c[1].v+I(2)*by.c[1].v)*u+I(2)*b.c[0].d*p[1]+I(2)*b.c[0].v*w[1];}
 return {p[1],p[2],N>=3?p[N]:I(0),w[1],w[2],N>=3?w[N]:I(0)};
}
I numerator(const Obstacle&o,I X,Der d){return o.br==0?I(2)*o.ell*(d.wx*d.q-d.w*d.qx)-d.q*d.qx-X*(d.q*d.qxx-sq(d.qx)):d.q*d.wx-d.w*d.qx;}
I prebox(const Obstacle&o,int i,I X){I a=(X-I(i*o.h))/I(o.h);return meet(o.pre[i],I(o.P[i])+a*(I(o.P[i+1])-I(o.P[i]))+o.e[i]);}
I wbox(const Obstacle&o,int i,I X){I a=(X-I(i*o.h))/I(o.h);return meet(o.qrange[i]+o.errW[i],I(o.Q[i])+a*(I(o.Q[i+1])-I(o.Q[i]))+o.errW[i]);}
int maxdepth=3, taylorMode=1;
I subcert(const Obstacle&o,int i,I X,int depth,int &leaves){I P=prebox(o,i,X);if(P.h<0)return I(INFINITY,INFINITY);I W=wbox(o,i,X);auto d=o.br==0?deriv<3>(o,X,P,W,true):deriv<2>(o,X,P,W,true);I a=numerator(o,X,d);if(a.l>0){leaves++;return a;}
 if(taylorMode){auto dt=o.br==0?derivT<3>(o,X,P,W):derivT<2>(o,X,P,W);a=meet(a,numerator(o,X,dt));if(a.l>0){leaves++;return a;}}
 if(depth>=maxdepth){leaves++;return a;}double m=mid(X);I left=subcert(o,i,I(X.l,m),depth+1,leaves),right=subcert(o,i,I(m,X.h),depth+1,leaves);return I(min(left.l,right.l),max(left.h,right.h));}
Der minorbase(const Obstacle&o,I R){
 T<3> L(D(o.ell,I(1))),r(R,I(1)),x=(1-r)/(1+r);auto s=sv(L,x,1);auto g=s.v/s.s;I q=g.c[1].v,qxx=I(6)*g.c[3].v,w=g.c[1].d,wxx=I(6)*g.c[3].d;
 for(int j=0;j<o.n;j++){if(o.pre[j].h<0)continue;auto v=ker(L,x,T<3>(o.xx[j]),1,true)/s.s;q=q-v.c[1].v*o.mass[j];qxx=qxx-I(6)*v.c[3].v*o.mass[j];w=w-v.c[1].d*o.mass[j]-o.uintg(v.c[1].v,j);wxx=wxx-I(6)*(v.c[3].d*o.mass[j]+o.uintg(v.c[3].v,j));}
 return {q,I(0),qxx,w,I(0),wxx};
}
I minor(const Obstacle&o,double R,int sub){
 // x=(1-r)/(1+r). Smooth extension obtained by replacing |x-y| by x-y.
 // Exact remainder is integral_0^r (r-v)L(r,v)F(v)dv; F and W vanish at 0.
 Der h{};for(int i=0;i<sub;i++){I X=I(R)*I(i,i+1)/I(sub);auto d=minorbase(o,X);if(i==0)h=d;else{h.q=hull(h.q,d.q);h.qxx=hull(h.qxx,d.qxx);h.w=hull(h.w,d.w);h.wxx=hull(h.wxx,d.wxx);}}
 double b1=0,b2=0,b1e=0,b2e=0,b0=0,b0e=0;
 for(int i=0;i<sub;i++)for(int j=0;j<=i;j++){
  T<2> L(D(o.ell,I(1))),r(I(R)*I(i,i+1)/I(sub),I(1)),v(I(R)*I(j,j+1)/I(sub));auto x=(1-r)/(1+r),y=(1-v)/(1+v);auto B=8*coeff(L,x,y,1)/((1+r)*(1+v)*(1+v)*(1+v));D d= D(pos(r.c[0].v-v.c[0].v));D B1=B.c[0]+d*B.c[1],B2=D(2)*(B.c[1]+d*B.c[2]);b0=max(b0,mag(B.c[0].v));b0e=max(b0e,mag(B.c[0].d));b1=max(b1,mag(B1.v));b1e=max(b1e,mag(B1.d));b2=max(b2,mag(B2.v));b2e=max(b2e,mag(B2.d));}
 I a=I(b1)*sq(I(R))/I(2);if(a.h>=1)throw runtime_error("minor contraction failed");I mp=I(mag(h.q))/(I(1)-a),mw=(I(mag(h.w))+I(b1e)*mp*sq(I(R))/I(2))/(I(1)-a);
 I p1=h.q+sym((I(b1)*mp*sq(I(R))/I(2)).h),w1=h.w+sym(((I(b1e)*mp+I(b1)*mw)*sq(I(R))/I(2)).h);
 I p2=h.qxx+sym((mp*(I(b0)+I(b2)*I(R)/I(2))).h),w2=h.wxx+sym((mp*(I(b0e)+I(b2e)*I(R)/I(2))+mw*(I(b0)+I(b2)*I(R)/I(2))).h);
 I D=w1*p2-p1*w2;
 fprintf(stderr,"minor r<=%.5g p1=[%.5g,%.5g] w1=[%.5g,%.5g] p2/r=[%.5g,%.5g] w2/r=[%.5g,%.5g] N/r=[%.5g,%.5g]\n",R,p1.l,p1.h,w1.l,w1.h,p2.l,p2.h,w2.l,w2.h,D.l,D.h);return D;
}
bool check(int br,int n,double lo,double hi,int tipCells,int minorCells){
 auto o=solve(n,I(lo,hi),br);double mine=INFINITY,tipmin=INFINITY;int failed=0,activeCells=0,leaves=0;I hqxx,hwxx;
 fprintf(stderr,"solve br=%d n=%d ell=[%.10g,%.10g] rho=%.7g residualErr=%.7g\n",br,n,lo,hi,o.rho,o.E);
 int firstInactive=n;for(int i=0;i<n;++i)if(o.pre[i].h<0){firstInactive=i;break;}
 bool needMinor=br==1&&minorCells>0&&firstInactive>n-minorCells;
 int end=min(firstInactive,needMinor?n-minorCells:n);
 for(int i=0;i<end;++i){activeCells++;bool tip=i<tipCells;I X=o.xx[i],U=o.qrange[i]+o.errW[i];I sign;
  if(tip){if(o.pre[i].l<=0)throw runtime_error("tip not entirely active");int sub=br==1?4:1;sign=I(INFINITY,INFINITY);
   for(int j=0;j<sub;++j){I Y((i+j/double(sub))*o.h,(i+(j+1)/double(sub))*o.h);auto d=br==1?derivT<3>(o,Y,prebox(o,i,Y),wbox(o,i,Y)):deriv<3>(o,Y,prebox(o,i,Y),wbox(o,i,Y),true);
    if(i==0&&j==0){hqxx=d.qxx;hwxx=d.wxx;}else{hqxx=hull(hqxx,d.qxx);hwxx=hull(hwxx,d.wxx);}I sgn=br==0?I(2)*o.ell*(hwxx*d.q-d.w*hqxx)-d.q*hqxx-(d.q*d.qxx-sq(d.qx)):d.q*hwxx-d.w*hqxx;sign=I(min(sign.l,sgn.l),min(sign.h,sgn.h));}
   tipmin=min(tipmin,sign.l);}
  else{sign=subcert(o,i,X,0,leaves);mine=min(mine,sign.l);}
  if(sign.l<=0){if(failed<10)fprintf(stderr,"fail i=%d x=%.5g sign=[%.6g,%.6g] P=[%.5g,%.5g]\n",i,X.l,sign.l,sign.h,o.pre[i].l,o.pre[i].h);failed++;}
 }
 double mm=INFINITY;if(needMinor){I r=(I(1)-I(n-minorCells)/I(n))/(I(1)+I(n-minorCells)/I(n));mm=minor(o,r.h,32).l;}
 printf("%s br=%d n=%d [%.17g,%.17g] active=%d fail=%d tip=%.8g interior=%.8g minor=%.8g leaves=%d\n",failed==0&&mm>0?"PASS":"FAIL",br,n,lo,hi,activeCells,failed,tipmin,mine,mm,leaves);fflush(stdout);return failed==0&&mm>0;
}
int main(int argc,char**argv){if(fegetround()!=FE_TONEAREST)throw runtime_error("rounding mode");if(argc<5){fprintf(stderr,"usage: %s br n lo hi [tipCells] [minorCells]\n",argv[0]);return 2;}int br=atoi(argv[1]),n=atoi(argv[2]);double lo=atof(argv[3]),hi=atof(argv[4]);int tip=argc>5?atoi(argv[5]):n/32,minorCells=argc>6?atoi(argv[6]):n/16; if(argc>7)maxdepth=atoi(argv[7]); if(argc>8)taylorMode=atoi(argv[8]); try{return check(br,n,lo,hi,tip,minorCells)?0:1;}catch(const exception&e){fprintf(stderr,"ERROR %s\n",e.what());return 2;}}
