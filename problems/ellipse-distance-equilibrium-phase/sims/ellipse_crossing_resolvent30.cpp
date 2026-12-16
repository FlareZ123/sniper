// Rigorous interval enclosure of the critical resolvent and signed crossing.
#include <algorithm>
#include <cassert>
#include <cfenv>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <limits>
#include <vector>
using std::vector;
constexpr double inf=std::numeric_limits<double>::infinity();
double dn(double x){assert(std::isfinite(x));return std::nextafter(x,-inf);}
double up(double x){assert(std::isfinite(x));return std::nextafter(x,inf);}
struct I {double l,h; I(double x=0):l(x),h(x){} I(double x,double y):l(x),h(y){assert(x<=y&&std::isfinite(x)&&std::isfinite(y));}};
I operator+(I x,I y){return {dn(x.l+y.l),up(x.h+y.h)};}
I operator-(I x){return {-x.h,-x.l};}
I operator-(I x,I y){return x+-y;}
I operator*(I x,I y){double v[]={x.l*y.l,x.l*y.h,x.h*y.l,x.h*y.h};return {dn(*std::min_element(v,v+4)),up(*std::max_element(v,v+4))};}
I inv(I x){assert(x.l>0||x.h<0);return {dn(1/x.h),up(1/x.l)};}
I operator/(I x,I y){return x*inv(y);}
I sq(I x){if(x.l>=0)return {dn(x.l*x.l),up(x.h*x.h)};if(x.h<=0)return sq(-x);return {0,up(std::max(x.l*x.l,x.h*x.h))};}
I rt(I x){assert(x.l>0);return {dn(std::sqrt(x.l)),up(std::sqrt(x.h))};}
I hull(I x,I y){return {std::min(x.l,y.l),std::max(x.h,y.h)};}
I cap(I x,I y){return {std::max(x.l,y.l),std::min(x.h,y.h)};}
double mag(I x){return std::max(std::abs(x.l),std::abs(x.h));}
double mid(I x){return (x.l+x.h)/2;}
// Two independent first derivatives and their mixed derivative.
struct J{I v,p,q,r; J(I v=0,I p=0,I q=0,I r=0):v(v),p(p),q(q),r(r){} J(double x):v(x),p(0),q(0),r(0){}};
J operator+(J x,J y){return {x.v+y.v,x.p+y.p,x.q+y.q,x.r+y.r};}
J operator-(J x){return {-x.v,-x.p,-x.q,-x.r};}
J operator-(J x,J y){return x+-y;}
J operator*(J x,J y){return {x.v*y.v,x.p*y.v+x.v*y.p,x.q*y.v+x.v*y.q,x.r*y.v+x.p*y.q+x.q*y.p+x.v*y.r};}
J inv(J x){I v=inv(x.v),d=-sq(v),dd=I(2)*sq(v)*v;return {v,d*x.p,d*x.q,dd*x.p*x.q+d*x.r};}
J operator/(J x,J y){return x*inv(y);}
J sq(J x){return {sq(x.v),I(2)*x.v*x.p,I(2)*x.v*x.q,I(2)*(x.p*x.q+x.v*x.r)};}
J rt(J x){I v=rt(x.v),d=I(0.5)/v,dd=-I(0.25)/(x.v*v);return {v,d*x.p,d*x.q,dd*x.p*x.q+d*x.r};}
J pow32(J x){return x*rt(x);}
J hull(J x,J y){return {hull(x.v,y.v),hull(x.p,y.p),hull(x.q,y.q),hull(x.r,y.r)};}
J speed(J a,J x){return rt(sq(J(1)-sq(x))+J(4)*sq(a)*sq(x))/(J(1)+sq(x));}
J force(J a,J x){J ell=inv(sq(a)), xx=sq(x), z=a*x,A=rt(J(1)+sq(z)),B=rt(J(1)+ell*xx),X=J(1)+(J(2)*sq(a)-J(1))*xx,Y=z*(J(2)-ell+ell*xx);return (J(1)-xx)*sq(J(1)+xx)/(J(2)*A*B*(X*B+Y*A)*speed(a,x));}
J kernel_branch(J a,J x,J y,int sign){
  J aa=sq(a),C=J(1)+x*y,E=J(1)-x*y,Q=x+y,D=x-y;
  J absD=sign>0?D:-D;
  return (J(1)+sq(x))*aa/(J(2)*speed(a,x))*(Q/pow32(sq(C)+aa*sq(D))-absD/pow32(sq(E)+aa*sq(Q))+E/pow32(sq(D)+aa*sq(C))-C/pow32(sq(Q)+aa*sq(E)));
}
J kernel(J a,J x,J y){if(x.v.l>=y.v.h)return kernel_branch(a,x,y,1);if(x.v.h<=y.v.l)return kernel_branch(a,x,y,-1);return hull(kernel_branch(a,x,y,1),kernel_branch(a,x,y,-1));}
I nonneg(I x){assert(x.h>=0);return {std::max(0.,x.l),x.h};}
I sumrow(const I* row,const vector<I>& v,double h){I s;for(size_t j=0;j<v.size();j++)s=s+row[j]*v[j];return s*I(h);}
void print(const char* s,I x){printf("%s [%.17g, %.17g]\n",s,x.l,x.h);}
vector<I> solve(const vector<I>& K,const vector<I>& b,double h,I rho){int n=b.size();double M=0;for(auto u:b)M=std::max(M,mag(u));M=(I(M)/(I(1)-rho)).h;vector<I> x(n,I(-M,M));for(int it=0;it<50;it++){vector<I> y(n);for(int i=0;i<n;i++)y[i]=cap(x[i],b[i]-sumrow(&K[size_t(i)*n],x,h));x.swap(y);}return x;}
int main(int argc,char**argv){
 assert(std::fesetround(FE_TONEAREST)==0);assert(std::numeric_limits<double>::is_iec559);
 int n=argc>1?std::atoi(argv[1]):512;assert(n>=128&&(n&(n-1))==0);double h=1./n;
 // Encloses the dossier's exact decimal critical-aspect bracket by wide dyadic-rounded endpoints.
 I a(dn(2.60011967505960),up(2.60011967505963));assert(a.l>2.6-1e-6&&a.h<2.61);
 vector<I> K(size_t(n)*n),Ka(size_t(n)*n),g(n),ga(n),k1(n);I rho(0);
 for(int i=0;i<n;i++){
   I x(i*h,(i+1)*h);J gj=force(J(a,1),J(x));g[i]=gj.v;ga[i]=gj.p;
   k1[i]=-kernel_branch(J(a),J(x),J(I(1),I(1)), -1).p;
   I row;for(int j=0;j<n;j++){I y(j*h,(j+1)*h);J v=kernel(J(a,1),J(x),J(y));K[size_t(i)*n+j]=nonneg(v.v);Ka[size_t(i)*n+j]=v.p;row=row+nonneg(v.v);}
   rho.h=std::max(rho.h,(row*I(h)).h);
 }
 print("row norm upper",rho);assert(rho.h<1);
 auto V=solve(K,g,h,rho),R=solve(K,k1,h,rho);vector<I> b(n);for(int i=0;i<n;i++)b[i]=ga[i]-sumrow(&Ka[size_t(i)*n],V,h);auto W=solve(K,b,h,rho);
 double vwid=0,rwid=0,wwid=0;for(int i=0;i<n;i++){vwid=std::max(vwid,V[i].h-V[i].l);rwid=std::max(rwid,R[i].h-R[i].l);wwid=std::max(wwid,W[i].h-W[i].l);}printf("max widths V %.12g R %.12g W %.12g\n",vwid,rwid,wwid);
 auto wx=[&](I x){I s=force(J(a,1),J(x,0,1)).r;I q;for(int j=0;j<n;j++){J k=kernel(J(a,1),J(x,0,1),J(I(j*h,(j+1)*h)));q=q+k.r*V[j]+k.q*W[j];}return s-q*I(h);};
 auto rx=[&](I x){I s=-kernel_branch(J(a),J(x,1),J(I(1),0,1),-1).r;I q;for(int j=0;j<n;j++){J k=kernel(J(a),J(x,1),J(I(j*h,(j+1)*h)));q=q+k.p*R[j];}return s-q*I(h);};
 I left=wx(I(0.125)),right=wx(I(0.15625));print("W_x at 1/8",left);print("W_x at 5/32",right);
 I all=rx(I(0.125,0.125+1./1024));for(int i=129;i<160;i++)all=hull(all,rx(I(i/1024.,(i+1)/1024.)));print("R_x on [1/8,5/32]",all);
 if(!(left.h<0&&right.l>0&&all.l>0)){puts("INCONCLUSIVE");return 2;}puts("PASS: root bracket and strictly positive resolvent derivative");
}
