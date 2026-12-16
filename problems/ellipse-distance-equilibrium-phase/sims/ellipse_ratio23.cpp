#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstring>
#include <cfenv>
#include <cfloat>
#include <cstdio>
#include <cstdlib>
#include <limits>
#include <stdexcept>
#include <vector>
#include <chrono>
using namespace std;
static_assert(numeric_limits<double>::is_iec559 && numeric_limits<double>::digits==53 && sizeof(double)==8 && FLT_EVAL_METHOD==0);
inline double dn(double x){ if(!isfinite(x)) throw runtime_error("nonfinite"); if(abs(x)<0x1p-900)return -0x1p-900; uint64_t k;memcpy(&k,&x,8);k+=(x<0?1:UINT64_MAX);memcpy(&x,&k,8);return x; }
inline double up(double x){ if(!isfinite(x)) throw runtime_error("nonfinite"); if(abs(x)<0x1p-900)return 0x1p-900; uint64_t k;memcpy(&k,&x,8);k+=(x>0?1:UINT64_MAX);memcpy(&x,&k,8);return x; }
struct I { double l,h; I(double x=0):l(x),h(x){} I(double l_,double h_):l(l_),h(h_){if(l>h)throw runtime_error("empty interval");} };
inline I operator+(I a,I b){return {dn(a.l+b.l),up(a.h+b.h)};}
inline I operator-(I a,I b){return {dn(a.l-b.h),up(a.h-b.l)};}
inline I operator-(I a){return {-a.h,-a.l};}
inline I operator*(I a,I b){double p=a.l*b.l,q=a.l*b.h,r=a.h*b.l,s=a.h*b.h;return {dn(min({p,q,r,s})),up(max({p,q,r,s}))};}
inline I operator/(I a,I b){if(b.l<=0&&b.h>=0)throw runtime_error("division through 0");return a*I(dn(1/b.h),up(1/b.l));}
inline I sq(I a){double lo=a.l<=0&&a.h>=0?0:min(a.l*a.l,a.h*a.h);return {max(0.,dn(lo)),up(max(a.l*a.l,a.h*a.h))};}
inline I rt(I a){if(a.l<0)throw runtime_error("sqrt negative");return {max(0.,dn(sqrt(a.l))),up(sqrt(a.h))};}
inline I cubeinv(I a){return I(1)/(a*rt(a));}
inline I meet(I a,I b){return {max(a.l,b.l),min(a.h,b.h)};}
inline double mid(I a){return a.l+(a.h-a.l)*.5;}
inline double wid(I a){return a.h-a.l;}

template<int N>struct T {array<I,N+1> c{}; T(I a=I(0)){c[0]=a;} T(double a):T(I(a)){} T(I a,I d):T(a){if constexpr(N>=1)c[1]=d;} };
template<int N>inline T<N> operator+(T<N>x,T<N>y){T<N>r;for(int i=0;i<=N;i++)r.c[i]=x.c[i]+y.c[i];return r;}
template<int N>inline T<N> operator-(T<N>x,T<N>y){T<N>r;for(int i=0;i<=N;i++)r.c[i]=x.c[i]-y.c[i];return r;}
template<int N>inline T<N> operator-(T<N>x){for(int i=0;i<=N;i++)x.c[i]=-x.c[i];return x;}
template<int N>inline T<N> operator*(T<N>x,T<N>y){T<N>r;for(int i=0;i<=N;i++){I s=x.c[0]*y.c[i];for(int j=1;j<=i;j++)s=s+x.c[j]*y.c[i-j];r.c[i]=s;}return r;}
template<int N>inline T<N> sq(T<N>x){T<N>r;r.c[0]=sq(x.c[0]);if constexpr(N>=1)r.c[1]=I(2)*x.c[0]*x.c[1];if constexpr(N>=2)r.c[2]=sq(x.c[1])+I(2)*x.c[0]*x.c[2];return r;}
template<int N>inline T<N> power(T<N>x,int p2){double p=p2*.5;I v=p2==-2?I(1)/x.c[0]:p2==1?rt(x.c[0]):cubeinv(x.c[0]);T<N>r(v);if constexpr(N>=1){I d1=I(p)*v/x.c[0];r.c[1]=d1*x.c[1];if constexpr(N>=2){I d2=I((p-1)*.5)*d1/x.c[0];r.c[2]=d1*x.c[2]+d2*sq(x.c[1]);}}return r;}
template<int N>inline T<N> rt(T<N>x){return power(x,1);}
template<int N>inline T<N> cubeinv(T<N>x){return power(x,-3);}
template<int N>inline T<N> operator/(T<N>x,T<N>y){return x*power(y,-2);}
#define OVER(OP) template<int N>inline T<N> operator OP(double x,T<N>y){return T<N>(x) OP y;} template<int N>inline T<N> operator OP(T<N>x,double y){return x OP T<N>(y);}
OVER(+) OVER(-) OVER(*) OVER(/)
#undef OVER

template<class U>U vinv(U e,U q){
 U q2=sq(q),A=rt(e+q2),D=rt(1+e*q2),X=e+(2-e)*q2,Y=q*(e*q2+2-e);
 return A*D*(X*D+Y*A)/(e*(1+q2));
}
// All following formulas use positive square roots u,v of the radicands.
template<class U>U d1root(U u,U v){return (sq(u)+u*v+sq(v))/(sq(u)*u*sq(v)*v*(u+v));}
// [u^(-i)-U^(-i)]/(U^2-u^2). Valid also when U=u.
template<class U>struct InvDiff { array<U,4> old,newer,dd;
 InvDiff(U u,U U1){old[0]=newer[0]=U(1);old[1]=1/u;newer[1]=1/U1;old[2]=sq(old[1]);newer[2]=sq(newer[1]);old[3]=old[2]*old[1];newer[3]=newer[2]*newer[1];
 dd[1]=old[1]*newer[1]/(u+U1);dd[2]=dd[1]*(old[1]+newer[1]);dd[3]=dd[1]*(old[2]+old[1]*newer[1]+newer[2]);}
};
template<class U>U d2shift(U u,U v,U U1,U V1){
 InvDiff<U> x(u,U1),y(v,V1);U ad(0),aa(0);for(int i=1;i<=3;i++){int j=4-i;ad=ad+x.dd[i]*y.old[j]+x.newer[i]*y.dd[j];aa=aa+x.newer[i]*y.newer[j];}
 U cd=(1/(u+U1)+1/(v+V1))/((u+v)*(U1+V1));
 return ad/(u+v)+aa*cd;
}
// B(q,p)/p of A90's cancellation-free signed branch, removing the source endpoint.
template<class U>U bnorm(U e,U q,U p){
 U C=1+q*p,D=q-p,P=1-q*p,Q=q+p;
 U B1=e*sq(C)+sq(D),B2=e*sq(P)+sq(Q),B3=e*sq(D)+sq(C),B4=e*sq(Q)+sq(P);
 U u=rt(B1),v=rt(B4),U1=rt(B2),V1=rt(B3);
 U d14=d1root(u,v),d23=d1root(U1,V1),d43=d1root(v,V1);
 U a=(1/(sq(V1)*V1)+1/(sq(v)*v)-4*q*(1-e)*d43)/(1+q);
 U b=(1-e)*(1-sq(p))*(d14+d23+4*sq(q)*(1-e)*d2shift(u,v,U1,V1));
 return a+b;
}
template<class U>U braw(U e,U q,U p){
 U C=1+q*p,D=q-p,P=1-q*p,Q=q+p;
 U B1=e*sq(C)+sq(D),B2=e*sq(P)+sq(Q),B3=e*sq(D)+sq(C),B4=e*sq(Q)+sq(P);
 U u=rt(B1),v=rt(B4),U1=rt(B2),V1=rt(B3);
 return (-(1-p)/(sq(v)*v)+(1+p)/(sq(V1)*V1))/(1+q)+(1-e)*(1-sq(p))*(Q*d1root(u,v)-D*d1root(U1,V1));
}
template<class U>U vraw(U e,U q,U p,int sign){
 U C=1+q*p,D=q-p,P=1-q*p,Q=q+p;
 U B1=e*sq(C)+sq(D),B2=e*sq(P)+sq(Q),B3=e*sq(D)+sq(C),B4=e*sq(Q)+sq(P);
 U b=Q*cubeinv(B1)-double(sign)*D*cubeinv(B2)+P*cubeinv(B3)-C*cubeinv(B4);
 return vinv(e,q)*b/(1-sq(q));
}
// We also certify g_q<0 without division by the vanishing endpoint.
template<class U>U forcing(U e,U q){
 U q2=sq(q);U S=rt(sq(1-q2)+4*q2/e)/(1+q2);
 return rt(e)*(1-q2)*(1+q2)/(2*vinv(e,q)*S);
}
struct Box {I a,q,p; int mode;};
// 0 plus interior; 1 plus endpoint strip (negative 2nd derivative); 2 minus; 3 forcing.
I value(Box b){
 I e=I(1)/sq(b.a),q=b.q,p=b.p;
 if(b.mode==3){T<1>E(e),Q(q,I(1));return -forcing(E,Q).c[1];}
 if(b.mode==1){T<2>E(e),Q(q,I(1)),P(p);I best=-I(2)*(vinv(E,Q)*bnorm(E,Q,P)).c[2];if(p.l>0)best=meet(best,-I(2)*(vinv(E,Q)*braw(E,Q,P)/P).c[2]);return best;}
 if(b.mode==0){T<1>E(e),Q(q,I(1)),P(p);I best=(vinv(E,Q)*bnorm(E,Q,P)).c[1];if(p.l>0){best=meet(best,(vinv(E,Q)*braw(E,Q,P)/P).c[1]);if(q.h<1)best=meet(best,vraw(E,Q,P,1).c[1]/p);}return best;}
 T<1>E(e),Q(q,I(1)),P(p);
 auto a=Q*bnorm(E,P,Q)*vinv(E,Q);
 I best=(I(1)-sq(q))*a.c[1]+I(2)*q*a.c[0];
 auto ar=braw(E,P,Q)*vinv(E,Q);best=meet(best,(I(1)-sq(q))*ar.c[1]+I(2)*q*ar.c[0]);
 if(q.h<1&&p.h<1){I raw=vraw(E,Q,P,-1).c[1]*sq(I(1)-sq(q))/(I(1)-sq(p));best=meet(best,raw);}return best;
}
long long tested=0,accepted=0,excluded=0;double margin[4]={INFINITY,INFINITY,INFINITY,INFINITY};int maxdepth=0;double maxbox=0;long long limit=50000000;
void check(Box b,int depth=0){
 if((b.mode<2&&b.q.h<b.p.l)||(b.mode==2&&b.q.l>b.p.h)){excluded++;return;}
 tested++;if(tested>limit)throw runtime_error("box limit");
 I v(-INFINITY,INFINITY);try{v=value(b);}catch(const runtime_error&){/* split invalid enclosure */}
 if(v.l>0){accepted++;margin[b.mode]=min(margin[b.mode],v.l);maxdepth=max(maxdepth,depth);return;}
 if(depth>=45){fprintf(stderr,"FAIL mode=%d a=[%.17g,%.17g] q=[%.17g,%.17g] p=[%.17g,%.17g] v=[%.17g,%.17g]\n",b.mode,b.a.l,b.a.h,b.q.l,b.q.h,b.p.l,b.p.h,v.l,v.h);throw runtime_error("depth limit");}
 // Scaled widest coordinate. The a direction has smaller sensitivity.
 double w[3]={wid(b.a)*.5,wid(b.q),b.mode==3?0.:wid(b.p)};int k=max_element(w,w+3)-w;Box b2=b;I* x=k==0?&b.a:k==1?&b.q:&b.p;I* y=k==0?&b2.a:k==1?&b2.q:&b2.p;double m=mid(*x);if(m==x->l||m==x->h)throw runtime_error("point unsplittable");x->h=m;y->l=m;check(b,depth+1);check(b2,depth+1);
}
int main(int argc,char**argv){
 if(fegetround()!=FE_TONEAREST)return 2;
 double alo=argc>1?atof(argv[1]):83./32,ahi=argc>2?atof(argv[2]):179./64;
 int mode=argc>3?atoi(argv[3]):-1;double cut=argc>4?atof(argv[4]):15./16;limit=argc>5?atoll(argv[5]):50000000;
 if(!(alo>=1&&alo<=ahi&&ahi<=4&&cut>0&&cut<1))return 2;
 auto start=chrono::steady_clock::now();try{for(int m=0;m<4;m++)if(mode<0||m==mode){check({I(alo,ahi),m==0?I(0,cut):m==1?I(cut,1):I(0,1),I(0,1),m});fprintf(stderr,"MODE %d PASS tested=%lld accepted=%lld excluded=%lld margin=%.17g maxdepth=%d elapsed=%.3f\n",m,tested,accepted,excluded,margin[m],maxdepth,chrono::duration<double>(chrono::steady_clock::now()-start).count());fflush(stderr);}}catch(exception&e){fprintf(stderr,"ERROR %s tested=%lld accepted=%lld excluded=%lld elapsed=%.3f\n",e.what(),tested,accepted,excluded,chrono::duration<double>(chrono::steady_clock::now()-start).count());return 1;}
}
