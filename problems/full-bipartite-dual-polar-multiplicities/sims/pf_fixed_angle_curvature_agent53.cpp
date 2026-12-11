// Directed dyadic intervals, fixed-angle continuous rank curvature certificate.
#include <array>
#include <vector>
#include <cstdint>
#include <iostream>
#include <cmath>
#include <algorithm>
#include <stdexcept>
#include <iomanip>
using I64=int64_t;using I128=__int128_t;
constexpr I64 S=I64(1)<<48;
I64 cast(I128 x){if(x<=INT64_MIN||x>INT64_MAX)throw std::runtime_error("overflow");return I64(x);}
I128 fl(I128 x,I128 y){if(y<=0)throw std::runtime_error("denominator");I128 q=x/y;if(x%y<0)--q;return q;}
I128 ce(I128 x,I128 y){return -fl(-x,y);}
struct I{I64 l,h;I():l(0),h(0){} I(int x):l(cast(I128(x)*S)),h(l){} I(I64 a,I64 b):l(a),h(b){if(a>b)throw std::runtime_error("empty");}static I rat(I64 a,I64 b){return I(cast(fl(I128(a)*S,b)),cast(ce(I128(a)*S,b)));}double lo()const{return double(l)/S;}double hi()const{return double(h)/S;}I64 mid()const{return cast(I128(l)+(I128(h)-l)/2);}bool zero()const{return l==0&&h==0;}bool one()const{return l==S&&h==S;}bool nz()const{return l>0||h<0;}I64 mag()const{return std::max(std::abs(l),std::abs(h));}};
I operator+(I a,I b){return I(cast(I128(a.l)+b.l),cast(I128(a.h)+b.h));}
I operator-(I a){return I(cast(-I128(a.h)),cast(-I128(a.l)));}
I operator-(I a,I b){return a+(-b);}
I operator*(I a,I b){if(a.zero()||b.zero())return I(0);if(a.one())return b;if(b.one())return a;I128 p=I128(a.l)*b.l,q=I128(a.l)*b.h,r=I128(a.h)*b.l,s=I128(a.h)*b.h;return I(cast(fl(std::min({p,q,r,s}),S)),cast(ce(std::max({p,q,r,s}),S)));}
I operator/(I a,I b){if(b.h<0)return (-a)/(-b);if(b.l<=0)throw std::runtime_error("division by zero");if(a.zero())return I(0);return I(cast(fl(I128(a.l)*S,a.l>=0?b.h:b.l)),cast(ce(I128(a.h)*S,a.h>=0?b.l:b.h)));}
I sq(I a){if(a.l>=0)return a*a;if(a.h<=0)return (-a)*(-a);return I(0,cast(ce(I128(a.mag())*a.mag(),S)));}
I hull(I a,I b){return I(std::min(a.l,b.l),std::max(a.h,b.h));}
I pt(I64 x){return I(x,x);}I range(I64 a,I64 b,I64 c,I64 d){return I(I::rat(a,b).l,I::rat(c,d).h);}
I intersect(I a,I b){return I(std::max(a.l,b.l),std::min(a.h,b.h));}
std::ostream& operator<<(std::ostream&o,I a){return o<<'['<<a.lo()<<','<<a.hi()<<']';}
constexpr int N=5,H=N*(N+1)/2;
int idx(int i,int j){if(i>j)std::swap(i,j);return j*(j+1)/2+i;}
template<int O>struct J{I v;std::array<I,N> d{};std::array<I,H> h{};J(){}J(I a):v(a){}J(int a):v(a){}static J var(I a,int i){J z(a);if constexpr(O>0)z.d[i]=I(1);return z;}I dd(int i,int j)const{return h[idx(i,j)];}};
template<int O>J<O> operator+(J<O>a,J<O>b){J<O> c(a.v+b.v);if constexpr(O>0)for(int i=0;i<N;i++)c.d[i]=a.d[i]+b.d[i];if constexpr(O>1)for(int i=0;i<H;i++)c.h[i]=a.h[i]+b.h[i];return c;}
template<int O>J<O> operator-(J<O>a){J<O>c(-a.v);if constexpr(O>0)for(int i=0;i<N;i++)c.d[i]=-a.d[i];if constexpr(O>1)for(int i=0;i<H;i++)c.h[i]=-a.h[i];return c;}
template<int O>J<O> operator-(J<O>a,J<O>b){return a+(-b);}
template<int O>J<O> operator*(J<O>a,J<O>b){J<O> c(a.v*b.v);if constexpr(O>0)for(int i=0;i<N;i++)c.d[i]=a.d[i]*b.v+a.v*b.d[i];if constexpr(O>1)for(int j=0;j<N;j++)for(int i=0;i<=j;i++){int k=idx(i,j);c.h[k]=a.h[k]*b.v+a.d[i]*b.d[j]+a.d[j]*b.d[i]+a.v*b.h[k];}return c;}
template<int O>J<O> operator/(J<O>a,J<O>b){J<O> c(a.v/b.v);if constexpr(O>0)for(int i=0;i<N;i++)c.d[i]=(a.d[i]-c.v*b.d[i])/b.v;if constexpr(O>1)for(int j=0;j<N;j++)for(int i=0;i<=j;i++){int k=idx(i,j);c.h[k]=(a.h[k]-c.d[i]*b.d[j]-c.d[j]*b.d[i]-c.v*b.h[k])/b.v;}return c;}
template<int O>J<O> sq(J<O>a){J<O>c=a*a;c.v=sq(a.v);return c;}
// Truncated CF; add uniform Cauchy errors before root equations.
constexpr int L=14;
template<int O>std::array<J<O>,2> equations(std::array<I,N> const& X,std::array<I,3>* raw=nullptr){using T=J<O>;T r=T::var(X[0],0),Q=T::var(X[1],1),t=T::var(X[2],2),x=T::var(X[3],3),A=T::var(X[4],4),one(1),E=A+one,a=one-r, K=sq(Q/A),m=r+a*x, Z=t/sq(a)*(sq(m)/(one-t)-T(4)*K);std::array<T,L+3> p; p[0]=one;for(int j=1;j<=L+2;j++)p[j]=p[j-1]*r;T B(0),C(0),scaleA=sq(A*a);
 for(int j=L;j>=0;j--){T w=(p[j+1]-Q)*(E*p[j+2]+Q)/scaleA,d=x+r*(one-p[j+1])/a+B,e=one-C,den=sq(d)+Z*sq(e);B=w*d/den;C=w*e/den;}
 I er0(-1,1),er1(-57,57),er2(-112590,112590); // 1/S >2e-16; 57/S>2e-13; 112590/S>4e-10
 for(T* b:{&B,&C}){b->v=b->v+er0;if constexpr(O>0)for(auto&d:b->d)d=d+er1;if constexpr(O>1)for(auto&h:b->h)h=h+er2;}
 if(raw)*raw={B.v,C.v,Z.v};
 T w=(one-Q)*(E*r+Q)/scaleA;
 return {one-T(2)*x-B-(one-x)*C,w-(one-C)*(sq(one-x)+Z)};
}
using X=std::array<I,N>;
struct M{I a,b,c,d;};
M inv(M m){I det=m.a*m.d-m.b*m.c;if(!det.nz())throw std::runtime_error("singular");return {m.d/det,-m.b/det,-m.c/det,m.a/det};}
std::array<I,2> mv(M m,std::array<I,2>v){return {m.a*v[0]+m.b*v[1],m.c*v[0]+m.d*v[1]};}
M mat(std::array<J<1>,2>const&f){return {f[0].d[3],f[0].d[4],f[1].d[3],f[1].d[4]};}
M pointinv(M m){m={pt(m.a.mid()),pt(m.b.mid()),pt(m.c.mid()),pt(m.d.mid())};M p=inv(m);M c={pt(p.a.mid()),pt(p.b.mid()),pt(p.c.mid()),pt(p.d.mid())};if(!(c.a*c.d-c.b*c.c).nz())throw std::runtime_error("singular preconditioner");return c;}
struct Kr{std::array<I,2> y;M h;};
Kr kraw(X const&b){auto f=equations<1>(b);auto m=mat(f);M C=pointinv(m);X x=b; x[3]=pt(b[3].mid());x[4]=pt(b[4].mid());auto fm=equations<0>(x);auto v=mv(C,{fm[0].v,fm[1].v});M h={I(1)-C.a*m.a-C.b*m.c,-C.a*m.b-C.b*m.d,-C.c*m.a-C.d*m.c,I(1)-C.c*m.b-C.d*m.d};auto w=mv(h,{b[3]-x[3],b[4]-x[4]});return {{x[3]-v[0]+w[0],x[4]-v[1]+w[1]},h};}
bool inside(I a,I b){return a.l>b.l&&a.h<b.h;}
I64 isqrt(I128 a){if(a<0)throw std::runtime_error("negative sqrt");I64 z=cast(I128(std::sqrt((long double)a)));while(I128(z)*z>a)--z;while(I128(z+1)*(z+1)<=a)++z;return z;}
I sqrtI(I a){if(a.l<0)throw std::runtime_error("negative sqrt");I64 l=isqrt(I128(a.l)*S),h=isqrt(I128(a.h)*S);if(I128(h)*h<I128(a.h)*S)++h;return I(l,h);}
bool rootbox(X&b){
 // Global uniqueness is checked separately by mode 3.
 X c=b;for(int j=0;j<3;j++)c[j]=pt(b[j].mid());c[3]=I::rat(12,25);c[4]=I::rat(13,5);
 c[3]=pt(c[3].mid());c[4]=pt(c[4].mid());
 for(int k=0;k<8;k++){auto f=equations<1>(c);auto C=pointinv(mat(f));auto z=mv(C,{f[0].v,f[1].v});c[3]=pt((c[3]-z[0]).mid());c[4]=pt((c[4]-z[1]).mid());if(c[3].l<b[3].l||c[3].h>b[3].h||c[4].l<b[4].l||c[4].h>b[4].h)return false;}
 I64 dr=b[0].h-b[0].l,dq=b[1].h-b[1].l,dt=b[2].h-b[2].l;
 I64 ex=cast(I128(dr)/4+I128(dq)/4+I128(dt)/4+S/100000),ea=cast(I128(dr)*16+I128(dq)*2+I128(dt)*8+S/100000);
 b[3]=intersect(b[3],I(c[3].l-ex,c[3].h+ex));b[4]=intersect(b[4],I(c[4].l-ea,c[4].h+ea));
 auto K=kraw(b);bool inc=inside(K.y[0],b[3])&&inside(K.y[1],b[4]);auto h=K.h;
 bool con=I128(h.a.mag())+I128(h.b.mag())*16<S && I128(h.c.mag())/16+h.d.mag()+1<S;
 if(!inc||!con)return false;
 b[3]=intersect(K.y[0],b[3]);b[4]=intersect(K.y[1],b[4]);
 for(int j=0;j<5;j++){auto z=kraw(b);auto xx=intersect(z.y[0],b[3]),aa=intersect(z.y[1],b[4]);if(xx.h-xx.l>=b[3].h-b[3].l-16&&aa.h-aa.l>=b[4].h-b[4].l-16)break;b[3]=xx;b[4]=aa;}
 return true;
}
struct Der{I AQ,AQQ,ArQ,At,Ar,xQ;};
Der derivatives(X const& b){auto f=equations<2>(b);M invJ=inv({f[0].d[3],f[0].d[4],f[1].d[3],f[1].d[4]});std::array<std::array<I,2>,3> y;for(int i=0;i<3;i++)y[i]=mv(invJ,{-f[0].d[i],-f[1].d[i]});auto second=[&](int i,int j){std::array<I,2> rhs;for(int k=0;k<2;k++){auto v=f[k].dd(i,j);for(int u=0;u<2;u++){v=v+f[k].dd(i,3+u)*y[j][u]+f[k].dd(j,3+u)*y[i][u];for(int w=0;w<2;w++)v=v+f[k].dd(3+u,3+w)*y[i][u]*y[j][w];}rhs[k]=-v;}return mv(invJ,rhs)[1];};return {y[1][1],second(1,1),second(0,1),y[2][1],y[0][1],y[1][0]};}
int main(int argc,char**argv){std::cout<<std::setprecision(10);int endpoint=argc>1?std::atoi(argv[1]):0;X global={endpoint==1?I::rat(1,4):endpoint==2?I::rat(2,7):range(1,4,2,7),range(0,1,3,125),range(0,1,1,40),range(9,20,1,2),range(21,10,16,5)};struct Box{X x;int depth;};std::vector<Box>todo{{global,0}};long long visits=0,passed=0;int maxd=0;I allQQ,allrQ,allQ,allt,allr;while(!todo.empty()){auto B=todo.back();todo.pop_back();visits++;maxd=std::max(maxd,B.depth);X b=B.x;bool ok=false;try{if(endpoint==3){auto f=equations<1>(b);auto m=mat(f);ok=m.a.h< -S&&m.b.l>0&&(m.a*m.d-m.b*m.c).l>S/100&&m.a.mag()<10*S&&m.b.mag()<10*S&&m.c.mag()<10*S&&m.d.mag()<10*S;if(ok)passed++;}else if(rootbox(b)){auto d=derivatives(b);ok=d.AQQ.h< -S/2&&d.ArQ.h< -5*S&&d.At.h< -S&&d.Ar.l> S; if(endpoint==1)ok=ok&&d.AQ.l>S/10;if(endpoint==2)ok=ok&&d.AQ.h< -S/25;if(ok){if(passed==0){allQQ=d.AQQ;allrQ=d.ArQ;allQ=d.AQ;allt=d.At;allr=d.Ar;}else{allQQ=hull(allQQ,d.AQQ);allrQ=hull(allrQ,d.ArQ);allQ=hull(allQ,d.AQ);allt=hull(allt,d.At);allr=hull(allr,d.Ar);}passed++;}}}catch(std::runtime_error const&e){}if(ok)continue;if(B.depth>=40||visits>2000000){std::cerr<<"FAIL "<<visits<<" depth "<<B.depth<<" params "<<B.x[0]<<B.x[1]<<B.x[2]<<" contracted "<<b[3]<<b[4]<<'\n';try{auto d=derivatives(b);std::cerr<<d.AQ<<d.AQQ<<d.ArQ<<d.At<<d.Ar<<'\n';}catch(...){}return 1;}
 int k=-1;for(int j=0;j<(endpoint==3?5:3);j++){if(global[j].h-global[j].l<=1)continue;if(k<0){k=j;continue;}I128 lhs=I128(B.x[j].h-B.x[j].l)*(global[k].h-global[k].l),rhs=I128(B.x[k].h-B.x[k].l)*(global[j].h-global[j].l);if(lhs>rhs)k=j;}if(k<0)throw std::runtime_error("no split");auto mid=B.x[k].mid();if(mid<=B.x[k].l||mid>=B.x[k].h)throw std::runtime_error("split");auto C=B;C.depth++;B.depth++;B.x[k].h=mid;C.x[k].l=mid;todo.push_back(C);todo.push_back(B);if(visits%1000==0)std::cout<<"progress "<<endpoint<<' '<<visits<<" pass "<<passed<<" stack "<<todo.size()<<std::endl;}
 if(visits!=2*passed-1)throw std::runtime_error("bad cover");std::cout<<"PASS fixed-angle "<<endpoint<<" visits "<<visits<<" leaves "<<passed<<" depth "<<maxd<<" AQ "<<allQ<<" AQQ "<<allQQ<<" ArQ "<<allrQ<<" At "<<allt<<" Ar "<<allr<<std::endl;}
