// Interval proof of instantaneous crossing movement, using the fixed-domain second sensitivity.
#include <algorithm>
#include <cassert>
#include <cfenv>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <cstring>
#include <cfloat>
#include <limits>
#include <vector>
using std::vector;
constexpr double inf=std::numeric_limits<double>::infinity();
static_assert(std::numeric_limits<double>::is_iec559 && std::numeric_limits<double>::digits==53 && sizeof(double)==8 && FLT_EVAL_METHOD==0);
inline double dn(double x){assert(std::isfinite(x));if(std::abs(x)<0x1p-900)return -0x1p-900;uint64_t k;std::memcpy(&k,&x,8);k+=(x<0?1:UINT64_MAX);std::memcpy(&x,&k,8);return x;}
inline double up(double x){assert(std::isfinite(x));if(std::abs(x)<0x1p-900)return 0x1p-900;uint64_t k;std::memcpy(&k,&x,8);k+=(x>0?1:UINT64_MAX);std::memcpy(&x,&k,8);return x;}
struct I{double l,h;I(double x=0):l(x),h(x){}I(double x,double y):l(x),h(y){assert(x<=y&&std::isfinite(x)&&std::isfinite(y));}};
I operator+(I x,I y){if(x.l==0&&x.h==0)return y;if(y.l==0&&y.h==0)return x;return {dn(x.l+y.l),up(x.h+y.h)};}
I operator-(I x){return {-x.h,-x.l};}
I operator-(I x,I y){return x+-y;}
I operator*(I x,I y){if((x.l==0&&x.h==0)||(y.l==0&&y.h==0))return I(0);double v[]={x.l*y.l,x.l*y.h,x.h*y.l,x.h*y.h};return {dn(*std::min_element(v,v+4)),up(*std::max_element(v,v+4))};}
I inv(I x){assert(x.l>0||x.h<0);return {dn(1/x.h),up(1/x.l)};}
I operator/(I x,I y){return x*inv(y);}
I sq(I x){if(x.l>=0)return {std::max(0.,dn(x.l*x.l)),up(x.h*x.h)};if(x.h<=0)return sq(-x);return {0,up(std::max(x.l*x.l,x.h*x.h))};}
I rt(I x){assert(x.l>0);return {dn(std::sqrt(x.l)),up(std::sqrt(x.h))};}
I hull(I x,I y){return {std::min(x.l,y.l),std::max(x.h,y.h)};}
I cap(I x,I y){return {std::max(x.l,y.l),std::min(x.h,y.h)};}
I pos(I x){return {std::max(0.,x.l),std::max(0.,x.h)};}
double mag(I x){return std::max(std::abs(x.l),std::abs(x.h));}
double mid(I x){return x.l+(x.h-x.l)/2;}
I sym(double a){return I(-a,a);}
I ab(I a){return a.l<=0&&a.h>=0?I(0,mag(a)):I(std::min(std::abs(a.l),std::abs(a.h)),mag(a));}
void print(const char* s,I x){printf("%s [%.17g, %.17g]\n",s,x.l,x.h);}
// Coefficients of truncated Taylor series in independent ell and target coordinates.
template<int M,int N>struct J{
 I a[M+1][N+1]{}; J(I v=0){a[0][0]=v;} J(double v){a[0][0]=I(v);}
 static J ell(I v){J r(v);if constexpr(M>=1)r.a[1][0]=1;return r;}
 static J x(I v){J r(v);if constexpr(N>=1)r.a[0][1]=1;return r;}
};
template<int M,int N>J<M,N> operator+(J<M,N>x,J<M,N>y){J<M,N>r;for(int i=0;i<=M;i++)for(int j=0;j<=N;j++)r.a[i][j]=x.a[i][j]+y.a[i][j];return r;}
template<int M,int N>J<M,N> operator-(J<M,N>x){J<M,N>r;for(int i=0;i<=M;i++)for(int j=0;j<=N;j++)r.a[i][j]=-x.a[i][j];return r;}
template<int M,int N>J<M,N> operator-(J<M,N>x,J<M,N>y){return x+-y;}
template<int M,int N>J<M,N> operator*(J<M,N>x,J<M,N>y){J<M,N>r;for(int i=0;i<=M;i++)for(int j=0;j<=N;j++)for(int k=0;k<=i;k++)for(int l=0;l<=j;l++)r.a[i][j]=r.a[i][j]+x.a[k][l]*y.a[i-k][j-l];return r;}
template<int M,int N>J<M,N> sq(J<M,N>x){auto r=x*x;r.a[0][0]=sq(x.a[0][0]);return r;}
template<int M,int N>J<M,N> inv(J<M,N>x){J<M,N>r;I v=inv(x.a[0][0]);r.a[0][0]=v;for(int i=0;i<=M;i++)for(int j=0;j<=N;j++){if(i+j==0)continue;I s;for(int k=0;k<=i;k++)for(int l=0;l<=j;l++)if(k+l)s=s+x.a[k][l]*r.a[i-k][j-l];r.a[i][j]=-v*s;}return r;}
template<int M,int N>J<M,N> operator/(J<M,N>x,J<M,N>y){return x*inv(y);}
template<int M,int N>J<M,N> rt(J<M,N>x){J<M,N>r;r.a[0][0]=rt(x.a[0][0]);I d=inv(I(2)*r.a[0][0]);for(int i=0;i<=M;i++)for(int j=0;j<=N;j++){if(i+j==0)continue;I s;for(int k=0;k<=i;k++)for(int l=0;l<=j;l++)if(k+l&&k+l<i+j)s=s+r.a[k][l]*r.a[i-k][j-l];r.a[i][j]=(x.a[i][j]-s)*d;}return r;}
template<int M,int N>J<M,N> pow32(J<M,N>x){return x*rt(x);}
template<int M,int N>J<M,N> hull(J<M,N>x,J<M,N>y){J<M,N>r;for(int i=0;i<=M;i++)for(int j=0;j<=N;j++)r.a[i][j]=hull(x.a[i][j],y.a[i][j]);return r;}
template<class A>A speed(bool scaled,A e,A x){A xx=sq(x),p=scaled?e*xx:xx;return rt(sq(A(1)-p)+A(4)*(scaled?xx:xx/e))/(A(1)+p);}
template<class A>A force(bool scaled,A e,A x){A xx=sq(x),z=scaled?x:x/rt(e),zz=scaled?xx:xx/e,p=scaled?e*xx:xx,tail=scaled?sq(e)*xx:e*xx,A1=rt(A(1)+zz),B1=rt(A(1)+tail),X=A(1)+(A(2)-e)*zz,Y=z*(A(2)-e+tail);return (A(1)-p)*sq(A(1)+p)/(A(2)*A1*B1*(X*B1+Y*A1)*speed(scaled,e,x));}
template<class A>A pref(bool scaled,A e,A x){return (A(1)+(scaled?e:A(1))*sq(x))/(A(2)*(scaled?A(1):e)*speed(scaled,e,x));}
template<class A>A cusp(bool scaled,A e,A x,A y){A E=A(1)-(scaled?e:A(1))*x*y,Q=x+y;return pref(scaled,e,x)/pow32(sq(E)+(scaled?A(1):inv(e))*sq(Q));}
template<class A>A kernel_branch(bool scaled,A e,A x,A y,int sign){
 A C=A(1)+(scaled?e:A(1))*x*y,E=A(1)-(scaled?e:A(1))*x*y,Q=x+y,D=x-y,ab=sign>0?D:-D;
 A b1=scaled?sq(C)+sq(D):sq(C)+sq(D)/e;
 A b2=scaled?sq(E)+sq(Q):sq(E)+sq(Q)/e;
 A b3=scaled?sq(C)+sq(e)*sq(D):sq(D)+sq(C)/e;
 A b4=scaled?sq(E)+sq(e)*sq(Q):sq(Q)+sq(E)/e;
 return pref(scaled,e,x)*(Q/pow32(b1)-ab/pow32(b2)+(scaled?e:A(1))*(E/pow32(b3)-C/pow32(b4)));
}
template<int M,int N>J<M,N> kernel(bool scaled,J<M,N>e,J<M,N>x,J<M,N>y){if(x.a[0][0].l>=y.a[0][0].h)return kernel_branch(scaled,e,x,y,1);if(x.a[0][0].h<=y.a[0][0].l)return kernel_branch(scaled,e,x,y,-1);return hull(kernel_branch(scaled,e,x,y,1),kernel_branch(scaled,e,x,y,-1));}
// A90 factorization of ordinary-chart k/g, with the signed plus branch. No division by 1-x^2.
template<class A>A dd(A s,A t){A r=rt(s),q=rt(t);return (s+r*q+t)/(s*r*t*q*(r+q));}
template<class A>A normratio(bool scaled,A e,A x,A y){
 if(scaled){
 A C=A(1)+e*x*y,P=A(1)-e*x*y,Q=x+y,D=x-y;
 A b1=sq(C)+sq(D),b2=sq(P)+sq(Q),b3=sq(C)+sq(e)*sq(D),b4=sq(P)+sq(e)*sq(Q);
 A f1=inv(pow32(b1)),f2=inv(pow32(b2)),f3=inv(pow32(b3)),f4=inv(pow32(b4));
 A B=f1+f2+A(4)*sq(x)*(A(1)-e)*dd(b1,b2)-sq(e)*x*(f3+f4+A(4)*(A(1)-e)*dd(b3,b4));
 A A1=rt(A(1)+sq(x)),E0=rt(A(1)+sq(e)*sq(x)),X=A(1)+(A(2)-e)*sq(x),Y=x*(A(2)-e+sq(e)*sq(x));
 return y*A1*E0*(X*E0+Y*A1)*B/(A(1)-sq(e)*sq(sq(x)));
 }
 A C=A(1)+x*y,P=A(1)-x*y,Q=x+y,D=x-y;
 A b1=e*sq(C)+sq(D),b2=e*sq(P)+sq(Q),b3=e*sq(D)+sq(C),b4=e*sq(Q)+sq(P);
 A B=(-(A(1)-y)/pow32(b4)+(A(1)+y)/pow32(b3))/(A(1)+x)+(A(1)-e)*(A(1)-sq(y))*(Q*dd(b1,b4)-D*dd(b2,b3));
 A Ah=rt(e+sq(x)),Dh=rt(A(1)+e*sq(x)),Xh=e+(A(2)-e)*sq(x),Yh=x*(e*sq(x)+A(2)-e);
 return Ah*Dh*(Xh*Dh+Yh*Ah)*B/(e*(A(1)+sq(x)));
}
I sumrow(const I* row,const vector<I>&v,double h){I s;for(size_t j=0;j<v.size();j++)s=s+row[j]*v[j];return s*I(h);}

struct Mom{I m,m1,absM;};
Mom fmom(double p,double q,double h){
 if(p<=0&&q<=0)return {0,0,0};
 if(p>=0&&q>=0){I m=I(h)*(I(p)+I(q))/I(2);return {m,sq(I(h))*(I(q)-I(p))/I(12),m};}
 if(p>0){auto a=fmom(q,p,h);return {a.m,-a.m1,a.absM};}
 I f=I(q)/(I(q)-I(p)),m=I(h)*I(q)*f/I(2);return {m,I(h)*m*(I(.5)-f/I(3)),m};
}
Mom umom(double p0,double p1,double q0,double q1,double h){
 if(p0<=0&&p1<=0)return {0,0,0};
 I a(0),b(1);if(p0<0)a=-I(p0)/(I(p1)-I(p0));if(p1<0)b=I(p0)/(I(p0)-I(p1));
 I d1=b-a,d2=sq(b)-sq(a),d3=sq(b)*b-sq(a)*a,dq=I(q1)-I(q0);
 I m=I(h)*(I(q0)*d1+dq*d2/I(2)),m1=sq(I(h))*(I(q0)*(d2/I(2)-d1/I(2))+dq*(d3/I(3)-d2/I(4)));
 I am(0,(I(h)*pos(d1)*I(std::max(std::abs(q0),std::abs(q1)))).h);if((q0>=0&&q1>=0)||(q0<=0&&q1<=0))am=cap(am,I(0,mag(m)));return {m,m1,am};
}
I difference(I p,I e){auto calc=[](double p,double e){return pos(I(p)+I(e))-pos(I(p));};return {calc(e.l>=0?p.l:p.h,e.l).l,calc(e.h>=0?p.h:p.l,e.h).h};}
I signedint(I k,Mom m){double c=mid(k);I err=I(mag(k-I(c)))*m.absM;return I(c)*m.m+sym(err.h);}
I taylor(I kv,I deriv,Mom m,double h){double s=mid(deriv);I err=I(mag(deriv-I(s)))*I(h/2)*m.absM;return kv*m.m+I(s)*m.m1+sym(err.h);}

struct Solver{
 bool scaled;I e;int n;double B,h;vector<I>K,K1,K2,Kx,K1x,g,g1,g2,gx,g1x,P,F,W,U,Z,V,mask,kc,mass,pr,qr,errP,errW,diff,mismatch,activeerr;vector<Mom> mf,mu;vector<double> pp,qq;I rho;vector<int> cand;vector<double> bcell;double bd;
 Solver(bool scaled,I e,int n):scaled(scaled),e(e),n(n),B(scaled?(e.h<=114./1024?2.125:2.5):1),h(B/n),K(size_t(n)*n),K1(K.size()),K2(K.size()),Kx(K.size()),K1x(K.size()),g(n),g1(n),g2(n),gx(n),g1x(n),P(n),F(n),W(n),U(n),Z(n),V(n),mask(n),kc(n),mass(n),pr(n),qr(n),errP(n),errW(n),diff(n),mismatch(n),activeerr(n),mf(n),mu(n),pp(n+1),qq(n+1),rho(0),bcell(n),bd(0){}
 I cell(int i){return I(i*h,(i+1)*h);}
 I integrate(const vector<I>&A,int i,const vector<I>&v){return sumrow(&A[size_t(i)*n],v,h);}
 bool prepare(){
 using A=J<2,1>;A ep=A::ell(e);
 for(int i=0;i<n;i++){
  A x=A::x(cell(i)),gg=force(scaled,ep,x);g[i]=gg.a[0][0];g1[i]=gg.a[1][0];g2[i]=I(2)*gg.a[2][0];gx[i]=gg.a[0][1];g1x[i]=gg.a[1][1];I row;
  for(int j=0;j<n;j++){auto k=kernel(scaled,ep,x,A(cell(j)));auto ij=size_t(i)*n+j;K[ij]=pos(k.a[0][0]);K1[ij]=k.a[1][0];K2[ij]=I(2)*k.a[2][0];Kx[ij]=k.a[0][1];K1x[ij]=k.a[1][1];row=row+K[ij];}
  rho.h=std::max(rho.h,(row*I(h)).h);
 }
 print("rho",rho);return rho.h<1;
 }
 // Arbitrary proposals from midpoint collocation, no discretization accuracy assumed.
 void proposal(){
 using A=J<1,0>;A ep=A::ell(I(mid(e)));vector<double> G(n),G1(n),M(size_t(n)*n),M1(M.size()),f(n),v(n),w(n),rhs(n);
 for(int i=0;i<n;i++){A x((i+.5)*h);auto gg=force(scaled,ep,x);G[i]=mid(gg.a[0][0]);G1[i]=mid(gg.a[1][0]);f[i]=std::max(0.,G[i]);for(int j=0;j<n;j++){auto k=kernel(scaled,ep,x,A((j+.5)*h));M[size_t(i)*n+j]=h*mid(k.a[0][0]);M1[size_t(i)*n+j]=h*mid(k.a[1][0]);}}
 for(int it=0;it<32;it++){for(int i=0;i<n;i++){double b=G[i];for(int j=0;j<n;j++)b-=M[size_t(i)*n+j]*f[j];v[i]=std::max(0.,b);}f.swap(v);}
 for(int i=0;i<n;i++){double b=G1[i];for(int j=0;j<n;j++)b-=M1[size_t(i)*n+j]*f[j];rhs[i]=w[i]=b;}
 for(int it=0;it<32;it++){for(int i=0;i<n;i++){double b=rhs[i];for(int j=0;j<n;j++)if(f[j]>0)b-=M[size_t(i)*n+j]*w[j];v[i]=b;}w.swap(v);}
 for(int i=0;i<=n;i++){A x(i*h);auto gg=force(scaled,ep,x);double p=mid(gg.a[0][0]),q=mid(gg.a[1][0]);for(int j=0;j<n;j++){auto k=kernel(scaled,ep,x,A((j+.5)*h));p-=h*mid(k.a[0][0])*f[j];q-=h*mid(k.a[1][0])*f[j];if(f[j]>0)q-=h*mid(k.a[0][0])*w[j];}pp[i]=p;qq[i]=q;}
 for(int j=0;j<n;j++){mf[j]=fmom(pp[j],pp[j+1],h);mu[j]=umom(pp[j],pp[j+1],qq[j],qq[j+1],h);pr[j]=I(std::min(pp[j],pp[j+1]),std::max(pp[j],pp[j+1]));qr[j]=I(std::min(qq[j],qq[j+1]),std::max(qq[j],qq[j+1]));}
 }
 void solveP(){
 proposal();vector<I> res(n),tmp(n);double mx=0;I H(h),radl=I(mag(e-I(mid(e))));
 using A=J<1,1>;A ep=A::ell(I(mid(e)));
 for(int i=0;i<n;i++){
   A x((i+.5)*h);auto gg=force(scaled,ep,x);I r0=gg.a[0][0]-(I(pp[i])+I(pp[i+1]))/I(2),rx=gx[i]-(I(pp[i+1])-I(pp[i]))/H,rl=g1[i];
   for(int j=0;j<n;j++){size_t ij=size_t(i)*n+j;auto ky=kernel(scaled,ep,x,A::x(cell(j))),kv=kernel(scaled,ep,x,A((j+.5)*h));r0=r0-taylor(kv.a[0][0],ky.a[0][1],mf[j],h);rx=rx-Kx[ij]*mf[j].m;rl=rl-K1[ij]*mf[j].m;}
   I rad=I(mag(rx))*I(h/2)+I(mag(rl))*radl;res[i]=r0+sym(rad.h);mx=std::max(mx,mag(res[i]));
 }
 double E=(I(mx)/(I(1)-rho)).h;for(auto& x:errP)x=sym(E);
 for(int it=0;it<24;it++){for(int j=0;j<n;j++)diff[j]=difference(pr[j],errP[j]);for(int i=0;i<n;i++)tmp[i]=cap(errP[i],res[i]-integrate(K,i,diff));errP.swap(tmp);}
 for(int i=0;i<n;i++){diff[i]=difference(pr[i],errP[i]);P[i]=pr[i]+errP[i];F[i]=pos(P[i]);mass[i]=pos(mf[i].m+H*diff[i]);}
 printf("P residual error <= %.12g\n",E);
 // The support is an initial interval; possible cutoff cells are between last definitely active and first definitely inactive.
 int lo=0,hi=n-1;for(int i=0;i<n;i++){if(F[i].l>0||P[i].l>0)lo=std::max(lo,i);if(P[i].h<0)hi=std::min(hi,i);}for(int i=lo;i<=hi;i++)if(P[i].l<=0&&P[i].h>=0)cand.push_back(i);
 assert(!cand.empty());
 for(int i=0;i<n;i++){if(i<cand.front()||P[i].l>0)mask[i]=1;else if(i>cand.back()||P[i].h<0)mask[i]=0;else mask[i]=I(0,1);}
 printf("cutoff candidates %zu [%.9g,%.9g]\n",cand.size(),cell(cand.front()).l,cell(cand.back()).h);
 }
 vector<I> linear(const vector<I>&b){double M=0;for(auto u:b)M=std::max(M,mag(u));M=(I(M)/(I(1)-rho)).h;vector<I>x(n,I(-M,M)),src(n);for(int k=0;k<32;k++){for(int i=0;i<n;i++)src[i]=mask[i]*x[i];vector<I>y(n);for(int i=0;i<n;i++)y[i]=cap(x[i],b[i]-integrate(K,i,src));x.swap(y);}return x;}
 void solveW(){
 vector<I> res(n),tmp(n);I H(h),radl=I(mag(e-I(mid(e))));double mx=0;
 for(int j=0;j<n;j++){double er=mag(errP[j]);I len(0,h);if(pr[j].l>er||pr[j].h<-er)len=0;else if(pp[j+1]!=pp[j])len=cap(len,I(0,(I(2)*I(er)*H/ab(I(pp[j+1])-I(pp[j]))).h));mismatch[j]=sym((len*I(mag(qr[j]))).h);}
 using A=J<1,1>;A ep=A::ell(I(mid(e)));
 for(int i=0;i<n;i++){
  A x((i+.5)*h);auto gg=force(scaled,ep,x);I r0=gg.a[1][0]-(I(qq[i])+I(qq[i+1]))/I(2),rx=g1x[i]-(I(qq[i+1])-I(qq[i]))/H,rl=g2[i],pert;
  for(int j=0;j<n;j++){size_t ij=size_t(i)*n+j;auto ky=kernel(scaled,ep,x,A::x(cell(j))),kv=kernel(scaled,ep,x,A((j+.5)*h));r0=r0-taylor(kv.a[1][0],ky.a[1][1],mf[j],h)-taylor(kv.a[0][0],ky.a[0][1],mu[j],h);rx=rx-K1x[ij]*mf[j].m-signedint(Kx[ij],mu[j]);rl=rl-K2[ij]*mf[j].m-signedint(K1[ij],mu[j]);pert=pert-K1[ij]*(H*diff[j])-K[ij]*mismatch[j];}
  I rad=I(mag(rx))*I(h/2)+I(mag(rl))*radl;res[i]=r0+sym(rad.h)+pert;mx=std::max(mx,mag(res[i]));
 }
 double E=(I(mx)/(I(1)-rho)).h;for(auto& x:errW)x=sym(E);
 for(int it=0;it<24;it++){for(int j=0;j<n;j++)activeerr[j]=mask[j]*errW[j];for(int i=0;i<n;i++)tmp[i]=cap(errW[i],res[i]-integrate(K,i,activeerr));errW.swap(tmp);}
 for(int j=0;j<n;j++){activeerr[j]=mask[j]*errW[j];W[j]=qr[j]+errW[j];U[j]=mask[j]*W[j];}
 printf("W residual error <= %.12g\n",E);
 }
 I uintg(I k,int j){return signedint(k,mu[j])+k*mismatch[j]+k*(I(h)*activeerr[j]);}
 I value(const vector<I>&v,I x){int l=std::max(0,std::min(n-1,int(x.l/h)-1)),r=std::max(0,std::min(n-1,int(x.h/h)+1));I a=v[l];for(int i=l+1;i<=r;i++)a=hull(a,v[i]);return a;}
 // Bound W(c)^2/(-P_x(c)) from the exact normalized root equation, using pointwise L_x>=0.
 bool boundary(){
 using A=J<1,1>;A ep=A::ell(e);double bmax=0;vector<int> valid;
 for(int i:cand){I x=cell(i);I rl,rx,rr;auto xx=A::x(x);bool normminor=!scaled&&x.l>=.75;I um=(I(1)-x)/(I(1)+x);
  for(int j=0;j<=i;j++){
    I y=cell(j);auto L=normratio(scaled,ep,xx,A(y));rl=rl-L.a[1][0]*mass[j]-uintg(L.a[0][0],j);rr=rr+L.a[0][0]*mass[j];
    if(!normminor){rx=rx+pos(L.a[0][1])*mass[j];}

  }
  rr=I(1)-rr;if(rr.l>0||rr.h<0)continue;valid.push_back(i);
  I gr;
  if(!normminor)gr=force(scaled,J<0,0>(e),J<0,0>(x)).a[0][0];
  else{
    // A84 normalized third derivative >= 1/5 on the entire bridge and 0<=u<=1/7.
    // At its positive zero u, oddness gives Hhat_0'(u) >= u^2/15.
    // Thus -R_x/u >= |du/dx|/(15 sqrt(1+u^2) S (g/u)).
    I z=x/rt(e),zz=sq(x)/e,A1=rt(I(1)+zz),B1=rt(I(1)+e*sq(x)),X=I(1)+(I(2)-e)*zz,Y=z*(I(2)-e+e*sq(x));
    I S=rt(sq(I(1)-sq(x))+I(4)*sq(x)/e)/(I(1)+sq(x));
    gr=sq(I(1)+x)*sq(I(1)+sq(x))/(I(2)*A1*B1*(X*B1+Y*A1)*S);
    I lb=(I(2)/sq(I(1)+x))/(I(15)*rt(I(1)+sq(um))*S*gr);rx=I(lb.l);
  }
  if(rx.l<=0){printf("bad normalized edge derivative cell %d\n",i);print("rx",rx);return false;}
  I bound=pos(gr)*sq(rl)/I(rx.l);bcell[i]=bound.h;bmax=std::max(bmax,bound.h);
 }
 assert(!valid.empty());cand.swap(valid);bd=bmax;printf("edge boundary B <= %.17g\n",bd);
 for(int i=0;i<n;i++){I k(0);for(int j:cand)k=hull(k,K[size_t(i)*n+j]*I(0,bcell[j]));kc[i]=k;}
 return true;
 }
 void solveZ(){vector<I>b(n);for(int i=0;i<n;i++){I q=g2[i]-kc[i];for(int j=0;j<n;j++){size_t ij=size_t(i)*n+j;q=q-K2[ij]*mass[j]-I(2)*uintg(K1[ij],j);}b[i]=q;}Z=linear(b);for(int i=0;i<n;i++)V[i]=mask[i]*Z[i];}
 struct Der{I P1,P2,P3,W1,W2,Z1;};
 Der deriv(I x,bool needZ){
 using A=J<2,3>;A ep=A::ell(e),xx=A::x(x),gg=force(scaled,ep,xx);
 I p1,p2,p3,w1,w2,z1;
 for(int j=0;j<n;j++){auto k=kernel(scaled,ep,xx,A(cell(j)));p1=p1+k.a[0][1]*mass[j];p2=p2+I(2)*k.a[0][2]*mass[j];p3=p3+I(6)*k.a[0][3]*mass[j];w1=w1+k.a[1][1]*mass[j]+uintg(k.a[0][1],j);w2=w2+I(2)*(k.a[1][2]*mass[j]+uintg(k.a[0][2],j));if(needZ)z1=z1+I(2)*(k.a[2][1]*mass[j]+uintg(k.a[1][1],j))+k.a[0][1]*(I(h)*V[j]);}
 I ff=value(F,x),ww=value(W,x);I hh(1);auto c=cusp(scaled,ep,xx,A(x)),cy=cusp(scaled,ep,A(x),A::x(x));I b=c.a[0][0];
 Der r;r.P1=gg.a[0][1]-p1*hh;r.P2=I(2)*gg.a[0][2]-p2*hh+I(2)*b*ff;r.P3=I(6)*gg.a[0][3]-p3*hh+(I(6)*c.a[0][1]+I(2)*cy.a[0][1])*ff+I(2)*b*r.P1;
 r.W1=gg.a[1][1]-w1*hh;r.W2=I(2)*gg.a[1][2]-w2*hh+I(2)*(c.a[1][0]*ff+b*ww);
 if(needZ){I kx;bool first=true;for(int j:cand){auto k=kernel(scaled,ep,xx,A(cell(j)));I v=k.a[0][1]*I(0,bcell[j]);kx=first?v:hull(kx,v);first=false;}r.Z1=I(2)*gg.a[2][1]-z1*hh-kx;}return r;
 }
 I score(I x,Der d){return scaled?d.P1-I(2)*e*d.W1+x*d.P2:d.W1;}
 I motion(I x,Der d){return scaled?I(2)*x*d.P2+sq(x)*d.P3-I(4)*e*x*d.W2+I(2)*e*d.W1+I(4)*sq(e)*d.Z1:d.Z1;}
 bool check(){
   double l=scaled?.25:3./32,r=scaled?.5:3./16;assert(value(F,I(l,r)).l>0);
   I sl=score(I(l),deriv(I(l),false)),sr=score(I(r),deriv(I(r),false));print("score left",sl);print("score right",sr);
   if(scaled?!(sl.h<0&&sr.l>0):!(sl.l>0&&sr.h<0))return false;
   double m=inf;int count=0;
   auto test=[&](auto&& self,I x,int depth)->bool{
     auto d=deriv(x,true);I s=score(x,d);if(s.l>0||s.h<0)return true;I q=motion(x,d);
     if(q.l>0){m=std::min(m,q.l);count++;return true;}
     if(depth<6){double c=mid(x);if(c>x.l&&c<x.h)return self(self,I(x.l,c),depth+1)&&self(self,I(c,x.h),depth+1);}
     print("bad motion target",x);print("score",s);print("motion",q);print("P1",d.P1);print("P2",d.P2);print("P3",d.P3);print("W1",d.W1);print("W2",d.W2);print("Z1",d.Z1);return false;
   };
   int nt=64;for(int j=0;j<nt;j++){I x(dn(l+(r-l)*j/nt),up(l+(r-l)*(j+1)/nt));if(!test(test,x,0))return false;}
   printf("PASS root boxes %d min motion %.17g\n",count,m);return count>0;
 }
};
int main(int argc,char**argv){assert(argc>=5);assert(std::fesetround(FE_TONEAREST)==0);assert(std::numeric_limits<double>::is_iec559);bool scaled=atoi(argv[1]);int den=atoi(argv[2]),i=atoi(argv[3]),n=atoi(argv[4]);assert(den>0&&n>=64&&(den&(den-1))==0&&(n&(n-1))==0);I e(double(i)/den,double(i+1)/den);Solver s(scaled,e,n);if(!s.prepare())return 2;s.solveP();s.solveW();if(!s.boundary())return 3;s.solveZ();return s.check()?0:4;}
