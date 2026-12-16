#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <vector>
using namespace std;
using I64=int64_t; using I128=__int128_t;
constexpr I64 S=1LL<<42;
struct Fail{};
I64 cast(I128 x){if(x<numeric_limits<I64>::min()||x>numeric_limits<I64>::max())throw Fail{};return (I64)x;}
I64 fl(I128 x,I128 y){if(y<=0)throw Fail{};I128 q=x/y;if(x%y<0)--q;return cast(q);}
I64 ce(I128 x,I128 y){if(y<=0)throw Fail{};I128 q=x/y;if(x%y>0)++q;return cast(q);}
struct I {
 I64 l,h;
 I():l(0),h(0){} I(int n):l(cast((I128)n*S)),h(l){} I(I64 a,I64 b):l(a),h(b){if(a>b)throw Fail{};}
 double lo()const{return double(l)/S;} double hi()const{return double(h)/S;}
};
I rat(int n,int d){return I(fl((I128)n*S,d),ce((I128)n*S,d));}
I operator+(I a,I b){return I(cast((I128)a.l+b.l),cast((I128)a.h+b.h));}
I operator-(I a){return I(cast(-(I128)a.h),cast(-(I128)a.l));}
I operator-(I a,I b){return a+-b;}
I operator*(I a,I b){I128 p=(I128)a.l*b.l,q=(I128)a.l*b.h,r=(I128)a.h*b.l,s=(I128)a.h*b.h;return I(fl(min({p,q,r,s}),S),ce(max({p,q,r,s}),S));}
I operator/(I a,I b){if(b.l<=0&&b.h>=0)throw Fail{};if(b.h<0)return -a/-b;I128 p=(I128)a.l*S,q=(I128)a.h*S;return I(min(fl(p,b.l),fl(p,b.h)),max(ce(q,b.l),ce(q,b.h)));}
I sq(I a){I128 p=(I128)a.l*a.l,q=(I128)a.h*a.h;return I(a.l<=0&&a.h>=0?0:fl(min(p,q),S),ce(max(p,q),S));}
I64 isqrt(I128 x){if(x<0)throw Fail{};I64 q=(I64)sqrt((long double)x);while((I128)q*q>x)--q;while((I128)(q+1)*(q+1)<=x)++q;return q;}
I sqrt(I a){if(a.l<0)throw Fail{};I64 l=isqrt((I128)a.l*S),h=isqrt((I128)a.h*S);if((I128)h*h<(I128)a.h*S)++h;return I(l,h);}
I pow(I a,int n){if(n<0)return I(1)/pow(a,-n);I v(1);while(n){if(n&1)v=v*a;a=sq(a);n>>=1;}return v;}
I abs(I a){return a.l>=0?a:a.h<=0?-a:I(0,max(-a.l,a.h));}
I up(I a){return I(a.h,a.h);} I down(I a){return I(a.l,a.l);} I pos(I a){return I(max((I64)0,a.l),max((I64)0,a.h));}
I hull(I a,I b){return I(min(a.l,b.l),max(a.h,b.h));}
bool intersect(I& a,I b){a.l=max(a.l,b.l);a.h=min(a.h,b.h);return a.l<=a.h;}
I upper(I a){return I(0,max((I64)0,a.h));}
I sym(I a){return I(-abs(a).h,abs(a).h);}
bool zero(I a){return a.l<=0&&a.h>=0;}
// x,Z,A,r derivatives, all partial derivatives at fixed other coordinates.
struct J {
 I v; array<I,4> d{};
 J(){} J(int k):v(k){} J(I w):v(w){}
 static J var(I v,int p){J a(v);a.d[p]=I(1);return a;}
};
J operator+(J a,J b){J c(a.v+b.v);for(int i=0;i<4;i++)c.d[i]=a.d[i]+b.d[i];return c;}
J operator-(J a){J c(-a.v);for(int i=0;i<4;i++)c.d[i]=-a.d[i];return c;}
J operator-(J a,J b){return a+-b;}
J operator*(J a,J b){J c(a.v*b.v);for(int i=0;i<4;i++)c.d[i]=a.d[i]*b.v+a.v*b.d[i];return c;}
J operator/(J a,J b){J c(a.v/b.v);for(int i=0;i<4;i++)c.d[i]=(a.d[i]-c.v*b.d[i])/b.v;return c;}
J sq(J a){J c(sq(a.v));for(int i=0;i<4;i++)c.d[i]=I(2)*a.v*a.d[i];return c;}
J sqrt(J a){J c(sqrt(a.v));for(int i=0;i<4;i++)c.d[i]=a.d[i]/(I(2)*c.v);return c;}
J pow(J a,int n){if(n==0)return J(1);J c(pow(a.v,n));for(int i=0;i<4;i++)c.d[i]=I(n)*pow(a.v,n-1)*a.d[i];return c;}
J clamp(J a,I v){if(!intersect(a.v,v))throw Fail{};return a;}
// n represents exponent, finite rank n exactly, or arbitrary exponent >= n.
J rpow(J r,int n,bool inf){if(!inf)return pow(r,n);J z(upper(pow(r.v,n)));assert(n>=1);z.d[3]=upper(I(n)*pow(r.v,n-1));return z;}
struct Box {array<I,4> a;int depth=0;};
struct CF {J x,Z,A,r,a; J tm; vector<J> t,st,B,C,ap,hp,den;int m,L;bool inf;};
// Return entire finite CF or a uniformly enclosed prefix with a terminal tail.
CF makecf(Box b,int D,bool inf){
 CF f;f.x=J::var(b.a[0],0);f.Z=J::var(b.a[1],1);f.A=J::var(b.a[2],2);f.r=J::var(b.a[3],3);f.a=1-f.r;f.m=D-2;f.inf=inf;f.L=inf?8:f.m;
 J x=f.x,Z=f.Z,A=f.A,r=f.r,a=f.a;
 f.t.resize(f.L);f.st.resize(f.L);f.B.resize(f.L+1);f.C.resize(f.L+1);f.ap.resize(f.L);f.hp.resize(f.L);f.den.resize(f.L);
 for(int j=-1;j<f.L;j++){
  int n=f.m-j;J rn=rpow(r,n,inf),rn1=rpow(r,n-1,inf);
  J u=r*(1-rn)*(A+1+rn1)/sq(A*a);if(j==-1){f.tm=u;continue;}
  f.st[j]=pow(r,j+1)*sqrt(u); f.t[j]=sq(f.st[j]);
 }
 if(inf){int L=f.L;I b0=x.v+r.v, t=pow(r.v,2*L+2); // W_* ensures this universal t bound
  f.B[L]=J(upper(t/b0)); f.C[L]=J(upper(t/sq(b0)));
  f.B[L].d[0]=sym(t/sq(b0));f.C[L].d[0]=sym(I(2)*t/pow(b0,3));
  f.B[L].d[1]=sym(t/pow(b0,3));f.C[L].d[1]=sym(t/pow(b0,4));
  // Direct resolvent bound: weight derivative <= (2L+21/4)t/r or 2t/A;
  // denominator derivative from the tail matrix, with ||M_r|| <= 8 and ||M_A||<=1/A.
  f.B[L].d[2]=sym(I(2)*t/A.v/b0+t/A.v/sq(b0));
  f.C[L].d[2]=sym(I(2)*t/A.v/sq(b0)+I(2)*t/A.v/pow(b0,3));
  I tr=(I(2*L)+rat(21,4))*t/r.v;
  f.B[L].d[3]=sym(tr/b0+I(8)*t/sq(b0));
  f.C[L].d[3]=sym(tr/sq(b0)+I(16)*t/pow(b0,3));
 }
 J s=0;
 vector<J> ss(f.L);for(int j=0;j<f.L;j++){s=s+pow(r,j+1);ss[j]=s;}
 for(int j=f.L-1;j>=0;j--){
  J u=x+ss[j]+f.B[j+1],h=1-f.C[j+1];
  // V_k has positive real part, and C_k in [0,1] in this domain.
  u=clamp(u,I((x.v+ss[j].v).l,max(u.v.h,(x.v+ss[j].v).l)));
  h=clamp(h,I(0,S));
  J d=sq(u)+Z*sq(h);f.ap[j]=u;f.hp[j]=h;f.den[j]=d;
  f.B[j]=clamp(f.t[j]*u/d,upper(f.t[j].v/(x.v+ss[j].v)));
  f.C[j]=clamp(f.t[j]*h/d,upper(f.t[j].v/sq(x.v+ss[j].v)));
 }
 return f;
}
// Exclusion and contraction by the exact real/imaginary terminal equations.
int contract(Box& b,int D,bool inf){
 I& x=b.a[0];I& Z=b.a[1];I& A=b.a[2];I& r=b.a[3];
 I a=1-r;
 if((rat(12,5)*r*(A+2)-a*sq(A)).l>0)return -1;
 if(!intersect(Z,upper(sq(x+r/a)/16)))return -1;
 // Trace lower bound for L; x >= (1/2+29r/80-r)/(1-r).
 if(!intersect(x,I(((rat(1,2)-rat(51,80)*r)/a).l,S/2)))return -1;
 for(int i=0;i<4;i++){
  CF f=makecf(b,D,inf);I B=f.B[0].v,C=f.C[0].v;
  I g1=1-I(2)*x-B-(1-x)*C;
  I g2=f.tm.v-(1-C)*(sq(1-x)+Z);
  if(!zero(g1)||!zero(g2)||f.tm.v.h<S/4)return -1;
  // use intersection only, and retain every root of the equations
  if(!intersect(x,(1-B-C)/(2-C)))return -1;
  I T=(1-C)*(sq(1-x)+Z);if(T.l<=0)return 0;
  I rn=rpow(f.r,D-1,inf).v,rn1=rpow(f.r,D-2,inf).v;
  I v=r*(1-rn)/sq(a);
  I AA=(v+sqrt(sq(v)+I(4)*T*v*(1+rn1)))/(I(2)*T);
  if(!intersect(A,AA))return -1;
 }
 return 0;
}
// moving derivative along a coordinate; p=2 is A, p=3 is -r.
I dir(J a,I xp,I zp,int p){return a.d[0]*xp+a.d[1]*zp+(p==2?a.d[2]:-a.d[3]);}
struct DJ {I v,d;DJ(){} DJ(int n):v(n),d(0){} DJ(I x):v(x),d(0){} DJ(I x,I y):v(x),d(y){}};
DJ operator+(DJ a,DJ b){return DJ(a.v+b.v,a.d+b.d);} DJ operator-(DJ a){return DJ(-a.v,-a.d);} DJ operator-(DJ a,DJ b){return a+-b;}
DJ operator*(DJ a,DJ b){return DJ(a.v*b.v,a.d*b.v+a.v*b.d);} DJ operator/(DJ a,DJ b){DJ c(a.v/b.v,I(0));c.d=(a.d-c.v*b.d)/b.v;return c;}
DJ sq(DJ a){return DJ(sq(a.v),I(2)*a.v*a.d);} DJ sqrt(DJ a){I s=sqrt(a.v);return DJ(s,a.d/(I(2)*s));}
DJ pow(DJ a,int n){return n==0?DJ(1):DJ(pow(a.v,n),I(n)*pow(a.v,n-1)*a.d);}
DJ move(J a,I xp,I zp,int p){return DJ(a.v,dir(a,xp,zp,p));}
I normcol(const vector<vector<DJ>>& M,bool derivative){I col=0,row=0;int n=M.size();for(int i=0;i<n;i++){I c=0,r=0;for(int j=0;j<n;j++){c=c+sq(derivative?M[j][i].d:M[j][i].v);r=r+sq(derivative?M[i][j].d:M[i][j].v);}col=col+sqrt(c);row=row+sqrt(r);}return I(min(col.h,row.h),min(col.h,row.h));}
I opbound(const vector<vector<DJ>>& M){I col=0,row=0,frob=0;int n=M.size();for(int i=0;i<n;i++){I c=0,r=0;for(int j=0;j<n;j++){c=c+abs(M[j][i].v);r=r+abs(M[i][j].v);frob=frob+sq(M[i][j].v);}col=hull(col,c);row=hull(row,r);}return I(min(sqrt(col*row).h,sqrt(frob).h),min(sqrt(col*row).h,sqrt(frob).h));}
// return -1 excluded, 1 proved, 0 subdivide.
int prove(Box& b,int D,bool inf,double* diag=nullptr){
 try{
 if(contract(b,D,inf)<0)return -1;
 CF f=makecf(b,D,inf);I x=f.x.v,Z=f.Z.v,A=f.A.v,r=f.r.v,a=f.a.v;
 J B=f.B[0],C=f.C[0];
 I L=r+a*x, eps=rpow(f.r,D-1,inf).v/A,K=sq(eps), Bs=sq(a)*Z;
 I X=sq(L)-4*K+Bs;
 if(X.l<=0)return 0;
 I t=I(2)*Bs/(X+sqrt(sq(X)+16*K*Bs));
 if(!intersect(t,I(0,rat(10,169).h)))return -1;
 I ss=L/sqrt(1-t),disc=sq(ss)-4*K;
 if(disc.l<=0)return 0;
 I sig=(ss+sqrt(disc))/2;
 I k=sq(eps/sig); if(!intersect(k,I(0,rat(1,196).h)))return -1;
 I h=1+(B.d[0]-C.v+(1-x)*C.d[0])/2;
 I j=B.d[1]+(1-x)*C.d[1];
 if(!intersect(h,I(rat(1,2).l,rat(3,2).h)))return -1;
 if(!intersect(j,I(-rat(3,5).h,rat(3,5).h)))return -1;
 // both p derivatives (A and -r)
 for(int p=2;p<=3;p++){
  I d=p==2?-f.tm.d[2]:f.tm.d[3];if(d.l<=0)return 0;
  I BP=p==2?B.d[2]:-B.d[3],CP=p==2?C.d[2]:-C.d[3];
  I fp=d+(1-x)*BP-Z*CP,gp=-BP-(1-x)*CP;
  I DD=sq(h)+Z*sq(j);if(DD.l<=0)return 0;
  I zp=-(fp*h-Z*gp*j)/DD,xp=(gp*h+fp*j)/(2*DD);
  I rp=p==2?I(0):I(-1),ap=-rp;
  J epsj=rpow(f.r,D-1,inf)/f.A;
  I ep=dir(epsj,xp,zp,p),Kp=2*eps*ep;
  I Lp=rp*(1-x)+a*xp,Bsp=sq(a)*zp+2*a*ap*Z;
  I dt=sq(L)/sq(1-t)-4*K;
  if(dt.l<=0)return 0;
  I tp=(Bsp-t*(2*L*Lp/(1-t)-4*Kp))/dt;
  if(tp.h>=0)return 0;
  I ssp=Lp/sqrt(1-t)+ss*tp/(2*(1-t));
  I sigp=(ssp-Kp/sig)/(1-k);
  I ksp=(ep-eps*sigp/sig)/sig;
  I kp=2*(eps/sig)*ksp;
  DJ rj(r,rp),aj(a,ap),sj(sig,sigp),zj(Z,zp);
  int n=f.L;vector<vector<DJ>> M(n,vector<DJ>(n));
  // Matrix tail J_t with scaled offdiagonal e_{j+2}; sqrt(e_{j+2})=a*sqrt(t_{j+1}).
  for(int i=0;i<n;i++){
   M[i][i]=pow(rj,i+2)/sj;
   if(i+1<n){DJ e=aj*move(f.st[i+1],xp,zp,p)/sj;M[i][i+1]=e;M[i+1][i]=-e;}
  }
  DJ P=move(B,xp,zp,p),Q=move(C,xp,zp,p);
  DJ u=aj*(1+rj)/sj,v=-(aj*move(f.st[1],xp,zp,p)/sj);
  for(int i=0;i<n;i++){
   if(i){DJ aa=move(f.ap[i],xp,zp,p)/move(f.den[i],xp,zp,p),hh=move(f.hp[i],xp,zp,p)/move(f.den[i],xp,zp,p),w=-move(f.st[i],xp,zp,p);DJ NP=w*(P*aa-zj*Q*hh),NQ=w*(P*hh+Q*aa);P=NP;Q=NQ;}
   M[i][0]=M[i][0]+u*Q;M[i][1]=M[i][1]+v*Q;
  }
  I cn=opbound(M),dn=normcol(M,true),mks=I(n)*abs(ksp);
  if(inf){
   // Embed the computed prefix in the full matrix with zeros outside it.
   // Bound the missing tridiagonal part by its entrywise 1-norm.
   I Jtail=pow(r,n+2)/a+2*pow(r,n+1);
   I Jtailp=p==2?2*pow(r,n+1)/A:
    (I(n+2)*pow(r,n+1)/a+pow(r,n+2)/sq(a))+
    2*((I(n+1)+rat(13,8))*pow(r,n)+pow(r,n+1)/a);
   I Ct=Jtail/sig,Ctp=Jtailp/sig+Ct*abs(sigp/sig);
   // Uniform bound for all omitted continued-fraction column transitions.
   I b0=x+r,fac=1/b0+1/sq(b0),c=fac*pow(r,n+1);
   if(c.h>=rat(1,50).l)return 0;
   I lp=2*abs(xp)+abs(zp)+4+1/A+1/r;
   I cp=pow(r,n+1)*(fac*((I(n)+rat(21,8))/r+1/A)+60*lp+70*abs(zp));
   I us=abs(P.v)+abs(Q.v),vs=abs(P.d)+abs(Q.d);
   I uTail=c/(1-c)*us,vTail=c/(1-c)*vs+cp/sq(1-c)*us;
   I Rnorm=abs(u.v)+abs(v.v),Rp=abs(u.d)+abs(v.d);
   cn=cn+Ct+uTail*Rnorm;dn=dn+Ctp+vTail*Rnorm+uTail*Rp;
   I meps=I(D-2)*pow(r,D-1)/A;
   I mepsp=p==2?meps/A:I((D-2)*(D-1))*pow(r,D-2)/A;
   mks=(mepsp+meps*abs(sigp/sig))/sig;
  }
  I bb=(cn+sqrt(sq(cn)+4*k))/2;
  if(bb.h>rat(7,10).l)return 0;
  I DD0=dn+2*mks+2*abs(kp)+k*abs(tp)/(1-t);
  I mm=up(hull(bb,rat(9,20)));
  I rhs=DD0*(1/sq(1-bb)+rat(1,10000)/(1-bb)+56*pow(mm,13))*t;
  I lhs=(-tp/2)*(rat(99,100)*13-26*t);
  if(diag)diag[p-2]=(lhs-rhs).lo();
  if((lhs-rhs).l<=0)return 0;
 }
 return 1;
 }catch(Fail&){return 0;}
}
int main(int argc,char** argv){int D=argc>1?atoi(argv[1]):4;bool inf=argc>2&&atoi(argv[2]);int lim=argc>3?atoi(argv[3]):10000000;
 Box b{{I(rat(29,80).l,S/2),I(0,rat(9,64).h),I(S,10*S),I(rat(1,14).l,S/2)},0};
 vector<Box> todo{b};int64_t nodes=0,good=0,excl=0,split=0;int md=0;
 while(!todo.empty()){
  b=todo.back();todo.pop_back();nodes++;double dg[2]={};int stat=prove(b,D,inf,dg);md=max(md,b.depth);
  if(stat<0)excl++;else if(stat>0)good++;else{
   int s=-1; // normalized branch widths: x (.14), Z(.14), A (relative), r(.43)
   double best=-1;
   for(int i=0;i<4;i++){
    double w=b.a[i].hi()-b.a[i].lo(); double den=i==0?.14:i==1?.14:i==2?b.a[i].lo():.43;
    if(w/den>best){best=w/den;s=i;}
   }
   if(s<0||b.a[s].h-b.a[s].l<2||b.depth>100){cerr<<"STUCK "<<D<<" depth "<<b.depth<<" dg "<<dg[0]<<" "<<dg[1]<<"\n";for(auto v:b.a)cerr<<v.lo()<<":"<<v.hi()<<" ";cerr<<endl;return 2;}
   Box c=b;I64 mid=b.a[s].l+(b.a[s].h-b.a[s].l)/2;b.a[s].h=mid;c.a[s].l=mid;b.depth++;c.depth++;todo.push_back(c);todo.push_back(b);split++;
  }
  if(nodes%100000==0)cerr<<D<<" nodes "<<nodes<<" proved "<<good<<" excluded "<<excl<<" depth "<<md<<" stack "<<todo.size()<<"\n";
  if(nodes>=lim){cerr<<"LIMIT "<<nodes<<" good "<<good<<" excluded "<<excl<<" depth "<<md<<" stack "<<todo.size()<<"\n";return 3;}
 }
 cout<<"PASS rank "<<D<<(inf?"+":"")<<" nodes "<<nodes<<" proved "<<good<<" excluded "<<excl<<" depth "<<md<<"\n";
}
