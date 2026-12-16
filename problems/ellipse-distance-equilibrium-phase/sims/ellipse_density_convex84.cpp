// Rigorous continuum curvature certificate for the constrained ellipse cumulative.
// Compile: g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math -frounding-math ...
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
inline double dn(double x){ if(!isfinite(x))throw runtime_error("nonfinite");if(abs(x)<0x1p-900)return -0x1p-900;uint64_t k;memcpy(&k,&x,8);k+=(x<0?1:UINT64_MAX);memcpy(&x,&k,8);return x; }
inline double up(double x){ if(!isfinite(x))throw runtime_error("nonfinite");if(abs(x)<0x1p-900)return 0x1p-900;uint64_t k;memcpy(&k,&x,8);k+=(x>0?1:UINT64_MAX);memcpy(&x,&k,8);return x; }
struct I{double l,h;I(double a=0):l(a),h(a){}I(double a,double b):l(a),h(b){if(!(a<=b))throw runtime_error("empty interval");}};
inline I operator+(I a,I b){return {dn(a.l+b.l),up(a.h+b.h)};}inline I operator-(I a,I b){return {dn(a.l-b.h),up(a.h-b.l)};}inline I operator-(I a){return {-a.h,-a.l};}
inline I operator*(I a,I b){double p=a.l*b.l,q=a.l*b.h,r=a.h*b.l,s=a.h*b.h;return {dn(min({p,q,r,s})),up(max({p,q,r,s}))};}
inline I operator/(I a,I b){if(b.l<=0&&b.h>=0)throw runtime_error("division through 0");return a*I(dn(1/b.h),up(1/b.l));}
inline I sq(I a){double lo=a.l<=0&&a.h>=0?0:min(a.l*a.l,a.h*a.h);return {max(0.,dn(lo)),up(max(a.l*a.l,a.h*a.h))};}
inline I rt(I a){if(a.l<0)throw runtime_error("negative sqrt");return {max(0.,dn(sqrt(a.l))),up(sqrt(a.h))};}
inline I ab(I a){return {a.l<=0&&a.h>=0?0:min(abs(a.l),abs(a.h)),max(abs(a.l),abs(a.h))};}
inline I pos(I a){return {max(0.,a.l),max(0.,a.h)};}inline I hull0(I a){return {min(0.,a.l),max(0.,a.h)};}inline I meet(I a,I b){return {max(a.l,b.l),min(a.h,b.h)};}
inline double mag(I a){return max(abs(a.l),abs(a.h));}inline double mid(I a){return a.l+(a.h-a.l)*.5;}
inline double sq(double x){return x*x;}inline double rt(double x){return sqrt(x);}inline double cubeinv(double x){return 1/(x*sqrt(x));}inline double absc(double x){return abs(x);}
// Coefficients are normalized derivatives (Taylor coefficients), not raw jets.
// All operations enclose them over the entire input box. N=1,2,3 only.
template<int N>struct J{array<I,N+1> c{};J(I v=I(0)){c[0]=v;}J(double v):J(I(v)){}J(I v,I d):J(v){c[1]=d;}};
template<int N>inline J<N> operator+(J<N> a,J<N> b){J<N> r;for(int i=0;i<=N;i++)r.c[i]=a.c[i]+b.c[i];return r;}
template<int N>inline J<N> operator-(J<N> a,J<N> b){J<N> r;for(int i=0;i<=N;i++)r.c[i]=a.c[i]-b.c[i];return r;}
template<int N>inline J<N> operator-(J<N> a){J<N> r;for(int i=0;i<=N;i++)r.c[i]=-a.c[i];return r;}
template<int N>inline J<N> operator*(J<N> a,J<N> b){J<N> r;for(int i=0;i<=N;i++){I s=a.c[0]*b.c[i];for(int j=1;j<=i;j++)s=s+a.c[j]*b.c[i-j];r.c[i]=s;}return r;}
template<int N>inline J<N> sq(J<N> a){J<N> r;r.c[0]=sq(a.c[0]);r.c[1]=I(2)*a.c[0]*a.c[1];if constexpr(N>=2)r.c[2]=sq(a.c[1])+I(2)*a.c[0]*a.c[2];if constexpr(N>=3)r.c[3]=I(2)*(a.c[0]*a.c[3]+a.c[1]*a.c[2]);return r;}
// p=-1, 1/2 or -3/2. All constants here are exact binary rationals.
template<int N>inline J<N> power(J<N> a,int p2){double p=p2*.5;I v=p2==-2?I(1)/a.c[0]:p2==1?rt(a.c[0]):I(1)/(a.c[0]*rt(a.c[0]));J<N> r(v);I d1=I(p)*v/a.c[0];r.c[1]=d1*a.c[1];if constexpr(N>=2){I d2=I((p-1)*.5)*d1/a.c[0];r.c[2]=d1*a.c[2]+d2*sq(a.c[1]);if constexpr(N>=3){I d3=I(p-2)*d2/(I(3)*a.c[0]);r.c[3]=d1*a.c[3]+I(2)*d2*a.c[1]*a.c[2]+d3*sq(a.c[1])*a.c[1];}}return r;}
template<int N>inline J<N> rt(J<N> a){return power(a,1);}template<int N>inline J<N> cubeinv(J<N> a){return power(a,-3);}
template<int N>inline J<N> operator/(J<N> a,J<N> b){return a*power(b,-2);}
// Regular derivatives only. Called exclusively for x-y, a linear coordinate
// difference. The diagonal delta contributions are added separately.
template<int N>inline J<N> absc(J<N> a){J<N> r(ab(a.c[0]));r.c[1]=a.c[0].l>=0?a.c[1]:a.c[0].h<=0?-a.c[1]:I(-mag(a.c[1]),mag(a.c[1]));return r;}
template<int N>inline J<N> intersect(J<N> a,J<N> b){J<N> r;for(int i=0;i<=N;i++)r.c[i]=meet(a.c[i],b.c[i]);return r;}
inline double intersect(double a,double){return a;}
// Non-deduced scalar overloads for jets.
#define OPS(OP) template<int N> inline J<N> operator OP(double a,J<N> b){return J<N>(a) OP b;} template<int N> inline J<N> operator OP(J<N> a,double b){return a OP J<N>(b);}
OPS(+) OPS(-) OPS(*) OPS(/)
#undef OPS
// branch 0: z=a tan(t/2), 0<=z<=5/2, ell=a^-2 in [0,33/256].
// branch 1: q=tan(t/2), 0<=q<=1, ell near the threshold.
template<class U>struct SV{U S,g;};
template<class U>SV<U> force(U l,U x,int br){
 U x2=sq(x),z=br?x/rt(l):x,z2=br?x2/l:x2,p=br?x2:l*x2;
 U A=rt(1+z2),D=rt(1+sq(l)*z2),X=1+(2-l)*z2,Y=z*(2-l+sq(l)*z2);
 U S=rt(sq(1-p)+4*z2)/(1+p);
 U v1=(1-p)*sq(1+p)/(2*A*D*(X*D+Y*A));
 U v2=(X/A-Y/D)/(2*(1+p));
 return {S,intersect(v1/S,v2/S)};
}
template<class U>struct KB{U k,b;};
template<class U>KB<U> kernel(U l,U x,U y,U S,int br){
 U C=1+x*y*(br?U(1):l),E=1-x*y*(br?U(1):l),Q=x+y,D=x-y;
 U pref=br?(1+sq(x))/(2*l*S):(1+l*sq(x))/(2*S);
 U B=br?cubeinv(sq(E)+sq(Q)/l):cubeinv(sq(E)+sq(Q));
 U A=br?cubeinv(sq(C)+sq(D)/l):cubeinv(sq(C)+sq(D));
 U U3=br?cubeinv(sq(D)+sq(C)/l):l*cubeinv(sq(C)+sq(l)*sq(D));
 U U4=br?cubeinv(sq(Q)+sq(E)/l):l*cubeinv(sq(E)+sq(l)*sq(Q));
 return {pref*(Q*A-absc(D)*B+E*U3-C*U4),pref*B};
}
struct MM{I m,m1;};
MM moments(double p,double q,double h){if(p<=0&&q<=0)return {I(0),I(0)};if(p>=0&&q>=0)return {I(h)*(I(p)+I(q))/I(2),sq(I(h))*(I(q)-I(p))/I(12)};if(p>0){MM a=moments(q,p,h);return {a.m,-a.m1};}I f=I(q)/(I(q)-I(p));I m=I(h)*I(q)*f/I(2);return {m,I(h)*m*(I(.5)-f/I(3))};}
I difference(I p,I e){auto calc=[](double p,double e){return pos(I(p)+I(e))-pos(I(p));};return {calc(e.l>=0?p.l:p.h,e.l).l,calc(e.h>=0?p.h:p.l,e.h).h};}
struct Obstacle {int n,br;double h,B;I ell;vector<I> xx,pre,mass;double rho,E;};
Obstacle solve_obstacle(int n,I ell,int br){
 double B=br?1.:2.5,h=B/n,lc=mid(ell);I H(h);J<1> l(ell,I(1)),L0(ell),Lc(lc);
 vector<I> xx(n),A(n*n),pre(n),mass(n),res(n),e(n),pp(n),diff(n),tmp(n);vector<double> xc(n),G(n),Am(n*n),fm(n),vm(n),P(n+1);vector<MM> mm(n);
 // Floating values are used only to propose the affine function P.
 for(int i=0;i<n;++i){xx[i]=I(i*h,(i+1)*h);xc[i]=(i+.5)*h;auto sc=force(lc,xc[i],br);G[i]=sc.g;fm[i]=max(0.,G[i]);for(int j=0;j<n;++j)Am[i*n+j]=h*kernel(lc,xc[i],(j+.5)*h,sc.S,br).k;}
 for(int it=0;it<32;++it){for(int i=0;i<n;++i){double q=G[i];for(int j=0;j<n;++j)q-=Am[i*n+j]*fm[j];vm[i]=max(0.,q);}fm.swap(vm);}
 for(int i=0;i<=n;++i){double x=i*h;auto sc=force(lc,x,br);double q=sc.g;for(int j=0;j<n;++j)q-=h*kernel(lc,x,xc[j],sc.S,br).k*fm[j];P[i]=q;}
 for(int j=0;j<n;++j){mm[j]=moments(P[j],P[j+1],h);pp[j]=I(min(P[j],P[j+1]),max(P[j],P[j+1]));}
 // Signed residual of P over every target/parameter cell. The center
 // quadrature is first-order Taylor with a rigorous source derivative bound.
 double rho=0,Rmax=0;
 for(int i=0;i<n;++i){J<1> x(xx[i],I(1)),x0(xc[i]),xl(xx[i]);auto sx=force(L0,x,br),ss=force(l,xl,br),s0=force(Lc,x0,br);I row(0),rl=ss.g.c[1],rx=sx.g.c[1]-(I(P[i+1])-I(P[i]))/H,r0=s0.g.c[0]-(I(P[i])+I(P[i+1]))/I(2);
  for(int j=0;j<n;++j){J<1> k=kernel(l,xl,J<1>(xx[j]),ss.S,br).k;A[i*n+j]=pos(k.c[0]);row=row+H*A[i*n+j];rl=rl-k.c[1]*mm[j].m;
   J<1> kx=kernel(L0,x,J<1>(xx[j]),sx.S,br).k;rx=rx-kx.c[1]*mm[j].m;
   J<1> ky=kernel(Lc,x0,J<1>(xx[j],I(1)),s0.S,br).k,kv=kernel(Lc,x0,J<1>(xc[j]),s0.S,br).k;
   double slope=mid(ky.c[1]);I err=I(mag(ky.c[1]-I(slope)))*I(h/2)*mm[j].m;
   r0=r0-(kv.c[0]*mm[j].m+I(slope)*mm[j].m1+I(-err.h,err.h));}
  rho=max(rho,row.h);I rad=I(mag(rx))*I(h/2)+I(mag(rl))*I(mag(ell-I(lc)));res[i]=r0+I(-rad.h,rad.h);Rmax=max(Rmax,mag(res[i]));}
 if(!(rho<1))throw runtime_error("row not contractive");double E=(I(Rmax)/(I(1)-I(rho))).h;for(int i=0;i<n;++i)e[i]=I(-E,E);
 for(int it=0;it<24;++it){for(int j=0;j<n;++j)diff[j]=difference(pp[j],e[j]);for(int i=0;i<n;++i){I q=res[i];for(int j=0;j<n;++j)q=q-A[i*n+j]*(H*diff[j]);tmp[i]=meet(e[i],q);}e.swap(tmp);}
 for(int i=0;i<n;++i){pre[i]=pp[i]+e[i];mass[i]=pos(mm[i].m+H*difference(pp[i],e[i]));}
 return {n,br,h,B,ell,move(xx),move(pre),move(mass),rho,E};
}
// Let c=1+ell*x^2 in branch 0, c=1+x^2 in branch 1.
// D=c d/dx differs from d/dt only by a positive constant.
// k=k0-b|x-y|. P=g-int k F. Its derivatives have the distributional corrections
// P''=g''-int k''reg F+2bdiag F,
// P'''=g'''-int k'''reg F+2(3b_x+b_y)F+2bdiag F'.
template<int N> I curvature(const Obstacle&o,I x,I fval,bool maybe_active,bool fully_active){
 int br=o.br;I ell=o.ell;J<N> l(ell),X(x,I(1));auto ff=force(l,X,br);I p1=ff.g.c[1],p2=I(2)*ff.g.c[2],p3(0);if constexpr(N==3)p3=I(6)*ff.g.c[3];
 for(int j=0;j<o.n;++j){if(o.mass[j].h<=0)continue;J<N> k=kernel(l,X,J<N>(o.xx[j]),ff.S,br).k;p1=p1-k.c[1]*o.mass[j];p2=p2-I(2)*k.c[2]*o.mass[j];if constexpr(N==3)p3=p3-I(6)*k.c[3]*o.mass[j];}
 J<1> ll(ell),xx(x,I(1)),yy(x);auto f1=force(ll,xx,br);J<1> b=kernel(ll,xx,yy,f1.S,br).b;
 p2=p2+I(2)*b.c[0]*fval;
 I L=br?I(1):ell,c=I(1)+L*sq(x),cp=I(2)*L*x,cpp=I(2)*L;
 if constexpr(N==2){return sq(c)*p2+c*cp*p1;}
 else {J<1> bd=kernel(ll,xx,xx,f1.S,br).b;I Fprime=fully_active?p1:maybe_active?hull0(p1):I(0);p3=p3+I(2)*(I(2)*b.c[1]+bd.c[1])*fval+I(2)*b.c[0]*Fprime;
 return sq(c)*c*p3+I(3)*sq(c)*cp*p2+c*(sq(cp)+c*cpp)*p1;}
}
struct Ans{double minlower,tip,minor,rho,E;int count,fail;};
Ans test(int n,I ell,int br,bool verbose){
 auto o=solve_obstacle(n,ell,br);double tip=INFINITY,minor=INFINITY,mn=INFINITY;int ct=0,fail=0;double tipend=br?1./16.:5./32.,minorstart=3./4.;
 for(int i=0;i<n;++i){I x=o.xx[i],f=pos(o.pre[i]);bool active=o.pre[i].h>=0,all=o.pre[i].l>0;I v;int kind=0;
  if(x.h<=tipend){v=curvature<3>(o,x,f,active,all);tip=min(tip,v.l);kind=1;}
  else if(br&&x.l>=minorstart){continue;} // analytic normalized-minor-axis lemma
  else {if(!active)continue;v=curvature<2>(o,x,f,active,all);mn=min(mn,v.l);}
  ++ct;if(!(v.l>0)){++fail;if(verbose&&fail<=12)printf("bad kind=%d x=[%.10g,%.10g] pre=[%.8g,%.8g] sign=[%.8g,%.8g]\n",kind,x.l,x.h,o.pre[i].l,o.pre[i].h,v.l,v.h);}
 }
 return {mn,tip,minor,o.rho,o.E,ct,fail};
}
int main(int argc,char**argv){
 if(fegetround()!=FE_TONEAREST)return 2;double one=1;uint64_t bits;memcpy(&bits,&one,8);if(bits!=UINT64_C(0x3ff0000000000000))return 2;
 try{if(argc!=5)throw runtime_error("usage: checker BRANCH INDEX DENOM N");int br=atoi(argv[1]),i=atoi(argv[2]),d=atoi(argv[3]),n=atoi(argv[4]);if((br!=0&&br!=1)||d<=0||(d&(d-1))||n<32||n>4096||(n&(n-1))||i<0||i>=d)throw runtime_error("invalid parameters");I ell(double(i)/d,double(i+1)/d);if((br==0&&ell.h>33./256.)||(br==1&&(ell.l<1./8.||ell.h>5./32.)))throw runtime_error("slab outside physical certified domain");
  Ans a=test(n,ell,br,true);printf("%s br=%d slab=%d/%d n=%d ct=%d fail=%d rho=%.10g E=%.10g min=%.10g tip=%.10g minor=%.10g\n",a.fail?"FAIL":"PASS",br,i,d,n,a.count,a.fail,a.rho,a.E,a.minlower,a.tip,a.minor);return a.fail?1:0;
 }catch(const exception&e){fprintf(stderr,"FAIL %s\n",e.what());return 1;}}
