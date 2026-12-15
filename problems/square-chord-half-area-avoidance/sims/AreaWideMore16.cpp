// A16 extends A137's center-containing certificate to deficit <= 53/100. Original immutable source 508b761148b17d4350b20b81e418d8afb84212e4, blob 20f0dd4ad6bbc303cd1ee1e5573d0a5b38c464bd.
// Uniform square-chord optimum certificate, for 0<D<=1/2.
// Agent 137. All proof comparisons are binary64 outward intervals; no trusted libm transcendentals.
// Derived from the switch-cycle variational method, with a new area-uniform tangent target.
#include <algorithm>
#include <array>
#include <cassert>
#include <cfenv>
#include <cfloat>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <limits>
#include <stdexcept>
#include <vector>
using namespace std;
static_assert(FLT_EVAL_METHOD==0 && numeric_limits<double>::is_iec559);
void ck(bool b,const char* s){if(!b)throw runtime_error(s);}
double dn(double x){ck(isfinite(x),"nonfinite");return nextafter(x,-INFINITY);}
double up(double x){ck(isfinite(x),"nonfinite");return nextafter(x,INFINITY);}
struct I{double l,h;I(double x=0):l(x),h(x){ck(isfinite(x),"bad input");}I(double a,double b):l(a),h(b){ck(isfinite(a)&&isfinite(b)&&a<=b,"bad interval");}};
I operator+(I a,I b){return {dn(a.l+b.l),up(a.h+b.h)};} I operator-(I a,I b){return {dn(a.l-b.h),up(a.h-b.l)};} I operator-(I a){return {-a.h,-a.l};}
I operator*(I a,I b){double x=a.l*b.l,y=a.l*b.h,z=a.h*b.l,w=a.h*b.h;return {dn(min({x,y,z,w})),up(max({x,y,z,w}))};}
I operator/(I a,I b){ck(b.l>0||b.h<0,"zero denominator");return a*I(dn(1/b.h),up(1/b.l));}
I sq(I a){double x=a.l*a.l,y=a.h*a.h;return {a.l<=0&&a.h>=0?0:max(0.,dn(min(x,y))),up(max(x,y))};}
I nn(I a){ck(a.h>=0,"nonnegative expected");return {max(0.,a.l),a.h};}
I unit(I a){ck(a.h>=0&&a.l<=1,"unit expected");return {max(0.,a.l),min(1.,a.h)};}
I rootpoint(double x){ck(x>=0,"sqrt domain");if(x==0)return 0;double a=sqrt(x),b=a;ck(a>0&&isfinite(a),"sqrt guess");int n=0;while(sq(I(a)).h>x){a=dn(a);ck(++n<100,"sqrt lower");}n=0;while(sq(I(b)).l<x){b=up(b);ck(++n<100,"sqrt upper");}return {a,b};}
I root(I a){a=nn(a);return {rootpoint(a.l).l,rootpoint(a.h).h};}
I atanh2(I z){z=nn(z);ck(z.h<.34,"log series");I zz=sq(z),p=z,s(0);for(int i=0;i<32;i++){s=s+p/I(2*i+1);p=p*zz;}I tail=I(2)*p/(I(65)*(I(1)-zz));return I(2)*s+I(0,tail.h);}
I logpoint(double x){ck(x>0,"log domain");if(x==1)return 0;int e;double m=frexp(x,&e)*2;--e;I z=(I(m)-I(1))/(I(m)+I(1));static I log2=atanh2(I(1)/I(3));return atanh2(z)+I(e)*log2;}
I logI(I a){return {logpoint(a.l).l,logpoint(a.h).h};}
I epos(double x){ck(x>=0&&x<=16,"exp range");if(x==0)return 1;I y=nn(I(x)/I(16)),term(1),sum(1);for(int i=1;i<=32;i++){term=term*y/I(i);sum=sum+term;}I tail=I(2)*term*y/I(33);sum=sum+I(0,tail.h);for(int i=0;i<4;i++)sum=sq(sum);return sum;}
I epoint(double x){return x>=0?epos(x):I(1)/epos(-x);}
I expI(I a){return {epoint(a.l).l,epoint(a.h).h};}
struct TV{I T,V,Vp;};
TV tvlog(I k,I t,I lt){I r=unit(expI(I(2)*k*lt));I T=unit((I(1)-r)/(I(1)+r));I V=nn(I(2)*root(nn(t*r))/(I(1)+r));return {T,V,nn(V/t*(I(.5)+k*T))};}
TV tv(I k,I t){return tvlog(k,t,logI(t));}
I eq(I k,I t){return t*(I(.25)-sq(k))-k*tv(k,t).T;}
I fval(I k,I t){I q=I(.25)-sq(k),la=I(1)/q;return (I(.5)-la/I(8))*t+sq(t)/I(4)+q*sq(t)*t/I(6)-la*k*t*tv(k,t).T/I(2);}
// All roots are bracketed by certified signs. Floating bisection is only a guess.
I troot(double k){double l=0,h=1;for(int z=0;z<60;z++){double t=(l+h)/2;if(t*(.25-k*k)>k*tanh(-k*log(t)))h=t;else l=t;}double m=(l+h)/2,eps=ldexp(1.,-40);for(int j=0;j<20;j++,eps*=2){double a=m-eps,b=m+eps;if(a>0&&b<1&&eq(I(k),I(a)).h<0&&eq(I(k),I(b)).l>0)return {a,b};}throw runtime_error("troot not bracketed");}
I kroot(double t){double l=0,h=.5;for(int z=0;z<60;z++){double k=(l+h)/2;if(t*(.25-k*k)>k*tanh(-k*log(t)))l=k;else h=k;}double m=(l+h)/2,eps=ldexp(1.,-40);for(int j=0;j<20;j++,eps*=2){double a=m-eps,b=m+eps;if(a>0&&b<.5&&eq(I(a),I(t)).l>0&&eq(I(b),I(t)).h<0)return {a,b};}throw runtime_error("kroot not bracketed");}
struct DP{I D,P;};
DP area(double k){I K(k),t=troot(k),q=I(.25)-sq(K),L=-logI(t);TV w=tv(K,t);I u=(t+q*sq(t))/I(2);I A=I(.75)*sq(t)+q*sq(t)*t/I(3);I x=I(2)*K*L,sh=(expI(x)-expI(-x))/I(2),B=sq(w.V)*(L/I(2)+sh/(I(4)*K));return {I(2)*u+I(4)*q*(A+B),I(8)*(t/I(2)-sq(t)/I(2)+A+B/I(2))};}
constexpr int M=1024,KN=900,N=8;
// Exact binary rational KB. A theorem for all deficits in (0,1/2].
constexpr double KB=3./8;
array<I,M+1> logs;
struct Param{I k,q,la;double target;array<I,M+1> f,T,V,Vp;};
vector<Param> pars;
Param param(double m,DP b){
 I kr=kroot(m); // choose an exact 24-bit dyadic near the bracket midpoint
 double k=ldexp(double(llround(ldexp((kr.l+kr.h)/2,24))),-24);ck(k>0&&k<.5,"dyadic k");
 Param p;p.k=I(k);p.q=I(.25)-sq(p.k);p.la=I(1)/p.q;
 // lower bound on inf_D [P_sym(D)-lambda D], using strict convexity of P_sym.
 if(k>KB)p.target=(b.P-p.la*b.D).l;else p.target=(I(8)*fval(p.k,troot(k))).l;
 p.T[0]=1;p.V[0]=0;p.Vp[0]=0;p.f[0]=0;
 for(int j=1;j<=M;j++){I t(double(j)/M);TV v=j==M?TV{I(0),I(1),I(.5)}:tvlog(p.k,t,logs[j]);p.T[j]=v.T;p.V[j]=v.V;p.Vp[j]=v.Vp;p.f[j]=(I(.5)-p.la/I(8))*t+sq(t)/I(4)+p.q*sq(t)*t/I(6)-p.la*p.k*t*v.T/I(2);}
 return p;
}
vector<pair<int,int>> localbands;
// A local band handles every switch vector in it, at every target area: k matched to mean.
bool band(int L,int U,double& margin){
 I l(double(L)/M),u(double(U)/M);I kl=kroot(l.l),ku=kroot(u.h);double a0=kl.l,b0=ku.h;int parts=max(1,int(ceil((b0-a0)*4000)));margin=INFINITY;
 // adjacent dyadic subdivision endpoints, with exact coverage of [a0,b0].
 // The interpolated endpoints themselves are treated as exact binary64 values.
 vector<double> cuts(parts+1);cuts[0]=a0;cuts[parts]=b0;for(int i=1;i<parts;i++)cuts[i]=a0+(b0-a0)*double(i)/parts;
 for(int i=0;i<parts;i++){
  ck(cuts[i]<=cuts[i+1],"nonmonotone parameter partition");I k(cuts[i],cuts[i+1]),q=I(.25)-sq(k),la=I(1)/q;
  TV wl=tv(k,l),wu=tv(k,u);I aa=(I(2)+I(2)*q*u+la/(I(2)*u))/I(8),bb=la*k*sq(wu.Vp)/(I(4)*wl.T);if(aa.l<=0||bb.l<=0)return false;
  I a(aa.l),b(bb.l);I gamma=a+b-root(sq(a)+sq(b));double H=0;
  for(int j=L;j<U;j++){I t(double(j)/M,double(j+1)/M),T=tv(k,t).T;I h=I(.5)+q*t+la*sq(k)/(I(2)*t)*nn(I(1)-sq(T))*(I(1)+I(2)*k*T);H=max(H,h.h);}
  double d=(gamma-I(H)/I(2)).l;if(!(d>0))return false;margin=min(margin,d);
 }
 return true;
}
struct Box{array<int,N> l,u;};
// Return bound on F_lambda - inf(P_sym(D)-lambda D).
double bound(const Box& box,const Param& p){
 array<double,N> l{},u{},a{},c{},w{},x{};
 for(int i=0;i<N;i++){l[i]=double(box.l[i])/M;u[i]=double(box.u[i])/M;x[i]=(l[i]+u[i])/2;double fl=p.f[box.l[i]].h,fu=p.f[box.u[i]].h;a[i]=l[i]==u[i]?0:(fu-fl)/(u[i]-l[i]);c[i]=max((I(fl)-I(a[i])*I(l[i])).h,(I(fu)-I(a[i])*I(u[i])).h);}
 for(int i=0;i<N;i++){
  int j=(i+1)%N;double L=u[i]+u[j];I W;
  if(i%2==0){if(L==0){w[i]=0;continue;}W=(I(2)+p.q*I(L)+p.la/I(L))/I(8);}
  else{if(L==0||(l[i]==1&&l[j]==1)){w[i]=0;continue;}I den=I(2)*(p.T[box.l[i]]+p.T[box.l[j]]);int U=max(box.u[i],box.u[j]),V=min(box.u[i],box.u[j]);I sec=U==V?p.Vp[U]:(p.V[U]-p.V[V])/I(double(U-V)/M);if(den.l<=0){w[i]=0;continue;}W=p.la*p.k*sq(I(max(0.,sec.l)))/I(den.h);}
  w[i]=min(1e6,max(0.,W.l));
 }
 for(int s=0;s<10;s++)for(int i=0;i<N;i++){int j=(i+7)%N,k=(i+1)%N;double den=2*(w[j]+w[i]);x[i]=den>0?max(l[i],min(u[i],(a[i]+2*w[j]*x[j]+2*w[i]*x[k])/den)):(a[i]>=0?u[i]:l[i]);}
 I val(-p.target);
 for(int i=0;i<N;i++){ck(x[i]>=l[i]&&x[i]<=u[i],"trial outside");int j=(i+7)%N,k=(i+1)%N;I dx=I(x[i])-I(x[k]),dy=I(x[i])-I(x[j]);val=val+I(c[i])+I(a[i])*I(x[i])-I(w[i])*sq(dx);I grad=I(a[i])-I(2)*I(w[j])*dy-I(2)*I(w[i])*dx;I gl=grad*(I(l[i])-I(x[i])),gu=grad*(I(u[i])-I(x[i]));val=val+I(max(gl.h,gu.h));}
 return val.h;
}
long long nodes=0,prunes=0,local=0,small=0,empty_boxes=0;int depthmax=0;double worst=-INFINITY;
bool dfs(Box b,int depth){
 ++nodes;depthmax=max(depthmax,depth);ck(nodes<=20000000,"node limit");
 for(int i=1;i<N;i++){b.u[i]=min(b.u[i],b.u[0]);b.l[0]=max(b.l[0],b.l[i]);if(b.u[i]<b.l[i]){++empty_boxes;return true;}}
 if(b.l[0]>b.u[0]){++empty_boxes;return true;}
 int L=*min_element(b.l.begin(),b.l.end()),U=*max_element(b.u.begin(),b.u.end());for(auto [l,u]:localbands)if(L>=l&&U<=u){++local;return true;}
 int ml=0,mu=0;for(int i=0;i<N;i++){ml+=b.l[i];mu+=b.u[i];}
 if(mu<=16){++small;return true;}
 auto key=[](double m){return m<1./64?max(0,min(63,int(m*4096))):64+max(0,min(KN-1,int(m*KN)));};int k0=key((ml+mu)/(16.*M)),kl=key(ml/(8.*M)),ku=key(mu/(8.*M));
 double val=bound(b,pars[k0]);if(val<0){++prunes;worst=max(worst,val);return true;}if(kl!=k0){val=min(val,bound(b,pars[kl]));if(val<0){++prunes;worst=max(worst,val);return true;}}if(ku!=k0&&ku!=kl){val=min(val,bound(b,pars[ku]));if(val<0){++prunes;worst=max(worst,val);return true;}}
 int j=-1,width=0;for(int i=0;i<N;i++)if(b.u[i]-b.l[i]>width){width=b.u[i]-b.l[i];j=i;}
 if(j<0||width<=1){fprintf(stderr,"unproved depth %d upper %.17g nodes %lld\n",depth,val,nodes);for(int i=0;i<N;i++)fprintf(stderr,"[%d,%d] ",b.l[i],b.u[i]);fprintf(stderr,"\n");return false;}
 int mid=(b.l[j]+b.u[j])/2;Box a=b,c=b;a.u[j]=mid;c.l[j]=mid;return dfs(a,depth+1)&&dfs(c,depth+1);
}
int main(){try{
 ck(fegetround()==FE_TONEAREST,"round-to-nearest required");DP b=area(KB);printf("D(KB) in [%.17g,%.17g]\n",b.D.l,b.D.h);ck(b.D.l>(I(91)/I(100)).h,"desired deficit interval");
 vector<pair<int,int>> bands={{1,4},{2,8},{4,16},{8,32},{16,48},{32,80},{48,112},{64,128},{96,160}};
 for(int l=112;l<400;l+=16)bands.push_back({l,l+40});
 for(int l=400;l<560;l+=10)bands.push_back({l,l+28});
 for(int l=560;l<664;l+=6)bands.push_back({l,l+20});
 for(int l=664;l<730;l+=4)bands.push_back({l,l+12});
 for(auto [l,u]:bands){double margin;if(band(l,u,margin)){localbands.emplace_back(l,u);printf("local band %d %d margin %.12g\n",l,u,margin);fflush(stdout);}else printf("band %d %d not certified (will not use)\n",l,u);}
 ck(!localbands.empty(),"no local bands");for(int j=1;j<=M;j++)logs[j]=logI(I(double(j)/M));pars.reserve(KN+64);for(int j=0;j<64;j++)pars.push_back(param((j+.5)/4096,b));for(int j=0;j<KN;j++)pars.push_back(param((j+.5)/KN,b));puts("parameter targets complete");fflush(stdout);
 Box rootbox;rootbox.l.fill(0);rootbox.u.fill(M);ck(dfs(rootbox,0),"incomplete cover");ck(nodes==2*(prunes+local+small+empty_boxes)-1,"tree count");printf("global area-uniform cover: nodes=%lld strict-prunes=%lld local=%lld small=%lld empty_boxes=%lld maxdepth=%d worst difference %.17g\n",nodes,prunes,local,small,empty_boxes,depthmax,worst);puts("PASS for all-near area in [9/100,1)");return 0;
 }catch(const exception& e){fprintf(stderr,"FAIL %s\n",e.what());return 1;}}
