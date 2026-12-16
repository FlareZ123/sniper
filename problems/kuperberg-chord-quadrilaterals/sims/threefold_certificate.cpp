#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <limits>
#include <stdexcept>
#include <vector>
#include <chrono>
#include <csignal>
#include <fstream>
#include <string>
#include <cstring>
using namespace std;
using i64=int64_t;using i128=__int128_t;
constexpr i64 S=1LL<<36;
constexpr i64 LIM=1LL<<60;
struct Fail{};
i64 floorq(i128 a,i128 b){if(b<=0)throw Fail();i128 q=a/b,r=a%b;if(r<0)--q;if(q < -LIM || q>LIM)throw Fail();return (i64)q;}
i64 ceilq(i128 a,i128 b){return -floorq(-a,b);}
struct I{
 i64 l,h;
 I():l(0),h(0){} explicit I(i64 a):l(a*S),h(a*S){} I(i64 a,i64 b):l(a),h(b){if(l>h||l< -LIM||h>LIM)throw Fail();}
 static I rat(i64 a,i64 b){return I(floorq((i128)a*S,b),ceilq((i128)a*S,b));}
 static I raw(i64 a){return I(a,a);} double mid()const{return ((double)l+(double)h)/(2*S);} double wid()const{return (double)(h-l)/S;}
};
I operator+(I a,I b){return I(a.l+b.l,a.h+b.h);} I operator-(I a){return I(-a.h,-a.l);} I operator-(I a,I b){return a+-b;}
I operator*(I a,I b){if((a.l==0&&a.h==0)||(b.l==0&&b.h==0))return I(0);if(a.l==S&&a.h==S)return b;if(b.l==S&&b.h==S)return a;i128 p=(i128)a.l*b.l,q=(i128)a.l*b.h,r=(i128)a.h*b.l,s=(i128)a.h*b.h;return I(floorq(min(min(p,q),min(r,s)),S),ceilq(max(max(p,q),max(r,s)),S));}
I inv(I a){if(a.l>0)return I(floorq((i128)S*S,a.h),ceilq((i128)S*S,a.l));if(a.h<0)return -inv(-a);throw Fail();}
I operator/(I a,I b){return a*inv(b);} I pos(I a){return I(max((i64)0,a.l),max((i64)0,a.h));} I absval(I a){return I(a.l>=0?a.l:a.h<=0?-a.h:0,max(abs(a.l),abs(a.h)));}
I sq(I a){return absval(a)*absval(a);} // nonnegative exact interval
I hull(I a,I b){return I(min(a.l,b.l),max(a.h,b.h));}
struct D{I v;array<I,4> g;D():v(){} explicit D(I a):v(a){} explicit D(i64 a):v(a){} static D rat(i64 a,i64 b){return D(I::rat(a,b));} static D var(I x,int j){D d(x);d.g[j]=I(1);return d;}};
D operator+(D a,D b){D c(a.v+b.v);for(int i=0;i<4;i++)c.g[i]=a.g[i]+b.g[i];return c;}D operator-(D a){D c(-a.v);for(int i=0;i<4;i++)c.g[i]=-a.g[i];return c;} D operator-(D a,D b){return a+-b;}
D operator*(D a,D b){D c(a.v*b.v);for(int i=0;i<4;i++)c.g[i]=a.g[i]*b.v+a.v*b.g[i];return c;}
D operator/(D a,D b){I ib=inv(b.v);D c(a.v*ib);for(int i=0;i<4;i++)c.g[i]=(a.g[i]-c.v*b.g[i])*ib;return c;}
D pos(D a){if(a.v.l>=0)return a;if(a.v.h<=0)return D(0);D c(pos(a.v));for(int i=0;i<4;i++)c.g[i]=hull(I(0),a.g[i]);return c;}
D absval(D a){if(a.v.l>=0)return a;if(a.v.h<=0)return -a;D c(absval(a.v));for(int i=0;i<4;i++)c.g[i]=hull(a.g[i],-a.g[i]);return c;}
D sq(D a){D c(sq(a.v));for(int i=0;i<4;i++)c.g[i]=I(2)*a.v*a.g[i];return c;}
I val(I a){return a;}I val(D a){return a.v;}
template<class T> struct V{T x,y;};
template<class T> V<T> operator+(V<T>a,V<T>b){return {a.x+b.x,a.y+b.y};}
template<class T> V<T> operator-(V<T>a,V<T>b){return {a.x-b.x,a.y-b.y};}
template<class T> V<T> operator-(V<T>a){return {-a.x,-a.y};}
template<class T> V<T> operator*(T a,V<T>b){return {a*b.x,a*b.y};}
template<class T> T det(V<T>a,V<T>b){return a.x*b.y-a.y*b.x;}
template<class T> T dot(V<T>a,V<T>b){return a.x*b.x+a.y*b.y;}
template<class T> T norm2(V<T>a){return sq(a.x)+sq(a.y);}
template<class T> V<T> rot(V<T>a){return {-T::rat(1,2)*a.x-a.y,T::rat(3,4)*a.x-T::rat(1,2)*a.y};}
struct P{double x,y;}; P operator+(P a,P b){return {a.x+b.x,a.y+b.y};}P operator-(P a,P b){return {a.x-b.x,a.y-b.y};}P operator*(double a,P b){return {a*b.x,a*b.y};} double det(P a,P b){return a.x*b.y-a.y*b.x;}double dot(P a,P b){return a.x*b.x+a.y*b.y;} P mid(V<I>a){return {a.x.mid(),a.y.mid()};}
using Box=array<I,4>;
template<class T> struct Data{T X,Y;array<V<T>,30> n;array<V<T>,12> a;array<T,12> h;T H1,H2;};
template<class T> Data<T> data(array<T,4> v){
 T x=v[0],y=v[1],u=v[2],w=v[3],t=x-T::rat(1,2);
 Data<T>d;d.X=x;d.Y=y;d.H1=x+T::rat(1,2)*y+u*t*(T(2)*x+y);d.H2=x-T::rat(1,2)*y+w*t*(T(2)*x-y);
 array<V<T>,5> bases={V<T>{T(1),T(0)},V<T>{x,T::rat(3,4)*y},V<T>{T(1)+y,-t},V<T>{T(1)-y,t},V<T>{-y,T(1)+x}};
 for(int j=0;j<5;j++){auto a=bases[j];for(int k=0;k<3;k++){d.n[6*j+2*k]=a;d.n[6*j+2*k+1]=-a;a=rot(a);}}
 for(int k=0;k<3;k++){
  d.a[k]=d.n[12+2*k];d.h[k]=d.H1;d.a[3+k]=d.n[18+2*k];d.h[3+k]=d.H2;
  d.a[6+k]=d.n[2*k];d.h[6+k]=x;d.a[9+k]=d.n[2*k+1];d.h[9+k]=T(1);
 }
 return d;
}
// Exact symbolic affine normal coefficients (denominator CS) and their determinant polynomials.
// This avoids dependency inflation when the same x,y occur in several rotated normals.
constexpr i64 CS=256;
i64 nc[30][2][3],dc[30][30][6];
void initpoly(){
 i64 base[5][2][3]={{{CS,0,0},{0,0,0}},{{0,CS,0},{0,0,3*CS/4}},{{CS,0,CS},{CS/2,-CS,0}},{{CS,0,-CS},{-CS/2,CS,0}},{{0,0,-CS},{CS,CS,0}}};
 for(int j=0;j<5;j++){
  i64 a[3],b[3];for(int i=0;i<3;i++){a[i]=base[j][0][i];b[i]=base[j][1][i];}
  for(int k=0;k<3;k++){
   int z=6*j+2*k;for(int i=0;i<3;i++){nc[z][0][i]=a[i];nc[z][1][i]=b[i];nc[z+1][0][i]=-a[i];nc[z+1][1][i]=-b[i];}
   for(int i=0;i<3;i++){i64 na=-2*a[i]-4*b[i],nb=3*a[i]-2*b[i];if(na%4||nb%4)throw Fail();a[i]=na/4;b[i]=nb/4;}
  }
 }
 int idx[3][3]={{0,1,2},{1,3,4},{2,4,5}};
 for(int i=0;i<30;i++)for(int j=0;j<30;j++)for(int a=0;a<3;a++)for(int b=0;b<3;b++)dc[i][j][idx[a][b]]+=nc[i][0][a]*nc[j][1][b]-nc[i][1][a]*nc[j][0][b];
}
int baseid(int i){if(i<0)return -1;if(i<3)return 12+2*i;if(i<6)return 18+2*(i-3);if(i<9)return 2*(i-6);if(i<12)return 2*(i-9)+1;throw Fail();}
I polynomial(const i64*c,I x,I y){
 // The coefficients are dyadic. Centered expansion is an exact algebraic identity.
 I a[6];for(int i=0;i<6;i++)a[i]=I::rat(c[i],CS*CS);
 I mx=I::raw((x.l+x.h)/2),my=I::raw((y.l+y.h)/2),dx=x-mx,dy=y-my;
 I m=a[0]+a[1]*mx+a[2]*my+a[3]*sq(mx)+a[4]*mx*my+a[5]*sq(my);
 return m+(a[1]+I(2)*a[3]*mx+a[4]*my)*dx+(a[2]+a[4]*mx+I(2)*a[5]*my)*dy+a[3]*sq(dx)+a[4]*dx*dy+a[5]*sq(dy);
}
D polynomial(const i64*c,D x,D y){
 D r(polynomial(c,x.v,y.v));I a=I::rat(c[1],CS*CS)+I::rat(2*c[3],CS*CS)*x.v+I::rat(c[4],CS*CS)*y.v,b=I::rat(c[2],CS*CS)+I::rat(c[4],CS*CS)*x.v+I::rat(2*c[5],CS*CS)*y.v;
 for(int i=0;i<4;i++)r.g[i]=a*x.g[i]+b*y.g[i];return r;
}
template<class T> T detid(const Data<T>&d,int i,int j){if(i<0||j<0)return T(0);if(i>=30||j>=30)throw Fail();return polynomial(dc[i][j],d.X,d.Y);}
template<class T> V<T> affres(const Data<T>&d,int j,int a,int b,T l,T m){
 V<T> r;for(int k=0;k<2;k++){
  T c[3];for(int z=0;z<3;z++)c[z]=T::rat(nc[j][k][z],CS)-l*T::rat(a<0?0:nc[a][k][z],CS)-m*T::rat(b<0?0:nc[b][k][z],CS);
  T q=c[0]+c[1]*d.X+c[2]*d.Y;if(k==0)r.x=q;else r.y=q;
 }return r;
}
template<class T> V<T> cov(const Data<T>& d,int i){if(i<0)return {T(0),T(0)};if(i>=12)throw Fail();return d.a[i];}
template<class T> T sup(const Data<T>&d,int i){if(i<0)return T(0);if(i>=12)throw Fail();return d.h[i];}
int direct(int j){if(j<6)return j%2?9+j/2:6+j/2;if(j>=12&&j<18&&!(j%2))return (j-12)/2;if(j>=18&&j<24&&!(j%2))return 3+(j-18)/2;return -1;}
struct Plan{int a=-1,b=-1;I lam,mu,L;bool fixed=true;};
struct Pattern{array<int,4> j{};array<Plan,4> pl{};};
struct Proposal{array<P,30> n;array<double,30> h;array<Plan,30> plan;array<P,12> a;array<double,12> b;};
double mdot(P a,P b){return a.x*b.x+(4.0/3)*a.y*b.y;}
double mnorm(P a){return sqrt(max(0.,mdot(a,a)));}
I coef(double z){return I::raw((i64)(max(0.,min(isfinite(z)?z:0.,64.))*S));}
I length(double z){return I::raw(max((i64)1,(i64)(max(1e-7,min(isfinite(z)?z:1.,64.))*S)));}
Proposal propose(const Data<I>& d){
 Proposal p;for(int j=0;j<30;j++)p.n[j]=mid(d.n[j]);for(int i=0;i<12;i++){p.a[i]=mid(d.a[i]);p.b[i]=d.h[i].mid();}
 for(int j=0;j<30;j++){
  P n=p.n[j];double N=mdot(n,n),best=sqrt(max(0.,N));Plan plan{-1,-1,I(0),I(0),length(best),true};
  // Single half-plane dual over the ellipse. The numerical minimizer proposes
  // a nonnegative rational multiplier; exact proof uses AM-GM, never floating point.
  for(int i=0;i<12;i++){
   P a=p.a[i];double M=mdot(a,a),W=mdot(n,a),h=p.b[i];if(M<=0||h<0||W<=h*sqrt(N)||M<=h*h)continue;
   double dd=max(0.,N-W*W/M),l=max(0.,(W-h*sqrt(M*dd/(M-h*h)))/M);I lc=coef(l);l=lc.mid();double R=mnorm(n-l*a),z=l*h+R;
   if(z<best){best=z;plan={i,-1,lc,I(0),length(R),true};}
  }
  // Two half-plane conic certificates. Nonnegative coefficients are checked exactly on each box.
  for(int i=0;i<12;i++)for(int k=i+1;k<12;k++){
   P a=p.a[i],b=p.a[k];double den=det(a,b);if(abs(den)<1e-12)continue;double l=det(n,b)/den,m=det(a,n)/den;if(l<0||m<0)continue;double z=l*p.b[i]+m*p.b[k];
   if(z<best){best=z;plan={i,k,coef(l),coef(m),length(1e-6),false};}
  }
  p.h[j]=best;p.plan[j]=plan;
 }
 return p;
}
Pattern bestpat(const Proposal&p){
 array<int,30> ord;for(int j=0;j<30;j++)ord[j]=j;
 auto angle=[&](int j){double z=atan2(p.n[j].y/0.86602540378443864676,p.n[j].x);return z<0?z+2*acos(-1.):z;};
 sort(ord.begin(),ord.end(),[&](int i,int j){return angle(i)<angle(j);});
 double G[30][30];for(int i=0;i<30;i++)for(int j=0;j<30;j++){
  int a=ord[i],b=ord[j];double den=det(p.n[a],p.n[b]);if(den<=1e-9){G[i][j]=1e100;continue;}
  double h=p.h[a],k=p.h[b];G[i][j]=(2*h*k-(h*h/dot(p.n[a],p.n[a])+k*k/dot(p.n[b],p.n[b]))*dot(p.n[a],p.n[b]))/(2*den);
 }
 double best=1e100;Pattern out;
 for(int i=0;i<30;i++){
  if(angle(ord[i])>=2*acos(-1.)/3+1e-9)break;
  double g[30];int prev[30];for(int j=0;j<30;j++){g[j]=1e100;prev[j]=-1;}
  for(int j=i+2;j<30;j++)for(int k=i+1;k<j;k++){double z=G[i][k]+G[k][j];if(z<g[j]){g[j]=z;prev[j]=k;}}
  for(int j=i+3;j<30;j++)for(int k=i+2;k<j;k++)if(prev[k]>=0){double z=g[k]+G[k][j]+G[j][i];if(z<best){best=z;out.j={ord[i],ord[prev[k]],ord[k],ord[j]};}}
 }
 if(best>1e90)throw Fail();for(int k=0;k<4;k++)out.pl[k]=p.plan[out.j[k]];return out;
}
// Any nonnegative fixed multipliers give a valid support upper function.
// ||r||_* <= (||r||_*^2 + L^2)/(2L), for arbitrary L>0.
template<class T> T residual(V<T> r,T L){return (sq(r.x)+T::rat(4,3)*sq(r.y)+sq(L))/(T(2)*L);}
template<class T> T dual(const Data<T>&d,int j,const Plan&p){
 int a=baseid(p.a),b=baseid(p.b);
 if(!p.fixed){T den=detid(d,a,b);T l=detid(d,j,b)/den,m=detid(d,a,j)/den;if(val(l).l<0||val(m).l<0)throw Fail();return l*sup(d,p.a)+m*sup(d,p.b);}
 T l(p.lam),m(p.mu),L(p.L);if(val(l).l<0||val(m).l<0||val(L).l<=0)throw Fail();return l*sup(d,p.a)+m*sup(d,p.b)+residual(affres(d,j,a,b,l,m),L);
}
template<class T> T upper(const Data<T>&d,int j,const Plan&p){int k=direct(j);return k>=0?d.h[k]:dual(d,j,p);}
Plan adaptone(const Data<I>&d,int j,Plan p){
 if(!p.fixed)try{(void)dual(d,j,p);return p;}catch(Fail){p.fixed=true;}
 // Choose a useful positive rational L. This is purely a proposal and the AM-GM bound
 // remains valid even when the approximate choice is poor.
 auto r=affres(d,j,baseid(p.a),baseid(p.b),p.lam,p.mu);
 I rn=sq(r.x)+I::rat(4,3)*sq(r.y);double z=sqrt(max(1e-14,rn.mid()));p.L=length(z);return p;
}
Pattern adapt(const Data<I>&d,Pattern pat){for(int k=0;k<4;k++)if(direct(pat.j[k])<0)pat.pl[k]=adaptone(d,pat.j[k],pat.pl[k]);return pat;}
template<class T> T objective(const Data<T>&d,const Pattern&pat){
 array<T,4> h,den;for(int k=0;k<4;k++){h[k]=upper(d,pat.j[k],pat.pl[k]);if(val(h[k]).l<0)throw Fail();den[k]=detid(d,pat.j[k],pat.j[(k+1)%4]);if(val(den[k]).l<=0)throw Fail();}
 // Four positive directed gaps less than pi have total 2pi, so the intersection is bounded.
 // The length between adjacent support-line intersections, divided by ||n_k||,
 // is (h_prev D_next + h_next D_prev - h_k det(n_prev,n_next))/(D_prev D_next).
 T area(0);for(int k=0;k<4;k++){int a=(k+3)%4,b=(k+1)%4;T z=(h[a]*den[k]+h[b]*den[a]-h[k]*detid(d,pat.j[a],pat.j[b]))/(den[a]*den[k]);area=area+T::rat(1,2)*h[k]*pos(z);}
 return area-T::rat(5031,2500)*(d.H1+d.H2);
}
// Feasibility: ellipse and support lengths; all tests are one-sided exact interval bounds.
bool outside(const Box&b,const Data<I>&d){I x=b[0],y=b[1],t=x-I::rat(1,2);if((sq(x)+I::rat(3,4)*sq(y)).l>S)return true;
 if((sq(d.H1)-sq(I(1)+y)-I::rat(4,3)*sq(t)).l>0)return true;
 if((sq(d.H2)-sq(I(1)-y)-I::rat(4,3)*sq(t)).l>0)return true;
 return false;
}
// Two explicit chord constructions, with polynomial inequalities after clearing positive denominators.
template<class T> T simple(array<T,4> v,const Data<T>& d,int kind){
 T x=v[0],y=v[1],C=T(1)+x,B=T::rat(3,2)*y,K=T::rat(5031,2500),sum=d.H1+d.H2;
 if(kind==0)return T::rat(2,3)*(T(5)*sq(x)+T(4)*x-T(1))-K*sum;
 if(val(C-B).l<=0)throw Fail();
 T delta=T(2)*C*(T(1)-x)-T::rat(3,2)*sq(y);
 return T(2)*sq(C)*sum+T(2)*C*B*(d.H2-d.H1)+T(2)*C*x*delta-K*sum*(sq(C)-sq(B));
}
bool simplecheck(const Box& b,const Data<I>&d){
 for(int kind=0;kind<2;kind++)try{
  if(simple(b,d,kind).h<=0)return true;
  array<D,4> v;Box mb;for(int j=0;j<4;j++){v[j]=D::var(b[j],j);mb[j]=I::raw((b[j].l+b[j].h)/2);}
  D f=simple(v,data(v),kind);I ub=simple(mb,data(mb),kind);
  for(int j=0;j<4;j++)ub=ub+I::raw((f.g[j]*(b[j]-mb[j])).h);
  if(ub.h<=0)return true;
 }catch(Fail){}
 return false;
}
// A bivariate Bernstein upper polynomial in the support-budget variables.
// Its coefficients depend only on x,y; Jensen bounds the positive-part edge term.
template<class T> struct Aff{T c,u,v;};
template<class T> Aff<T> operator+(Aff<T>a,Aff<T>b){return {a.c+b.c,a.u+b.u,a.v+b.v};}
template<class T> Aff<T> operator-(Aff<T>a,Aff<T>b){return {a.c-b.c,a.u-b.u,a.v-b.v};}
template<class T> Aff<T> operator*(T a,Aff<T>b){return {a*b.c,a*b.u,a*b.v};}
template<class T> Aff<T> operator/(Aff<T>a,T b){return {a.c/b,a.u/b,a.v/b};}
template<class T> T eval(Aff<T>a,T u,T v){return a.c+u*a.u+v*a.v;}
template<class T> array<T,9> bern(array<T,4> v,const Box&b,const Pattern&pat){
 // u,v are fixed at lower ends in the base data; the two affine coefficients
 // use the exact widths of the input support intervals.
 T x=v[0],y=v[1],t=x-T::rat(1,2);v[2]=T(I::raw(b[2].l));v[3]=T(I::raw(b[3].l));auto d=data(v);
 T du=T(I::raw(b[2].h-b[2].l))*t*(T(2)*x+y),dv=T(I::raw(b[3].h-b[3].l))*t*(T(2)*x-y);
 auto hs=[&](int i)->Aff<T>{return {sup(d,i),i>=0&&i<3?du:T(0),i>=3&&i<6?dv:T(0)};};
 array<Aff<T>,4> h;array<T,4> den;
 for(int k=0;k<4;k++){
  int j=pat.j[k],dir=direct(j);
  if(dir>=0)h[k]=hs(dir);else{
   auto pl=pat.pl[k];int a=baseid(pl.a),bb=baseid(pl.b);
   T l(0),m(0),extra(0);
   if(pl.fixed){l=T(pl.lam);m=T(pl.mu);T L(pl.L);if(val(l).l<0||val(m).l<0||val(L).l<=0)throw Fail();extra=residual(affres(d,j,a,bb,l,m),L);}
   else{T z=detid(d,a,bb);l=detid(d,j,bb)/z;m=detid(d,a,j)/z;if(val(l).l<0||val(m).l<0)throw Fail();}
   h[k]=l*hs(pl.a)+m*hs(pl.b);h[k].c=h[k].c+extra;
  }
 }
 for(int k=0;k<4;k++){den[k]=detid(d,pat.j[k],pat.j[(k+1)%4]);if(val(den[k]).l<=0)throw Fail();}
 array<T,9> z{};for(int k=0;k<4;k++){
  int a=(k+3)%4,c=(k+1)%4;Aff<T> B=(den[k]*h[a]+den[a]*h[c]-detid(d,pat.j[a],pat.j[c])*h[k])/(den[a]*den[k]);
  array<T,4> H,Q;for(int i=0;i<2;i++)for(int j=0;j<2;j++){H[2*i+j]=eval(h[k],T(i),T(j));if(val(H[2*i+j]).l<0)throw Fail();Q[2*i+j]=pos(eval(B,T(i),T(j)));}
  for(int i=0;i<2;i++)for(int j=0;j<2;j++)for(int l=0;l<2;l++)for(int m=0;m<2;m++){
   int a=i+l,b=j+m;T w=T::rat(1,2*(a==1?2:1)*(b==1?2:1));z[3*a+b]=z[3*a+b]+w*H[2*i+j]*Q[2*l+m];
  }
 }
 for(int i=0;i<3;i++)for(int j=0;j<3;j++)z[3*i+j]=z[3*i+j]-T::rat(5031,2500)*(d.H1+d.H2+T::rat(i,2)*du+T::rat(j,2)*dv);
 return z;
}
bool inconsistent(const Box&b,const Data<I>&d,const Proposal&p){
 for(int j=0;j<30;j++){
  int k=direct(j);if(k<0||p.h[j]>=p.b[k]-1e-9)continue;
  try{Plan pl=adaptone(d,j,p.plan[j]);I f=dual(d,j,pl)-d.h[k];if(f.h<0)return true;
   // Centered bound is optional; the direct exact interval already prunes large regions.
   array<D,4> v;Box mb;for(int i=0;i<4;i++){v[i]=D::var(b[i],i);mb[i]=I::raw((b[i].l+b[i].h)/2);}
   auto dd=data(v);auto dm=data(mb);D F=dual(dd,j,pl)-dd.h[k];I ub=dual(dm,j,pl)-dm.h[k];for(int i=0;i<4;i++)ub=ub+I::raw((F.g[i]*(b[i]-mb[i])).h);if(ub.h<0)return true;
  }catch(Fail){}
 }
 return false;
}
struct Outcome{bool ok=false;double score=1e100;array<double,4> sens{};};
Outcome check(const Box&b,const Data<I>&d,Pattern pat,bool useAD){
 Outcome r;pat=adapt(d,pat);try{
  I f=objective(d,pat);r.score=(double)f.h/S;if(f.h<=0){r.ok=true;return r;}
  if(!useAD)return r;
  array<D,4> v;Box midb;for(int j=0;j<4;j++){v[j]=D::var(b[j],j);midb[j]=I::raw((b[j].l+b[j].h)/2);}
  D F=objective(data(v),pat);I fm=objective(data(midb),pat);I ub=fm;
  for(int j=0;j<4;j++){I delta=b[j]-midb[j];I term=F.g[j]*delta;ub=ub+I::raw(term.h);r.sens[j]=(double)term.h/S;}
  r.score=min(r.score,(double)ub.h/S);if(ub.h<=0)r.ok=true;
 }catch(Fail){}return r;
}
Outcome berncheck(const Box&b,const Data<I>&d,Pattern pat,bool useAD){
 Outcome r;pat=adapt(d,pat);try{
  auto F=bern(b,b,pat);i64 mx=-LIM;for(auto a:F)mx=max(mx,a.h);r.score=(double)mx/S;if(mx<=0){r.ok=true;return r;}if(!useAD)return r;
  array<D,4> v;Box mb;for(int j=0;j<4;j++){v[j]=D::var(b[j],j);mb[j]=I::raw((b[j].l+b[j].h)/2);}
  auto f=bern(v,b,pat);auto fm=bern(mb,b,pat);i64 upper=-LIM;
  for(int i=0;i<9;i++){
   I ub=fm[i];array<double,2> se{};for(int j=0;j<2;j++){I term=f[i].g[j]*(b[j]-mb[j]);ub=ub+I::raw(term.h);se[j]=(double)term.h/S;}
   if(ub.h>upper){upper=ub.h;r.sens[0]=se[0];r.sens[1]=se[1];}
  }
  r.score=min(r.score,(double)upper/S);if(upper<=0){r.ok=true;return r;}
  for(int i=0;i<3;i++)for(int j=0;j<3;j++){
   if(i<2)r.sens[2]=max(r.sens[2],abs((fm[3*(i+1)+j]-fm[3*i+j]).mid()));
   if(j<2)r.sens[3]=max(r.sens[3],abs((fm[3*i+j+1]-fm[3*i+j]).mid()));
  }
 }catch(Fail){}return r;
}
struct Node{Box b;Pattern pat;bool have=false;int depth=0;};
volatile sig_atomic_t interrupt_flag=0;void onint(int){interrupt_flag=1;}
struct Stats{long long nodes=0,inside=0,pruned=0,splits=0,proposals=0,simplewins=0;int deepest=0;long double coveredvol=0;};
void save(const string& path,const vector<Node>&stack,const Stats&st){if(path.empty())return;ofstream f(path+".tmp",ios::binary);uint64_t magic=0x33666f6c64636574ULL,n=stack.size();f.write((char*)&magic,sizeof magic);f.write((char*)&st,sizeof st);f.write((char*)&n,sizeof n);f.write((char*)stack.data(),n*sizeof(Node));f.close();if(!f||rename((path+".tmp").c_str(),path.c_str())!=0)throw Fail();}
bool load(const string&path,vector<Node>&stack,Stats&st){if(path.empty())return false;ifstream f(path,ios::binary);if(!f)return false;uint64_t magic=0,n=0;f.read((char*)&magic,sizeof magic);f.read((char*)&st,sizeof st);f.read((char*)&n,sizeof n);if(magic!=0x33666f6c64636574ULL||n>1000000)throw Fail();stack.resize(n);f.read((char*)stack.data(),n*sizeof(Node));if(!f)throw Fail();return true;}

int main(int argc,char**argv){
 initpoly();long long maxNodes=argc>1?atoll(argv[1]):1000000000LL;int maxDepth=argc>2?atoi(argv[2]):90;string state=argc>3?argv[3]:"";Stats st;auto &nodes=st.nodes,&inside=st.inside,&pruned=st.pruned,&splits=st.splits,&proposals=st.proposals,&simplewins=st.simplewins;auto&deepest=st.deepest;auto&coveredvol=st.coveredvol;signal(SIGINT,onint);signal(SIGTERM,onint);
 Box root={I(11*S/16,S),I(0,S),I(0,S),I(0,S)};vector<Node> stack;if(!load(state,stack,st))stack.push_back({root,{},false,0});auto start=chrono::steady_clock::now();
 while(!stack.empty()){
  if(interrupt_flag){save(state,stack,st);fprintf(stderr,"PAUSED nodes=%lld covered=%lld pruned=%lld pending=%zu volume=%.12Lf\n",nodes,inside,pruned,stack.size(),coveredvol/(5.0L/16));for(int j=0;j<4;j++)fprintf(stderr," [%.8f,%.8f]",(double)stack.back().b[j].l/S,(double)stack.back().b[j].h/S);fprintf(stderr,"\n");return 4;}
  Node node=stack.back();stack.pop_back();nodes++;deepest=max(deepest,node.depth);auto b=node.b;auto d=data(b);long double vol=1;for(auto a:b)vol*=a.wid();
 if(nodes%100000==0)fprintf(stderr,"nodes=%lld covered=%lld pruned=%lld simple=%lld pending=%zu depth=%d max=%d volume=%.12Lf sec=%.1f\n",nodes,inside,pruned,simplewins,stack.size(),node.depth,deepest,coveredvol/(5.0L/16),chrono::duration<double>(chrono::steady_clock::now()-start).count());
 if(outside(b,d)){pruned++;coveredvol+=vol;continue;}if(simplecheck(b,d)){inside++;simplewins++;coveredvol+=vol;continue;}
  Outcome r;Pattern pat=node.pat;bool ok=false;
  // Try the parent's witness first. Re-propose at this midpoint when it does not certify.
  if(node.have){r=check(b,d,pat,false);if(!r.ok)r=berncheck(b,d,pat,false);if(r.ok){inside++;coveredvol+=vol;continue;}}
  Box mb;for(int j=0;j<4;j++)mb[j]=I::raw((b[j].l+b[j].h)/2);
  try{auto p=propose(data(mb));proposals++;if(inconsistent(b,d,p)){pruned++;coveredvol+=vol;continue;}pat=bestpat(p);r=berncheck(b,d,pat,true);if(!r.ok){auto q=check(b,d,pat,true);if(q.ok||q.score<r.score)r=q;}if(r.ok){inside++;coveredvol+=vol;continue;}}
  catch(Fail){}
  if(node.have){Outcome q=berncheck(b,d,node.pat,true);if(!q.ok){auto z=check(b,d,node.pat,true);if(z.ok||z.score<q.score)q=z;}if(q.ok){inside++;coveredvol+=vol;continue;}if(q.score<r.score){r=q;pat=node.pat;}}
  if(node.depth>=maxDepth||nodes>=maxNodes){fprintf(stderr,"INCOMPLETE nodes=%lld depth=%d stack=%zu score=%.10g box",nodes,node.depth,stack.size(),r.score);for(auto a:b)fprintf(stderr," [%.12g,%.12g]",(double)a.l/S,(double)a.h/S);fprintf(stderr,"\n");return 2;}
  int k=0;double best=-1;
  // Favor the coordinate with the largest certified derivative contribution; otherwise widest normalized coordinate.
  for(int j=0;j<4;j++){double z=r.sens[j];double w=b[j].wid()*(j==0?2.5:1.);double s=z>0?z+0.02*w:w*0.25;if(s>best&&b[j].h-b[j].l>1){best=s;k=j;}}
  i64 m=(b[k].l+b[k].h)/2;if(m==b[k].l||m==b[k].h){fprintf(stderr,"UNSPLITTABLE\n");return 3;}
  Box left=b,right=b;left[k].h=m;right[k].l=m;stack.push_back({right,pat,true,node.depth+1});stack.push_back({left,pat,true,node.depth+1});splits++;
  
 }
 if(nodes!=2*splits+1||inside+pruned!=splits+1)throw Fail();save(state,stack,st);printf("PASS nodes=%lld covered=%lld pruned=%lld splits=%lld deepest=%d proposals=%lld\n",nodes,inside,pruned,splits,deepest,proposals);
}
