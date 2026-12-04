#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <map>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using boost::multiprecision::cpp_int;
using i64=int64_t; using i128=__int128_t;
constexpr i64 W=1LL<<32;
constexpr int Q=4096, HI=3926, MAXC=40;
i64 floordiv(i128 a,i128 b){assert(b>0);i128 q=a/b,r=a%b;if(r<0)--q;assert(q>=numeric_limits<i64>::min()&&q<=numeric_limits<i64>::max());return (i64)q;}
i64 ceildiv(i128 a,i128 b){return -floordiv(-a,b);}
struct I{ i64 l,h; I():l(0),h(0){} I(i64 a,i64 b):l(a),h(b){assert(a<=b);} };
I n(i64 x){return I(x*W,x*W);} I operator+(I a,I b){return {a.l+b.l,a.h+b.h};} I operator-(I a,I b){return {a.l-b.h,a.h-b.l};}
I operator*(I a,I b){array<i128,4> v={(i128)a.l*b.l,(i128)a.l*b.h,(i128)a.h*b.l,(i128)a.h*b.h};auto [l,h]=minmax_element(v.begin(),v.end());return {floordiv(*l,W),ceildiv(*h,W)};}
I operator/(I a,I b){assert(b.l>0);array<i128,4> l={floordiv((i128)a.l*W,b.l),floordiv((i128)a.l*W,b.h),floordiv((i128)a.h*W,b.l),floordiv((i128)a.h*W,b.h)};array<i128,4> h={ceildiv((i128)a.l*W,b.l),ceildiv((i128)a.l*W,b.h),ceildiv((i128)a.h*W,b.l),ceildiv((i128)a.h*W,b.h)};return {(i64)*min_element(l.begin(),l.end()),(i64)*max_element(h.begin(),h.end())};}
I sq(I a){i128 x=(i128)a.l*a.l,y=(i128)a.h*a.h;return {a.l<=0&&a.h>=0?0:floordiv(min(x,y),W),ceildiv(max(x,y),W)};}
I hull(I a,I b){return {min(a.l,b.l),max(a.h,b.h)};}
I rational(cpp_int p, cpp_int q){assert(q>0); bool neg=p<0;if(neg)p=-p;cpp_int x=p*W;cpp_int v=x/q;assert(v<numeric_limits<i64>::max());i64 a=v.convert_to<i64>(),b=a+(x%q!=0);return neg?I(-b,-a):I(a,b);}
struct Mom { I mu,var; }; struct Split {I ratio;Mom m;};
struct Endpoint{array<Mom,MAXC+1> u; array<array<Split,22>,MAXC+1> v; array<I,45> pow;I geom,inv2;};
map<int,Endpoint> cache;
Endpoint &ep(int p){auto it=cache.find(p);if(it!=cache.end())return it->second;auto &e=cache[p];array<cpp_int,45> P,B;P[0]=B[0]=1;for(int j=1;j<=44;j++){P[j]=P[j-1]*p;B[j]=B[j-1]*Q;}for(int j=0;j<=44;j++)e.pow[j]=rational(P[j],B[j]);e.geom=rational(p,Q-p);e.inv2=rational(cpp_int(Q)*Q,cpp_int(Q-p)*(Q-p));
 for(int c=1;c<=MAXC;c++){cpp_int u0=0,u1=0,u2=0;for(int j=0;j<=c;j++){cpp_int w=P[j]*B[c-j];u0+=w;u1+=j*w;u2+=j*j*w;}e.u[c]={rational(u1,u0),rational(u2*u0-u1*u1,u0*u0)};
 for(int a=1;a<=(c+2)/2;a++){int b=c+2-a;cpp_int v0=0,v1=0,v2=0;for(int j=0;j<=c;j++){int coeff=(j>=a-1)+(j>=b-1&&j<c);cpp_int w=coeff*P[j]*B[c-j];v0+=w;v1+=j*w;v2+=j*j*w;}if(v0==0)e.v[c][a]={n(0),{n(a-1),n(0)}};else{assert(v0>0&&v0<=u0);e.v[c][a]={rational(v0,u0),{rational(v1,v0),rational(v2*v0-v1*v1,v0*v0)}};}}
 }
 return e;}
struct Box {array<int,5> c,lo,hi;int s,d;};
struct Data {I u_mu,u_var,v_mu,v_var,r,mu;};
Data bounds(const Box&b,int p){auto&e=ep(p);Data d;d.r=e.pow[b.s];d.v_mu=n(b.s);for(int i=0;i<5;i++){int c=b.c[i];d.u_mu=d.u_mu+e.u[c].mu;d.u_var=d.u_var+e.u[c].var;Split v=e.v[c][b.lo[i]];for(int a=b.lo[i]+1;a<=b.hi[i];a++){auto q=e.v[c][a];v.ratio=hull(v.ratio,q.ratio);v.m.mu=hull(v.m.mu,q.m.mu);v.m.var=hull(v.m.var,q.m.var);}d.r=d.r*v.ratio;d.v_mu=d.v_mu+v.m.mu;d.v_var=d.v_var+v.m.var;}
 assert(d.r.l>=0&&d.r.h<W);I delta=d.v_mu-d.u_mu;
 d.mu=e.geom+d.u_mu-d.r*delta/(n(1)-d.r);return d;}
// Convexity test at endpoint p for fixed real pivot t and interval lower endpoint A.
// Direct signed tangent numerator, divided by U, plus alternate variance identity.
i64 test(const Box&b,int p,int A,const Data&d,I t){auto&e=ep(p);I gap=e.inv2-ep(A).inv2;I bu=d.u_mu+d.u_var-n(b.d+1)+sq(d.u_mu+e.geom-t)+gap;
 I bv=d.v_mu+d.v_var-n(b.d+1)+sq(d.v_mu+e.geom-t)+gap;
 I direct=bu-d.r*bv;
 I delta=d.v_mu-d.u_mu;I rr=d.r/(n(1)-d.r);I F=d.u_mu+d.u_var-n(b.d+1)+rr*(d.u_var-d.v_var-delta)-d.r*sq(delta)/sq(n(1)-d.r);
 I alt=F+sq(d.mu-t)+gap;
 return min(direct.h,alt.h);}
uint64_t nodes=0,leaves=0,zsplit=0,bsplit=0,groups=0,unresolved=0;int maxdepth=0,smallest=Q; i64 largest=std::numeric_limits<i64>::min();
bool cert(const Box&b,int A,int B,int depth){++nodes;maxdepth=max(maxdepth,depth);Data a=bounds(b,A),z=bounds(b,B);I both=hull(a.mu,z.mu);i64 mid=(both.l+both.h)/2;I t(mid,mid);i64 m=max(test(b,A,A,a,t),test(b,B,A,z,t));if(m<0){++leaves;largest=max(largest,m);smallest=min(smallest,B-A);return true;}
 int i=-1;for(int j=0;j<5;j++)if(b.hi[j]>b.lo[j]&&(i<0||b.hi[j]-b.lo[j]>b.hi[i]-b.lo[i]))i=j;
 if(B-A>16||(i<0&&B-A>1)){int C=(A+B)/2;++zsplit;return cert(b,A,C,depth+1)&&cert(b,C,B,depth+1);}
 if(i>=0){Box l=b,r=b;int c=(b.lo[i]+b.hi[i])/2;l.hi[i]=c;r.lo[i]=c+1;++bsplit;return cert(l,A,B,depth+1)&&cert(r,A,B,depth+1);}
 ++unresolved;cerr<<"UNRESOLVED A="<<A<<" B="<<B<<" s="<<b.s<<" d="<<b.d<<" caps=";for(int j=0;j<5;j++)cerr<<b.c[j]<<":"<<b.lo[j]<<",";cerr<<" upper="<<m<<"\n";return false;}
array<uint64_t,51> orders{};
void rec(Box&b,int i,int rem,int mn){if(i==5){int S=0;for(int c:b.c)S+=c;for(int l=1;S+l<=45;l++){b.s=l+4;b.d=S+b.s;assert(b.d<=49);++groups;++orders[b.d+1];
 int A=0;
 if(!cert(b,A,HI,0))exit(2);}return;}
 for(int c=mn;c<=MAXC&&c*(5-i)<=rem;c++){b.c[i]=c;b.lo[i]=1;b.hi[i]=(c+2)/2;if(b.lo[i]<=b.hi[i])rec(b,i+1,rem-c,c);}}
int main(){Box b;rec(b,0,44,1);for(int n=1;n<=50;n++)if(orders[n])cout<<"order "<<n<<" groups "<<orders[n]<<"\n";cout<<"PASS groups "<<groups<<" nodes "<<nodes<<" leaves "<<leaves<<" zsplit "<<zsplit<<" boxsplit "<<bsplit<<" endpoints "<<cache.size()<<" maxdepth "<<maxdepth<<" minwidth "<<smallest<<" largest_scaled_upper "<<largest<<" unresolved "<<unresolved<<"\n";}
