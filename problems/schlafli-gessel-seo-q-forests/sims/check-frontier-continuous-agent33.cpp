// Rigorous interval certificate for the continuous q-SGS frontier.
// g++ -O3 -std=c++17 -ffp-contract=off -fno-fast-math check-frontier-continuous-agent33.cpp -o checkfrontier
// Keep assertions enabled. Arguments: p0 p1 R0 R1 L0 L1.
// Analytic estimates and full partition: ../im-results/frontier-continuous-agent33.md.
#include <algorithm>
#include <array>
#include <cassert>
#include <cfenv>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>
#include <type_traits>
using namespace std;
// The wide mode is selected from the initial p upper endpoint.
bool wide=false;
int comparisonFactor(){return wide?3:2;}
int normFactor(){return wide?6:4;}
inline double dn(double x){return nextafter(x,-INFINITY);} inline double up(double x){return nextafter(x,INFINITY);}
struct I{double l,h; I(double x=0):l(x),h(x){} I(double a,double b):l(a),h(b){assert(a<=b);} bool zero()const{return l==0&&h==0;} double mag()const{return max(abs(l),abs(h));}};
I operator+(I a,I b){if(a.zero())return b;if(b.zero())return a;return I(dn(a.l+b.l),up(a.h+b.h));}
I operator-(I a){return I(-a.h,-a.l);} I operator-(I a,I b){return a+(-b);}
I operator*(I a,I b){if(a.zero()||b.zero())return I(0);if(a.l>=0){if(b.l>=0)return I(dn(a.l*b.l),up(a.h*b.h));if(b.h<=0)return I(dn(a.h*b.l),up(a.l*b.h));return I(dn(a.h*b.l),up(a.h*b.h));}if(a.h<=0){if(b.l>=0)return I(dn(a.l*b.h),up(a.h*b.l));if(b.h<=0)return I(dn(a.h*b.h),up(a.l*b.l));return I(dn(a.l*b.h),up(a.l*b.l));}if(b.l>=0)return I(dn(a.l*b.h),up(a.h*b.h));if(b.h<=0)return I(dn(a.h*b.l),up(a.l*b.l));return I(dn(min(a.l*b.h,a.h*b.l)),up(max(a.l*b.l,a.h*b.h)));}
I operator/(I a,I b){assert(b.l>0||b.h<0);return a*I(dn(1/b.h),up(1/b.l));}
I sq(I a){if(a.l>=0)return I(max(0.,dn(a.l*a.l)),up(a.h*a.h));if(a.h<=0)return sq(-a);return I(0,up(max(a.l*a.l,a.h*a.h)));}
I inflate(I a,double e){assert(e>=0);return I(dn(a.l-e),up(a.h+e));}
struct A{I x,d;A(double a=0):x(a),d(0){} A(I a):x(a),d(0){} A(I a,I b):x(a),d(b){}};
A operator+(A a,A b){return A(a.x+b.x,a.d+b.d);} A operator-(A a){return A(-a.x,-a.d);} A operator-(A a,A b){return a+(-b);} A operator*(A a,A b){return A(a.x*b.x,a.d*b.x+a.x*b.d);} A operator/(A a,A b){I x=a.x/b.x;return A(x,(a.d-x*b.d)/b.x);} A sq(A a){return A(sq(a.x),I(2)*a.x*a.d);}
using IM=vector<vector<I>>; using AM=vector<vector<A>>;
struct Box{I p,R,L;int depth=0;};
// Exact polynomial of the two-pivot determinant; the L^4 coefficient simplifies identically.
struct Head{
 A a,b,d,P,an,bn,dn0,Pn,l; array<I,5> c; array<I,2> ac; array<I,3> bc; array<I,4> dc; array<I,4> uc; array<I,5> vc; array<I,6> nc; A un,vn,nn;
 Head(Box x){I p=x.p,R=x.R;I p2=sq(p),p3=p2*p,p4=sq(p2),p6=p3*p3,p8=sq(p4);
 I a1=1+R-p,a2=1+(R-p)*p,a3=1+(R-p)*p2,a4=1+(R-p)*p3;
 I e12=a1+a2,e22=a1*a2,e13=e12+a3,e23=e22+e12*a3,e33=e22*a3,e14=e13+a4,e24=e23+e13*a4,e34=e33+e23*a4,e44=e33*a4;
 I aa1=e12-2*p*a1,aa0=p2*(e22-p2*sq(a1));
 I bb2=e13-p*e12-p2*a1,bb1=p*e23-p3*e22-p4*a1*e12,bb0=p2*e33-p6*a1*e22;
 I dd3=e14-2*p2*e12,dd2=e24-p4*(sq(e12)+2*e22),dd1=e34-2*p6*e12*e22,dd0=e44-p8*sq(e22);
 A L(x.L,I(1));a=A(aa1)*L+A(aa0);b=(A(bb2)*L+A(bb1))*L+A(bb0);d=((A(dd3)*L+A(dd2))*L+A(dd1))*L+A(dd0);
 ac={aa0,aa1};bc={bb0,bb1,bb2};dc={dd0,dd1,dd2,dd3};
 c[4]=-sq(sq(I(1)-p));c[3]=aa1*dd2+aa0*dd3-2*bb2*bb1;c[2]=aa1*dd1+aa0*dd2-sq(bb1)-2*bb2*bb0;c[1]=aa1*dd0+aa0*dd1-2*bb1*bb0;c[0]=aa0*dd0-sq(bb0);
 // No cancellation between leading terms of the two-by-two determinant.
 P=A(c[4]);for(int k=3;k>=0;k--)P=P*L+A(c[k]);
 l=x.L.l>=1?L:A(1);A w=A(1)/l;
 if(x.L.l>=1){an=A(ac[0])*w+A(ac[1]);bn=(A(bc[0])*w+A(bc[1]))*w+A(bc[2]);dn0=((A(dc[0])*w+A(dc[1]))*w+A(dc[2]))*w+A(dc[3]);Pn=A(c[0]);for(int k=1;k<=4;k++)Pn=Pn*w+A(c[k]);}else{an=a;bn=b;dn0=d;Pn=P;}
 I p5=p4*p,p7=p6*p,p9=p8*p;
 uc={p5*(e44-p6*a1*e33),p5*(e34-p3*e33-p5*a1*e23),p5*(e24-p2*e23-p4*a1*e13),p5*(e14-p*e13-p3*a1)};
 I a5=1+(R-p)*p4;
 I e15=e14+a5,e25=e24+e14*a5,e35=e34+e24*a5,e45=e44+e34*a5,e55=e44*a5;
 // p times C6 - p^5 A3 A4, with identically cancelled degree-five term.
 vc={p*(e55-p5*p4*e22*p3*e33),p*(p*e45-p5*(p2*e12*p3*e33+p4*e22*p2*e23)),p*(p2*e35-p5*(p3*e33+p4*e12*e23+p5*e22*e13)),p*(p3*e25-p5*(p2*e23+p3*e12*e13+p4*e22)),p*(p4*e15-p5*(p*e13+p2*e12))};
 for(int k=0;k<6;k++){nc[k]=0;for(int j=0;j<2;j++)if(k>=j&&k-j<5)nc[k]=nc[k]+ac[j]*vc[k-j];for(int j=0;j<3;j++)if(k>=j&&k-j<4)nc[k]=nc[k]-bc[j]*uc[k-j];}nc[5]=-p5*sq(sq(I(1)-p))*(p+2);
 // Evaluate low powers of L and reciprocal powers separately, avoiding repeated-L dependencies.
 auto eval=[&](auto v,int div){A z=0;for(int k=(int)v.size()-1;k>=div;k--)z=z*L+A(v[k]);if(div){A t=A(v[0]);for(int k=1;k<div;k++)t=t*w+A(v[k]);z=z+t*w;}return z;};
 int sc=x.L.l>=1?1:0;un=eval(uc,sc);vn=eval(vc,2*sc);nn=eval(nc,3*sc);

 }
};
struct Data{
 int M; I p,R,L; vector<I> pw; vector<A> a,An,Cn; I lam,C; vector<I> cc; A e12,e22,e13,e23,e33,e14,e24,e34,e44,ar,br,dr,j0,A2p,A3p;
 Data(Box b,int m):M(m),p(b.p),R(b.R),L(b.L),pw((m+7)*(m+7)+1),a(5),An(6),Cn(2*m+2),cc(m+7){
  pw[0]=1;for(int k=1;k<(int)pw.size();k++)pw[k]=pw[k-1]*p;
  A x(L,I(1));for(int j=1;j<=4;j++)a[j]=A(1+(R-p)*pw[j-1]);
  e12=a[1]+a[2];e22=a[1]*a[2];e13=e12+a[3];e23=e22+e12*a[3];e33=e22*a[3];e14=e13+a[4];e24=e23+e13*a[4];e34=e33+e23*a[4];e44=e33*a[4];
  An[1]=1;An[2]=x+A(pw[3])*a[1];An[3]=sq(x)+A(pw[2])*e12*x+A(pw[4])*e22;
  An[4]=((x+A(p)*e13)*x+A(pw[2])*e23)*x+A(pw[3])*e33;
  An[5]=(((x+e14)*x+e24)*x+e34)*x+e44;Cn[5]=An[5];
  for(int n=6;n<(int)Cn.size();n++){A v=1;for(int j=0;j<n-1;j++)v=v*(A(1+(R-p)*pw[j])+x*A(pw[n-5]));Cn[n]=v;}
  // cancellation-free first two shifted Schur entries after eliminating h1=1
  ar=x*(e12-A(2*p)*a[1])+A(pw[2])*(e22-A(pw[2])*sq(a[1]));
  br=(x*(e13-A(p)*e12-A(pw[2])*a[1])+A(p)*e23-A(pw[3])*e22-A(pw[4])*a[1]*e12)*x+A(pw[2])*e33-A(pw[6])*a[1]*e22;
  dr=((x*(e14-A(2*pw[2])*e12)+e24-A(pw[4])*(sq(e12)+A(2)*e22))*x+e34-A(2*pw[6])*e12*e22)*x+e44-A(pw[8])*sq(e22);
  A2p=x+A(pw[3])*(a[1]-A(R*p));A3p=An[3]-A(R*pw[4])*An[2];
  A j3=e13-A(2*p)*e12+A(pw[2])*a[1];
  A j2=A(p)*e23+A(pw[3])*(a[1]*e13-sq(e12)-A(2)*e22)-A(R*pw[4])*j3;
  A j1=A(pw[2])*e33+A(pw[4])*a[1]*e23-A(2*pw[5])*e12*e22-A(R*pw[3])*(A(pw[2])*e23-A(2*pw[4])*e22-A(2*pw[5])*a[1]*e12+A(3*pw[6])*sq(a[1]));
  A jc=A(pw[5])*a[1]*e33-A(pw[7])*sq(e22)-A(R*pw[3])*(A(pw[3])*e33-A(2*pw[7])*a[1]*e22+A(pw[9])*sq(a[1])*a[1]);
  j0=((j3*x+j2)*x+j1)*x+jc; // (A2' A4' - A3'^2)/p
  lam=1;C=1;for(int j=0;j<30;j++){lam=lam*(1+(R-p)*pw[j]);C=C*(1-pw[2*(j+1)]);}
  lam=lam*inflate(I(1),(I(3)*pw[30]).h);C=C*I(dn(1-(I(2)*pw[62]).h),1);
  I den=1;cc[0]=1;for(int k=1;k<(int)cc.size();k++){den=den*(1-pw[2*k]);cc[k]=pw[k*k]/den;}
 }
 I powi(int k){return k>=0?pw[k]:I(1)/pw[-k];}
 A H(int s,int i,int j){int n=s+i+j,k=(i-j)*(i-j);assert(n>=1);if(n<=5)return A(powi(k-(5-n)*(n-1)))*An[n];return A(pw[k])*Cn[n];}
 I gaussian(int i,int j){return pw[(i-j)*(i-j)];}
 I scdiff(int i,int j){ // retained original indices are < M; tail starts at M
   I u=0;for(int k=M;k<M+5;k++)u=u+cc[k-i]*cc[k-j];return -C*(u+I(0,(I(8)*pw[72]).h));
 }
 double err(bool der=false){int c=der?100:3000;return (I(c*(2*M+3))*pw[2*M-5]+I(1e22)*pw[(M-2)*(M-2)]).h;}
 AM shifted(){int N=M-1;AM out(N,vector<A>(N));vector<A>b(M);for(int i=3;i<M;i++)b[i]=H(1,0,i);
 // Retain original coordinate 2 at index 0 and coordinate 1 at index 1.
 auto orig=[](int i){return i==0?2:i==1?1:i+1;};
 for(int i=0;i<N;i++)for(int j=0;j<=i;j++){int u=orig(i),v=orig(j);A y;if(i==0&&j==0)y=dr;else if(i==1&&j==1)y=ar;else if(i==1&&j==0)y=br;else if(v==1){if(u==3)y=A(pw[5])*(An[5]-An[2]*An[4]);else y=A(pw[1+(u-1)*(u-1)])*(Cn[u+2]-A(pw[2*u-3])*An[2]*Cn[u+1]);}else if(v==2){if(u==3)y=A(p)*(Cn[6]-A(pw[5])*An[3]*An[4]);else y=A(pw[(u-2)*(u-2)])*(Cn[u+3]-A(pw[4*u-4])*An[3]*Cn[u+1]);}else y=H(1,u,v)-b[u]*b[v];out[i][j]=out[j][i]=y;}
 return out;}
 AM unshifted(){int N=M-2;AM out(N,vector<A>(N));vector<A>b(M),bdiv(M),cdiv(M);
 // b_j/p and c_j/p^3, for j>=3, have no negative powers of p. c_2=A3p.
 bdiv[2]=An[2];b[2]=A(p)*bdiv[2];
 for(int j=3;j<M;j++){
   if(j<=5)bdiv[j]=A(pw[j*j-(5-j)*(j-1)-1])*An[j];else bdiv[j]=A(pw[j*j-1])*Cn[j];
   b[j]=A(p)*bdiv[j];cdiv[j]=H(0,1,j)-A(R)*b[j];
 }
 if(A2p.x.l<=0)return {};
 for(int i=0;i<N;i++)for(int j=0;j<=i;j++){
   int u=i+2,v=j+2;A y;
   if(i==0&&j==0)y=j0/A2p;
   else if(j==0)y=A(p)*H(0,u,2)-A(R)*b[u]*b[2]-A(p)*cdiv[u]*A3p/A2p;
   else y=H(0,u,v)-A(R*p)*bdiv[u]*bdiv[v]-A(pw[3])*cdiv[u]*cdiv[v]/A2p;
   out[i][j]=out[j][i]=y;
 }return out;}
 int orig(bool s,int i){return s?(i==0?2:i==1?1:i+1):i+2;}
 I scale(bool s,int i){return (s?i==1:i==0)?p:I(1);}
 AM schur(AM a,bool s){int N=a.size();for(int i=0;i<N;i++)for(int j=0;j<=i;j++){I b=lam*scdiff(orig(s,i),orig(s,j))*scale(s,i)*scale(s,j);a[i][j]=a[j][i]=a[i][j]+A(b);}return a;}
 IM compare(const AM&a,bool s,double eta=0){int N=a.size();IM b(N,vector<I>(N));double rr=err();for(int i=0;i<N;i++)for(int j=0;j<=i;j++){int u=orig(s,i),v=orig(s,j);I S=(gaussian(u,v)+scdiff(u,v))*scale(s,i)*scale(s,j);I x=a[i][j].x-I(eta)*lam*S;double e=(I(comparisonFactor())*I(rr)*I(S.mag())).h;b[i][j]=b[j][i]=inflate(x,e);}return b;}
};
// Descending symmetric elimination, retaining coordinate 0; exact interval pivots.
bool eliminate(IM &m,I &f){int N=m.size();if(!N)return false;for(int k=N-1;k>=1;k--){I a=m[k][k];if(a.l<=0)return false;vector<I> r(k);for(int i=0;i<k;i++)r[i]=m[i][k]/a;for(int i=0;i<k;i++){m[i][i]=m[i][i]-sq(m[i][k])/a;for(int j=0;j<i;j++)m[i][j]=m[j][i]=m[i][j]-r[i]*m[j][k];}}f=m[0][0];return true;}
template<class X> X value(A a){if constexpr(is_same_v<X,I>)return a.x;else return a;}
template<class X> I scalar(X a){if constexpr(is_same_v<X,I>)return a;else return a.x;}
// Finite comparison after eliminating head coordinate 1, with exact cancellation of raw
// principal determinant and first-tail cross numerator. For L>=1 the retained scalar
// is divided by L^3 and the cross rows by L^2 (tail unchanged).
template<class X> bool reduce(Data& d,AM&raw,Head&h,vector<vector<X>>&z,vector<X>&u,X&aa,X&bb,double eta=0,bool exact=false){
 int N=raw.size();vector<vector<X>> m(N,vector<X>(N)),dc=m;X l=value<X>(h.l),l2=sq(l),l3=l*l2;
 for(int i=0;i<N;i++)for(int j=0;j<=i;j++){int a=d.orig(true,i),b=d.orig(true,j);I D=d.scale(true,i)*d.scale(true,j);I s=d.scdiff(a,b);I g=(d.gaussian(a,b)+s)*D;I v=d.lam*(s*D-I(eta)*g);if(!exact)v=inflate(v,(I(comparisonFactor())*I(d.err())*I(g.mag())).h);dc[i][j]=dc[j][i]=value<X>(A(v));m[i][j]=m[j][i]=value<X>(raw[i][j])+dc[i][j];}
 X ca=dc[1][1]/l,cb=dc[0][1]/l2,cd=dc[0][0]/l3;X an=value<X>(h.an),bn=value<X>(h.bn),dn=value<X>(h.dn0),Pn=value<X>(h.Pn);aa=an+ca;bb=bn+cb;
 if(scalar(aa).l<=0)return false;z.assign(N-1,vector<X>(N-1));u.resize(N);z[0][0]=(Pn+an*cd+dn*ca-value<X>(A(2))*bn*cb+ca*cd-sq(cb))/aa;
 for(int i=2;i<N;i++){
   X un=i==2?value<X>(h.un):value<X>(raw[i][1])/l;
   X vn=i==2?value<X>(h.vn):value<X>(raw[i][0])/l2;
   X du=dc[i][1]/l,dv=dc[i][0]/l2;u[i]=un+du;
   X nn=i==2?value<X>(h.nn):an*vn-bn*un;
   X cross=(nn+an*dv+ca*vn+ca*dv-bn*du-cb*un-cb*du)/aa;
   z[i-1][0]=z[0][i-1]=cross;
   for(int j=2;j<=i;j++)z[i-1][j-1]=z[j-1][i-1]=m[i][j]-l*u[i]*u[j]/aa;
 }
 return true;
}
template<class X> bool elim_reduced(vector<vector<X>>& z,X l,X&f,vector<vector<I>>*ratios=nullptr){
 int N=z.size();if(ratios)ratios->resize(N);for(int k=N-1;k>=1;k--){X a=z[k][k];if(scalar(a).l<=0)return false;vector<X>r(k);if(ratios)(*ratios)[k].resize(k);for(int i=0;i<k;i++){r[i]=z[i][k]/a;if(ratios)(*ratios)[k][i]=scalar(r[i]);}z[0][0]=z[0][0]-l*sq(z[0][k])/a;for(int i=1;i<k;i++){z[i][i]=z[i][i]-sq(z[i][k])/a;z[i][0]=z[0][i]=z[i][0]-r[i]*z[0][k];for(int j=1;j<i;j++)z[i][j]=z[j][i]=z[i][j]-r[i]*z[j][k];}}f=z[0][0];return true;
}
int classify(Box b){
 Head h(b);if(h.Pn.x.h<0)return 2;
 Data d(b,12);AM raw=d.shifted();IM z;vector<I>u;I aa,bb,f;
 if(!reduce(d,raw,h,z,u,aa,bb)||!elim_reduced(z,h.l.x,f))return 0;
 int typ=0;if(f.h<0)return 2;if(f.l>0)typ=1;
 if(!typ){
   double eta=.05;IM co;I unused;if(!reduce(d,raw,h,co,u,aa,bb,eta)||!elim_reduced(co,h.l.x,unused))return 0;
   Data e(b,16);AM a=e.shifted();double Lnorm=0;for(auto &row:a){I v=0;for(auto x:row)v=v+I(x.d.mag());Lnorm=max(Lnorm,v.h);}Lnorm=(I(Lnorm)+I(e.err(true))).h;
   AM ex;vector<A> ue;A ae,be,ff;vector<vector<I>>ratios;
   if(!reduce(e,a,h,ex,ue,ae,be,0,true)||!elim_reduced(ex,h.l,ff,&ratios))return 0;
   // Reconstruct the minimizer in the original, scaled (one-pivot) coordinates.
   I l=h.l.x,l2=sq(l);vector<I>x(ex.size());x[0]=1;I n2=1;
   for(int k=1;k<(int)x.size();k++){x[k]=-l2*ratios[k][0];for(int i=1;i<k;i++)x[k]=x[k]-ratios[k][i]*x[i];n2=n2+sq(x[k]);}
   I x1=-l*be.x/ae.x;for(int k=1;k<(int)x.size();k++)x1=x1-ue[k+1].x*x[k]/ae.x;n2=n2+sq(x1);
   I delta=(b.p.h<=.0625&&b.L.l>=1)?I(.125):I(eta)*I(wide?.66:.75)*I(wide?.45:.5)*I(b.p.l)*I(b.p.l);double rr=e.err(),rd=e.err(true);I t=I(rr)/I(delta.l);
   double er=(I(normFactor())*n2*(I(Lnorm)*(I(2)*t+sq(t))+I(rd))).h;
   I n=I(normFactor())*n2*sq(I(1)+t);double ferror=(I(rr)*n).h;
   I deriv=h.l.x*sq(h.l.x)*ff.d+I(3)*sq(h.l.x)*h.l.d*ff.x;
   I atzero=h.l.x*sq(h.l.x)*ff.d+I(3)*h.l.d*I(0,ferror)/h.l.x;
   if(!(min(deriv.h,atzero.h)<-er))return 0;typ=3;
 }
 auto U=d.unshifted();if(U.empty())return 0;auto SU=d.schur(U,false);auto CU=d.compare(SU,false);I z0;if(!eliminate(CU,z0)||z0.l<=0)return 0;return typ;
}
bool permanent(Box b){return Head(b).Pn.x.h<0;}
void split(Box b,vector<Box>&todo,bool perm){double wp=(b.p.h-b.p.l)/(b.p.l+.02)*2,wr=(b.R.h-b.R.l)/(1+b.R.l),wL=perm?0:(b.L.h-b.L.l)/(b.L.l+.01);int k=wp>=wr&&wp>=wL?0:wr>=wL?1:2;Box a=b,c=b;I* u=k==0?&a.p:k==1?&a.R:&a.L;I*v=k==0?&c.p:k==1?&c.R:&c.L;double mid=(u->l+u->h)/2;assert(mid>u->l&&mid<u->h);u->h=mid;v->l=mid;a.depth=c.depth=b.depth+1;todo.push_back(c);todo.push_back(a);}
int main(int argc,char**argv){static_assert(numeric_limits<double>::is_iec559);assert(fegetround()==FE_TONEAREST);double p0=argc>1?atof(argv[1]):.125,p1=argc>2?atof(argv[2]):.2,R0=argc>3?atof(argv[3]):0,R1=argc>4?atof(argv[4]):1,L0=argc>5?atof(argv[5]):0,L1=argc>6?atof(argv[6]):40;assert(argc==7&&p0<=p1&&R0<=R1&&L0<L1);wide=p1>up(.2);assert(p0>=0&&(p0>=.0625||(p1<=.0625&&L0>=1))&&p1<=.25&&R0>=0&&R1<=1&&L0>=0&&L1<=40);vector<Box>todo;todo.push_back({I(p0,p1),I(R0,R1),I(40)});long perm=0;int maxd=0;while(!todo.empty()){auto b=todo.back();todo.pop_back();if(permanent(b)){++perm;continue;}split(b,todo,true);if(b.depth>50){cerr<<"permanent fail"<<endl;return 1;}}cout<<"permanent boxes "<<perm<<endl;
 // Initial L bands reduce excessive low-scale bisection.
 double l=L0;if(l==0){double h=min(L1,1./4096);todo.push_back({I(p0,p1),I(R0,R1),I(0,h)});l=h;}while(l<L1){double h=min(L1,2*l);todo.push_back({I(p0,p1),I(R0,R1),I(l,h)});l=h;}long cnt[4]={};long tries=0;while(!todo.empty()){auto b=todo.back();todo.pop_back();int c=classify(b);++tries;if(c){++cnt[c];maxd=max(maxd,b.depth);}else{split(b,todo,false);if(b.depth>65){cerr<<"FAIL depth "<<b.depth<<" p "<<b.p.l<<","<<b.p.h<<" R "<<b.R.l<<","<<b.R.h<<" L "<<b.L.l<<","<<b.L.h<<endl;return 2;}}if(tries%10000==0)cout<<"tries "<<tries<<" pos "<<cnt[1]<<" neg "<<cnt[2]<<" deriv "<<cnt[3]<<" todo "<<todo.size()<<" maxdepth "<<maxd<<" p "<<b.p.l<<" R "<<b.R.l<<" L "<<b.L.l<<endl;}
 cout<<"PASS continuous frontier boxes "<<cnt[1]<<" "<<cnt[2]<<" "<<cnt[3]<<" maxdepth "<<maxd<<" total tries "<<tries<<endl;
}
