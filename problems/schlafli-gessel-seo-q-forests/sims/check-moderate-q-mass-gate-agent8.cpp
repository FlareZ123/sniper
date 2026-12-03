// Chord certificate of the moderate-q physical-mass gate, with one exact pivot.
#include <algorithm>
#include <array>
#include <cassert>
#include <cfenv>
#include <cmath>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <vector>
using namespace std;
inline double dn(double x){return nextafter(x,-INFINITY);} inline double up(double x){return nextafter(x,INFINITY);}
struct I{double l,h;I(double x=0):l(x),h(x){}I(double a,double b):l(a),h(b){assert(a<=b);}bool zero()const{return l==0&&h==0;} double mag()const{return max(abs(l),abs(h));}};
I operator+(I a,I b){if(a.zero())return b;if(b.zero())return a;return I(dn(a.l+b.l),up(a.h+b.h));}
I operator-(I a){return I(-a.h,-a.l);} I operator-(I a,I b){return a+(-b);}
I operator*(I a,I b){if(a.zero()||b.zero())return I(0);if(a.l>=0){if(b.l>=0)return I(dn(a.l*b.l),up(a.h*b.h));if(b.h<=0)return I(dn(a.h*b.l),up(a.l*b.h));return I(dn(a.h*b.l),up(a.h*b.h));}if(a.h<=0){if(b.l>=0)return I(dn(a.l*b.h),up(a.h*b.l));if(b.h<=0)return I(dn(a.h*b.h),up(a.l*b.l));return I(dn(a.l*b.h),up(a.l*b.l));}if(b.l>=0)return I(dn(a.l*b.h),up(a.h*b.h));if(b.h<=0)return I(dn(a.h*b.l),up(a.l*b.l));return I(dn(min(a.l*b.h,a.h*b.l)),up(max(a.l*b.l,a.h*b.h)));}
I operator/(I a,I b){assert(b.l>0||b.h<0);return a*I(dn(1/b.h),up(1/b.l));}
I sq(I a){if(a.l>=0)return I(max(0.,dn(a.l*a.l)),up(a.h*a.h));if(a.h<=0)return sq(-a);return I(0,up(max(a.l*a.l,a.h*a.h)));}
struct J{I x;array<I,3>d,dd;J(double a=0):x(a){}J(I a):x(a){}J(I a,int k):x(a){d[k]=1;}};
J operator+(J a,J b){J c(a.x+b.x);for(int k=0;k<3;k++){c.d[k]=a.d[k]+b.d[k];c.dd[k]=a.dd[k]+b.dd[k];}return c;}
J operator-(J a){J c(-a.x);for(int k=0;k<3;k++){c.d[k]=-a.d[k];c.dd[k]=-a.dd[k];}return c;}
J operator-(J a,J b){return a+(-b);}
J operator*(J a,J b){J c(a.x*b.x);for(int k=0;k<3;k++){c.d[k]=a.d[k]*b.x+a.x*b.d[k];c.dd[k]=a.dd[k]*b.x+2*a.d[k]*b.d[k]+a.x*b.dd[k];}return c;}
using IM=vector<vector<I>>; using JM=vector<vector<J>>;
struct Box{I p,R,w;int depth=0;};
constexpr int M=20;
int sc(int i){return i<=2?2:0;}
int ex(int n){return n<=5?(5-n)*(n-1):0;}
// All entries are polynomial after eliminating zeroth pivot and scaling indices 1,2 by p^2.
template<class X> vector<vector<X>> matrix(X p,X R,X w,vector<X>&pw){
 X L=(X(12)+X(15)*R)*w;vector<X>A(2*M);A[1]=1;
 for(int n=2;n<2*M;n++){X v=1;for(int j=0;j<n-1;j++){
  X a=X(1)+(R-p)*pw[j];if(n<=5)v=v*(L+pw[5-n]*a);else v=v*(a+L*pw[n-5]);
 }A[n]=v;}
 vector<X>b(M);for(int i=1;i<M;i++){int k=i*i+sc(i)-ex(i)-1;assert(k>=0);b[i]=pw[k]*A[i];}
 vector<vector<X>> out(M-1,vector<X>(M-1));for(int i=1;i<M;i++)for(int j=1;j<=i;j++){
  int n=i+j,k=(i-j)*(i-j)+sc(i)+sc(j)-ex(n);assert(k>=0);out[i-1][j-1]=out[j-1][i-1]=pw[k]*A[n]-R*p*b[i]*b[j];
 }return out;
}
vector<I> powers(I p,int n){vector<I> pw(n+1);pw[0]=1;for(int k=1;k<=n;k++)pw[k]=pw[k-1]*p;return pw;}
IM point(double p,double R,double w){auto pw=powers(I(p),M*M);return matrix(I(p),I(R),I(w),pw);}
JM deriv(Box b){auto pw=powers(b.p,M*M);vector<J>jpw(pw.size());for(int k=0;k<(int)pw.size();k++){jpw[k].x=pw[k];if(k)jpw[k].d[0]=k*pw[k-1];if(k>=2)jpw[k].dd[0]=k*(k-1)*pw[k-2];}return matrix(J(b.p,0),J(b.R,1),J(b.w,2),jpw);}
// Diagonal domination of the exact Gaussian Schur tail correction, plus operator-norm error.
vector<I> penalty(Box b){
 auto ph=powers(I(b.p.h),(M+8)*(M+8)),pl=powers(I(b.p.l),(M+8)*(M+8));I lam=1,C=1;
 // lambda monotonic in R, not necessarily in p; use interval product.
 auto pw=powers(b.p,82);for(int j=0;j<40;j++){lam=lam*(1+(I(b.R.h)-b.p)*pw[j]);C=C*(1-pl[2*j+2]);}
 I a=2*ph[40];lam=lam*(I(1)/(I(1)-a));
 vector<I>c(M+8);c[0]=1;I den=1;for(int k=1;k<(int)c.size();k++){den=den*(1-ph[2*k]);c[k]=ph[k*k]/den;}
 I e=30*(I(3000*M)*ph[2*M-5]+I(1e16)*ph[(M-1)*(M-1)]);
 vector<I>u(M-1);for(int i=1;i<M;i++){
  I t=0;for(int k=M;k<M+5;k++){I v=0;for(int j=1;j<M;j++)v=v+c[k-j];t=t+c[k-i]*v;}
  // omitted k>=M+5: each of M-1 entries <=8 p^72 before multiplying by C.
  u[i-1]=lam*C*(t+I(M-1)*8*ph[72])+e;
 }return u;
}
bool positive(IM& m){int N=m.size();for(int k=N-1;k>=1;k--){I a=m[k][k];if(a.l<=0)return false;vector<I> r(k);for(int i=0;i<k;i++)r[i]=m[i][k]/a;for(int i=0;i<k;i++){m[i][i]=m[i][i]-sq(m[i][k])/a;for(int j=0;j<i;j++)m[i][j]=m[j][i]=m[i][j]-r[i]*m[j][k];}}return m[0][0].l>0;}
// Return subdivision scores proportional to largest relative chord error in each variable.
bool check(Box b,array<double,3>&score){auto d=deriv(b);auto pen=penalty(b);array<I,3> fac{sq(I(b.p.h)-I(b.p.l))/8,sq(I(b.R.h)-I(b.R.l))/8,sq(I(b.w.h)-I(b.w.l))/8};vector<double>w(M-1),diag(M-1);for(int i=0;i<M-1;i++){double s=max(d[i][i].x.h,1e-10);int e;frexp(s,&e);w[i]=ldexp(1.,-e/2);diag[i]=s;}score={0,0,0};
 for(int i=0;i<M-1;i++){array<I,3> e{};for(int j=0;j<M-1;j++)for(int k=0;k<3;k++)e[k]=e[k]+I(d[i][j].dd[k].mag())*I(w[j]/w[i]);for(int k=0;k<3;k++){I z=e[k]*fac[k];pen[i]=pen[i]+z;score[k]=max(score[k],z.h/diag[i]);}}
 for(int a=0;a<2;a++)for(int r=0;r<2;r++)for(int v=0;v<2;v++){auto m=point(a?b.p.h:b.p.l,r?b.R.h:b.R.l,v?b.w.h:b.w.l);for(int i=0;i<M-1;i++)m[i][i]=m[i][i]-I(pen[i].h);if(!positive(m))return false;}return true;
}
void split(Box b,vector<Box>&todo,array<double,3> s){int k=max_element(s.begin(),s.end())-s.begin();if(s[k]<=0){cerr<<"point fail"<<endl;exit(2);}Box a=b,c=b;I* u=k==0?&a.p:k==1?&a.R:&a.w;I*v=k==0?&c.p:k==1?&c.R:&c.w;double mid=(u->l+u->h)/2;assert(mid>u->l&&mid<u->h);u->h=mid;v->l=mid;a.depth=c.depth=b.depth+1;todo.push_back(c);todo.push_back(a);}
int main(int argc,char**argv){static_assert(numeric_limits<double>::is_iec559);assert(fegetround()==FE_TONEAREST);assert(argc==7);Box b{I(atof(argv[1]),atof(argv[2])),I(atof(argv[3]),atof(argv[4])),I(atof(argv[5]),atof(argv[6]))};assert(b.p.l>=.25&&b.p.h<=.5&&b.R.l>=0&&b.R.h<=1&&b.w.l>=0&&b.w.h<=1);vector<Box>todo{b};long yes=0,no=0;int maxd=0;while(!todo.empty()){auto b=todo.back();todo.pop_back();array<double,3>s;if(check(b,s)){yes++;maxd=max(maxd,b.depth);}else{no++;if(b.depth>70){cerr<<"FAIL "<<b.p.l<<","<<b.p.h<<" "<<b.R.l<<","<<b.R.h<<" "<<b.w.l<<","<<b.w.h<<endl;return 1;}split(b,todo,s);}if((yes+no)%1000==0)cout<<"progress "<<yes<<" "<<no<<" "<<todo.size()<<" "<<maxd<<" "<<b.p.l<<" "<<b.R.l<<" "<<b.w.l<<endl;}cout<<"PASS "<<yes<<" "<<no<<" "<<maxd<<endl;}
