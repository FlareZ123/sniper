// Rigorous integer-interval branch-and-bound for the 3-coloring entropy.
// Floating-point operations choose arbitrary positive dual and tangent points only.
// Every accepted box is certified with exact signed/unsigned integer arithmetic.
#include <array>
#include <algorithm>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <cassert>
#include <unordered_map>
using namespace std;
using I=int64_t; using U=uint64_t; using W=__int128_t;
constexpr I Q=I(1)<<40; // fixed-point scale
constexpr int D=1<<12,T=1<<16,LAM=1<<12;
constexpr int K=12,KT=16,KL=12;
using A=array<int,6>;
struct Intv{I lo,hi;};
// All denominators strictly positive; exact directed rounding, incl. negative.
I flo(W a,I b){assert(b>0); W r=a/b; if(a%b<0)--r; assert(r>=INT64_MIN&&r<=INT64_MAX);return (I)r;}
I cei(W a,I b){assert(b>0); W r=a/b; if(a%b>0)++r; assert(r>=INT64_MIN&&r<=INT64_MAX);return (I)r;}
// for n>=m>0 and n<=2m, logarithm of n/m. Series at u=(n-m)/(n+m).
// J=16, tail <= 2*(1/3)^33/(33*(1-1/9)) < 1/Q.
Intv logmant(U n,U m){assert(m>0&&n>=m&&n<=2*m&&n+m<=INT64_MAX);
 I ul=flo(W(n-m)*Q,n+m),uh=cei(W(n-m)*Q,n+m);
 I ll=flo(W(ul)*ul,Q),hh=cei(W(uh)*uh,Q),pl=ul,ph=uh,sl=0,sh=0;
 for(int j=0;j<16;j++){
  sl+=flo(2*W(pl),2*j+1);sh+=cei(2*W(ph),2*j+1);
  pl=flo(W(pl)*ll,Q);ph=cei(W(ph)*hh,Q);
 }
 return {sl,sh+1};
}
const Intv log2I=logmant(2,1);
Intv logint(U n){assert(n>0&&n<(U(1)<<62)); int k=63-__builtin_clzll(n);U m=U(1)<<k;auto r=logmant(n,m);return {r.lo+k*log2I.lo,r.hi+k*log2I.hi};}
Intv logdyad(U n,int k){auto r=logint(n);return {r.lo-k*log2I.hi,r.hi-k*log2I.lo};}
array<I,D+1> fup;
array<I,T+1> logtauLo;
array<I,LAM+1> loglambdaLo;
array<int,2*D+1> lambdaChoice;
const int rows[3][2]={{0,1},{2,3},{4,5}},cols[3][2]={{2,4},{0,5},{1,3}};
long long nodes=0,leaves=0,nempty=0;int maxdepth=0;W worst=-W(1000)*D*Q;
// threshold is exactly 44/25=1.76.
bool accepted(W ub){return 25*ub<=44*W(D)*Q;}
// All l_i,u_i represent multiples of 1/D. Retain every point in box
// satisfying simplex constraint and x_0>=x_i. Simultaneous color relabeling
// maps any maximal off-diagonal entry to coordinate 0.
bool tighten(A&l,A&u){
 for(int iter=0;iter<12;iter++){
  A oldl=l,oldu=u; int sl=0,su=0;
  for(int i=0;i<6;i++){sl+=l[i];su+=u[i];}
  if(sl>D||su<D)return false;
  for(int i=0;i<6;i++){l[i]=max(l[i],D-su+oldu[i]);u[i]=min(u[i],D-sl+oldl[i]);}
  l[0]=max(l[0],D/6); // floor; valid for continuous simplex
  for(int i=1;i<6;i++){l[0]=max(l[0],l[i]);u[i]=min(u[i],u[0]);}
  for(int i=0;i<6;i++)if(l[i]>u[i])return false;
  if(l==oldl&&u==oldu)break;
 }
 return true;
}
unordered_map<U,I> cache;
I logup(U n,int k){auto it=cache.find(n);I a;if(it==cache.end()){a=logint(n).hi;cache.emplace(n,a);}else a=it->second;return a-k*log2I.lo;}
// Upper bound on D Q times F(M); no floating-point data is trusted.
W bound(const A&l,const A&u){
 I c[6]={},C=0;int sl=0,su=0;for(int i=0;i<6;i++){sl+=l[i];su+=u[i];}
 assert(sl<=D&&su>=D);
 for(auto g:{rows,cols}){
  int a[3],b[3],x[3];U p=0,q=0;
  for(int j=0;j<3;j++){
   int i=g[j][0],k=g[j][1];a[j]=max(l[i]+l[k],D-su+u[i]+u[k]);b[j]=min(u[i]+u[k],D-sl+l[i]+l[k]);
   assert(0<=a[j]&&a[j]<=b[j]&&b[j]<=D);
   x[j]=lambdaChoice[a[j]+b[j]];assert(1<=x[j]&&x[j]<=LAM);
   U t=x[j],t3=t*t*t;p+=t3;q+=t3*t;
  }
  C+=logup(p,3*KL)+logup(q,4*KL);
  for(int j=0;j<3;j++){
   I slope=a[j]<b[j]?cei(W(fup[b[j]]-fup[a[j]])*D,b[j]-a[j]):0;
   // Convex f(t)=t log t lies below secant of upper endpoints;
   // increasing slope anchored at left endpoint preserves upper bound.
   I intercept=fup[a[j]]-flo(W(slope)*a[j],D);
   C+=7*intercept;
   for(int k=0;k<2;k++)c[g[j][k]]+=7*(slope-loglambdaLo[x[j]]);
  }
 }
 // Floating-point heuristic for tangent points. No acceptance uses its values.
 double v[6]; for(int i=0;i<6;i++)v[i]=exp(double(c[i])/(7.*Q)-1.);
 double low=-60,high=60;
 for(int it=0;it<32;it++){
  double mid=(low+high)/2,sum=0,e=exp(-mid);
  for(int i=0;i<6;i++)sum+=clamp(v[i]*e,l[i]/(double)D,u[i]/(double)D);
  if(sum>1)low=mid;else high=mid;
 }
 double t=(low+high)/2;
 I cc[6];array<int,6> order;
 for(int i=0;i<6;i++){
  double x=clamp(v[i]*exp(-t),l[i]/(double)D,u[i]/(double)D);
  int tau=clamp((int)llround(x*T),1,T);assert(1<=tau&&tau<=T);
  // -7 x log x <= 7 tau - 7 (1+log tau) x.
  C+=cei(W(7)*tau*Q,T);cc[i]=c[i]-7*(Q+logtauLo[tau]);order[i]=i;
 }
 // Maximize linear upper bound over interval box intersect simplex.
 sort(order.begin(),order.end(),[&](int i,int j){return cc[i]>cc[j];});
 W ans=W(D)*C;int remain=D-sl;
 for(int i=0;i<6;i++)ans+=W(cc[i])*l[i];
 for(int i:order){int d=min(remain,u[i]-l[i]);ans+=W(cc[i])*d;remain-=d;}
 assert(remain==0);return ans;
}
void rec(A l,A u,int depth){
 nodes++;maxdepth=max(maxdepth,depth);if(!tighten(l,u)){nempty++;return;}W ub=bound(l,u);
 if(accepted(ub)){leaves++;worst=max(worst,ub);return;}
 int i=0;for(int j=1;j<6;j++)if(u[j]-l[j]>u[i]-l[i])i=j;
 if(u[i]-l[i]<=1){fprintf(stderr,"FAILED upper %.12g depth %d l ",double(ub)/D/Q,depth);for(auto x:l)fprintf(stderr,"%d ",x);fprintf(stderr," u ");for(auto x:u)fprintf(stderr,"%d ",x);fprintf(stderr,"\n");exit(2);}
 int m=(l[i]+u[i])/2;A v=u;v[i]=m;rec(l,v,depth+1);v=l;v[i]=m;rec(v,u,depth+1);
}
int main(int argc,char**argv){
 // Exact log tail certificate: 2/(1-1/9)/(33*3^33)<1/Q.
 W p3=1;for(int i=0;i<33;i++)p3*=3;assert(9*W(Q)<4*33*p3);
 for(int i=1;i<=D;i++)fup[i]=cei(W(i)*logdyad(i,K).hi,D);
 for(int i=1;i<=T;i++)logtauLo[i]=logdyad(i,KT).lo;
 for(int i=1;i<=LAM;i++)loglambdaLo[i]=logdyad(i,KL).lo;
 for(int i=0;i<=2*D;i++)lambdaChoice[i]=clamp((int)llround(LAM*pow(max(i/(2.*D),1./D),2./7)),1,LAM);
 // Exact check log(583/100)>44/25, and (583/100)^2<2187/64.
 auto a=logint(583),b=logint(100);assert(25*W(a.lo-b.hi)>44*W(Q));assert(64*583LL*583<2187LL*100*100);
 A l{},u;u.fill(D);
 if(argc==3){l[0]=atoi(argv[1]);u[0]=atoi(argv[2]);assert(0<=l[0]&&l[0]<=u[0]&&u[0]<=D);}
 rec(l,u,0);printf("PASS: nodes %lld leaves %lld empty %lld depth %d worst upper %.12f; cache %zu; exact threshold 44/25.\n",nodes,leaves,nempty,maxdepth,double(worst)/D/Q,cache.size());
}
