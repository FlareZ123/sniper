// Scalar determinant Taylor enclosure for finite-degree winding.
// IEEE binary64 nearest, gradual underflow, correctly rounded sqrt,
// no fast-math, excess precision or contraction. Every accepted box has
// a sign-definite coordinate; adjacent quadrant centers track winding exactly.
#include <algorithm>
#include <array>
#include <numeric>
#include <cassert>
#include <cmath>
#include <complex>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cfenv>
#include <limits>
#include <vector>
#include <map>
#include <utility>
#include <chrono>
#ifndef MORDER
#define MORDER 8
#endif
#ifndef REFN
#define REFN 4000
#endif
using namespace std;
#ifdef NDEBUG
#error Assertions must be enabled.
#endif
static_assert(numeric_limits<double>::is_iec559 && numeric_limits<double>::digits==53 && numeric_limits<double>::radix==2);
constexpr int M=MORDER,R=M/2,ODD=M%2,DEG=R*(2*R+(ODD?1:-1)),EXPA=(DEG+1)/2,EXPB=DEG-EXPA;
static_assert(M==8||M==9);
constexpr int SH=M==8?24:35,FAR=M==8?12:16,BULKN=M==8?196:296,BULKY=M==8?5625:8100;
constexpr int MINN=R+(ODD?4:3),KMAX=1000,DM=REFN;
constexpr double INF=numeric_limits<double>::infinity();
double dn(double x){return nextafter(x,-INF);} double up(double x){return nextafter(x,INF);}
struct I {double l,h; I(double x=0):l(x),h(x){} I(double a,double b):l(a),h(b){} bool ok()const{return isfinite(l)&&isfinite(h)&&l<=h;}};
I operator+(I a,I b){return {dn(a.l+b.l),up(a.h+b.h)};}
I operator-(I a,I b){return {dn(a.l-b.h),up(a.h-b.l)};}
I operator-(I a){return {-a.h,-a.l};}
I operator*(I a,I b){double p=a.l*b.l,q=a.l*b.h,r=a.h*b.l,s=a.h*b.h;return {dn(min(min(p,q),min(r,s))),up(max(max(p,q),max(r,s)))};}
I operator*(double b,I a){return b>=0?I(dn(a.l*b),up(a.h*b)):I(dn(a.h*b),up(a.l*b));}
I operator*(I a,double b){return b*a;}
I inv(I a){assert(a.l>0||a.h<0);return {dn(1/a.h),up(1/a.l)};}
I operator/(I a,I b){return a*inv(b);}
I operator/(I a,double b){assert(b>0);return {dn(a.l/b),up(a.h/b)};}
I sq(I a){if(a.l>=0)return {max(0.,dn(a.l*a.l)),up(a.h*a.h)};if(a.h<=0)return {max(0.,dn(a.h*a.h)),up(a.l*a.l)};return {0,up(max(a.l*a.l,a.h*a.h))};}
I sqrtI(I a){assert(a.h>=0);return {max(0.,dn(sqrt(max(0.,a.l)))),up(sqrt(a.h))};}
I hull(I a,I b){return {min(a.l,b.l),max(a.h,b.h)};}
I powI(I a,int n){I r(1);while(n){if(n%2)r=r*a;n/=2;if(n)a=a*a;}return r;}
struct Z{I r,i;bool ok()const{return r.ok()&&i.ok();}};
Z operator+(Z a,Z b){return {a.r+b.r,a.i+b.i};}
Z operator-(Z a,Z b){return {a.r-b.r,a.i-b.i};}
Z operator-(Z a){return {-a.r,-a.i};}
Z operator*(Z a,Z b){return {a.r*b.r-a.i*b.i,a.r*b.i+a.i*b.r};}
Z operator*(I b,Z a){return {b*a.r,b*a.i};}
Z operator*(double b,Z a){return {b*a.r,b*a.i};}
Z powZ(Z a,int n){Z r{I(1),I(0)};while(n){if(n%2)r=r*a;n/=2;if(n)a=a*a;}return r;}
I mag2(Z a){return sq(a.r)+sq(a.i);} I mag(Z a){return sqrtI(mag2(a));}
Z invZ(Z a){I d=mag2(a);assert(d.l>0);return {a.r/d,-a.i/d};}
using CX=complex<double>;
Z point(CX x){return {I(x.real()),I(x.imag())};}
const Z ZERO{I(0),I(0)},ONE{I(1),I(0)},REJECT{I(-1,1),I(-1,1)};
struct Roots{vector<I>b,d,e;vector<double>dm,em;};map<int,Roots> cache;uint64_t rootCount=0;
int guessCount(const vector<double>&d,const vector<double>&e,double x){double p=d[0]-x;int k=p<0;for(size_t j=1;j<d.size();j++){if(abs(p)<1e-200)p=-1e-200;p=d[j]-x-e[j]/p;k+=p<0;}return k;}
int verifiedCount(const vector<I>&d,const vector<I>&e,double x){I p=d[0]-I(x);int k=0;for(size_t j=0;j<d.size();j++){if(!p.ok()||(p.l<=0&&p.h>=0))return -1;k+=p.h<0;if(j+1<d.size())p=d[j+1]-I(x)-inv(p)*e[j+1];}return k;}
Roots& roots(int n,int wanted){
 assert(n>=MINN&&n<=DM);int K=min(n,wanted);assert(K<=KMAX);
 auto it=cache.find(n);if(it==cache.end()){
  Roots z;z.d.resize(n);z.e.resize(n);z.dm.resize(n);z.em.resize(n);
  for(int j=0;j<n;j++){
   double nu=n+M*.5;I p(nu),q(j),r(j+M-1);
   // Exact dyadic products if their integer numerators are small; otherwise enclose.
   uint64_t a=uint64_t(2*n+M)*(2*j+M),b=uint64_t(2*n+M)*(2*n+M)*j*(j+M-1);
   z.dm[j]=nu*(2*j+M);z.em[j]=nu*nu*j*(j+M-1);
   z.d[j]=a<(1ULL<<53)?I(double(a)/2):p*I(2*j+M);
   z.e[j]=b<(1ULL<<53)?I(double(b)/4):sq(p)*q*r;
  }
  it=cache.emplace(n,move(z)).first;
 }
 auto &z=it->second;double bound=double(2*n+M)*(2*n+M);
 for(int i=int(z.b.size())+1;i<=K;i++){
  double lo=i==1?0:z.b.back().l,hi=bound;
  for(int t=0;t<45;t++){double mid=(lo+hi)*.5;if(guessCount(z.dm,z.em,mid)<i)lo=mid;else hi=mid;}
  double m=(lo+hi)*.5,w=max(1e-8*m,1e-5);bool ok=false;
  for(int t=0;t<24;t++){lo=max(0.,m-w);hi=m+w;if(verifiedCount(z.d,z.e,lo)==i-1&&verifiedCount(z.d,z.e,hi)==i){ok=true;break;}w*=2;}
  if(!ok){fprintf(stderr,"ROOT FAIL N=%d i=%d approx %.17g w %.17g\n",n,i,m,w);exit(2);}
  assert(lo>0&&hi>lo&&hi<bound);z.b.emplace_back(lo,hi);rootCount++;
 }
 return z;
}
// u=i/(t+i), g=t/(t+i)^(2+ODD), t>=0. Values at infinity vanish.
array<I,4> endpoint(I t){
 if(t.l==INF)return {I(0),I(0),I(0),I(0)};
 if(t.h<=1){I a=sq(t),b=I(1)+a,b2=sq(b);if constexpr(ODD){I b3=b*b2;return {inv(b),t/b,a*(a-I(3))/b3,t*(I(1)-3*a)/b3};}else return {inv(b),t/b,t*(a-I(1))/b2,-2*a/b2};}
 I q=inv(t),a=sq(q),b=I(1)+a,b2=sq(b);if constexpr(ODD){I b3=b*b2;return {a/b,q/b,a*(I(1)-3*a)/b3,q*a*(a-I(3))/b3};}else return {a/b,q/b,q*(I(1)-a)/b2,-2*a/b2};
}
array<I,4> ranges(I t){
 assert(t.l>=0&&t.h>=t.l);
 auto a=endpoint(I(t.l)),b=endpoint(I(t.h));for(int j=0;j<4;j++)a[j]=hull(a[j],b[j]);
 if(t.l<=1&&t.h>=1){a[1]=hull(a[1],I(.5));if constexpr(!ODD)a[3]=hull(a[3],I(-.5));}
 if constexpr(ODD){
  static const array<I,4> pts{sqrtI(I(4)-sqrtI(I(13))),sqrtI(I(4)+sqrtI(I(13))),sqrtI((I(7)-2*sqrtI(I(10)))/9.),sqrtI((I(7)+2*sqrtI(I(10)))/9.)};
  for(int j=0;j<4;j++)if(t.l<=pts[j].h&&t.h>=pts[j].l){int k=2+j/2;a[k]=hull(a[k],endpoint(pts[j])[k]);}
 }else{
  static const I l=sqrtI(I(2))-I(1),h=sqrtI(I(2))+I(1);
  if(t.l<=l.h&&t.h>=l.l)a[2]=hull(a[2],I(-.25));if(t.l<=h.h&&t.h>=h.l)a[2]=hull(a[2],I(.25));
 }
 return a;
}
struct Box{int A,B;double yl,yh;int dep;}; // B=0 means N>=A=DM
using Mat=array<array<Z,R>,R>;using Pol=array<CX,R>;
struct Basis{CX center;double scale;array<Pol,R> c;};
CX peval(const Pol&p,CX v,int j){CX z=p[j];while(j--)z=z*v+p[j];return z;}
Basis basis(const vector<pair<CX,CX>>& nodes){
 CX cen=0;double mass=0;for(auto [u,g]:nodes){cen+=u*abs(g);mass+=abs(g);}cen/=mass;
 double ss=0;for(auto [u,g]:nodes)ss+=norm(u-cen)*abs(g);ss=sqrt(ss/mass);
 double sc=1/ss;if(!isfinite(sc)||sc<1e-6||sc>1e8||!isfinite(cen.real())||!isfinite(cen.imag())){sc=1;cen=0;}
 Basis b{cen,sc,{}};vector<CX> v,w;v.reserve(nodes.size());w.reserve(nodes.size());for(auto [u,g]:nodes){v.push_back((u-cen)*sc);w.push_back(g);}
 // Approximate modified bilinear Gram-Schmidt. Any finite dyadic triangular
 // coefficients with positive real diagonal are valid; no orthogonality premise.
 array<vector<CX>,R> val;array<CX,R> norms{};
 for(int j=0;j<R;j++){
  Pol p{};p[j]=1;vector<CX> a(v.size(),CX(1));for(int k=0;k<j;k++)for(size_t i=0;i<v.size();i++)a[i]*=v[i];
  for(int k=0;k<j;k++){
   CX c=0;for(size_t i=0;i<v.size();i++)c+=w[i]*a[i]*val[k][i];c/=norms[k];
   if(!isfinite(c.real())||!isfinite(c.imag())||abs(c)>1e8)continue;
   for(int l=0;l<=k;l++)p[l]-=c*b.c[k][l];for(size_t i=0;i<v.size();i++)a[i]-=c*val[k][i];
  }
  CX d=0;for(size_t i=0;i<v.size();i++)d+=w[i]*a[i]*a[i];double f=1/sqrt(abs(d));
  if(!isfinite(f)||f<1e-8||f>1e8)f=1;
  bool ok=true;for(int l=0;l<=j;l++){p[l]*=f;ok=ok&&isfinite(p[l].real())&&isfinite(p[l].imag())&&abs(p[l])<1e16;}
  if(!ok){p={};p[j]=1;}
  assert(p[j].real()>0&&p[j].imag()==0);b.c[j]=p;val[j].resize(v.size());norms[j]=0;
  for(size_t i=0;i<v.size();i++){val[j][i]=peval(p,v[i],j);norms[j]+=w[i]*val[j][i]*val[j][i];}
 }
 return b;
}
array<Z,R> evalBasis(const Basis& P,Z u){
 Z v=P.scale*(u-point(P.center));array<Z,R> r;
 for(int j=0;j<R;j++){Z a=point(P.c[j][j]);for(int l=j-1;l>=0;l--)a=a*v+point(P.c[j][l]);r[j]=a;}return r;
}
Z determinant(Mat H){
 Z d=ONE;for(int j=0;j<R;j++){
  int k=j;double best=-1;for(int i=j;i<R;i++){if(!H[i][j].ok())return REJECT;double l=mag2(H[i][j]).l;if(l>best){best=l;k=i;}}
  if(!(best>0))return REJECT;
  if(k!=j){swap(H[k],H[j]);d=-d;}d=d*H[j][j];
  if(j+1<R){Z a=invZ(H[j][j]);for(int i=j+1;i<R;i++){Z m=H[i][j]*a;for(int l=j+1;l<R;l++)H[i][l]=H[i][l]-m*H[j][l];}}
 }
 return d;
}
// Exact missing mass: odd uses sum b^-2, even uses sum b^-1.
I totalMass(I h){if constexpr(ODD)return (I(1)-sq((M*.5)*h))/double(M*M*(M+1));else return (I(1)-(M*.5)*h)/double(M);}

#ifndef JT
#define JT 8
#endif
constexpr int P=JT;
using Jet=array<Z,P+1>;
Jet jmul(const Jet&a,const Jet&b){Jet c{};for(int i=0;i<=P;i++)for(int j=0;j<=i;j++)c[i]=c[i]+a[j]*b[i-j];return c;}
I bino(int n,int k){I a(1);for(int j=1;j<=k;j++)a=(a*double(n+1-j))/double(j);return a;}
// all input roots explicitly enclosed. Basis in v=b/Y0 is real and fixed.
Z eval(Box box,int mult){
 if(box.A!=box.B)return REJECT;int N=box.A;assert(N<=DM&&N<=KMAX);I Y(box.yl,box.yh);double ym=(box.yl+box.yh)*.5;I Y0(ym),rel=Y/Y0,delta=rel-I(1),y=Y/double(N+M*.5),z=y/double(4*N+2*M),y0=Y0/double(N+M*.5);
 if(z.h>FAR+2)return REJECT;
 double rad=max(abs(delta.l),abs(delta.h));I ratio=I(rad)*double(M*R+P+1)/double(P+2);if(!(ratio.h<1))return REJECT;
 auto &rt=roots(N,N);vector<pair<CX,CX>> nodes;nodes.reserve(N+1);
 // Choose a real basis by real positive orthogonalization; no orthogonality premise.
 // Atom at infinity is included only in the leading coefficient, not in this heuristic.
 for(I b:rt.b){double v=(b.l+b.h)*.5/ym;nodes.emplace_back(CX(v),CX(v/pow(hypot(v,1.),M)));}
 auto B=basis(nodes);assert(B.center.imag()==0);for(int j=0;j<R;j++)for(int l=0;l<=j;l++)assert(B.c[j][l].imag()==0);
 array<array<Jet,R>,R> H{};array<I,R> absDiag{};array<I,P+1> C{};for(int j=0;j<=P;j++)C[j]=bino(M+j-1,j);
 for(I b:rt.b){
  I v=b/Y0,den=sq(v)+I(1);Z a{v/den,-inv(den)},u{inv(den),v/den};Z g=v*powZ(a,M);I ab=v*powI(inv(sqrtI(den)),M);
  I V=B.scale*(v-I(B.center.real()));array<I,R> Rv;for(int j=0;j<R;j++){I w(B.c[j][j].real());for(int l=j-1;l>=0;l--)w=w*V+I(B.c[j][l].real());Rv[j]=w;absDiag[j]=absDiag[j]+ab*sq(w);}
  Jet G;G[0]=g;for(int j=1;j<=P;j++)G[j]=G[j-1]*(-u);for(int j=1;j<=P;j++)G[j]=C[j]*G[j];
  for(int j=0;j<R;j++)for(int l=j;l<R;l++){I vprod=Rv[j]*Rv[l];for(int d=0;d<=P;d++)H[j][l][d]=H[j][l][d]+vprod*G[d];}
 }
 if constexpr(!ODD){I lead=I(B.c[R-1][R-1].real())*powI(I(B.scale),R-1),atom=y0*sq(lead);H[R-1][R-1][0].r=H[R-1][R-1][0].r+atom;absDiag[R-1]=absDiag[R-1]+atom;}
 for(int j=0;j<R;j++)for(int l=j+1;l<R;l++)H[l][j]=H[j][l];
 // Determinant jets by subset dynamic programming (Laplace row expansion).
 array<Jet,1<<R> DP{};DP[0][0]=ONE;
 for(int mask=1;mask<(1<<R);mask++){int row=__builtin_popcount((unsigned)mask)-1;int pos=0;for(int l=0;l<R;l++)if(mask&(1<<l)){Jet a=jmul(DP[mask^(1<<l)],H[row][l]);bool neg=(row+pos)%2;for(int d=0;d<=P;d++)DP[mask][d]=neg?DP[mask][d]-a[d]:DP[mask][d]+a[d];pos++;}}
 Jet D=DP.back();Z d=D[P];for(int j=P-1;j>=0;j--)d=delta*d+D[j];I A(1);for(int j=0;j<R;j++)A=A*absDiag[j];I err=A*bino(M*R+P,P+1)*powI(I(rad),P+1)*inv(I(1)-ratio);if(!err.ok())return REJECT;d=d+Z{I(-err.h,err.h),I(-err.h,err.h)};
 // A positive basis determinant and positive y0 powers are the only scaling factors.
 // Thus d has the phase of J directly, unlike reciprocal-root coordinates.
 I a1=I(SH)/(I(SH)+Y),b1=I(1)-a1,a2=inv(I(1)+z),b2=I(1)-a2;
 Z m1{a1,b1},m2{a2,b2};d=d*powZ(m1,EXPA)*powZ(m2,EXPB);
 if constexpr(!ODD){I zz=sqrtI(I(1)+sq(z))+z,dp=sqrtI(z/(2*zz)),dq=sqrtI(z*zz/2.);Z ebar{I(.5)+dp,-(z+dq)};d=d*powZ(ebar,R);}
 return d;
}
// An accepted interval is in the open half-plane with indicated axis center.
// Opposite adjacent centers are impossible because both boxes include their
// common endpoint, and the normalization is always a positive scalar.
pair<int,double> sector(Z d){if(!d.ok())return {-1,-1};array<double,4>a{d.r.l,d.i.l,-d.r.h,-d.i.h};int j=int(max_element(a.begin(),a.end())-a.begin());return {a[j]>0?j:-1,a[j]};}
struct State{double end;int axis=0,turns=0;uint64_t cells=0;};
void append(State& s,double lo,double hi,int axis){
 assert(s.end==lo&&hi>=lo&&axis>=0&&axis<4);int diff=(axis-s.axis+4)%4;
 if(diff==2){fprintf(stderr,"OPPOSITE adjacent sectors at Y %.17g\n",lo);exit(4);}
 s.turns+=(diff==3?-1:diff);s.axis=axis;s.end=hi;s.cells++;
}
int main(int argc,char**argv){
 assert(fegetround()==FE_TONEAREST&&nextafter(0.,1.)>0);
 int A=argc>1?atoi(argv[1]):BULKN,B=argc>2?atoi(argv[2]):DM;
 double yl=argc>3?atof(argv[3]):1,yh=argc>4?atof(argv[4]):BULKY;int mult=argc>5?atoi(argv[5]):4;
 assert(A>=MINN&&A<=DM&&(!B?A==DM:B>=A&&B<=DM)&&yl>=1&&yh>=yl&&mult>=1&&mult<=20);
 // If invoked on a full domain, exact start/end analytic sectors justify winding.
 bool full=yl==1&&((A>=BULKN&&yh>=BULKY)||(B&&yh>=FAR*double(2*B+M)*(2*B+M)));
 vector<State> state(B?B-A+1:1,State{yl});
 vector<Box> todo{{A,B,yl,yh,0}};uint64_t good=0,bad=0,analytic=0;int md=0;double worst=INF;auto start=chrono::steady_clock::now();
 while(!todo.empty()){
  Box box=todo.back();todo.pop_back();
  bool ana=(box.A>=BULKN&&box.yl>=BULKY)||(box.B&&box.yl>=FAR*double(2*box.B+M)*(2*box.B+M));
  Z r=ana?ONE:eval(box,mult);auto [axis,margin]=sector(r);
  if(axis>=0){
   if(ana)analytic++;else{good++;worst=min(worst,margin);}md=max(md,box.dep);
   if(full){if(box.B)for(int n=box.A;n<=box.B;n++)append(state[n-A],box.yl,box.yh,axis);else append(state[0],box.yl,box.yh,axis);}
   if(!ana&&good%10000==0)fprintf(stderr,"good %llu splits %llu pending %zu roots %llu depth %d time %.1f N %d-%d Y %.8g\n",(unsigned long long)good,(unsigned long long)bad,todo.size(),(unsigned long long)rootCount,md,chrono::duration<double>(chrono::steady_clock::now()-start).count(),box.A,box.B,box.yl);
   continue;
  }
  bad++;double mid=(box.yl+box.yh)*.5;
  if(box.dep>=64||mid<=box.yl||mid>=box.yh){fprintf(stderr,"FAIL N %d-%d Y %.17g %.17g re %.17g %.17g im %.17g %.17g\n",box.A,box.B,box.yl,box.yh,r.r.l,r.r.h,r.i.l,r.i.h);return 1;}
  bool splitY=box.A==box.B;
  
  if(splitY){
   if(!box.B&&(box.yh-box.yl)/(box.yh+box.yl)<1e-8){fprintf(stderr,"TAIL FAIL Y %.17g %.17g re %.17g %.17g im %.17g %.17g\n",box.yl,box.yh,r.r.l,r.r.h,r.i.l,r.i.h);return 3;}
   todo.push_back({box.A,box.B,mid,box.yh,box.dep+1});todo.push_back({box.A,box.B,box.yl,mid,box.dep+1});
  }else{int m=(box.A+box.B)/2;todo.push_back({m+1,box.B,box.yl,box.yh,box.dep+1});todo.push_back({box.A,m,box.yl,box.yh,box.dep+1});}
 }
 assert(good+analytic==bad+1);int nonzero=0,maxcells=0;
 if(full)for(size_t j=0;j<state.size();j++){auto&s=state[j];assert(s.end==yh);append(s,yh,yh,0);assert(s.turns%4==0);if(s.turns){fprintf(stderr,"NONZERO WINDING N=%d turns=%d\n",A+int(j),s.turns/4);nonzero++;}maxcells=max(maxcells,int(s.cells));}
 printf("PASS M=%d N=%d..%d Y=[%.17g,%.17g] leaves %llu analytic %llu splits %llu root brackets %llu cache %zu depth %d min margin %.17g full %d nonzero %d maxpath %d time %.1f\n",M,A,B,yl,yh,(unsigned long long)good,(unsigned long long)analytic,(unsigned long long)bad,(unsigned long long)rootCount,cache.size(),md,worst,full,nonzero,maxcells,chrono::duration<double>(chrono::steady_clock::now()-start).count());
 return nonzero?5:0;
}
