#include <algorithm>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <utility>
using namespace std;
using ll=long long;
bool prime(int p){if(p<2)return false;for(int a=2;a*a<=p;a++)if(p%a==0)return false;return true;}
pair<int,int> witness(int p){int m=(p+1)/2,N=0,D=1;for(int e=1;e<=m/3;e++){int n=e*(m-2*e),s=p-2*e;if(ll(n)*D>ll(N)*s)N=n,D=s;}return {N,D};}
void finite(){ll profiles=0,holecases=0,rigid=0,clusterchecks=0;for(int p=59;p<=399;p+=2)if(prime(p)){int m=(p+1)/2;auto [N,D]=witness(p);
for(int d=4;d<m;d++)for(int t=2;t<=d-2;t++){
int q=d+t;if(q>=m)continue;int L=m-q-d,b0=m-2*d,Wmax=p-q-2*d+1;if(Wmax<3)continue;
for(int b=3;b<=min(Wmax,L<0?t:b0);b++){
int r=b0-b,cd=2*b+q-1;if(cd+2*d-1>p||ll(b)*d*D<ll(N)*cd)continue;
for(int typ=0;typ<3;typ++){// 0 middle only, 1 one outer + middle, 2 both outer
if(typ==0&&b>t)continue;
if(typ==1&&L<=0)continue;
if(typ==2&&(L<=0||b>min(b0,L>=q?m-3*d+t+2:3*t+1)))continue;
int Gmax=Wmax-b,Gmin=0;
if(typ==0)Gmax=min(Gmax,q-b);
if(typ==1){Gmax=min(Gmax,L+q-b);if(b>2*t)Gmax=min(Gmax,2*r+1);}
if(typ==2)Gmin=max(0,q+2-b);
if(Gmin>Gmax)continue;
++profiles;
for(int holes=0;holes<=min(b,1+2*Gmax/q);holes++){
int G=max(Gmin,holes==0?0:holes==1?1:max(q,((holes-1)*q+1)/2));
if(G>Gmax)continue;
int s=max(cd,b+q+G-holes+max(0,min(2*b-1,b-G+d-2)));
if(s+2*d-1>p)continue;
++holecases;
if(ll(b)*d*D>=ll(N)*s){
if(!(b==b0 && b>=d && holes<=t-1 && s>=2*b+2*d-1 && ll(b)*d*D==ll(N)*s)){
cerr<<"UNRESOLVED k1 "<<p<<' '<<b<<' '<<d<<' '<<t<<' '<<typ<<' '<<holes<<' '<<s<<'\n';throw runtime_error("unresolved scalar");}
++rigid;
}
}
}
if(L>0&&b<=min(b0,L>=q?m-3*d+t+2:3*t+1)){
int ss[2]={max(cd,b+2*q-3+min(b,d+1)),max(cd,b+3*q-3)};
for(int s:ss)if(s+2*d-1<=p){++clusterchecks;if(ll(b)*d*D>=ll(N)*s){cerr<<"UNRESOLVED multi "<<p<<' '<<b<<' '<<d<<' '<<t<<' '<<s<<'\n';throw runtime_error("unresolved cluster scalar");}}
}
}
}}
cout<<"finite primes 59..399: "<<profiles<<" one-component profiles, "<<holecases<<" feasible hole cases, "<<rigid<<" equality-only cases; "<<clusterchecks<<" multicomponent scalar checks\n";
}
uint64_t rot(uint64_t a,int x,int p){uint64_t mask=(1ULL<<p)-1;return ((a<<x)|(a>>(p-x)))&mask;}
void small(){ll leaves=0,evaluated=0;for(int p:{29,31,37}){int m=(p+1)/2;auto[N,D]=witness(p);for(int d=4;d<m;d++)for(int t=2;t<=d-2;t++){
int q=d+t;if(q>=m)continue;int L=m-q-d,b0=m-2*d,lo=q+d,hi=p-d;if(lo>hi)continue;int width=hi-lo+1;int cap=min(width,L<0?t:b0);if(cap<3)continue;
// Degree lower bound d and CD upper candidate condition are independent of the hole position.
int minb=3;while(minb<=cap && ll(minb)*d*D<ll(N)*(2*minb+q-1))++minb;if(minb>cap)continue;
for(int h=1;h<=q/2;h++){uint64_t C=((1ULL<<(q+1))-1)^(1ULL<<h);uint64_t lim=1ULL<<width;
for(uint64_t sub=1;sub<lim;sub++){
int b=__builtin_popcountll(sub);if(b<minb||b>cap||2*b+q-1+2*d-1>p)continue;++leaves;
uint64_t B=sub<<lo,A=B|C,S=0;
for(uint64_t u=B;u;u&=u-1){int x=__builtin_ctzll(u);S|=rot(A,x,p);}int s=__builtin_popcountll(S);
if(ll(b)*d*D<ll(N)*s)continue;
int dd=q-1;for(uint64_t u=C;u;u&=u-1){int x=__builtin_ctzll(u);uint64_t good=rot(C,x,p)&~S;good&=~(1ULL<<((2*x)%p));dd=min(dd,__builtin_popcountll(good));}
++evaluated;
// We seek a nonclique whose actual degree is the loop value d.
if(dd==d && ll(b)*dd*D>=ll(N)*s){cerr<<"UNRESOLVED small "<<p<<' '<<q<<' '<<h<<' '<<d<<' '<<B<<' '<<s<<'\n';throw runtime_error("small witness");}
}
}
}}
cout<<"small primes 29,31,37: "<<leaves<<" size-feasible B subsets, "<<evaluated<<" degree evaluations; no nonclique at or above F\n";
}
int main(){finite();small();}
