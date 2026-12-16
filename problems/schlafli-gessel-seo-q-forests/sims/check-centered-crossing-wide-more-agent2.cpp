// Centered preconditioned certificate for the continuous q-SGS y-frontier.
// All acceptance inequalities use outward rounded interval arithmetic.
// The only inexact heuristic is the choice of a nonsingular congruence.
#include <algorithm>
#include <array>
#include <cassert>
#include <cfenv>
#include <cmath>
#include <cstdint>
#include <cstring>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>
using namespace std;
inline double dn(double x){if(x==0)return -numeric_limits<double>::denorm_min();if(x==-INFINITY)return x;uint64_t u;memcpy(&u,&x,8);u += (x>0)?uint64_t(-1):uint64_t(1);memcpy(&x,&u,8);return x;}
inline double up(double x){if(x==0)return numeric_limits<double>::denorm_min();if(x==INFINITY)return x;uint64_t u;memcpy(&u,&x,8);u += (x>0)?uint64_t(1):uint64_t(-1);memcpy(&x,&u,8);return x;}
struct I{double l,h;I(double x=0):l(x),h(x){}I(double a,double b):l(a),h(b){assert(a<=b);}bool zero()const{return l==0&&h==0;}double mag()const{return max(abs(l),abs(h));}double mid()const{return .5*(l+h);}};
inline I operator+(I a,I b){if(a.zero())return b;if(b.zero())return a;return I(dn(a.l+b.l),up(a.h+b.h));}
inline I operator-(I a){return I(-a.h,-a.l);}inline I operator-(I a,I b){return a+(-b);}
inline I operator*(I a,I b){if(a.zero()||b.zero())return I(0);if(a.l>=0){if(b.l>=0)return I(max(0.,dn(a.l*b.l)),up(a.h*b.h));if(b.h<=0)return I(dn(a.h*b.l),up(a.l*b.h));return I(dn(a.h*b.l),up(a.h*b.h));}if(a.h<=0){if(b.l>=0)return I(dn(a.l*b.h),up(a.h*b.l));if(b.h<=0)return I(max(0.,dn(a.h*b.h)),up(a.l*b.l));return I(dn(a.l*b.h),up(a.l*b.l));}if(b.l>=0)return I(dn(a.l*b.h),up(a.h*b.h));if(b.h<=0)return I(dn(a.h*b.l),up(a.l*b.l));return I(dn(min(a.l*b.h,a.h*b.l)),up(max(a.l*b.l,a.h*b.h)));}
inline I operator/(I a,I b){assert(b.l>0||b.h<0);return a*I(dn(1/b.h),up(1/b.l));}
inline I sq(I a){if(a.l>=0)return I(max(0.,dn(a.l*a.l)),up(a.h*a.h));if(a.h<=0)return sq(-a);return I(0,up(max(a.l*a.l,a.h*a.h)));}
inline I inflate(I a,double e){assert(e>=0);return I(dn(a.l-e),up(a.h+e));}
inline double sqrtup(double x){assert(x>=0);if(x==0)return 0;double y=up(sqrt(x));while(sq(I(y)).l<x)y=up(y);return y;}
// value, gradient in (p,R,w), and derivatives of gradient with respect to w.
// w=L/(12+15R). All arithmetic on nontrivial coefficients is interval.
template<bool H>struct J{
 I v;array<I,3>d{};array<I,6>g{};
 J(double a=0):v(a){}J(I a):v(a){}static J var(I a,int k){J z(a);z.d[k]=1;return z;}
};
template<bool H>inline J<H> operator+(const J<H>&a,const J<H>&b){J<H>z(a.v+b.v);for(int i=0;i<3;i++)z.d[i]=a.d[i]+b.d[i];if constexpr(H)for(int k=0;k<6;k++)z.g[k]=a.g[k]+b.g[k];return z;}
template<bool H>inline J<H> operator-(const J<H>&a){J<H>z(-a.v);for(int i=0;i<3;i++)z.d[i]=-a.d[i];if constexpr(H)for(int k=0;k<6;k++)z.g[k]=-a.g[k];return z;}
template<bool H>inline J<H> operator-(const J<H>&a,const J<H>&b){return a+(-b);}
template<bool H>inline J<H> operator*(const J<H>&a,const J<H>&b){J<H>z(a.v*b.v);for(int i=0;i<3;i++)z.d[i]=a.d[i]*b.v+a.v*b.d[i];if constexpr(H)for(int i=0,k=0;i<3;i++)for(int j=0;j<=i;j++,k++)z.g[k]=a.g[k]*b.v+a.d[i]*b.d[j]+a.d[j]*b.d[i]+a.v*b.g[k];return z;}
template<bool H>inline J<H> operator/(const J<H>&a,const J<H>&b){J<H>z(a.v/b.v);for(int i=0;i<3;i++)z.d[i]=(a.d[i]-z.v*b.d[i])/b.v;if constexpr(H)for(int i=0,k=0;i<3;i++)for(int j=0;j<=i;j++,k++)z.g[k]=(a.g[k]-z.d[i]*b.d[j]-z.d[j]*b.d[i]-z.v*b.g[k])/b.v;return z;}
template<bool H>inline J<H> sq(const J<H>&a){J<H>z(sq(a.v));for(int i=0;i<3;i++)z.d[i]=I(2)*a.v*a.d[i];if constexpr(H)for(int i=0,k=0;i<3;i++)for(int j=0;j<=i;j++,k++)z.g[k]=I(2)*(a.v*a.g[k]+a.d[i]*a.d[j]);return z;}
template<bool H>inline J<H> operator*(double a,const J<H>&b){return J<H>(a)*b;}
template<bool H>inline J<H> operator*(const J<H>&a,double b){return a*J<H>(b);}
template<bool H>inline J<H> operator+(double a,const J<H>&b){return J<H>(a)+b;}
template<bool H>inline J<H> operator+(const J<H>&a,double b){return a+J<H>(b);}
template<bool H>inline J<H> operator-(double a,const J<H>&b){return J<H>(a)-b;}
template<bool H>inline J<H> operator-(const J<H>&a,double b){return a-J<H>(b);}
template<bool H>inline J<H> operator/(double a,const J<H>&b){return J<H>(a)/b;}
using IM=vector<vector<I>>; using DM=vector<vector<double>>;
struct Box{array<I,3> x;int depth=0;};
// Model uses the exact leading cancellations of the 0,1 Schur block, then
// the exact Gaussian Schur correction with truncated infinite products.
// Order of rows in model: retained coordinate 2, eliminated coordinate 1, 3,...
template<bool H>struct Model{
 using A=J<H>;using Mat=vector<vector<A>>;
 int M,N,mode,shift,Jprod;A p,R,w,L,l,inv;vector<I>pw;vector<A>as,Cn,An,cc;Mat W;vector<A>tr;bool ok=false;
 A powp(int n){if(n<0)return A(1)/powp(-n);A z(pw[n]);if(n)z.d[0]=I(n)*pw[n-1];if constexpr(H)if(n>=2)z.g[0]=I(n*(n-1))*pw[n-2];return z;}
 A normpoly(const vector<A>&c,int div){
  if(mode==0){A z=0;for(int k=(int)c.size()-1;k>=0;k--)z=z*L+c[k];return z;}
  if(mode==2){A z=0,t=0;for(int k=(int)c.size()-1;k>=div;k--)z=z*L+c[k];for(int k=0;k<div;k++)t=t*inv+(k<(int)c.size()?c[k]:A(0));return z+t*inv;}
  A u=1-inv;vector<A> up(c.size(),A(1)),vp(div+1,A(1));for(int i=1;i<(int)c.size();i++)up[i]=up[i-1]*u;for(int i=1;i<=div;i++)vp[i]=vp[i-1]*inv;A z=0;for(int k=0;k<(int)c.size();k++){if(k<=div)z=z+c[k]*up[k]*vp[div-k];else{A v=c[k]*up[k];for(int j=0;j<k-div;j++)v=v*l;z=z+v;}}return z;
 }
 Model(Box b,int m,int md,int sh):M(m),N(m-1),mode(md),shift(sh),Jprod(64),p(A::var(b.x[0],0)),R(A::var(b.x[1],1)),w(A::var(b.x[2],2)),L((12+15*R)*w),l(md==0?A(1):md==2?L:1+L),inv(1/l),pw(max(256,(m+13)*(m+13))+1),as(2*m+2),Cn(2*m+2),An(6),cc(m+13),W(N,vector<A>(N)),tr(N){
  pw[0]=1;for(int k=1;k<(int)pw.size();k++)pw[k]=pw[k-1]*p.v;
  for(int j=1;j<(int)as.size();j++)as[j]=1+(R-p)*powp(j-1);
  A a1=as[1],a2=as[2],a3=as[3],a4=as[4],a5=as[5];
  A p2=powp(2),p3=powp(3),p4=powp(4),p5=powp(5),p6=powp(6),p8=powp(8);
  A e12=a1+a2,e22=a1*a2,e13=e12+a3,e23=e22+e12*a3,e33=e22*a3,e14=e13+a4,e24=e23+e13*a4,e34=e33+e23*a4,e44=e33*a4;
  A e15=e14+a5,e25=e24+e14*a5,e35=e34+e24*a5,e45=e44+e34*a5,e55=e44*a5;
  vector<A>ac={p2*(e22-p2*sq(a1)),e12-2*p*a1};
  vector<A>bc={p2*e33-p6*a1*e22,p*e23-p3*e22-p4*a1*e12,e13-p*e12-p2*a1};
  vector<A>dc={e44-p8*sq(e22),e34-2*p6*e12*e22,e24-p4*(sq(e12)+2*e22),e14-2*p2*e12};
  vector<A> a2c={p3*a1,A(1)},a3c={p4*e22,p2*e12,A(1)},a4c={p3*e33,p2*e23,p*e13,A(1)},a5c={e44,e34,e24,e14,A(1)};
  if(shift==0){
   ac={p*a2c[0]-R*p5,p};
   bc={p*a3c[0]-R*p5*a2c[0],p*a3c[1]-R*p5,p};
   dc={p*a4c[0]-R*p5*sq(a2c[0]),p*a4c[1]-2*R*p5*a2c[0],p*a4c[2]-R*p5,p};
  }
  vector<A>pc(5);for(int k=0;k<5;k++){for(int j=0;j<2;j++)if(k>=j&&k-j<4)pc[k]=pc[k]+ac[j]*dc[k-j];for(int j=0;j<3;j++)if(k>=j&&k-j<3)pc[k]=pc[k]-bc[j]*bc[k-j];}pc[4]=shift==1?-sq(sq(1-p)):A(0);
  A an=normpoly(ac,1),bn=normpoly(bc,2),dd=normpoly(dc,3),Pn=normpoly(pc,4);
  vector<A>uc={p5*(e44-p6*a1*e33),p5*(e34-p3*e33-p5*a1*e23),p5*(e24-p2*e23-p4*a1*e13),p5*(e14-p*e13-p3*a1)};
  vector<A>vc={p*(e55-p5*p4*e22*p3*e33),p*(p*e45-p5*(p2*e12*p3*e33+p4*e22*p2*e23)),p*(p2*e35-p5*(p3*e33+p4*e12*e23+p5*e22*e13)),p*(p3*e25-p5*(p2*e23+p3*e12*e13+p4*e22)),p*(p4*e15-p5*(p*e13+p2*e12))};
  if(shift==0){A p7=powp(7);for(int k=0;k<4;k++)uc[k]=p3*a4c[k]-(k<3?R*p7*a3c[k]:A(0));for(int k=0;k<5;k++){vc[k]=p3*a5c[k];for(int j=0;j<2;j++)if(k>=j&&k-j<3)vc[k]=vc[k]-R*p7*a2c[j]*a3c[k-j];}}
  vector<A>nc(6);for(int k=0;k<6;k++){for(int j=0;j<2;j++)if(k>=j&&k-j<5)nc[k]=nc[k]+ac[j]*vc[k-j];for(int j=0;j<3;j++)if(k>=j&&k-j<4)nc[k]=nc[k]-bc[j]*uc[k-j];}nc[5]=shift==1?-p5*sq(sq(1-p))*(p+2):A(0);
  An[1]=1;An[2]=L+p3*a1;An[3]=sq(L)+p2*e12*L+p4*e22;An[4]=((L+p*e13)*L+p2*e23)*L+p3*e33;An[5]=(((L+e14)*L+e24)*L+e34)*L+e44;
  Cn[1]=1;Cn[2]=An[2]/powp(3);Cn[3]=An[3]/powp(4);Cn[4]=An[4]/powp(3);Cn[5]=An[5];
  for(int n=6;n<(int)Cn.size();n++){A u=1,z=L*powp(n-5);for(int j=1;j<n;j++)u=u*(as[j]+z);Cn[n]=u;}
  A lam=1,C=1;for(int j=1;j<=Jprod;j++){lam=lam*(1+(R-p)*powp(j-1));C=C*(1-powp(2*j));}
  A den=1;cc[0]=1;for(int k=1;k<(int)cc.size();k++){den=den*(1-powp(2*k));cc[k]=powp(k*k)/den;}
  auto scale=[&](int i){return shift==1?(i==1?p:A(1)):(i<=2?p2:A(1));};
  auto corr=[&](int i,int j){if(min(i,j)<M-12)return A(0);A u=0;for(int k=M;k<M+10;k++)u=u+cc[k-i]*cc[k-j];return -lam*C*u*scale(i)*scale(j);};
  A ca=corr(1,1)*inv,cb=corr(1,2)*sq(inv),cd=corr(2,2)*inv*sq(inv);
  A aa=an+ca,bb=bn+cb;if(aa.v.l<=0)return;W[1][1]=aa;
  if(mode==0){W[0][0]=dd+cd;W[0][1]=W[1][0]=bb;tr[0]=0;}else{W[0][0]=(Pn+an*cd+dd*ca-2*bn*cb+ca*cd-sq(cb))/aa;tr[0]=-bb/aa;}tr[1]=1;
  vector<A>un(N),bs(N);
  for(int k=2;k<N;k++){int i=k+1;A u,v,nn;
   if(i==3){u=normpoly(uc,1);v=normpoly(vc,2);nn=normpoly(nc,3);}else{if(shift==1){u=powp(1+(i-1)*(i-1))*(Cn[i+2]-powp(2*i-3)*An[2]*Cn[i+1])*inv;v=powp((i-2)*(i-2))*(Cn[i+3]-powp(4*i-4)*An[3]*Cn[i+1])*sq(inv);}else{u=(powp(2+(i-1)*(i-1))*Cn[i+1]-R*powp(i*i+2)*Cn[i])*inv;v=(powp(2+(i-2)*(i-2))*Cn[i+2]-R*powp(i*i+2)*Cn[i]*An[2])*sq(inv);}nn=an*v-bn*u;}
   A du=corr(1,i)*inv,dv=corr(2,i)*sq(inv);un[k]=u+du;
   if(mode==0){W[k][0]=W[0][k]=v+dv;W[k][1]=W[1][k]=un[k];tr[k]=0;}else{W[k][0]=W[0][k]=(nn+an*dv+ca*v+ca*dv-bn*du-cb*u-cb*du)/aa;tr[k]=-un[k]/aa;}bs[k]=powp(i*i)*Cn[i+shift];
   for(int j=2;j<=k;j++){int t=j+1;A raw=(powp((i-t)*(i-t))*Cn[shift+i+t]-(shift==1?A(1):R/p)*bs[k]*bs[j]+corr(i,t))*inv;W[k][j]=W[j][k]=mode==0?raw:raw-un[k]*un[j]/aa;}
  }
  ok=true;
 }
};
// Inexact proposal of an upper triangular congruence; verification below does
// not assume that Cholesky or any proposed coefficient is accurate.
template<bool H>bool proposal(const Model<H>&c,DM&S){
 int n=c.N;DM L(n,vector<double>(n)),U(n,vector<double>(n));S=DM(n,vector<double>(n));S[0][0]=1;
 for(int i=1;i<n;i++)for(int j=1;j<=i;j++){double x=c.W[i][j].v.mid();for(int k=1;k<j;k++)x-=L[i][k]*L[j][k];if(i==j){if(!(x>0)||!isfinite(x))return false;L[i][j]=sqrt(x);}else L[i][j]=x/L[j][j];}
 // tail inverse Cholesky, exact triangular pattern retained up to bandwidth 8.
 for(int j=1;j<n;j++)for(int i=j;i>=1;i--){double x=i==j?1:0;for(int k=i+1;k<=j;k++)x-=L[k][i]*U[k][j];U[i][j]=x/L[i][i];}
 vector<double>x(n);for(int i=1;i<n;i++){double a=-c.W[i][0].v.mid();for(int j=1;j<i;j++)a-=L[i][j]*x[j];x[i]=a/L[i][i];}for(int i=n-1;i>=1;i--){double a=x[i];for(int j=i+1;j<n;j++)a-=L[j][i]*S[j][0];S[i][0]=a/L[i][i];}
 for(int i=1;i<n;i++)for(int j=i;j<min(n,i+25);j++)S[i][j]=U[i][j];
 for(int i=0;i<n;i++){if(!(S[i][i]>0))return false;for(double x:S[i])if(!isfinite(x))return false;}
 return true;
}
// Interval congruence with a point matrix. Absolute-value variant encloses a
// positive entrywise remainder. Zeros in the fixed congruence are skipped.
IM congr_slow(const IM&A,const DM&S,bool absolute=false){int n=A.size();IM B(n,vector<I>(n)),C(n,vector<I>(n));for(int j=0;j<n;j++)for(int k=0;k<n;k++){double t=absolute?abs(S[k][j]):S[k][j];if(t!=0)for(int i=0;i<n;i++)if(!A[i][k].zero())B[i][j]=B[i][j]+A[i][k]*I(t);}for(int i=0;i<n;i++)for(int k=0;k<n;k++){double t=absolute?abs(S[k][i]):S[k][i];if(t!=0)for(int j=0;j<n;j++)if(!B[k][j].zero())C[i][j]=C[i][j]+I(t)*B[k][j];}return C;}

// Fast rigorously enclosed point congruence. A binary64 dot of length <=128
// has absolute error <=gamma_256 times the positive dot plus 256 minsub.
// Two successive dots cost <2^-42 relative to their positive majorant.
// 2^-35 covers this with substantial slack, including lower-bound recovery
// from the rounded positive products. All proposal entries are <=2^40;
// 2^-900 safely absorbs subnormal errors in both products.
IM congr(const IM&A,const DM&S,bool absolute=false){
 int n=A.size(); if(n>128)return congr_slow(A,S,absolute);
 vector<double> m(n*n),rad(n*n),ab(n*n),ss(n*n),sa(n*n);
 for(int i=0;i<n;i++)for(int j=0;j<n;j++){
  int k=i*n+j;I a=A[i][j];double t=S[i][j];
  if(!isfinite(a.l)||!isfinite(a.h)||a.mag()>0x1p100||!isfinite(t)||abs(t)>0x1p40)return congr_slow(A,S,absolute);
  m[k]=a.mid();rad[k]=up(max(m[k]-a.l,a.h-m[k]));ab[k]=abs(m[k]);ss[k]=absolute?abs(t):t;sa[k]=abs(t);
 }
 auto mul=[&](const vector<double>&x,const vector<double>&y,bool transpose){
  vector<double>z(n*n);for(int i=0;i<n;i++)for(int k=0;k<n;k++){double t=transpose?x[k*n+i]:x[i*n+k];if(t!=0)for(int j=0;j<n;j++)z[i*n+j]+=t*y[k*n+j];}return z;
 };
 auto cv=[&](const vector<double>&x,const vector<double>&v){return mul(v,mul(x,v,false),true);};
 auto v=cv(m,ss),r=cv(rad,sa),e=cv(ab,sa);IM out(n,vector<I>(n));
 for(int i=0;i<n;i++)for(int j=0;j<n;j++){
  int k=i*n+j;if(!isfinite(v[k])||!isfinite(r[k])||!isfinite(e[k]))return congr_slow(A,S,absolute);
  double er=(I(r[k])*(1+0x1p-35)+I(e[k])*0x1p-35+I(0x1p-900)).h;
  out[i][j]=inflate(I(v[k]),er);
 }return out;
}
// Centered mean-value expansion; derivative difference provides a quadratic
// remainder while all leading linear cancellations survive the congruence.
template<bool H>IM centered(const Model<H>&c,const Model<H>&b,const DM&S,const Box&box,bool derivative){
 int n=c.N;IM A(n,vector<I>(n)),r(n,vector<I>(n));array<IM,3> g{A,A,A};array<I,3>delta;for(int k=0;k<3;k++)delta[k]=box.x[k]-I(box.x[k].mid());
 for(int i=0;i<n;i++)for(int j=0;j<n;j++){auto &a=c.W[i][j],&z=b.W[i][j];A[i][j]=derivative?a.d[2]:a.v;for(int k=0;k<3;k++){g[k][i][j]=derivative?a.g[3+k]:a.d[k];I h=derivative?z.g[3+k]:z.d[k];r[i][j]=r[i][j]+I(delta[k].mag())*I((h-g[k][i][j]).mag());}}
 IM out=congr(A,S);for(int k=0;k<3;k++){IM t=congr(g[k],S);for(int i=0;i<n;i++)for(int j=0;j<n;j++)out[i][j]=out[i][j]+t[i][j]*delta[k];}IM rem=congr(r,S,true);for(int i=0;i<n;i++)for(int j=0;j<n;j++)out[i][j]=inflate(out[i][j],rem[i][j].h);return out;
}
// Second-order centered Taylor enclosure. Hessian coefficients at the
// center are transformed before taking ranges, and the interval Hessian
// difference bounds the integral remainder.
IM centered2(const Model<true>&c,const Model<true>&b,const DM&S,const Box&box){
 int n=c.N;IM A(n,vector<I>(n)),r(n,vector<I>(n));array<IM,3> g{A,A,A};array<IM,6> h{A,A,A,A,A,A};array<I,3>delta;for(int k=0;k<3;k++)delta[k]=box.x[k]-I(box.x[k].mid());
 array<I,6> d2;for(int i=0,k=0;i<3;i++)for(int j=0;j<=i;j++,k++)d2[k]=(i==j?I(.5)*sq(delta[i]):delta[i]*delta[j]);
 for(int i=0;i<n;i++)for(int j=0;j<n;j++){auto &a=c.W[i][j],&z=b.W[i][j];A[i][j]=a.v;for(int k=0;k<3;k++)g[k][i][j]=a.d[k];for(int k=0;k<6;k++){h[k][i][j]=a.g[k];r[i][j]=r[i][j]+I(d2[k].mag())*I((z.g[k]-a.g[k]).mag());}}
 IM out=congr(A,S);for(int k=0;k<3;k++){IM t=congr(g[k],S);for(int i=0;i<n;i++)for(int j=0;j<n;j++)out[i][j]=out[i][j]+t[i][j]*delta[k];}for(int k=0;k<6;k++){IM t=congr(h[k],S);for(int i=0;i<n;i++)for(int j=0;j<n;j++)out[i][j]=out[i][j]+t[i][j]*d2[k];}IM rem=congr(r,S,true);for(int i=0;i<n;i++)for(int j=0;j<n;j++)out[i][j]=inflate(out[i][j],rem[i][j].h);return out;
}
template<bool H>pair<double,double> modelerror(const Model<H>&b,const DM&S){
 int n=b.N,m=b.M;I p=b.p.v;I L=b.L.v;
 // Bounds valid for 1/2<=p<=3/4, R in [0,1], L in [0,27].
 // lambda>=prod(1-p^j); G>=C prod(1-p^(2j-1))^2 I, G<=4 I.
 I gl=1,tl=1,ll=1;for(int j=1;j<=40;j++){gl=gl*(1-b.pw[2*j]);tl=tl*(1-b.pw[2*j-1]);ll=ll*(1-b.pw[j]);}
 gl=gl*(1-b.pw[82]/(1-sq(p)));tl=tl*(1-b.pw[81]/(1-sq(p)));ll=ll*(1-b.pw[41]/(1-p));
 double g=(gl*sq(tl)).l,lam=1;if(!(g>0&&lam>0))return {INFINITY,INFINITY};
 // For n>=M, |log(C_n/lambda)|<=8 p^n+4 L(n-1)p^(n-5).
 // Check the uniform small-exponent premise at M using the local p and L.
 if((I(3)*b.pw[m-1]+I(m-1)*L*b.pw[m-5]).h>.25)return {INFINITY,INFINITY};
 I eps=I(800)*(b.pw[2*m-1]+I(m)*L*b.pw[2*m-5])+I(1e22)*b.pw[(m-1)*(m-1)];
 I eps1=I(800*m)*b.pw[2*m-5]+I(1e25)*b.pw[(m-1)*(m-1)];
 // The actual minimizing tail extension has norm <=sqrt(1+4/g)*(1+eps/(lambda*g-eps)).
 I gap=I(lam)*I(g)-eps;if(gap.l<=0)return {INFINITY,INFINITY};
 I bound=(1+I(4)/I(g))*sq(1+eps/I(gap.l));
 // Relative Gaussian head Schur comparison plus finite product/mask error.
 I e=I(4)*eps/I(g)+I(2000)*b.pw[b.Jprod]+I(1000*m)*b.pw[128];
 I e1=bound*eps1*b.L.d[2];
 // D T S and D T' S norms, using outward row/column sums; D_11=p.
 vector<I> rows(n),cols(n),drows(n),dcols(n);
 for(int j=0;j<n;j++){
  I t=0,dt=0;for(int k=0;k<n;k++)if(S[k][j]!=0){t=t+b.tr[k].v*I(S[k][j]);dt=dt+b.tr[k].d[2]*I(S[k][j]);}
  for(int i=0;i<n;i++){I a,da;if(i==1){I d=b.shift==1?p:sq(p);a=d*t;da=d*dt;}else if(i==0){I d=b.shift==1?I(1):sq(p);a=d*b.inv.v*I(S[0][j]);da=d*b.inv.d[2]*I(S[0][j]);}else{a=S[i][j];da=0;}rows[i]=rows[i]+I(a.mag());cols[j]=cols[j]+I(a.mag());drows[i]=drows[i]+I(da.mag());dcols[j]=dcols[j]+I(da.mag());}
 }
 double r=0,c=0,dr=0,dc=0;for(int i=0;i<n;i++){r=max(r,rows[i].h);c=max(c,cols[i].h);dr=max(dr,drows[i].h);dc=max(dc,dcols[i].h);}I c2=I(r)*I(c),d2=I(dr)*I(dc);I cross=I(sqrtup(c2.h))*I(sqrtup(d2.h));
 I err=e*c2*b.inv.v,derr=e1*c2*b.inv.v+I(2)*e*cross*b.inv.v+e*c2*I(b.inv.d[2].mag());return {err.h,derr.h};
}
int classify_one(Box b,int sh){
 // Cutoffs ensure small relative Schur errors on the extended band.
 int m=b.x[0].h<=.3125?18:b.x[0].h<=.375?20:b.x[0].h<=.40625?20:b.x[0].h<=.453125?22:24;
 Box mid=b;for(int k=0;k<3;k++)mid.x[k]=I(b.x[k].mid());
 int mode=b.x[2].h<=.375?0:b.x[2].l>=.125?2:1;
 Model<false> c(mid,m,mode,sh);if(!c.ok)return 0;DM S;if(!proposal(c,S))return 0;
 Model<false> v(b,m,mode,sh);if(!v.ok)return 0;auto [err,derr]=modelerror(v,S);if(!isfinite(err))return 0;
 IM a=centered(c,v,S,b,false);int n=a.size();
 auto sign=[&](const IM&a,double &delta,I&r){if((I(a[0][0].h)+I(err)).h<0)return 2;delta=INFINITY;for(int i=1;i<n;i++){I s=I(a[i][i].l)-I(err);for(int j=1;j<n;j++)if(j!=i)s=s-I(a[i][j].mag());delta=min(delta,s.l);}if(delta<=0)return 0;I r2=0;for(int j=1;j<n;j++)r2=r2+sq(I(a[j][0].mag()));r=I(sqrtup(r2.h))+I(err);return (I(a[0][0].l)-I(err)-sq(r)/I(delta)).l>0?1:0;};
 double delta;I r;int k=sign(a,delta,r);if(k)return k;
 // A second-order Taylor enclosure is particularly valuable for the
 // physical-mass operator, whose head has closely correlated columns.
 Model<true> c2(mid,m,mode,sh),v2(b,m,mode,sh);if(!c2.ok||!v2.ok)return 0;IM a2=centered2(c2,v2,S,b);
 for(int i=0;i<n;i++)for(int j=0;j<n;j++)a[i][j]=I(max(a[i][j].l,a2[i][j].l),min(a[i][j].h,a2[i][j].h));
 k=sign(a,delta,r);if(k)return k;if(sh==0||delta<=0)return 0;
 IM d=centered(c2,v2,S,b,true);
 I q=r/I(delta),cross=0;double norm=0;for(int i=1;i<n;i++){cross=cross+sq(I(d[i][0].mag()));I row=0;for(int j=1;j<n;j++)row=row+I(d[i][j].mag());norm=max(norm,row.h);}
 I upper=I(d[0][0].h)+I(derr)+I(2)*(I(sqrtup(cross.h))+I(derr))*q+(I(norm)+I(derr))*sq(q);
 if(upper.h<0)return 3;return 0;
}

int classify(Box b){int k=classify_one(b,1);if(k==0||k==2)return k;return classify_one(b,0)==1?k:0;}
void split(Box b,vector<Box>&todo){int k=0;double width=-1;for(int j=0;j<3;j++){double z=(b.x[j].h-b.x[j].l)*(j==0?6:j==1?1:2);if(z>width){width=z;k=j;}}Box a=b,c=b;double mid=b.x[k].mid();assert(mid>b.x[k].l&&mid<b.x[k].h);a.x[k].h=mid;c.x[k].l=mid;a.depth=c.depth=b.depth+1;todo.push_back(c);todo.push_back(a);}
int main(int argc,char**argv){static_assert(numeric_limits<double>::is_iec559);assert(fegetround()==FE_TONEAREST);assert(argc==7||argc==8);Box b{{I(atof(argv[1]),atof(argv[2])),I(atof(argv[3]),atof(argv[4])),I(atof(argv[5]),atof(argv[6]))}};assert(b.x[0].l>=.25&&b.x[0].h<=.5&&b.x[1].l>=1&&b.x[1].h<=2&&b.x[2].l>=0&&b.x[2].h<=1);vector<Box>todo{b};long cnt[4]={},tries=0;int maxd=0;long limit=argc==8?atol(argv[7]):0;while(!todo.empty()){Box b=todo.back();todo.pop_back();int c=classify(b);++tries;if(c){++cnt[c];maxd=max(maxd,b.depth);}else{if(b.depth>=60){cerr<<"FAIL ";for(auto x:b.x)cerr<<x.l<<","<<x.h<<" ";cerr<<endl;return 2;}split(b,todo);}if(tries%1000==0){cout<<"progress "<<tries<<" "<<cnt[1]<<" "<<cnt[2]<<" "<<cnt[3]<<" todo="<<todo.size()<<" maxd="<<maxd<<" ";for(auto x:b.x)cout<<x.l<<","<<x.h<<" ";cout<<endl;}if(limit&&tries>=limit){cout<<"LIMIT (not a certificate) "<<tries<<endl;return 3;}}
 cout<<"PASS "<<cnt[1]<<" "<<cnt[2]<<" "<<cnt[3]<<" "<<maxd<<" "<<tries<<endl;}
