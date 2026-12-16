// Exact fixed-point ball certificates for Royle--Sokal B.12.
// All numerical enclosures use signed integer arithmetic. The floating sqrt
// seed is optional; its result is adjusted and certified by exact inequalities.
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <stdexcept>
#include <vector>
using namespace std;
using R=int64_t; using W=__int128_t; using U=__uint128_t;
constexpr R S=R(1)<<48, LIMIT=R(1)<<60;
struct TooWide{};
R checked(W x){if(x < -LIMIT || x > LIMIT)throw TooWide{};return R(x);}
W floorq(W a,W b){if(!b)throw TooWide{};if(b<0){a=-a;b=-b;}W q=a/b;if(a<0&&a%b)--q;return q;}
R fl(W a,W b){return checked(floorq(a,b));}
R ce(W a,W b){return checked(-floorq(-a,b));}
R add(R a,R b){return checked(W(a)+b);} R sub(R a,R b){return checked(W(a)-b);}
R um(R a,R b){if(a<0||b<0)throw TooWide{};return ce(W(a)*b,S);} R dm(R a,R b){if(a<0||b<0)throw TooWide{};return fl(W(a)*b,S);}
R ud(R a,R b){if(a<0||b<=0)throw TooWide{};return ce(W(a)*S,b);}
// x,y are bounded by LIMIT=2^60; x^2+y^2 < 2^122. The exact
// adjustment makes sqrtl irrelevant to certificate soundness.
R isqrt(U v){long double guess=sqrtl((long double)v);if(!(guess>=0&&guess<=(long double)(R(1)<<62)))throw TooWide{};U r=R(guess);while(r*r>v)--r;while((r+1)*(r+1)<=v)++r;return checked(W(r));}
struct I{R l,h; I(R a=0):l(a),h(a){} I(R a,R b):l(a),h(b){if(a>b)throw TooWide{};}};
I operator+(I a,I b){return {add(a.l,b.l),add(a.h,b.h)};} I operator-(I a,I b){return {sub(a.l,b.h),sub(a.h,b.l)};}
I operator-(I a){return {-a.h,-a.l};}
I operator*(I a,I b){W p=W(a.l)*b.l,q=W(a.l)*b.h,r=W(a.h)*b.l,s=W(a.h)*b.h;return {fl(min({p,q,r,s}),S),ce(max({p,q,r,s}),S)};}
I operator/(I a,I b){if(b.l<=0&&b.h>=0)throw TooWide{};R l=LIMIT,h=-LIMIT;for(R x:{a.l,a.h})for(R y:{b.l,b.h}){l=min(l,fl(W(x)*S,y));h=max(h,ce(W(x)*S,y));}return {l,h};}
I sq(I a){W l=W(a.l)*a.l,h=W(a.h)*a.h;return {a.l<=0&&a.h>=0?0:fl(min(l,h),S),ce(max(l,h),S)};}
I norm(R a,R b){U v=U(W(a)*a)+U(W(b)*b);R r=isqrt(v);return {r,checked(W(r)+(U(r)*r!=v))};}
struct B{R x,y,r; B(R a=0,R b=0,R c=0):x(a),y(b),r(c){if(a < -LIMIT||a > LIMIT||b < -LIMIT||b > LIMIT||c<0||c>LIMIT)throw TooWide{};}};
B rect(I a,I b,R extra=0){R x=R(floorq(W(a.l)+a.h,2)),y=R(floorq(W(b.l)+b.h,2));R ex=max(x-a.l,a.h-x),ey=max(y-b.l,b.h-y);return {x,y,add(norm(ex,ey).h,extra)};}
B operator+(B a,B b){return {add(a.x,b.x),add(a.y,b.y),add(a.r,b.r)};} B operator-(B a,B b){return {sub(a.x,b.x),sub(a.y,b.y),add(a.r,b.r)};}
B operator*(B a,B b){W t=W(norm(a.x,a.y).h)*b.r+W(norm(b.x,b.y).h)*a.r+W(a.r)*b.r;R r=ce(t,S);W x=W(a.x)*b.x-W(a.y)*b.y,y=W(a.x)*b.y+W(a.y)*b.x;return rect({fl(x,S),ce(x,S)},{fl(y,S),ce(y,S)},r);}
B scale(B a,int d){if(d<=0)throw TooWide{};return rect({fl(a.x,d),ce(a.x,d)},{fl(a.y,d),ce(a.y,d)},ce(a.r,d));}
B inv(B a){I m=norm(a.x,a.y);R gap=sub(m.l,a.r);if(gap<=0)throw TooWide{};R den=dm(m.l,gap);if(den<=0)throw TooWide{};W w=W(a.x)*a.x+W(a.y)*a.y;I s(fl(w,S),ce(w,S));return rect(I(a.x)/s,-I(a.y)/s,ud(a.r,den));}
B power(B a,int d){B r(S);while(d){if(d&1)r=r*a;d>>=1;if(d)a=a*a;}return r;}
B mu_arc(R l,R h){R t=R(floorq(W(l)+h,2));if(!(l<t&&t<h)||W(l)+h!=2*W(t))throw TooWide{};I a(t),b=I(S)+sq(a);return rect((-I(2*S)*a)/b,(I(S)-sq(a))/b,sub(h,l));}
int label(B a){if(a.x>a.r)return 0;if(a.y>a.r)return 1;if(-a.x>a.r)return 2;if(-a.y>a.r)return 3;return -1;}
struct Check {int d,N; uint64_t tries=0,leaves=0;int maxdepth=0; vector<int> first,last;vector<int64_t> sum;Check(int d_,int n):d(d_),N(n),first(n+1,-1),last(n+1,-1),sum(n+1){}
 int try_arc(R l,R h,vector<int>&labs){tries++;int n=1;try{B mu=mu_arc(l,h),y(0);for(n=1;n<=N;n++){int k=label(mu*y-B(checked(W(d)*S)));if(k<0)return n;labs[n]=k;if(n<N)y=power(inv(B(S)+scale(mu*(B(S)-y),d)),d);}return 0;}catch(TooWide){return n;}}
 void run(R l,R h,int dep){vector<int> lab(N+1);int fail=try_arc(l,h,lab);if(fail){if(dep>=47){cerr<<"FAILED depth "<<dep<<" l="<<l<<" h="<<h<<" n="<<fail<<"\n";throw runtime_error("unresolved");}R t=R(floorq(W(l)+h,2));run(l,t,dep+1);run(t,h,dep+1);return;}leaves++;maxdepth=max(maxdepth,dep);for(int n=1;n<=N;n++){int k=lab[n];if(first[n]<0)first[n]=k;else{int delta=(k-last[n]+4)%4;if(delta==2)throw runtime_error("opposite labels on adjacent closed arcs");sum[n]+=(delta==3?-1:delta);}last[n]=k;}}
 void report(){int nonzero=0;for(int n=1;n<=N;n++){if((first[n]&1)||(last[n]&1)||sum[n]%2)throw runtime_error("endpoint inconsistency");int64_t w=sum[n]/2;if(w!=0){cout<<"WIND d="<<d<<" n="<<n<<" count="<<w<<"\n";nonzero++;}}cout<<"d="<<d<<" N="<<N<<" tries="<<tries<<" leaves="<<leaves<<" maxdepth="<<maxdepth<<" nonzero="<<nonzero<<"\n";if(nonzero)throw runtime_error("nonzero winding");}
};
// Integer branching-factor intervals [dl,dh]; dh=0 means no upper bound.
// The center exponent d0 is always an actual integer in the interval.
struct Tail {int N;uint64_t tries=0,leaves=0;int maxdepth=0;Tail(int n):N(n){}
 B next(B z,int dl,int dh){if(dl==dh)return power(inv(B(S)+scale(z,dl)),dl);R tl=dh?fl(S,dh):0,th=ce(S,dl);int d0=max(dl,int(min<W>(1000000000,floorq(2*W(S),W(tl)+th))));if(dh)d0=min(dh,d0);I t0(fl(S,d0),ce(S,d0));R dt=max({abs(t0.l-tl),abs(t0.l-th),abs(t0.h-tl),abs(t0.h-th)}),T=max(th,t0.h),Z=add(norm(z.x,z.y).h,z.r);R gap=sub(S,um(T,Z));if(gap<=0)throw TooWide{};R denom=checked(2*W(dm(gap,gap)));if(denom<=0)throw TooWide{};R E=add(ud(z.r,gap),ud(um(dt,um(Z,Z)),denom));if(E>=S)throw TooWide{};B Y=power(inv(B(S)+scale(B(z.x,z.y),d0)),d0);R cy=add(norm(Y.x,Y.y).h,Y.r);return {Y.x,Y.y,add(Y.r,um(cy,ud(E,S-E)))};}
 int test(R l,R h,int dl,int dh){tries++;int n=1;try{B mu=mu_arc(l,h),y(0);for(n=1;n<=N;n++){if(!(W(add(norm(y.x,y.y).h,y.r))<W(dl)*S))return n;if(n<N)y=next(mu*(B(S)-y),dl,dh);}return 0;}catch(TooWide){return n;}}
 void run(R l,R h,int dl,int dh,int dep){int f=test(l,h,dl,dh);if(!f){leaves++;maxdepth=max(maxdepth,dep);return;}if(dep>=47){cerr<<"TAIL FAILED "<<l<<" "<<h<<" "<<dl<<" "<<dh<<" n="<<f<<"\n";throw runtime_error("unresolved");}R tl=dh?fl(S,dh):0,th=ce(S,dl);if(dl==dh||W(h-l)>=8*W(th-tl)){R m=R(floorq(W(l)+h,2));run(l,m,dl,dh,dep+1);run(m,h,dl,dh,dep+1);}else{int m=max(dl,int(min<W>(1000000000,floorq(2*W(S),W(tl)+th))));if(dh)m=min(dh-1,m);if(m>=1000000000||m<dl)throw runtime_error("branching split out of range");run(l,h,dl,m,dep+1);run(l,h,m+1,dh,dep+1);}}
};
int main(int argc,char**argv){if(argc!=4)return 2;int d=atoi(argv[2]),N=atoi(argv[3]);if(d<2||d>1000000000||N<1)return 2;if(string(argv[1])=="fixed"){Check c(d,N);c.run(-S,S,0);c.report();}else if(string(argv[1])=="tail"){Tail c(N);c.run(-S,S,d,0,0);cout<<"tail d>="<<d<<" N="<<N<<" tries="<<c.tries<<" leaves="<<c.leaves<<" maxdepth="<<c.maxdepth<<"\n";}else return 2;}
