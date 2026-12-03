// Continuous moderate-q shifted crossing certificate.
// All interval endpoints directed by nextafter; no floating sign inference.
#include <algorithm>
#include <array>
#include <cassert>
#include <cfenv>
#include <cmath>
#include <cstdlib>
#include <cstdint>
#include <cstring>
#include <iostream>
#include <limits>
#include <vector>
using namespace std;
// Exactly the adjacent IEEE-754 representable number; retain all infinities.
inline double dn(double x){if(x==0)return -numeric_limits<double>::denorm_min();if(x==-INFINITY)return x;uint64_t u;memcpy(&u,&x,8);u += (x>0)?uint64_t(-1):uint64_t(1);memcpy(&x,&u,8);return x;}
inline double up(double x){if(x==0)return numeric_limits<double>::denorm_min();if(x==INFINITY)return x;uint64_t u;memcpy(&u,&x,8);u += (x>0)?uint64_t(1):uint64_t(-1);memcpy(&x,&u,8);return x;}
struct I{double l,h;I(double x=0):l(x),h(x){}I(double a,double b):l(a),h(b){assert(a<=b);}bool zero()const{return l==0&&h==0;} double mag()const{return max(abs(l),abs(h));}};
I operator+(I a,I b){if(a.zero())return b;if(b.zero())return a;return I(dn(a.l+b.l),up(a.h+b.h));}
I operator-(I a){return I(-a.h,-a.l);} I operator-(I a,I b){return a+(-b);}
I operator*(I a,I b){if(a.zero()||b.zero())return I(0);if(a.l>=0){if(b.l>=0)return I(max(0.,dn(a.l*b.l)),up(a.h*b.h));if(b.h<=0)return I(dn(a.h*b.l),up(a.l*b.h));return I(dn(a.h*b.l),up(a.h*b.h));}if(a.h<=0){if(b.l>=0)return I(dn(a.l*b.h),up(a.h*b.l));if(b.h<=0)return I(dn(a.h*b.h),up(a.l*b.l));return I(dn(a.l*b.h),up(a.l*b.l));}if(b.l>=0)return I(dn(a.l*b.h),up(a.h*b.h));if(b.h<=0)return I(dn(a.h*b.l),up(a.l*b.l));return I(dn(min(a.l*b.h,a.h*b.l)),up(max(a.l*b.l,a.h*b.h)));}
I operator/(I a,I b){assert(b.l>0||b.h<0);return a*I(dn(1/b.h),up(1/b.l));}
I sq(I a){if(a.l>=0)return I(max(0.,dn(a.l*a.l)),up(a.h*a.h));if(a.h<=0)return sq(-a);return I(0,up(max(a.l*a.l,a.h*a.h)));}
I inflate(I a,double e){assert(e>=0);return I(dn(a.l-e),up(a.h+e));}
#include <type_traits>
struct A{I x,d;A(double a=0):x(a),d(0){} A(I a):x(a),d(0){} A(I a,I b):x(a),d(b){}};
A operator+(A a,A b){return A(a.x+b.x,a.d+b.d);} A operator-(A a){return A(-a.x,-a.d);} A operator-(A a,A b){return a+(-b);} A operator*(A a,A b){return A(a.x*b.x,a.d*b.x+a.x*b.d);} A operator/(A a,A b){I x=a.x/b.x;return A(x,(a.d-x*b.d)/b.x);} A sq(A a){return A(sq(a.x),I(2)*a.x*a.d);}
using IM=vector<vector<I>>; using AM=vector<vector<A>>;
struct Box{I p,R,L;int depth=0;};
// Cancellation-free leading two-by-two Schur determinant and first-tail cross.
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
 P=A(c[4]);for(int k=3;k>=0;k--)P=P*L+A(c[k]);
 l=x.L.l>=1?L:A(1);A w=A(1)/l;
 if(x.L.l>=1){an=A(ac[0])*w+A(ac[1]);bn=(A(bc[0])*w+A(bc[1]))*w+A(bc[2]);dn0=((A(dc[0])*w+A(dc[1]))*w+A(dc[2]))*w+A(dc[3]);Pn=A(c[0]);for(int k=1;k<=4;k++)Pn=Pn*w+A(c[k]);}else{an=a;bn=b;dn0=d;Pn=P;}
 I p5=p4*p,p7=p6*p,p9=p8*p;
 uc={p5*(e44-p6*a1*e33),p5*(e34-p3*e33-p5*a1*e23),p5*(e24-p2*e23-p4*a1*e13),p5*(e14-p*e13-p3*a1)};
 I a5=1+(R-p)*p4;
 I e15=e14+a5,e25=e24+e14*a5,e35=e34+e24*a5,e45=e44+e34*a5,e55=e44*a5;
 vc={p*(e55-p5*p4*e22*p3*e33),p*(p*e45-p5*(p2*e12*p3*e33+p4*e22*p2*e23)),p*(p2*e35-p5*(p3*e33+p4*e12*e23+p5*e22*e13)),p*(p3*e25-p5*(p2*e23+p3*e12*e13+p4*e22)),p*(p4*e15-p5*(p*e13+p2*e12))};
 for(int k=0;k<6;k++){nc[k]=0;for(int j=0;j<2;j++)if(k>=j&&k-j<5)nc[k]=nc[k]+ac[j]*vc[k-j];for(int j=0;j<3;j++)if(k>=j&&k-j<4)nc[k]=nc[k]-bc[j]*uc[k-j];}nc[5]=-p5*sq(sq(I(1)-p))*(p+2);
 auto eval=[&](auto v,int div){A z=0;for(int k=(int)v.size()-1;k>=div;k--)z=z*L+A(v[k]);if(div){A t=A(v[0]);for(int k=1;k<div;k++)t=t*w+A(v[k]);z=z+t*w;}return z;};
 int sc=x.L.l>=1?1:0;un=eval(uc,sc);vn=eval(vc,2*sc);nn=eval(nc,3*sc);
 }
};
struct Data{
 int M; I p,R,L; vector<I> pw; vector<A> a,An,Cn; I lam,C; vector<I> cc; A e12,e22,e13,e23,e33,e14,e24,e34,e44,ar,br,dr;
 Data(Box b,int m):M(m),p(b.p),R(b.R),L(b.L),pw((m+7)*(m+7)+1),a(5),An(6),Cn(2*m+2),cc(m+7){
  pw[0]=1;for(int k=1;k<(int)pw.size();k++)pw[k]=pw[k-1]*p;
  A x(L,I(1));for(int j=1;j<=4;j++)a[j]=A(1+(R-p)*pw[j-1]);
  e12=a[1]+a[2];e22=a[1]*a[2];e13=e12+a[3];e23=e22+e12*a[3];e33=e22*a[3];e14=e13+a[4];e24=e23+e13*a[4];e34=e33+e23*a[4];e44=e33*a[4];
  An[1]=1;An[2]=x+A(pw[3])*a[1];An[3]=sq(x)+A(pw[2])*e12*x+A(pw[4])*e22;
  An[4]=((x+A(p)*e13)*x+A(pw[2])*e23)*x+A(pw[3])*e33;
  An[5]=(((x+e14)*x+e24)*x+e34)*x+e44;Cn[5]=An[5];
  for(int n=6;n<(int)Cn.size();n++){A v=1;for(int j=0;j<n-1;j++)v=v*(A(1+(R-p)*pw[j])+x*A(pw[n-5]));Cn[n]=v;}
  ar=x*(e12-A(2*p)*a[1])+A(pw[2])*(e22-A(pw[2])*sq(a[1]));
  br=(x*(e13-A(p)*e12-A(pw[2])*a[1])+A(p)*e23-A(pw[3])*e22-A(pw[4])*a[1]*e12)*x+A(pw[2])*e33-A(pw[6])*a[1]*e22;
  dr=((x*(e14-A(2*pw[2])*e12)+e24-A(pw[4])*(sq(e12)+A(2)*e22))*x+e34-A(2*pw[6])*e12*e22)*x+e44-A(pw[8])*sq(e22);
  lam=1;C=1;for(int j=0;j<40;j++){lam=lam*(1+(R-p)*pw[j]);C=C*(1-pw[2*(j+1)]);}
  I t=2*pw[40];lam=lam*I((1-t).l,(I(1)/(1-t)).h);C=C*I((1-2*pw[82]).l,1);
  I den=1;cc[0]=1;for(int k=1;k<(int)cc.size();k++){den=den*(1-pw[2*k]);cc[k]=pw[k*k]/den;}
 }
 I powi(int k){return k>=0?pw[k]:I(1)/pw[-k];}
 A H(int s,int i,int j){int n=s+i+j,k=(i-j)*(i-j);assert(n>=1);if(n<=5)return A(powi(k-(5-n)*(n-1)))*An[n];return A(pw[k])*Cn[n];}
 I gaussian(int i,int j){return pw[(i-j)*(i-j)];}
 I scdiff(int i,int j){I u=0;for(int k=M;k<M+5;k++)u=u+cc[k-i]*cc[k-j];return -C*(u+I(0,(I(8)*pw[72]).h));}
 double err(bool der=false){return ((der?I(100*M):I(3000*M))*pw[2*M-5]+(der?I(1e18):I(1e16))*pw[(M-1)*(M-1)]).h;}
 AM shifted(){int N=M-1;AM out(N,vector<A>(N));vector<A>b(M);for(int i=3;i<M;i++)b[i]=H(1,0,i);
 auto orig=[](int i){return i==0?2:i==1?1:i+1;};
 for(int i=0;i<N;i++)for(int j=0;j<=i;j++){int u=orig(i),v=orig(j);A y;if(i==0&&j==0)y=dr;else if(i==1&&j==1)y=ar;else if(i==1&&j==0)y=br;else if(v==1){if(u==3)y=A(pw[5])*(An[5]-An[2]*An[4]);else y=A(pw[1+(u-1)*(u-1)])*(Cn[u+2]-A(pw[2*u-3])*An[2]*Cn[u+1]);}else if(v==2){if(u==3)y=A(p)*(Cn[6]-A(pw[5])*An[3]*An[4]);else y=A(pw[(u-2)*(u-2)])*(Cn[u+3]-A(pw[4*u-4])*An[3]*Cn[u+1]);}else y=H(1,u,v)-b[u]*b[v];out[i][j]=out[j][i]=y;}
 return out;}
 int orig(int i){return i==0?2:i==1?1:i+1;}
 I scale(int i){return i==1?p:I(1);}
};
template<class X> X value(A a){if constexpr(is_same_v<X,I>)return a.x;else return a;}
template<class X> I scalar(X a){if constexpr(is_same_v<X,I>)return a;else return a.x;}
// Finite comparison after eliminating head coordinate 1, with exact cancellation.
template<class X> bool reduce(Data& d,AM&raw,Head&h,vector<vector<X>>&z,vector<X>&u,X&aa,X&bb,double eta=0,bool exact=false,bool finite=false){
 int N=raw.size();vector<vector<X>> m(N,vector<X>(N)),dc=m;X l=value<X>(h.l),l2=sq(l),l3=l*l2;
 double er=d.err();
 for(int i=0;i<N;i++)for(int j=0;j<=i;j++){int a=d.orig(i),b=d.orig(j);I D=d.scale(i)*d.scale(j);I s=finite?I(0):d.scdiff(a,b);I g=(d.gaussian(a,b)+s)*D;I v=finite?I(0):d.lam*(s*D-I(eta)*g);if(!exact&&!finite)v=inflate(v,(I(10)*I(er)*I(g.mag())).h);dc[i][j]=dc[j][i]=value<X>(A(v));m[i][j]=m[j][i]=value<X>(raw[i][j])+dc[i][j];}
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
// TN3/TN4 have unique positive roots. A negative interval witness at the
// LOWER L endpoint excludes the whole box, without subdividing in L.
bool permanent_head(Box b){
 if(b.L.l<=0)return false;
 b.L=I(b.L.l);Head h(b);if(h.Pn.x.h<0)return true;
 if(h.an.x.l<=0)return false;
 I p=b.p,R=b.R,L=b.L;array<I,7>pw;pw[0]=1;for(int k=1;k<7;k++)pw[k]=pw[k-1]*p;
 I c7=1,a4=1;for(int j=0;j<6;j++){I aj=1+(R-p)*pw[j];c7=c7*(aj+L*pw[2]);if(j<3)a4=a4*(L+p*aj);}
 I t=c7-sq(pw[6]*a4),l=h.l.x,an=h.an.x,un=h.un.x,nn=h.nn.x;
 I v=h.Pn.x*(t-l*sq(un)/an)-l*sq(nn)/an;
 return v.h<0;
}
// Finite TN8 is one interval for q<=5. Any negative direction in its
// first shifted 8x8 block at the lower endpoint excludes all larger L.
bool permanent8(Box b){
 if(b.L.l<=5)return false;
 b.L=I(b.L.l);Head h(b);Data d(b,8);AM raw=d.shifted();IM z;vector<I>u;I aa,bb,f;
 if(!reduce(d,raw,h,z,u,aa,bb,0,true,true)||!elim_reduced(z,h.l.x,f))return false;
 return f.h<0;
}
int classify(Box b){
 // The proven D4 cutoff handles boxes wholly above it.
 if(b.L.l>=(12+15*b.R).h||permanent_head(b)||permanent8(b))return 2;
 Head h(b);if(h.Pn.x.h<0)return 2;
 Data d(b,20);AM raw=d.shifted();IM z;vector<I>u;I aa,bb,f;
 if(!reduce(d,raw,h,z,u,aa,bb)||!elim_reduced(z,h.l.x,f))return 0;
 if(f.h<0)return 2;if(f.l>0)return 1;
 // Derivative at every possible zero: complement coercive by relative Gaussian comparison.
 double eta=.05;IM co;I unused;if(!reduce(d,raw,h,co,u,aa,bb,eta)||!elim_reduced(co,h.l.x,unused))return 0;
 Data e(b,b.p.h<=.375?24:b.p.h<=.4375?28:32);AM a=e.shifted();double Lnorm=0;for(auto &row:a){I v=0;for(auto x:row)v=v+I(x.d.mag());Lnorm=max(Lnorm,v.h);}Lnorm=(I(Lnorm)+I(e.err(true))).h;
 AM ex;vector<A> ue;A ae,be,ff;vector<vector<I>>ratios;
 if(!reduce(e,a,h,ex,ue,ae,be,0,true)||!elim_reduced(ex,h.l,ff,&ratios))return 0;
 I l=h.l.x,l2=sq(l);vector<I>x(ex.size());x[0]=1;I n2=1;
 for(int k=1;k<(int)x.size();k++){x[k]=-l2*ratios[k][0];for(int i=1;i<k;i++)x[k]=x[k]-ratios[k][i]*x[i];n2=n2+sq(x[k]);}
 I x1=-l*be.x/ae.x;for(int k=1;k<(int)x.size();k++)x1=x1-ue[k+1].x*x[k]/ae.x;n2=n2+sq(x1);
 // eta>=0.049, lambda>=1/4, G>=1/10, scaling >=p, conservative extension norm <=31.
 I delta=I(eta)*I(.25)*I(.1)*I(b.p.l)*I(b.p.l);double rr=e.err(),rd=e.err(true);I t=I(rr)/I(delta.l);
 double er=(I(31)*n2*(I(Lnorm)*(I(2)*t+sq(t))+I(rd))).h;
 I n=I(31)*n2*sq(I(1)+t);double ferror=(I(rr)*n).h;
 I deriv=h.l.x*sq(h.l.x)*ff.d+I(3)*sq(h.l.x)*h.l.d*ff.x;
 I atzero=h.l.x*sq(h.l.x)*ff.d+I(3)*h.l.d*I(0,ferror)/h.l.x;
 if(!(min(deriv.h,atzero.h)<-er))return 0;return 3;
}
void split(Box b,vector<Box>&todo){double wp=2*(b.p.h-b.p.l)/b.p.l,wr=(b.R.h-b.R.l)/(1+b.R.l),wL=(b.L.h-b.L.l)/(b.L.l+.01);int k=wp>=wr&&wp>=wL?0:wr>=wL?1:2;Box a=b,c=b;I* u=k==0?&a.p:k==1?&a.R:&a.L;I*v=k==0?&c.p:k==1?&c.R:&c.L;double mid=(u->l+u->h)/2;assert(mid>u->l&&mid<u->h);u->h=mid;v->l=mid;a.depth=c.depth=b.depth+1;todo.push_back(c);todo.push_back(a);}
int main(int argc,char**argv){static_assert(numeric_limits<double>::is_iec559);assert(fegetround()==FE_TONEAREST);assert(argc==7);Box b{I(atof(argv[1]),atof(argv[2])),I(atof(argv[3]),atof(argv[4])),I(atof(argv[5]),atof(argv[6]))};assert(b.p.l>=.25&&b.p.h<=.5&&b.R.l>=0&&b.R.h<=1&&b.L.l>=0&&b.L.h<=27);vector<Box>todo;double l=b.L.l;if(l==0){double h=min(b.L.h,1./4096);todo.push_back({b.p,b.R,I(0,h)});l=h;}while(l<b.L.h){double h=min(b.L.h,2*l);todo.push_back({b.p,b.R,I(l,h)});l=h;}long cnt[4]={};long tries=0;int maxd=0;while(!todo.empty()){auto b=todo.back();todo.pop_back();int c=classify(b);++tries;if(c){++cnt[c];maxd=max(maxd,b.depth);}else{split(b,todo);if(b.depth>70){cerr<<"FAIL "<<b.p.l<<","<<b.p.h<<" "<<b.R.l<<","<<b.R.h<<" "<<b.L.l<<","<<b.L.h<<endl;return 2;}}if(tries%10000==0)cout<<"progress "<<tries<<" "<<cnt[1]<<" "<<cnt[2]<<" "<<cnt[3]<<" "<<todo.size()<<" "<<maxd<<" "<<b.p.l<<" "<<b.R.l<<" "<<b.L.l<<endl;}
 cout<<"PASS "<<cnt[1]<<" "<<cnt[2]<<" "<<cnt[3]<<" "<<maxd<<" "<<tries<<endl;
}
