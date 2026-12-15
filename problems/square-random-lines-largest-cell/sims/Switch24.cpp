// Independent fixed-point interval proof of switch-cycle inequality.
// All proof comparisons are on integer intervals; floating point selects trial flows/parameters only.
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <limits>
#include <stdexcept>
#include <vector>
using namespace std;
using Z=int64_t; using W=__int128_t;
constexpr Z U=Z(1)<<44;
void check(bool b,const char*s){if(!b)throw runtime_error(s);}
Z narrow(W a){check(a>=numeric_limits<Z>::min()&&a<=numeric_limits<Z>::max(),"fixed point overflow");return Z(a);}
W fl(W n,W d){check(d>0,"nonpositive denominator");W q=n/d;return q-(n%d<0);}
W ce(W n,W d){return -fl(-n,d);}
struct I{Z l,h; I():l(0),h(0){} explicit I(Z n):l(narrow(W(n)*U)),h(l){} I(Z a,Z b):l(a),h(b){check(a<=b,"reversed interval");} static I point(Z a){return I(a,a);} };
I rat(Z n,Z d){return I(narrow(fl(W(n)*U,d)),narrow(ce(W(n)*U,d)));}
I operator+(I a,I b){return I(narrow(W(a.l)+b.l),narrow(W(a.h)+b.h));}
I operator-(I a,I b){return I(narrow(W(a.l)-b.h),narrow(W(a.h)-b.l));}
I operator-(I a){return I(narrow(-W(a.h)),narrow(-W(a.l)));}
I operator*(I a,I b){W x=W(a.l)*b.l,y=W(a.l)*b.h,z=W(a.h)*b.l,w=W(a.h)*b.h;return I(narrow(fl(min({x,y,z,w}),U)),narrow(ce(max({x,y,z,w}),U)));}
I operator/(I a,I b){check(b.l>0,"interval division domain"); W n1=W(a.l)*U,n2=W(a.h)*U;return I(narrow(min(fl(n1,b.l),fl(n1,b.h))),narrow(max(ce(n2,b.l),ce(n2,b.h))));}
I sq(I a){W x=W(a.l)*a.l,y=W(a.h)*a.h;return I(a.l<=0&&a.h>=0?0:narrow(fl(min(x,y),U)),narrow(ce(max(x,y),U)));}
I hull(I a,I b){return I(min(a.l,b.l),max(a.h,b.h));}
I positive(I a){check(a.h>=0,"nonnegative interval");return I(max(Z(0),a.l),a.h);}
I unit(I a){check(a.h>=0&&a.l<=U,"unit interval");return I(max(Z(0),a.l),min(U,a.h));}
Z isqrt(W a){check(a>=0,"negative sqrt"); if(!a)return 0; Z x=Z(sqrtl((long double)a));while(W(x)*x>a)--x;while(W(x+1)*(x+1)<=a)++x;return x;}
I root(I a){a=positive(a);W lo=W(a.l)*U,hi=W(a.h)*U;Z x=isqrt(lo),y=isqrt(hi);return I(x,y+(W(y)*y<hi));}
double view(Z x){return double(x)/double(U);}
// 2atanh(z) with z <= 1/3; 32 terms, geometric positive tail.
I atanh2(I z){z=positive(z);check(z.h<=rat(34,100).h,"atanh range");I p=z,z2=sq(z),s;for(int j=0;j<32;j++){s=s+p/I(2*j+1);p=p*z2;}I tail=I(2)*p/(I(65)*(I(1)-z2));return I(2)*s+I(0,tail.h);}
I logpoint(Z x){check(x>0,"log domain");Z m=x;int e=0;while(m<U){m*=2;--e;}check(m<2*U,"log range: argument < 2");I a=I::point(m);static const I l2=atanh2(rat(1,3));return atanh2((a-I(1))/(a+I(1)))+I(e)*l2;}
I logarithm(I a){return I(logpoint(a.l).l,logpoint(a.h).h);}
I expplus(Z x){check(x>=0&&x<=16*U,"exp range");I y=I::point(x)/I(16),p(1),s(1);for(int j=1;j<=32;j++){p=p*y/I(j);s=s+p;}I tail=I(2)*p*y/I(33);s=s+I(0,tail.h);for(int j=0;j<4;j++)s=sq(s);return s;}
I exppoint(Z x){return x>=0?expplus(x):I(1)/expplus(-x);}
I exponential(I a){return I(exppoint(a.l).l,exppoint(a.h).h);}
struct TV{I T,V,Vp;};
TV tv(I k,I t,I lt){I r=unit(exponential(I(2)*k*lt));I T=unit((I(1)-r)/(I(1)+r));I V=positive(I(2)*root(positive(t*r))/(I(1)+r));return {T,V,positive(V/t*(rat(1,2)+k*T))};}
TV tv(I k,I t){return tv(k,t,logarithm(t));}
I equation(I k,I t){return t*(rat(1,4)-sq(k))-k*tv(k,t).T;}
struct DP{I D,P;};
DP area(I k,I t){I q=rat(1,4)-sq(k),L=-logarithm(t),v=tv(k,t).V;I u=(t+q*sq(t))/I(2),A=rat(3,4)*sq(t)+q*sq(t)*t/I(3);I x=I(2)*k*L;I B=sq(v)*(L/I(2)+(exponential(x)-exponential(-x))/(I(8)*k));return {I(2)*u+I(4)*q*(A+B),I(8)*(t/I(2)-sq(t)/I(2)+A+B/I(2))};}
const I R=rat(207519,100000),DELTA=rat(1,100);I lambda0;
void scalar(){I ka=rat(164875228,1000000000),kb=rat(164875232,1000000000);I ta=rat(1948413259,10000000000LL),tb=rat(1948413276,10000000000LL),tc=rat(1948413324,10000000000LL),td=rat(1948413342,10000000000LL);check(equation(ka,ta).h<0&&equation(ka,tb).l>0,"low t root");check(equation(kb,tc).h<0&&equation(kb,td).l>0,"high t root");DP a=area(ka,hull(ta,tb)),b=area(kb,hull(tc,td));check(a.D.h<U/2&&b.D.l>U/2,"area bracket");check(a.P.l>R.h,"objective lower");lambda0=I(1)/(rat(1,4)-sq(hull(ka,kb)));printf("scalar: D brackets %.14f %.14f; P* in [%.14f, %.14f]; lambda0 in [%.14f, %.14f]\n",view(a.D.h),view(b.D.l),view(a.P.l),view(b.P.h),view(lambda0.l),view(lambda0.h));}
constexpr int M=1024, N=8, K=300, L0=160, H0=240;
I grid(int i){return I::point(Z(i)*(U/M));}
void local(){I l=grid(L0),u=grid(H0);check(equation(rat(14,100),l).l>0&&equation(rat(19,100),u).h<0,"local k bracket");Z margin=numeric_limits<Z>::max();for(int j=280;j<380;j++){I k=hull(rat(j,2000),rat(j+1,2000)),q=rat(1,4)-sq(k),lam=I(1)/q;I a=(I(2)+I(2)*q*u+lam/(I(2)*u))/I(8),b=lam*k*sq(tv(k,u).Vp)/(I(4)*tv(k,l).T);check(a.l>0&&b.l>0,"local weights");a=I::point(a.l);b=I::point(b.l);Z H=0;for(int i=L0;i<H0;i++){I t=hull(grid(i),grid(i+1)),T=tv(k,t).T;I h=rat(1,2)+q*t+lam*sq(k)/(I(2)*t)*positive(I(1)-sq(T))*(I(1)+I(2)*k*T);H=max(H,h.h);}I d=a+b-root(sq(a)+sq(b))-I::point(H)/I(2);check(d.l>0,"local spectral gap");margin=min(margin,d.l);}printf("local spectral margin >= %.12f\n",view(margin));}
struct Param{I k,q,lam;array<I,M+1> f,T,V,Vp;};
array<I,M+1> logs;vector<Param> P;
Param makeparam(int i){double m=(i+.5)/K,lo=0,hi=.5;for(int j=0;j<60;j++){double k=(lo+hi)/2;if(m*(.25-k*k)>k*tanh(k*log(1/m)))lo=k;else hi=k;}Z num=llround((lo+hi)/2*(1<<24));check(num>0&&num<(1<<23),"parameter range");Param p;p.k=rat(num,1<<24);check(p.k.l==p.k.h,"exact dyadic");p.q=rat(1,4)-sq(p.k);p.lam=I(1)/p.q;p.T[0]=I(1);p.V[0]=p.Vp[0]=p.f[0]=I(0);for(int j=1;j<=M;j++){I t=grid(j);TV w=j==M?TV{I(0),I(1),rat(1,2)}:tv(p.k,t,logs[j]);p.T[j]=w.T;p.V[j]=w.V;p.Vp[j]=w.Vp;p.f[j]=(rat(1,2)-p.lam/I(8))*t+sq(t)/I(4)+p.q*sq(t)*t/I(6)-p.lam*p.k*t*w.T/I(2);}return p;}
struct Box{array<int,N> l,u;};
// Flow dual: -w*d^2 <= -2*b*d + b^2/w, for w>0. Choose b on exact dyadic grid.
// For w=0 choose b=0. Flow need not be optimal or derived from a feasible trial point.
Z bound(const Box&B,const Param&p){array<I,N> l,u,a,c,w;array<double,N> x{};for(int i=0;i<N;i++){l[i]=grid(B.l[i]);u[i]=grid(B.u[i]);I fl=I::point(p.f[B.l[i]].h),fu=I::point(p.f[B.u[i]].h);a[i]=B.l[i]==B.u[i]?I(0):I::point(((fu-fl)/(u[i]-l[i])).l);c[i]=I::point(max((fl-a[i]*l[i]).h,(fu-a[i]*u[i]).h));x[i]=(view(l[i].l)+view(u[i].h))/2;}
for(int i=0;i<N;i++){int j=(i+1)%N;I s=u[i]+u[j];I Wt; if(i%2==0){if(s.l==0){w[i]=I(0);continue;}Wt=(I(2)+p.q*s)/I(8)+p.lam/(I(8)*s);}else{if(s.l==0||(B.l[i]==M&&B.l[j]==M)){w[i]=I(0);continue;}I den=I(2)*(p.T[B.l[i]]+p.T[B.l[j]]);if(den.l<=0){w[i]=I(0);continue;}int A=max(B.u[i],B.u[j]),C=min(B.u[i],B.u[j]);I sec=A==C?p.Vp[A]:(p.V[A]-p.V[C])/(grid(A)-grid(C));sec=I::point(max(Z(0),sec.l));Wt=p.lam*p.k*sq(sec)/I::point(den.h);}
w[i]=I::point(min(Z(10000)*U,max(Z(0),Wt.l)));}
// Floating point is only a way to choose the exact integer flows. No proof arithmetic here.
for(int step=0;step<12;step++)for(int i=0;i<N;i++){int j=(i+7)%N,k=(i+1)%N;double wj=view(w[j].l),wi=view(w[i].l),den=2*(wj+wi);x[i]=den>0?clamp((view(a[i].l)+2*wj*x[j]+2*wi*x[k])/den,view(l[i].l),view(u[i].h)):(a[i].l>=0?view(u[i].h):view(l[i].l));}
array<I,N> b;I total=p.lam/I(2);for(int i=0;i<N;i++){int j=(i+1)%N;if(w[i].l==0){b[i]=I(0);continue;}double y=double(w[i].l)*(x[i]-x[j]);check(isfinite(y)&&abs(y)<double(numeric_limits<Z>::max()/4),"trial flow range");b[i]=I::point(llround(y));total=total+b[i]*(b[i]/w[i]);}
for(int i=0;i<N;i++){int j=(i+7)%N;I g=a[i]-I(2)*b[i]+I(2)*b[j];total=total+c[i]+I::point(max((g*l[i]).h,(g*u[i]).h));}
// Uniform band |D-1/2| <= DELTA: compare to the supporting tangent at D=1/2.
I dl=p.lam-lambda0;Z v=max(narrow(-W(dl.l)),dl.h);total=total+DELTA*I::point(max(Z(0),v));return total.h;}
long long nodes=0,prune=0,loc=0,nempty=0;int depthmax=0;Z worst=numeric_limits<Z>::min();
bool dfs(Box b,int depth){++nodes;check(nodes<=3000000,"node cap");depthmax=max(depthmax,depth);for(int i=1;i<N;i++){b.u[i]=min(b.u[i],b.u[0]);b.l[0]=max(b.l[0],b.l[i]);if(b.u[i]<b.l[i]){++nempty;return true;}}if(b.l[0]>b.u[0]){++nempty;return true;}int ml=0,mu=0;bool local=true;for(int i=0;i<N;i++){ml+=b.l[i];mu+=b.u[i];local&=b.l[i]>=L0&&b.u[i]<=H0;}if(local){++loc;return true;}
int keys[3]={min(K-1,(ml+mu)*K/(16*M)),min(K-1,ml*K/(8*M)),min(K-1,mu*K/(8*M))};Z val=numeric_limits<Z>::max();for(int j=0;j<3;j++){if(j&&keys[j]==keys[0])continue;if(j==2&&keys[j]==keys[1])continue;val=min(val,bound(b,P[keys[j]]));if(val<R.l){++prune;worst=max(worst,val);return true;}}
int j=-1,width=0;for(int i=0;i<N;i++)if(b.u[i]-b.l[i]>width){width=b.u[i]-b.l[i];j=i;}if(width<=1){fprintf(stderr,"uncovered depth %d upper %.15f: ",depth,view(val));for(int i=0;i<N;i++)fprintf(stderr,"[%d,%d] ",b.l[i],b.u[i]);fputc('\n',stderr);return false;}int mid=(b.l[j]+b.u[j])/2;Box a=b,c=b;a.u[j]=mid;c.l[j]=mid;return dfs(a,depth+1)&&dfs(c,depth+1);}
int main(){try{scalar();local();for(int i=1;i<=M;i++)logs[i]=logarithm(grid(i));P.reserve(K);for(int i=0;i<K;i++)P.push_back(makeparam(i));puts("parameter intervals completed");fflush(stdout);Box b;b.l.fill(0);b.u.fill(M);check(dfs(b,0),"incomplete cover");check(nodes==2*(prune+loc+nempty)-1,"tree invariant");printf("global area band: nodes %lld prunes %lld local %lld nempty %lld depth %d max certified %.14f < %.14f\n",nodes,prune,loc,nempty,depthmax,view(worst),view(R.l));puts("PASS independent fixed-point certificate, deficit band [0.49,0.51]");return 0;}catch(exception&e){fprintf(stderr,"FAIL %s\n",e.what());return 1;}}
