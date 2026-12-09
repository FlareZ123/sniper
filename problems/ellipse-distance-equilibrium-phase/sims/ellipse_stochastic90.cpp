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
// Every endpoint is an IEEE binary64 number. Widen every rounded primitive
// operation by one adjacent representable number; use a larger conservative
// enclosure around zero to avoid subnormal performance penalties.
static_assert(numeric_limits<double>::is_iec559 && numeric_limits<double>::digits==53 && sizeof(double)==8 && FLT_EVAL_METHOD==0);
inline double dn(double x){ if(!isfinite(x)) throw runtime_error("nonfinite"); if(abs(x)<0x1p-900)return -0x1p-900; uint64_t k;memcpy(&k,&x,8);k+=(x<0?1:UINT64_MAX);memcpy(&x,&k,8);return x; }
inline double up(double x){ if(!isfinite(x)) throw runtime_error("nonfinite"); if(abs(x)<0x1p-900)return 0x1p-900; uint64_t k;memcpy(&k,&x,8);k+=(x>0?1:UINT64_MAX);memcpy(&x,&k,8);return x; }
struct I { double l,h; I(double x=0):l(x),h(x){} I(double l_,double h_):l(l_),h(h_){if(l>h)throw runtime_error("empty interval");} };
I operator+(I a,I b){return {dn(a.l+b.l),up(a.h+b.h)};}
I operator-(I a,I b){return {dn(a.l-b.h),up(a.h-b.l)};}
I operator-(I a){return {-a.h,-a.l};}
I operator*(I a,I b){double p=a.l*b.l,q=a.l*b.h,r=a.h*b.l,s=a.h*b.h;return {dn(min({p,q,r,s})),up(max({p,q,r,s}))};}
I operator/(I a,I b){if(b.l<=0&&b.h>=0)throw runtime_error("division through 0");return a*I(dn(1/b.h),up(1/b.l));}
I sq(I a){double lo=a.l<=0&&a.h>=0?0:min(a.l*a.l,a.h*a.h);return {max(0.,dn(lo)),up(max(a.l*a.l,a.h*a.h))};}
I rt(I a){if(a.l<0)throw runtime_error("sqrt negative");return {max(0.,dn(sqrt(a.l))),up(sqrt(a.h))};}
I ab(I a){return {a.l<=0&&a.h>=0?0:min(abs(a.l),abs(a.h)),max(abs(a.l),abs(a.h))};}
I pos(I a){return {max(0.,a.l),max(0.,a.h)};}
I hull0(I a){return {min(0.,a.l),max(0.,a.h)};}
I meet(I a,I b){return {max(a.l,b.l),min(a.h,b.h)};}
double mag(I a){return max(abs(a.l),abs(a.h));}
struct D { I v,d; D(I a=I(0),I b=I(0)):v(a),d(b){} D(double a):v(a),d(0){} };
D operator+(D a,D b){return {a.v+b.v,a.d+b.d};}
D operator-(D a,D b){return {a.v-b.v,a.d-b.d};}
D operator-(D a){return {-a.v,-a.d};}
D operator*(D a,D b){return {a.v*b.v,a.d*b.v+a.v*b.d};}
D operator/(D a,D b){I v=a.v/b.v;return {v,(a.d-v*b.d)/b.v};}
D sq(D a){return {sq(a.v),I(2)*a.v*a.d};}
D rt(D a){I v=rt(a.v);return {v,a.d/(I(2)*v)};}
D cubeinv(D a){I v=I(1)/(a.v*rt(a.v));return {v,I(-1.5)*v*a.d/a.v};}
// Absolute value only on coordinates or a positive scale times coordinates:
// derivative in parameter follows the known sign (zero derivative at zero).
D absc(D a){I d=a.v.l>=0?a.d:a.v.h<=0?-a.d:I(-mag(a.d),mag(a.d));return {ab(a.v),d};}
// Two-direction interval jet: v, a, b and mixed ab.
struct J {I v,a,b,ab;J(I v_=I(0),I a_=I(0),I b_=I(0),I ab_=I(0)):v(v_),a(a_),b(b_),ab(ab_){} J(double x):v(x),a(0),b(0),ab(0){} };
J operator+(J x,J y){return {x.v+y.v,x.a+y.a,x.b+y.b,x.ab+y.ab};}
J operator-(J x,J y){return {x.v-y.v,x.a-y.a,x.b-y.b,x.ab-y.ab};}
J operator-(J x){return {-x.v,-x.a,-x.b,-x.ab};}
J operator*(J x,J y){return {x.v*y.v,x.a*y.v+x.v*y.a,x.b*y.v+x.v*y.b,x.ab*y.v+x.a*y.b+x.b*y.a+x.v*y.ab};}
J inv(J x){I v=I(1)/x.v,f1=-sq(v),f2=I(2)*sq(v)*v;return {v,f1*x.a,f1*x.b,f2*x.a*x.b+f1*x.ab};}
J operator/(J x,J y){return x*inv(y);}
J sq(J x){return {sq(x.v),I(2)*x.v*x.a,I(2)*x.v*x.b,I(2)*(x.a*x.b+x.v*x.ab)};}
J rt(J x){I v=rt(x.v),f1=I(1)/(I(2)*v),f2=-I(1)/(I(4)*x.v*v);return {v,f1*x.a,f1*x.b,f2*x.a*x.b+f1*x.ab};}
J cubeinv(J x){I v=I(1)/(x.v*rt(x.v)),f1=I(-1.5)*v/x.v,f2=I(3.75)*v/sq(x.v);return {v,f1*x.a,f1*x.b,f2*x.a*x.b+f1*x.ab};}
J absc(J x){ // only coordinate differences, independent of direction a (parameter)
 I d=x.v.l>=0?x.b:x.v.h<=0?-x.b:I(-mag(x.b),mag(x.b));return {ab(x.v),I(0),d,I(0)};
}
template<class U>struct SVT{U s,v;};
template<class U>SVT<U> svT(U l,U z){U z2=sq(z),p=l*z2,A=rt(1+z2),B=rt(1+sq(l)*z2),X=1+(2-l)*z2,Y=z*(2-l+sq(l)*z2);return {rt(sq(1-p)+4*z2)/(1+p),(1-p)*sq(1+p)/(2*A*B*(X*B+Y*A))};}
template<class U>U kerT(U l,U z,U w,U ad){U C=1+l*z*w,Q=z+w,P=1-l*z*w,dd=sq(z-w),ll=sq(l);return (1+l*sq(z))/2*(Q*cubeinv(sq(C)+dd)-ad*cubeinv(sq(P)+sq(Q))+l*P*cubeinv(sq(C)+ll*dd)-l*C*cubeinv(sq(P)+ll*sq(Q)));}
template<class U>SVT<U> svxT(U l,U x,int branch){if(branch==0)return svT(l,2.5*x);
 U x2=sq(x),z=x/rt(l),z2=x2/l,A=rt(1+z2),B=rt(1+l*x2),X=1+(2-l)*z2,Y=z*(2-l+l*x2);
 return {rt(sq(1-x2)+4*z2)/(1+x2),(1-x2)*sq(1+x2)/(2*A*B*(X*B+Y*A))};}
template<class U>U kxT(U l,U x,U y,int branch){if(branch==0)return 2.5*kerT(l,2.5*x,2.5*y,2.5*absc(x-y));
 U C=1+x*y,P=1-x*y,Q=x+y,DD=sq(x-y),AD=absc(x-y);
 return (1+sq(x))/(2*l)*(Q*cubeinv(sq(C)+DD/l)-AD*cubeinv(sq(P)+sq(Q)/l)+P*cubeinv(DD+sq(C)/l)-C*cubeinv(sq(Q)+sq(P)/l));}
struct SV{D s,v;};
SV sv(D l,D z){D z2=sq(z),p=l*z2,A=rt(1+z2),B=rt(1+sq(l)*z2),X=1+(2-l)*z2,Y=z*(2-l+sq(l)*z2);return {rt(sq(1-p)+4*z2)/(1+p),(1-p)*sq(1+p)/(2*A*B*(X*B+Y*A))};}
D ker(D l,D z,D w,D ad){D C=1+l*z*w,Q=z+w,P=1-l*z*w,dd=sq(z-w),ll=sq(l);return (1+l*sq(z))/2*(Q*cubeinv(sq(C)+dd)-ad*cubeinv(sq(P)+sq(Q))+l*P*cubeinv(sq(C)+ll*dd)-l*C*cubeinv(sq(P)+ll*sq(Q)));}
D d1(D x,D y){D X=rt(x),Y=rt(y);return (x+X*Y+y)/(x*X*y*Y*(X+Y));}
// The angular endpoint ratio is normalized below by pairing the four terms.
SV svx(D l,D x,int branch){if(branch==0)return sv(l,2.5*x);
 // z=x/sqrt(l); l z^2=x^2 exact; use original angular formulas with a^2=1/l.
 D x2=sq(x),z=x/rt(l),z2=x2/l,A=rt(1+z2),B=rt(1+l*x2),X=1+(2-l)*z2,Y=z*(2-l+l*x2);
 return {rt(sq(1-x2)+4*z2)/(1+x2),(1-x2)*sq(1+x2)/(2*A*B*(X*B+Y*A))};}
D kx(D l,D x,D y,int branch){if(branch==0){return 2.5*ker(l,2.5*x,2.5*y,2.5*absc(x-y));}
 D a=1/rt(l),C=1+x*y,P=1-x*y,Q=x+y,DD=sq(x-y),AD=absc(x-y);
 // J_a(q,p) = 1/l*(1+q^2)/2 times ...
 return (1+sq(x))/(2*l)*(Q*cubeinv(sq(C)+DD/l)-AD*cubeinv(sq(P)+sq(Q)/l)+P*cubeinv(DD+sq(C)/l)-C*cubeinv(sq(Q)+sq(P)/l));}
D ratioangular(D l,D q,D p){
 D C=1+q*p,P=1-q*p,Q=q+p,Dif=q-p;
 D A1=l*sq(C)+sq(Dif),A2=l*sq(P)+sq(Q),A3=l*sq(Dif)+sq(C),A4=l*sq(Q)+sq(P);
 D B=(-(1-p)*cubeinv(A4)+(1+p)*cubeinv(A3))/(1+q)+(1-l)*(1-sq(p))*(Q*d1(A1,A4)-Dif*d1(A2,A3));
 D A=rt(l+sq(q)),D0=rt(1+l*sq(q)),X=l+(2-l)*sq(q),Y=q*(l*sq(q)+2-l);
 return A*D0*(X*D0+Y*A)*B/(l*(1+sq(q)));
}
D ratiox(D l,I x,I y,int branch){
 if(branch==0)return kx(l,D(x),D(y),branch)/svx(l,D(x),branch).v;
 // Derivative at fixed scaled z: q=z*sqrt(l), hence dq/dl=q/(2l).
 D q(x,x/(I(2)*l.v)),p(y);D rat=ratioangular(l,q,p);
 auto v=svx(l,q,branch).v;if(v.v.l>0){D C=1+q*p,P=1-q*p,Q=q+p,Dif=q-p,DD=sq(Dif);D raw=(1+sq(q))/(2*l)*(Q*cubeinv(sq(C)+DD/l)-Dif*cubeinv(sq(P)+sq(Q)/l)+P*cubeinv(DD+sq(C)/l)-C*cubeinv(sq(Q)+sq(P)/l))/v;rat.v=meet(rat.v,raw.v);rat.d=meet(rat.d,raw.d);}
 return rat;
}
struct MM {I m,m1;};
MM moments(double p,double q,double h){
 if(p<=0&&q<=0)return {I(0),I(0)};
 if(p>=0&&q>=0)return {I(h)*(I(p)+I(q))/I(2),sq(I(h))*(I(q)-I(p))/I(12)};
 if(p>0){MM a=moments(q,p,h);return {a.m,-a.m1};}
 I f=I(q)/(I(q)-I(p));I m=I(h)*I(q)*f/I(2);return {m,I(h)*m*(I(0.5)-f/I(3))};
}
I difference(I p,I e){ // exact monotone range of (p+e)_+ - p_+
 auto calc=[](double p,double e){return pos(I(p)+I(e))-pos(I(p));};
 return {calc(e.l>=0?p.l:p.h,e.l).l,calc(e.h>=0?p.h:p.l,e.h).h};
}
inline double mid(I a){return a.l+(a.h-a.l)*.5;}
// Signed affine Q restricted to the positive portion of affine P.
struct SM {I m,m1,absM;};
SM signedMoments(double p0,double p1,double q0,double q1,double h){
 if(p0<=0&&p1<=0)return {I(0),I(0),I(0)};
 I a(0),b(1);if(p0<0)a=-I(p0)/(I(p1)-I(p0));if(p1<0)b=I(p0)/(I(p0)-I(p1));
 I d1=b-a,d2=sq(b)-sq(a),d3=sq(b)*b-sq(a)*a,dq=I(q1)-I(q0);
 I m=I(h)*(I(q0)*d1+dq*d2/I(2)),m1=sq(I(h))*(I(q0)*(d2/I(2)-d1/I(2))+dq*(d3/I(3)-d2/I(4)));
 I am=I(0,(I(h)*pos(d1)*I(max(abs(q0),abs(q1)))).h);if((q0>=0&&q1>=0)||(q0<=0&&q1<=0))am=meet(am, I(0,mag(m)));
 return {m,m1,am};
}
I integrate(I k,SM m){double c=mid(k);I err=I(mag(k-I(c)))*m.absM;return I(c)*m.m+I(-err.h,err.h);}
I taylor(I kv,I deriv,SM m,double h){double s=mid(deriv);I err=I(mag(deriv-I(s)))*I(h/2)*m.absM;return kv*m.m+I(s)*m.m1+I(-err.h,err.h);}
struct Ans{double minsign,rho,fwid,dwid;int rootlo,roothi;};
Ans test(int n,I ell,int branch,bool verbose){
 if((n&(n-1))!=0)throw runtime_error("n not dyadic");
 D l(ell,I(1));double h=1./n,lc=mid(ell);I H(h);D Lc(lc);
 vector<I> xx(n),g(n),gd(n),A(n*n),B(n*n),mass(n),v(n),pre(n),der(n),rhs(n),res(n),e(n),pp(n),diff(n);vector<SV> ss(n);
 vector<double> xc(n), G(n),Am(n*n),fm(n),vm(n),P(n+1);vector<MM> mm(n);
 // Floating proposals from midpoint collocation. Acceptance below uses only interval calculations.
 for(int i=0;i<n;++i){xx[i]=I(i*h,(i+1)*h);xc[i]=(i+.5)*h;ss[i]=svx(l,D(xx[i]),branch);D gg=ss[i].v/ss[i].s;g[i]=gg.v;gd[i]=gg.d;auto sc=svx(Lc,D(xc[i]),branch);G[i]=mid((sc.v/sc.s).v);fm[i]=max(0.,G[i]);for(int j=0;j<n;++j)Am[i*n+j]=h*mid((kx(Lc,D(xc[i]),D((j+.5)*h),branch)/sc.s).v);}
 for(int it=0;it<32;++it){for(int i=0;i<n;++i){double q=G[i];for(int j=0;j<n;++j)q-=Am[i*n+j]*fm[j];vm[i]=max(0.,q);}fm.swap(vm);}
 for(int i=0;i<=n;++i){D x(i*h);auto sc=svx(Lc,x,branch);double q=mid((sc.v/sc.s).v);for(int j=0;j<n;++j)q-=h*mid((kx(Lc,x,D(xc[j]),branch)/sc.s).v)*fm[j];P[i]=q;}
 for(int j=0;j<n;++j){mm[j]=moments(P[j],P[j+1],h);pp[j]=I(min(P[j],P[j+1]),max(P[j],P[j+1]));}
 // Enclose residual center by integrated first-order Taylor with a rigorous slope-interval remainder.
 double rho=0,Rmax=0;
 for(int i=0;i<n;++i){
  I row(0),rl=gd[i];D x(xx[i],I(1)),L0(ell);auto sx=svx(L0,x,branch);I rx=(sx.v/sx.s).d-(I(P[i+1])-I(P[i]))/H;
  D x0(xc[i]);auto s0=svx(Lc,x0,branch);I r0=(s0.v/s0.s).v-(I(P[i])+I(P[i+1]))/I(2);
  for(int j=0;j<n;++j){
   D k=kx(l,D(xx[i]),D(xx[j]),branch)/ss[i].s;
   A[i*n+j]=pos(k.v);B[i*n+j]=k.d;row=row+H*A[i*n+j];rl=rl-k.d*mm[j].m;
   D kxx=kx(L0,x,D(xx[j]),branch)/sx.s;rx=rx-kxx.d*mm[j].m;
   D ky=kx(Lc,x0,D(xx[j],I(1)),branch)/s0.s;
   I kv=(kx(Lc,x0,D(xc[j]),branch)/s0.s).v;
   double slope=mid(ky.d);I err=(I(mag(ky.d-I(slope)))*I(h/2)*mm[j].m);
   r0=r0-(kv*mm[j].m+I(slope)*mm[j].m1+I(-err.h,err.h));
  }
  rho=max(rho,row.h);I rad=I(mag(rx))*I(h/2)+I(mag(rl))*I(mag(ell-I(lc)));res[i]=r0+I(-rad.h,rad.h);Rmax=max(Rmax,mag(res[i]));
 }
 if(rho>=1)throw runtime_error("row not contractive");
 double E=(I(Rmax)/(I(1)-I(rho))).h;for(int i=0;i<n;++i)e[i]=I(-E,E);
 for(int it=0;it<24;++it){for(int j=0;j<n;++j)diff[j]=difference(pp[j],e[j]);for(int i=0;i<n;++i){I q=res[i];for(int j=0;j<n;++j)q=q-A[i*n+j]*(H*diff[j]);v[i]=meet(e[i],q);}e.swap(v);}
 int first=n,last=-1;double fwid=0;
 for(int i=0;i<n;++i){pre[i]=pp[i]+e[i];if(pre[i].l<=0&&pre[i].h>=0){first=min(first,i);last=max(last,i);}mass[i]=pos(mm[i].m+H*difference(pp[i],e[i]));fwid=max(fwid,e[i].h-e[i].l);}
 if(first==n)throw runtime_error("root not bracketed");
 // Proposal Q for W = derivative of the prepositive function at fixed x.
 vector<double> Q(n+1),wm(n),ww(n),Gd(n),Md(n*n);vector<SM> sm(n);
 for(int i=0;i<n;++i){D ll(I(lc),I(1)),x(xc[i]);auto ss0=svx(ll,x,branch);Gd[i]=mid((ss0.v/ss0.s).d);for(int j=0;j<n;++j)Md[i*n+j]=h*mid((kx(ll,x,D(xc[j]),branch)/ss0.s).d);double r=Gd[i];for(int j=0;j<n;++j)r-=Md[i*n+j]*fm[j];wm[i]=r;Gd[i]=r;}
 for(int it=0;it<32;++it){for(int i=0;i<n;++i){double r=Gd[i];for(int j=0;j<n;++j)if(fm[j]>0)r-=Am[i*n+j]*wm[j];ww[i]=r;}wm.swap(ww);}
 for(int i=0;i<=n;++i){D ll(I(lc),I(1)),x(i*h);auto ss0=svx(ll,x,branch);double r=mid((ss0.v/ss0.s).d);for(int j=0;j<n;++j){D k=kx(ll,x,D(xc[j]),branch)/ss0.s;r-=h*mid(k.d)*fm[j];if(fm[j]>0)r-=h*mid(k.v)*wm[j];}Q[i]=r;}
 vector<I> mismatch(n),qrange(n),errW(n),rw(n),activeerr(n);
 for(int j=0;j<n;++j){sm[j]=signedMoments(P[j],P[j+1],Q[j],Q[j+1],h);qrange[j]=I(min(Q[j],Q[j+1]),max(Q[j],Q[j+1]));double err=mag(e[j]);I len(0,h);if(pp[j].l>err||pp[j].h<-err)len=I(0);else if(P[j+1]!=P[j])len=meet(len,I(0,(I(2)*I(err)*H/ab(I(P[j+1])-I(P[j]))).h));I m=I(mag(qrange[j]))*len;mismatch[j]=I(-m.h,m.h);diff[j]=difference(pp[j],e[j]);}
 double mx=0;
 for(int i=0;i<n;++i){
  J jl(ell,I(1),I(1)),jx(xx[i]),ja(ell,I(1)),jxb(xx[i],I(0),I(1));auto sl=svxT(jl,jx,branch),sx=svxT(ja,jxb,branch);
  I rL=(sl.v/sl.s).ab,rX=(sx.v/sx.s).ab-(I(Q[i+1])-I(Q[i]))/H;
  J ll(I(lc),I(1)),x0(xc[i]);auto s0=svxT(ll,x0,branch);I r0=(s0.v/s0.s).a-(I(Q[i])+I(Q[i+1]))/I(2);
  I pert(0);
  for(int j=0;j<n;++j){
   J kl=kxT(jl,jx,J(xx[j]),branch)/sl.s,kxx=kxT(ja,jxb,J(xx[j]),branch)/sx.s;
   rL=rL-kl.ab*mm[j].m-integrate(kl.a,sm[j]);rX=rX-kxx.ab*mm[j].m-integrate(kxx.b,sm[j]);
   J ky=kxT(ll,x0,J(xx[j],I(0),I(1)),branch)/s0.s,kv=kxT(ll,x0,J(xc[j]),branch)/s0.s;
   SM fmom{mm[j].m,mm[j].m1,mm[j].m};r0=r0-taylor(kv.a,ky.ab,fmom,h)-taylor(kv.v,ky.b,sm[j],h);
   pert=pert-B[i*n+j]*(H*diff[j])-A[i*n+j]*mismatch[j];
  }
  I rad=I(mag(rX))*I(h/2)+I(mag(rL))*I(mag(ell-I(lc)));rw[i]=r0+I(-rad.h,rad.h)+pert;mx=max(mx,mag(rw[i]));
 }
 double M=(I(mx)/(I(1)-I(rho))).h;for(int i=0;i<n;++i)errW[i]=I(-M,M);
 for(int it=0;it<24;++it){for(int j=0;j<n;++j)activeerr[j]=pre[j].h<0?I(0):pre[j].l>0?errW[j]:hull0(errW[j]);for(int i=0;i<n;++i){I q=rw[i];for(int j=0;j<n;++j)q=q-A[i*n+j]*(H*activeerr[j]);v[i]=meet(errW[i],q);}errW.swap(v);}
 for(int j=0;j<n;++j){activeerr[j]=pre[j].h<0?I(0):pre[j].l>0?errW[j]:hull0(errW[j]);der[j]=errW[j];}
 double mn=INFINITY,dwid=0;for(int i=0;i<n;++i)dwid=max(dwid,der[i].h-der[i].l);
 // Global scaled-tail sensitivity.  Use the conservative upper drift of the
 // target at fixed u=a*t; the source derivative is still U at fixed source.
 auto atupper=[](I x){I s(0),p=x;for(int j=0;j<=10;++j){I term=p/I(2*j+1);s=j%2?s-term:s+term;p=p*sq(x);}return s;};
 auto drift=[&](I l0,I x){array<I,3> r; if(branch==0){r={I(25)*sq(x)*x/I(12),I(25)*sq(x)/I(4),I(0)};}else{I aa(atupper(I(x.l)).l,atupper(I(x.h)).h);I x22(1);for(int j=0;j<11;++j)x22=x22*sq(x);I d=(1+sq(x))*aa/(I(2)*l0);r={d,(I(2)*x*aa+I(1)+x22)/(I(2)*l0),-d/l0};}return r;};
 auto ak=[&](J ll,J x,J y){J z=x-y;I sign=z.v.l>=0?I(1):z.v.h<=0?I(-1):I(-1,1);J ad(ab(z.v),sign*z.a,sign*z.b,sign*z.ab);if(branch==0)return 2.5*kerT(ll,2.5*x,2.5*y,2.5*ad);J C=1+x*y,P=1-x*y,Q=x+y,DD=sq(z);return (1+sq(x))/(2*ll)*(Q*cubeinv(sq(C)+DD/ll)-ad*cubeinv(sq(P)+sq(Q)/ll)+P*cubeinv(DD+sq(C)/ll)-C*cubeinv(sq(Q)+sq(P)/ll));};
 auto cusp=[&](I xx0){I z=branch==0?I(2.5)*xx0:xx0;I S=svx(D(ell),D(xx0),branch).s.v;I p=branch==0?ell*sq(z):sq(z);I R=sq(I(1)-p)+I(4)*sq(z)/(branch==0?I(1):ell);return (branch==0?I(6.25):I(1)/ell)*(I(1)+p)/(I(2)*S*R*rt(R));};
 auto sourceErr=[&](I kk,I hh,int j){return hh*(H*diff[j])+kk*mismatch[j]+kk*(H*activeerr[j]);};
 auto uintegral=[&](I kk,int j){return integrate(kk,sm[j])+kk*mismatch[j]+kk*(H*activeerr[j]);};
 double mind=INFINITY,mint=INFINITY,minm=INFINITY;int rows=0,tip=0,minor=0,bad=-1;
 int firstInactive=n;for(int i=0;i<n;++i)if(pre[i].h<0){firstInactive=i;break;}
 bool needMinor=branch==1&&firstInactive>15*n/16;
 for(int i=0;i<n;++i){
  bool near0=i<n/(branch==1?64:32),near1=needMinor&&i>=15*n/16;
  if(!near0&&!near1&&(i>=firstInactive||pre[i].h<0))continue;
  auto d=drift(ell,xx[i]);J ll(ell,I(1)),x(xx[i],d[0],I(1),d[1]);auto s=svxT(ll,x,branch);J gg=s.v/s.s;
  I bv=gg.a,bx=gg.ab,bx0=gg.ab; // bx is true derivative, bx0 proposal derivative.
  auto dL=drift(ell,xx[i]);J le(ell,I(1),I(1)),xe(xx[i],dL[0],I(0),dL[2]);auto se=svxT(le,xe,branch);I bl0=(se.v/se.s).ab;
  auto dc=drift(I(lc),I(xc[i]));J l0(I(lc),I(1)),x0(I(xc[i]),dc[0]);auto s0=svxT(l0,x0,branch);I b0=(s0.v/s0.s).a,err(0);
  for(int j=0;j<n;++j){
   J kk=ak(ll,x,J(xx[j]))/s.s;
   bv=bv-kk.a*mass[j]-uintegral(kk.v,j);
   bx=bx-kk.ab*mass[j]-uintegral(kk.b,j);
   if(near0||near1)continue;
   bx0=bx0-kk.ab*mm[j].m-integrate(kk.b,sm[j]);
   J ke=ak(le,xe,J(xx[j]))/se.s;bl0=bl0-ke.ab*mm[j].m-integrate(ke.b,sm[j]);
   J ky=ak(l0,x0,J(xx[j],I(0),I(1)))/s0.s;
   J kv=ak(l0,x0,J(xc[j]))/s0.s;
   SM fmom{mm[j].m,mm[j].m1,mm[j].m};
   // H contains k_x and jumps at the diagonal.  Direct range integration
   // on that one cell is rigorous; Taylor is used only on the other cells.
   b0=b0-(i==j?ky.a*mm[j].m:taylor(kv.a,ky.ab,fmom,h))-taylor(kv.v,ky.b,sm[j],h);
   err=err+sourceErr(kk.v,kk.a,j);
  }
  I c=I(2)*d[0]*cusp(xx[i]);
  bx=bx+c*pos(pre[i]);
  if(near0){mint=min(mint,bx.l);++tip;if(bx.l<=0&&bad<0)bad=i;continue;}
  if(near1){
   // Refine the kernel derivative boxes without re-solving the obstacle.
   auto positiveLength=[](double p,double q,double h0){if(p<=0&&q<=0)return I(0);if(p>=0&&q>=0)return I(h0);return p>0?I(h0)*I(p)/(I(p)-I(q)):I(h0)*I(q)/(I(q)-I(p));};
   int sub=8;double hs=h/sub;double ub=-INFINITY;
   if(bx.h<0)ub=bx.h;
   else for(int a=0;a<sub;++a){I target(xx[i].l+a*hs,xx[i].l+(a+1)*hs);auto d0=drift(ell,target);J ll0(ell,I(1)),x0a(target,d0[0],I(1),d0[1]);auto s0a=svxT(ll0,x0a,branch);I bb=(s0a.v/s0a.s).ab;
    for(int j=0;j<n;++j){if(pre[j].h<0)continue;for(int b=0;b<sub;++b){
     I ta(double(b)/sub),tb(double(b+1)/sub),p0=I(P[j])+(I(P[j+1])-I(P[j]))*ta+e[j],p1=I(P[j])+(I(P[j+1])-I(P[j]))*tb+e[j];
     if(max(p0.h,p1.h)<=0)continue;
     I fm0(max(0.,moments(p0.l,p1.l,hs).m.l),max(0.,moments(p0.h,p1.h,hs).m.h));
     I len(max(0.,positiveLength(p0.l,p1.l,hs).l),min(hs,positiveLength(p0.h,p1.h,hs).h));
     I q0=I(Q[j])+(I(Q[j+1])-I(Q[j]))*I(ta.l,tb.h)+errW[j];
     J kk=ak(ll0,x0a,J(I(xx[j].l+b*hs,xx[j].l+(b+1)*hs)))/s0a.s;
     bb=bb-kk.ab*fm0-kk.b*q0*len;
    }}
    bb=bb+I(2)*d0[0]*cusp(target)*pos(pre[i]);ub=max(ub,bb.h);
   }
   minm=min(minm,-ub);++minor;if(ub>=0&&bad<0)bad=i;continue;
  }
  bx0=bx0+c*pos(pp[i]);I rad=I(mag(bx0))*I(h/2)+I(mag(bl0))*I(mag(ell-I(lc)));
  I val=meet(bv,b0+I(-rad.h,rad.h)-err);
  mind=min(mind,val.l);++rows;if(val.l<=0&&bad<0)bad=i;
 }
 mn=min({mind,mint,minm});int rf=first,rl=last;
 if(verbose)printf("n=%d ell=[%.10f,%.10f] b=%d root=[%g,%g] rho=%g E=%g ew=%g dw=%g interior=%g tip=%g minor=%g rows=%d/%d/%d bad=%d\n",n,ell.l,ell.h,branch,first*h,(last+1)*h,rho,E,fwid,dwid,mind,mint,minm,rows,tip,minor,bad);
 return {mn,rho,fwid,dwid,rf,rl};}
// Canonical exact dyadic coverage:
// branch 0: i=0,...,263, ell in [i/2048,(i+1)/2048], z=(5/2)x;
// branch 1: i=528,...,605, ell in [i/4096,(i+1)/4096], q=x.
// A positive sign is required for every possible root cell. On failure increase
// the spatial resolution or bisect the parameter slab; do not silently accept.
int prove(int n,I ell,int branch,int depth){
 try{Ans a=test(n,ell,branch,true);if(a.minsign>0){printf("PASS branch=%d ell=[%.17g,%.17g] N=%d lower=%.17g\n",branch,ell.l,ell.h,n,a.minsign);fflush(stdout);return 1;}}
 catch(const exception&e){printf("RETRY branch=%d ell=[%.17g,%.17g] N=%d %s\n",branch,ell.l,ell.h,n,e.what());fflush(stdout);}
 if(depth>=0)throw runtime_error("unproved parameter interval");
 if(n<(branch?1024:512))return prove(2*n,ell,branch,depth+1);
 double m=mid(ell);if(!(ell.l<m&&m<ell.h))throw runtime_error("cannot bisect");
 return prove(n,I(ell.l,m),branch,depth+1)+prove(n,I(m,ell.h),branch,depth+1);
}
int main(int argc,char**argv){
 if(fegetround()!=FE_TONEAREST)return 2;double one=1;uint64_t bits;memcpy(&bits,&one,8);if(bits!=UINT64_C(0x3ff0000000000000))return 2;
 try{if(argc!=3&&argc!=4)throw runtime_error("usage: checker BRANCH INDEX [N]");int b=atoi(argv[1]),i=atoi(argv[2]);if(!((b==0&&0<=i&&i<264)||(b==1&&528<=i&&i<606)))throw runtime_error("invalid slab");int n=argc==4?atoi(argv[3]):(b?1024:256);if(n<16||n>2048||(n&(n-1)))throw runtime_error("invalid N");double d=b?4096.:2048.;int count=prove(n,I(i/d,(i+1)/d),b,0);printf("SLAB PASS %d %d leaves=%d\n",b,i,count);return 0;}
 catch(const exception&e){fprintf(stderr,"FAIL %s\n",e.what());return 1;}}
