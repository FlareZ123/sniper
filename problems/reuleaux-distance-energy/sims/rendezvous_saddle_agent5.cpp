// Numerical proposal only. g++ -O3 -std=gnu++17 rendezvous_saddle_agent5.cpp -lquadmath -o saddle
#include <quadmath.h>
#include <cstdio>
#include <vector>
#include <algorithm>
#include <cmath>
#include <cstdlib>
using Q=__float128;
using V=std::vector<Q>;
const Q R=sqrtq(3),H=2-R,L=acosq(-1)/3;
struct Pt{Q x,y; Pt operator+(Pt b)const{return{x+b.x,y+b.y};} Pt operator-(Pt b)const{return{x-b.x,y-b.y};} Pt operator*(Q a)const{return{x*a,y*a};}};
const Pt center={.5Q,R/6};
Q dot(Pt a,Pt b){return a.x*b.x+a.y*b.y;}
Q norm(Pt a){return sqrtq(dot(a,a));}
Pt circle(Q p){Q q=1+p*p;return{(1-p*p)/q,2*p/q};}
Q reflect(Q p){return (1-R*p)/(R+p);}
Pt rot(Pt z,int k){if(k==0)return z; Q si=k==1?R/2:-R/2;return{-z.x/2-si*z.y,si*z.x-z.y/2};}
Q W(Q x,Q y,bool derivative=false){Pt X=circle(H*x),t={-X.y,X.x}; Q res=0;for(int e=0;e<2;e++){Pt z=circle(e?reflect(H*y):H*y)-center;for(int k=0;k<3;k++){Pt v=X-(rot(z,k)+center);Q n=norm(v);res+=derivative?dot(v,t)/n:n;}}return res;}
Q Vert(Q x,bool derivative=false){Pt X=circle(H*x),t={-X.y,X.x};Q s=0;for(Pt y: {Pt{0,0},Pt{1,0},Pt{.5Q,R/2}}){Pt v=X-y;Q n=norm(v);s+=derivative?dot(v,t)/n:n;}return s;}
Q Bp(Q p,Q q){return p*p+p*q+q*q-R*p*q*(p+q)+p*p*q*q;}
Q J(Q p,Q q){Q B=Bp(p,q);if(B==0)return 0;Q P=1+p*p,Qq=1+q*q;return q*q*(R-q)*(R-q)*P*sqrtq(P)/(8*Qq*sqrtq(Qq)*B*sqrtq(B));}
Q K(Q x,Q y){Q p=H*x,q=H*y,pp=reflect(p),qq=reflect(q),j=4/((R+q)*(R+q));return H*(J(p,q)+J(pp,q)+j*(J(p,qq)+J(pp,qq)));}
Q jac(Q y){return 2*H/(1+H*H*y*y);}
Q B(Q x,Q y){return K(x,y)/jac(y);}
void print(const char* label,Q x){char b[100];quadmath_snprintf(b,sizeof(b),"%.32Qe",x);printf("%s%s\n",label,b);}
struct Quad{V x,w;};
Quad gauss(int n){Quad q;q.x.resize(n);q.w.resize(n);for(int i=0;i<(n+1)/2;i++){Q z=cosq(acosq(-1)*(i+.75Q)/(n+.5Q)),p=0,pp=0,dp=0;for(int it=0;it<20;it++){p=1;pp=0;for(int j=1;j<=n;j++){Q a=pp;pp=p;p=((2*j-1)*z*pp-(j-1)*a)/j;}dp=n*(z*p-pp)/(z*z-1);Q delta=p/dp;z-=delta;if(fabsq(delta)<1e-33Q)break;}p=1;pp=0;for(int j=1;j<=n;j++){Q a=pp;pp=p;p=((2*j-1)*z*pp-(j-1)*a)/j;}dp=n*(z*p-pp)/(z*z-1);Q w=2/((1-z*z)*dp*dp);q.x[i]=-z;q.x[n-1-i]=z;q.w[i]=q.w[n-1-i]=w;}return q;}
Quad mesh(Q d,int order,Q ratio){Quad base=gauss(order),q;Q a=d;while(a<1){Q b=std::min((Q)1,a*ratio);if(1-b<1e-30Q)b=1;Q m=(a+b)/2,r=(b-a)/2;for(int i=0;i<order;i++){q.x.push_back(m+r*base.x[i]);q.w.push_back(r*base.w[i]);}a=b;}return q;}
struct Lin{std::vector<V> A;std::vector<int> piv;int n;Lin(const Quad &q):n(q.x.size()){A.assign(n,V(n));piv.resize(n);for(int i=0;i<n;i++)for(int j=0;j<n;i++)A[i][j]=(i==j?1:0)+K(q.x[i],q.x[j])*q.w[j];for(int i=0;i<n;i++){int p=i;for(int j=i+1;j<n;j++)if(fabsq(A[j][i])>fabsq(A[p][i]))p=j;piv[i]=p;std::swap(A[p],A[i]);for(int j=i+1;j<n;j++){A[j][i]/=A[i][i];Q t=A[j][i];for(int k=i+1;k<n;k++)A[j][k]-=t*A[i][k];}}}V solve(V b)const{for(int i=0;i<n;i++){std::swap(b[i],b[piv[i]]);for(int j=i+1;j<n;j++)b[j]-=A[j][i]*b[i];}for(int i=n-1;i>=0;i--){for(int j=i+1;j<n;j++)b[i]-=A[i][j]*b[j];b[i]/=A[i][i];}return b;}};
struct Solver{Q d;Quad q;Lin lin;V h,kd;Solver(Q d_,int order,Q ratio):d(d_),q(mesh(d,order,ratio)),lin(q){h=lin.solve(V(q.x.size(),1));kd=source(d);}V source(Q y)const{V v;for(Q x:q.x)v.push_back(B(x,y));return lin.solve(v);}Q sum(const V &v)const{Q r=0;for(int i=0;i<(int)v.size();i++)r+=v[i]*q.w[i]*jac(q.x[i]);return r;}Q pot(Q x,const V &v,bool derivative=false)const{Q r=0;for(int i=0;i<(int)v.size();i++)r+=v[i]*q.w[i]*jac(q.x[i])*W(x,q.x[i],derivative);return r;}Q Hp(Q x,bool derivative=false)const{return pot(x,h,derivative);}Q Dp(Q x,bool derivative=false)const{return W(x,d,derivative)-pot(x,kd,derivative);}struct Ans{Q rmu,rnu,bm,an,bn,cm,cn,f,g;V fm,fn;};Ans solve(Q t)const{V kt=source(t);auto Tp=[&](Q x,bool deriv=false){return W(x,t,deriv)-pot(x,kt,deriv);};Q bm=(8-Hp(1))/Tp(1);Q a0=Vert(1)-1,b0=Dp(1),c0=8-Hp(1);Q a1=Vert(t)-1,b1=Dp(t),c1=8-Hp(t);Q det=a0*b1-a1*b0;Q an=(c0*b1-c1*b0)/det,bn=(a0*c1-a1*c0)/det;V fm=h,fn=h;for(int i=0;i<(int)h.size();i++){fm[i]-=bm*kt[i];fn[i]-=bn*kd[i];}Q cm=1/(6*(bm+sum(fm))),cn=1/(3*an+6*(bn+sum(fn)));Q f=Hp(0)+bm*Tp(0)-8;Q g=an*Vert(t,true)+bn*Dp(t,true)+Hp(t,true);return{8*cm,(an+8)*cn,bm,an,bn,cm,cn,f,g,fm,fn};}};
int main(int argc,char**argv){Q d=argc>1?strtoflt128(argv[1],0):.0015Q,t=argc>2?strtoflt128(argv[2],0):1e-9Q;int order=argc>3?atoi(argv[3]):20;Q ratio=argc>4?strtoflt128(argv[4],0):2;int itmax=argc>5?atoi(argv[5]):1;for(int i=0;i<itmax;i++){Solver s(d,order,ratio);auto a=s.solve(t);printf("iteration %d, N %zu\n",i,s.q.x.size());print("d=",d);print("t=",t);print("f=",a.f);print("g=",a.g);print("rmu=",a.rmu);print("rnu=",a.rnu);print("delta=",a.rmu-a.rnu);print("mu split atom=",a.bm*a.cm);print("nu vertex atom=",a.an*a.cn);print("nu edge atom=",a.bn*a.cn);print("min fm=",*std::min_element(a.fm.begin(),a.fm.end())*a.cm);print("min fn=",*std::min_element(a.fn.begin(),a.fn.end())*a.cn);fflush(stdout);if(i+1==itmax)break;Q hd=d*1e-5Q,ht=std::max(t*1e-3Q,1e-14Q);Solver sd(d+hd,order,ratio);auto ad=sd.solve(t),at=s.solve(t+ht);Q fd=(ad.f-a.f)/hd,gd=(ad.g-a.g)/hd,ft=(at.f-a.f)/ht,gt=(at.g-a.g)/ht;Q det=fd*gt-ft*gd;Q dd=(-a.f*gt+ft*a.g)/det,dt=(-fd*a.g+gd*a.f)/det;print("dd=",dd);print("dt=",dt);d+=dd;t+=dt;if(t<=0||d<=t){printf("bad step\n");break;}}return 0;}
