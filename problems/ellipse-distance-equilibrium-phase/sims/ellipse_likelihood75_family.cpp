// A75 fixed ordinary-angle chart, based on the analytic obstacle and residual
// framework of A84 (b54fac4ec75ad5aa5fd142f80f5bace98281d526) and A90.
// This implementation is independent; every accepted bound is interval-based.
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
inline I cubeinv(I a){return I(1)/(a*rt(a));}
inline I absc(I a){return ab(a);}
inline double sq(double a){return a*a;}
inline double rt(double a){return sqrt(a);}
inline double cubeinv(double a){return 1/(a*sqrt(a));}
inline double absc(double a){return abs(a);}
// Dual intervals in one variable; mixed jets for two directions.
struct D { I v,d; D(I a=I(0),I b=I(0)):v(a),d(b){} D(double a):v(a),d(0){} };
inline D operator+(D a,D b){return {a.v+b.v,a.d+b.d};}
inline D operator-(D a,D b){return {a.v-b.v,a.d-b.d};}
inline D operator-(D a){return {-a.v,-a.d};}
inline D operator*(D a,D b){return {a.v*b.v,a.d*b.v+a.v*b.d};}
inline D operator/(D a,D b){I v=a.v/b.v;return {v,(a.d-v*b.d)/b.v};}
inline D sq(D a){return {sq(a.v),I(2)*a.v*a.d};}
inline D rt(D a){I v=rt(a.v);return {v,a.d/(I(2)*v)};}
inline D cubeinv(D a){I v=cubeinv(a.v);return {v,I(-1.5)*v*a.d/a.v};}
inline D absc(D a){I d=a.v.l>=0?a.d:a.v.h<=0?-a.d:I(-mag(a.d),mag(a.d));return {ab(a.v),d};}
struct J {I v,a,b,ab;J(I v_=I(0),I a_=I(0),I b_=I(0),I ab_=I(0)):v(v_),a(a_),b(b_),ab(ab_){} J(double x):v(x),a(0),b(0),ab(0){} };
inline J operator+(J x,J y){return {x.v+y.v,x.a+y.a,x.b+y.b,x.ab+y.ab};}
inline J operator-(J x,J y){return {x.v-y.v,x.a-y.a,x.b-y.b,x.ab-y.ab};}
inline J operator-(J x){return {-x.v,-x.a,-x.b,-x.ab};}
inline J operator*(J x,J y){return {x.v*y.v,x.a*y.v+x.v*y.a,x.b*y.v+x.v*y.b,x.ab*y.v+x.a*y.b+x.b*y.a+x.v*y.ab};}
inline J inv(J x){I v=I(1)/x.v,f1=-sq(v),f2=I(2)*sq(v)*v;return {v,f1*x.a,f1*x.b,f2*x.a*x.b+f1*x.ab};}
inline J operator/(J x,J y){return x*inv(y);}
inline J sq(J x){return {sq(x.v),I(2)*x.v*x.a,I(2)*x.v*x.b,I(2)*(x.a*x.b+x.v*x.ab)};}
inline J rt(J x){I v=rt(x.v),f1=I(1)/(I(2)*v),f2=-I(1)/(I(4)*x.v*v);return {v,f1*x.a,f1*x.b,f2*x.a*x.b+f1*x.ab};}
inline J cubeinv(J x){I v=cubeinv(x.v),f1=I(-1.5)*v/x.v,f2=I(3.75)*v/sq(x.v);return {v,f1*x.a,f1*x.b,f2*x.a*x.b+f1*x.ab};}
// absc(J) is used only on x-y, independent of the first direction.
inline J absc(J x){I d=x.v.l>=0?x.b:x.v.h<=0?-x.b:I(-mag(x.b),mag(x.b));return {ab(x.v),I(0),d,I(0)};}
template<int N,class V>struct T {array<V,N+1> c{}; T(V a=V(0)){c[0]=a;} T(double a):T(V(a)){} T(I a):T(V(a)){} T(I a,I d):T(V(a)){c[1]=V(d);} };
template<int N,class V>inline T<N,V> operator+(T<N,V>x,T<N,V>y){T<N,V>r;for(int i=0;i<=N;i++)r.c[i]=x.c[i]+y.c[i];return r;}
template<int N,class V>inline T<N,V> operator-(T<N,V>x,T<N,V>y){T<N,V>r;for(int i=0;i<=N;i++)r.c[i]=x.c[i]-y.c[i];return r;}
template<int N,class V>inline T<N,V> operator-(T<N,V>x){T<N,V>r;for(int i=0;i<=N;i++)r.c[i]=-x.c[i];return r;}
template<int N,class V>inline T<N,V> operator*(T<N,V>x,T<N,V>y){T<N,V>r;for(int i=0;i<=N;i++){V s=x.c[0]*y.c[i];for(int j=1;j<=i;j++)s=s+x.c[j]*y.c[i-j];r.c[i]=s;}return r;}
template<int N,class V>inline T<N,V> sq(T<N,V>x){T<N,V>r;r.c[0]=sq(x.c[0]);if constexpr(N>=1)r.c[1]=V(2)*x.c[0]*x.c[1];if constexpr(N>=2)r.c[2]=sq(x.c[1])+V(2)*x.c[0]*x.c[2];if constexpr(N>=3)r.c[3]=V(2)*(x.c[0]*x.c[3]+x.c[1]*x.c[2]);return r;}
template<int N,class V>inline T<N,V> power(T<N,V>x,int p2){double p=p2*.5;V v=p2==-2?V(1)/x.c[0]:p2==1?rt(x.c[0]):cubeinv(x.c[0]);T<N,V>r(v);if constexpr(N>=1){V d1=V(p)*v/x.c[0];r.c[1]=d1*x.c[1];if constexpr(N>=2){V d2=V((p-1)*.5)*d1/x.c[0];r.c[2]=d1*x.c[2]+d2*sq(x.c[1]);if constexpr(N>=3){V d3=V(p-2)*d2/(V(3)*x.c[0]);r.c[3]=d1*x.c[3]+V(2)*d2*x.c[1]*x.c[2]+d3*sq(x.c[1])*x.c[1];}}}return r;}
template<int N,class V>inline T<N,V> rt(T<N,V>x){return power(x,1);}
template<int N,class V>inline T<N,V> cubeinv(T<N,V>x){return power(x,-3);}
template<int N,class V>inline T<N,V> operator/(T<N,V>x,T<N,V>y){return x*power(y,-2);}
template<int N,class V>inline T<N,V> absc(T<N,V>x){T<N,V>r;r.c[0]=absc(x.c[0]);I sg=x.c[0].v.l>=0?I(1):x.c[0].v.h<=0?I(-1):I(-1,1);for(int i=1;i<=N;i++)r.c[i]=V(sg)*x.c[i];return r;}
#define OVER(OP) template<int N,class V>inline T<N,V> operator OP(double x,T<N,V>y){return T<N,V>(x) OP y;} template<int N,class V>inline T<N,V> operator OP(T<N,V>x,double y){return x OP T<N,V>(y);}
OVER(+) OVER(-) OVER(*) OVER(/)
#undef OVER
// Two-parameter ordinary-angle family. H is the chart's ell, lambda
// varies at fixed H and fixed original angle. Only lambda=1 is certified;
// the H slab itself can include zero without a singular radical.
template<class U>struct Geo {
 U H,L,R,M,C,SM,S,G;
 Geo(U H_,U lambda,U x):H(H_),L(H*lambda),R(6.25/lambda),M(6.25*sq(H)*lambda),C(6.25*H),SM(2.5*H*rt(lambda)){
  U x2=sq(x), p=C*x2,z2=R*x2, z=rt(R)*x;
  S=rt(sq(1-p)+4*z2)/(1+p);
  U A=rt(1+z2),B=rt(1+M*x2),X=1+(2*R-C)*x2,Y=z*(2-L+M*x2);
  G=(1-p)*sq(1+p)/(2*A*B*(X*B+Y*A)*S);
 }
};
template<class U>U kernel(const Geo<U>& g,U x,U y,int side=0){
 U AD=side>0?x-y:side<0?y-x:absc(x-y), A=1+g.C*x*y,B=1-g.C*x*y,Q=x+y,D2=sq(x-y),Q2=sq(Q);
 return (1+g.C*sq(x))/(2*g.S)*(g.R*(Q*cubeinv(sq(A)+g.R*D2)-AD*cubeinv(sq(B)+g.R*Q2))+g.SM*(B*cubeinv(sq(A)+g.M*D2)-A*cubeinv(sq(B)+g.M*Q2)));
}
template<class U>U coeff(U H,U lambda,U x,U y){Geo<U> g(H,lambda,x);return (1+g.C*sq(x))/(2*g.S)*g.R*cubeinv(sq(1-g.C*x*y)+g.R*sq(x+y));}
// P0 and Q0 are affine on each dyadic source cell, signed Q0 is masked by P0>0.
struct MM {I m,m1;};
MM moments(double p,double q,double h){if(p<=0&&q<=0)return {I(0),I(0)};if(p>=0&&q>=0)return {I(h)*(I(p)+I(q))/I(2),sq(I(h))*(I(q)-I(p))/I(12)};if(p>0){MM a=moments(q,p,h);return {a.m,-a.m1};}I f=I(q)/(I(q)-I(p));I m=I(h)*I(q)*f/I(2);return {m,I(h)*m*(I(0.5)-f/I(3))};}
I difference(I p,I e){auto calc=[](double p,double e){return pos(I(p)+I(e))-pos(I(p));};return {calc(e.l>=0?p.l:p.h,e.l).l,calc(e.h>=0?p.h:p.l,e.h).h};}
struct SM {I m,m1,absM;};
SM signedMoments(double p0,double p1,double q0,double q1,double h){if(p0<=0&&p1<=0)return {I(0),I(0),I(0)};I a(0),b(1);if(p0<0)a=-I(p0)/(I(p1)-I(p0));if(p1<0)b=I(p0)/(I(p0)-I(p1));I d1=b-a,d2=sq(b)-sq(a),d3=sq(b)*b-sq(a)*a,dq=I(q1)-I(q0);I m=I(h)*(I(q0)*d1+dq*d2/I(2)),m1=sq(I(h))*(I(q0)*(d2/I(2)-d1/I(2))+dq*(d3/I(3)-d2/I(4)));I am=I(0,(I(h)*pos(d1)*I(max(abs(q0),abs(q1)))).h);if((q0>=0&&q1>=0)||(q0<=0&&q1<=0))am=meet(am,I(0,mag(m)));return {m,m1,am};}
I integrate(I k,SM m){double c=mid(k);I err=I(mag(k-I(c)))*m.absM;return I(c)*m.m+sym(err.h);}
I taylor(I kv,I deriv,SM m,double h){double s=mid(deriv);I err=I(mag(deriv-I(s)))*I(h/2)*m.absM;return kv*m.m+I(s)*m.m1+sym(err.h);}
struct Obstacle{
 int n; I H,dh; double h,hc,rho,E; vector<I> xx,pre,pp,pp0,e,errW,vrange,qrange,diff,mismatch,activeerr,rpos,extra;vector<double>P,V,Q;vector<MM>mm;vector<SM>sv,sm;
};
// Absolute mass of a function bounded by amp and supported on |p|<=amp.
I localmass(double p0,double p1,double amp,double h){
 if(min(p0,p1)>amp||max(p0,p1)<-amp)return I(0);
 I len(0,h);if(p0!=p1)len=meet(len,I(0,(I(2)*I(amp)*I(h)/ab(I(p1)-I(p0))).h));
 return I(0,(I(amp)*len).h);
}
I nodeinterp(I a,I b,I dd,double h){return hull(a,b)+sym((I(mag(dd))*sq(I(h))/I(8)).h);}
Obstacle solve(int n,I H){
 if((n&(n-1))!=0)throw runtime_error("n not dyadic");double h=1./n,hc=mid(H);I hI(h),dh=H-I(hc);
 vector<I> xx(n),A(n*n),BL(n*n),v(n),pre(n),res(n),e(n),pp(n),pp0(n),diff(n),rpos(n),extra(n),qrange(n),vrange(n),R0(n),RV(n),RW(n),HW(n),rp0(n+1),rpv(n+1),rpw(n+1);
 vector<double> xc(n),G(n),Am(n*n),fm(n),vm(n),P(n+1);vector<MM>mm(n);vector<SM>sv(n),sm(n);
 for(int i=0;i<n;++i){xx[i]=I(i*h,(i+1)*h);xc[i]=(i+.5)*h;Geo<double> sc(hc,1.,xc[i]);G[i]=sc.G;fm[i]=max(0.,G[i]);for(int j=0;j<n;++j)Am[i*n+j]=h*kernel(sc,xc[i],(j+.5)*h);}
 for(int it=0;it<32;++it){for(int i=0;i<n;++i){double q=G[i];for(int j=0;j<n;++j)q-=Am[i*n+j]*fm[j];vm[i]=max(0.,q);}fm.swap(vm);}
 for(int i=0;i<=n;++i){double x=i*h;Geo<double> sc(hc,1.,x);double q=sc.G;for(int j=0;j<n;++j)q-=h*kernel(sc,x,xc[j])*fm[j];P[i]=q;}
 // Center sensitivity proposals in H and lambda, independent solves.
 auto proposal=[&](bool isH){vector<double> out(n+1),wm(n),ww(n),Gd(n);D hh(I(hc),I(isH?1:0)),ll(I(1),I(isH?0:1));
  for(int i=0;i<n;++i){D x(xc[i]);Geo<D> sc(hh,ll,x);double r=mid(sc.G.d);for(int j=0;j<n;++j)r-=h*mid(kernel(sc,x,D(xc[j])).d)*fm[j];wm[i]=r;Gd[i]=r;}
  for(int it=0;it<32;++it){for(int i=0;i<n;++i){double r=Gd[i];for(int j=0;j<n;++j)if(fm[j]>0)r-=Am[i*n+j]*wm[j];ww[i]=r;}wm.swap(ww);}
  for(int i=0;i<=n;++i){D x(i*h);Geo<D> sc(hh,ll,x);double r=mid(sc.G.d);for(int j=0;j<n;++j){D k=kernel(sc,x,D(xc[j]));r-=h*mid(k.d)*fm[j];if(fm[j]>0)r-=h*mid(k.v)*wm[j];}out[i]=r;}return out;};
 vector<double> V=proposal(true),Q=proposal(false);
 for(int j=0;j<n;++j){mm[j]=moments(P[j],P[j+1],h);sv[j]=signedMoments(P[j],P[j+1],V[j],V[j+1],h);sm[j]=signedMoments(P[j],P[j+1],Q[j],Q[j+1],h);pp0[j]=I(min(P[j],P[j+1]),max(P[j],P[j+1]));vrange[j]=I(min(V[j],V[j+1]),max(V[j],V[j+1]));qrange[j]=I(min(Q[j],Q[j+1]),max(Q[j],Q[j+1]));pp[j]=pp0[j]+dh*vrange[j];rpos[j]=localmass(P[j],P[j+1],(I(mag(dh))*I(mag(vrange[j]))).h,h);}
 // Center residual at target nodes: P, H sensitivity, lambda sensitivity.
 for(int i=0;i<=n;++i){J x(i*h);Geo<J> sh(J(I(hc),I(1)),J(1),x),sl(J(hc),J(I(1),I(1)),x);I p=sh.G.v-I(P[i]),v0=sh.G.a-I(V[i]),w=sl.G.a-I(Q[i]);
  for(int j=0;j<n;++j){if(mm[j].m.h==0&&sv[j].absM.h==0&&sm[j].absM.h==0)continue;int side=j<i?1:-1;J y(xx[j],I(0),I(1)),yc(xc[j]);J ky=kernel(sh,x,y,side),kv=kernel(sh,x,yc,side),ly=kernel(sl,x,y,side),lv=kernel(sl,x,yc,side);SM f{mm[j].m,mm[j].m1,mm[j].m};p=p-taylor(kv.v,ky.b,f,h);v0=v0-taylor(kv.a,ky.ab,f,h)-taylor(kv.v,ky.b,sv[j],h);w=w-taylor(lv.a,ly.ab,f,h)-taylor(lv.v,ly.b,sm[j],h);}
  rp0[i]=p;rpv[i]=v0;rpw[i]=w;}
 double rho=0,Rmax=0;
 for(int i=0;i<n;++i){J x(xx[i]);Geo<J> sh(J(H,I(1),I(1)),J(1),x),sl(J(H,I(0),I(1)),J(I(1),I(1)),x);I row(0),hu(0),r2=sh.G.ab,mix=sl.G.ab;
  T<2,D> HH(D(I(hc),I(1))),LC(1),HC(hc),LL(D(I(1),I(1))),X(xx[i],I(1));Geo<T<2,D>> SH(HH,LC,X),SL(HC,LL,X);I pxx=SH.G.c[2].v,vxx=SH.G.c[2].d,wxx=SL.G.c[2].d,rm(0);
  for(int j=0;j<n;++j){int side=j<i?1:j>i?-1:0;J k=kernel(sh,x,J(xx[j]),side),l=kernel(sl,x,J(xx[j]),side);A[i*n+j]=pos(k.v);BL[i*n+j]=l.a;row=row+hI*A[i*n+j];rm=rm+A[i*n+j]*rpos[j];if(mm[j].m.h==0&&sv[j].absM.h==0&&sm[j].absM.h==0)continue;
   r2=r2-k.ab*mm[j].m;hu=hu+integrate(k.a,sv[j]);mix=mix-l.ab*mm[j].m-integrate(l.a,sv[j])-integrate(l.b,sm[j]);
   auto kh=kernel(SH,X,T<2,D>(xx[j]),side),kl=kernel(SL,X,T<2,D>(xx[j]),side);pxx=pxx-kh.c[2].v*mm[j].m;vxx=vxx-kh.c[2].d*mm[j].m-integrate(kh.c[2].v,sv[j]);wxx=wxx-kl.c[2].d*mm[j].m-integrate(kl.c[2].v,sm[j]);}
  auto bh=coeff(HH,LC,X,T<2,D>(xx[i])),bl=coeff(HC,LL,X,T<2,D>(xx[i]));I f=pos(pp0[i]),uv=pp0[i].h<=0?I(0):pp0[i].l>=0?vrange[i]:hull0(vrange[i]),uw=pp0[i].h<=0?I(0):pp0[i].l>=0?qrange[i]:hull0(qrange[i]);
  pxx=I(2)*(pxx+bh.c[0].v*f);vxx=I(2)*(vxx+bh.c[0].d*f+bh.c[0].v*uv);wxx=I(2)*(wxx+bl.c[0].d*f+bl.c[0].v*uw);
  R0[i]=nodeinterp(rp0[i],rp0[i+1],pxx,h);RV[i]=nodeinterp(rpv[i],rpv[i+1],vxx,h);RW[i]=nodeinterp(rpw[i],rpw[i+1],wxx,h);HW[i]=mix;
  res[i]=R0[i]+dh*RV[i]+sq(dh)*(r2/I(2)-hu)-rm;rho=max(rho,row.h);Rmax=max(Rmax,mag(res[i]));}
 if(rho>=1)throw runtime_error("row not contractive");double E=(I(Rmax)/(I(1)-I(rho))).h;for(int i=0;i<n;++i)e[i]=sym(E);
 for(int it=0;it<24;++it){for(int j=0;j<n;++j)diff[j]=difference(pp[j],e[j]);for(int i=0;i<n;++i){I q=res[i];for(int j=0;j<n;++j)q=q-A[i*n+j]*(hI*diff[j]);v[i]=meet(e[i],q);}e.swap(v);}
 vector<I> mismatch(n),errW(n),rw(n),activeerr(n);
 for(int j=0;j<n;++j){pre[j]=pp[j]+e[j];diff[j]=difference(pp[j],e[j]);extra[j]=rpos[j]+hI*diff[j];
  double amp=(I(mag(dh))*I(mag(vrange[j]))+I(mag(e[j]))).h;I len(0,h);if(pp0[j].l>amp||pp0[j].h<-amp)len=I(0);else if(P[j+1]!=P[j])len=meet(len,I(0,(I(2)*I(amp)*hI/ab(I(P[j+1])-I(P[j]))).h));mismatch[j]=sym((I(mag(qrange[j]))*len).h);
  if(pre[j].h<0&&pp0[j].h<=0){extra[j]=I(0);rpos[j]=I(0);diff[j]=I(0);mismatch[j]=I(0);}
 }
 double mx=0;
 for(int i=0;i<n;++i){I pert(0);for(int j=0;j<n;++j)pert=pert-BL[i*n+j]*rpos[j]-BL[i*n+j]*(hI*diff[j])-A[i*n+j]*mismatch[j];rw[i]=RW[i]+dh*HW[i]+pert;mx=max(mx,mag(rw[i]));}
 double M=(I(mx)/(I(1)-I(rho))).h;for(int i=0;i<n;++i)errW[i]=sym(M);
 for(int it=0;it<24;++it){for(int j=0;j<n;++j)activeerr[j]=pre[j].h<0?I(0):pre[j].l>0?errW[j]:hull0(errW[j]);for(int i=0;i<n;++i){I q=rw[i];for(int j=0;j<n;++j)q=q-A[i*n+j]*(hI*activeerr[j]);v[i]=meet(errW[i],q);}errW.swap(v);}
 for(int j=0;j<n;++j)activeerr[j]=pre[j].h<0?I(0):pre[j].l>0?errW[j]:hull0(errW[j]);
 return {n,H,dh,h,hc,rho,E,move(xx),move(pre),move(pp),move(pp0),move(e),move(errW),move(vrange),move(qrange),move(diff),move(mismatch),move(activeerr),move(rpos),move(extra),move(P),move(V),move(Q),move(mm),move(sv),move(sm)};
}
struct Der {I q,qx,qxx,w,wx,wxx;};
template<int N> Der deriv(const Obstacle&o,I X,I px,I wx,bool tight){
 T<N,D> H0(D(I(o.hc),I(1))),L0(1),HC(o.hc),LL(D(I(1),I(1))),x0(X,I(1));Geo<T<N,D>> s0(H0,L0,x0),sl0(HC,LL,x0);
 T<N,J> HH(J(o.H,I(1),I(1))),LH(1),HM(J(o.H,I(0),I(1))),LM(J(I(1),I(1))),xJ(X,I(1));Geo<T<N,J>> sh(HH,LH,xJ),sl(HM,LM,xJ);
 T<N,J> HCy(J(I(o.hc),I(1))),LCy(1),HCw(o.hc),LCw(J(I(1),I(1))),xC(X,I(1));Geo<T<N,J>> sc(HCy,LCy,xC),sw(HCw,LCw,xC);
 array<I,N+1> p0,v0,w0,h2,h1u,wm,pe,we,p,w;
 for(int k=1;k<=N;k++){p0[k]=s0.G.c[k].v;v0[k]=s0.G.c[k].d;w0[k]=sl0.G.c[k].d;h2[k]=sh.G.c[k].ab;wm[k]=sl.G.c[k].ab;h1u[k]=pe[k]=we[k]=I(0);}
 for(int j=0;j<o.n;j++){
  if(o.mm[j].m.h==0&&o.sv[j].absM.h==0&&o.sm[j].absM.h==0&&o.extra[j].l==0&&o.extra[j].h==0&&o.mismatch[j].l==0&&o.mismatch[j].h==0&&o.activeerr[j].l==0&&o.activeerr[j].h==0)continue;
  int side=X.l>=o.xx[j].h?1:X.h<=o.xx[j].l?-1:0;
  auto a=kernel(sh,xJ,T<N,J>(o.xx[j]),side),b=kernel(sl,xJ,T<N,J>(o.xx[j]),side);auto val=kernel(s0,x0,T<N,D>(o.xx[j]),side),wal=kernel(sl0,x0,T<N,D>(o.xx[j]),side);
  bool smooth=tight&&side!=0;T<N,J> v,l;T<N,D> vc,lc;if(smooth){T<N,J> y(J(o.xx[j],I(0),I(1)));T<N,D> yc(I((j+.5)*o.h));v=kernel(sc,xC,y,side);l=kernel(sw,xC,y,side);vc=kernel(s0,x0,yc,side);lc=kernel(sl0,x0,yc,side);}
  SM fmom{o.mm[j].m,o.mm[j].m1,o.mm[j].m};
  for(int k=1;k<=N;k++){
   I f0=val.c[k].v*o.mm[j].m,f1=val.c[k].d*o.mm[j].m,fl=wal.c[k].d*o.mm[j].m,uv=integrate(val.c[k].v,o.sv[j]),uw=integrate(wal.c[k].v,o.sm[j]);
   if(smooth){f0=meet(f0,taylor(vc.c[k].v,v.c[k].b,fmom,o.h));f1=meet(f1,taylor(vc.c[k].d,v.c[k].ab,fmom,o.h));fl=meet(fl,taylor(lc.c[k].d,l.c[k].ab,fmom,o.h));uv=meet(uv,taylor(vc.c[k].v,v.c[k].b,o.sv[j],o.h));uw=meet(uw,taylor(lc.c[k].v,l.c[k].b,o.sm[j],o.h));}
   p0[k]=p0[k]-f0;v0[k]=v0[k]-f1-uv;w0[k]=w0[k]-fl-uw;h2[k]=h2[k]-a.c[k].ab*o.mm[j].m;h1u[k]=h1u[k]+integrate(a.c[k].a,o.sv[j]);wm[k]=wm[k]-b.c[k].ab*o.mm[j].m-integrate(b.c[k].a,o.sv[j])-integrate(b.c[k].b,o.sm[j]);pe[k]=pe[k]-a.c[k].v*o.rpos[j]-a.c[k].v*(I(o.h)*o.diff[j]);we[k]=we[k]-b.c[k].a*o.rpos[j]-b.c[k].a*(I(o.h)*o.diff[j])-b.c[k].v*o.mismatch[j]-b.c[k].v*(I(o.h)*o.activeerr[j]);
  }
 }
 for(int k=1;k<=N;k++){p[k]=p0[k]+o.dh*v0[k]+sq(o.dh)*(h2[k]/I(2)-h1u[k])+pe[k];w[k]=w0[k]+o.dh*wm[k]+we[k];}
 T<N,D> H(o.H),L(D(I(1),I(1))),x(X,I(1));T<N,D> b=coeff(H,L,x,T<N,D>(X)),by=coeff(H,L,T<N,D>(X),x);I f=pos(px),u=wx;
 p[2]=I(2)*(p[2]+b.c[0].v*f);w[2]=I(2)*(w[2]+b.c[0].d*f+b.c[0].v*u);
 if constexpr(N>=3){p[3]=I(6)*p[3]+(I(6)*b.c[1].v+I(2)*by.c[1].v)*f+I(2)*b.c[0].v*p[1];w[3]=I(6)*w[3]+(I(6)*b.c[1].d+I(2)*by.c[1].d)*f+(I(6)*b.c[1].v+I(2)*by.c[1].v)*u+I(2)*b.c[0].d*p[1]+I(2)*b.c[0].v*w[1];}
 return {p[1],p[2],N>=3?p[N]:I(0),w[1],w[2],N>=3?w[N]:I(0)};
}
I numerator(Der d){return d.q*d.wx-d.w*d.qx;}
I prebox(const Obstacle&o,int i,I X){I a=(X-I(i*o.h))/I(o.h);return meet(o.pre[i],I(o.P[i])+a*(I(o.P[i+1])-I(o.P[i]))+o.dh*(I(o.V[i])+a*(I(o.V[i+1])-I(o.V[i])))+o.e[i]);}
I wbox(const Obstacle&o,int i,I X){I a=(X-I(i*o.h))/I(o.h);return meet(o.qrange[i]+o.errW[i],I(o.Q[i])+a*(I(o.Q[i+1])-I(o.Q[i]))+o.errW[i]);}
int maxdepth=3;
// One-sided mean-value bound anchored at a certified active point. The
// whole segment to any actually active target remains active.
I anchored(const Obstacle&o,int i,I X){
 int k=i; while(k>0&&prebox(o,k,I(k*o.h)).l<=0)--k;
 double anchor=k*o.h;
 I A(anchor),P=prebox(o,k,A),W=wbox(o,k,A);
 if(P.l<=0||anchor==0)return I(-INFINITY,INFINITY);
 I val=numerator(deriv<2>(o,A,P,W,true));
 double lower=val.l,upper=val.h;
 // Bounds only for actual active points, never continued through c.
 for(int j=k;j<=i;++j){double lo=j*o.h,hi=j==i?X.h:(j+1)*o.h;
  if(hi<=lo)continue;
  const int ns=4;
  for(int m=0;m<ns;++m){double l=lo+(hi-lo)*m/ns,r=lo+(hi-lo)*(m+1)/ns;
   I Y(l,r); auto d=deriv<3>(o,Y,prebox(o,j,Y),wbox(o,j,Y),true);
   I slope=d.q*d.wxx-d.w*d.qxx;
   I inc=(r<=X.l?slope:hull0(slope))*(I(r)-I(l));lower=(I(lower)+inc).l;upper=(I(upper)+inc).h;
  }
 }
 return I(lower,upper);
}

I subcert(const Obstacle&o,int i,I X,int depth,int &leaves){I P=prebox(o,i,X);if(P.h<0)return I(INFINITY,INFINITY);I W=wbox(o,i,X);auto d=deriv<2>(o,X,P,W,false);I a=numerator(d);if(a.l>0){leaves++;return a;}
 auto dt=deriv<2>(o,X,P,W,true);a=meet(a,numerator(dt));if(a.l>0){leaves++;return a;}
 if(P.l>0){double ctr=mid(X); I xc(ctr); I Pc=prebox(o,i,xc),Wc=wbox(o,i,xc);auto dc=deriv<2>(o,xc,Pc,Wc,true); I center=numerator(dc);auto dd=deriv<3>(o,X,P,W,false); I slope=dd.q*dd.wxx-dd.w*dd.qxx;I mv=center+slope*(X-xc); a=meet(a,mv); if(a.l>0){leaves++;return a;}}
 if(depth==0 && P.l<=0){a=meet(a,anchored(o,i,X));if(a.l>0){leaves++;return a;}}
 if(depth>=maxdepth){leaves++;return a;}double m=mid(X);I left=subcert(o,i,I(X.l,m),depth+1,leaves),right=subcert(o,i,I(m,X.h),depth+1,leaves);return I(min(left.l,right.l),max(left.h,right.h));}
bool check(int n,double lo,double hi,int tipCells){
 auto o=solve(n,I(lo,hi));double mine=INFINITY,tipmin=INFINITY;int failed=0,activeCells=0,leaves=0;I hqxx,hwxx;
 fprintf(stderr,"solve family n=%d H=[%.10g,%.10g] rho=%.7g residualErr=%.7g\n",n,lo,hi,o.rho,o.E);
 int firstInactive=n;for(int i=0;i<n;++i)if(o.pre[i].h<0){firstInactive=i;break;}
 for(int i=0;i<firstInactive;++i){activeCells++;bool tip=i<tipCells;I X=o.xx[i],sign;
  if(tip){if(o.pre[i].l<=0)throw runtime_error("tip not entirely active");int sub=4;sign=I(INFINITY,INFINITY);
   for(int j=0;j<sub;++j){I Y((i+j/double(sub))*o.h,(i+(j+1)/double(sub))*o.h);auto d=deriv<3>(o,Y,prebox(o,i,Y),wbox(o,i,Y),true);
    if(i==0&&j==0){hqxx=d.qxx;hwxx=d.wxx;}else{hqxx=hull(hqxx,d.qxx);hwxx=hull(hwxx,d.wxx);}I sgn=d.q*d.wxx-d.w*d.qxx;sign=I(min(sign.l,sgn.l),min(sign.h,sgn.h));}
   tipmin=min(tipmin,sign.l);}
  else{sign=subcert(o,i,X,0,leaves);mine=min(mine,sign.l);}
  if(sign.l<=0){if(failed<10)fprintf(stderr,"fail i=%d x=%.5g sign=[%.6g,%.6g] P=[%.5g,%.5g]\n",i,X.l,sign.l,sign.h,o.pre[i].l,o.pre[i].h);failed++;}
 }
 printf("%s family n=%d H=[%.17g,%.17g] active=%d fail=%d tip=%.8g interior=%.8g leaves=%d\n",failed==0?"PASS":"FAIL",n,lo,hi,activeCells,failed,tipmin,mine,leaves);fflush(stdout);return failed==0;
}
int main(int argc,char**argv){if(fegetround()!=FE_TONEAREST)throw runtime_error("rounding mode");if(argc<4){fprintf(stderr,"usage: %s n H_lo H_hi [tipCells] [maxdepth]\n",argv[0]);return 2;}int n=atoi(argv[1]);double lo=atof(argv[2]),hi=atof(argv[3]);if(!isfinite(lo)||!isfinite(hi)||lo<0||lo>hi||hi>33./256||n<16||n>16384||(n&(n-1)))return 2;int tip=argc>4?atoi(argv[4]):n/32;if(argc>5)maxdepth=atoi(argv[5]);if(tip<1||tip>n||maxdepth<0||maxdepth>20)return 2;try{return check(n,lo,hi,tip)?0:1;}catch(const exception&e){fprintf(stderr,"ERROR %s\n",e.what());return 2;}}
