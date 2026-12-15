#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std; using U=uint64_t; using W=__uint128_t;
U mul(U a,U b,U m){return W(a)*b%m;}
U power(U a,U e,U m){U r=1%m;while(e){if(e&1)r=mul(r,a,m);a=mul(a,a,m);e>>=1;}return r;}
int leg(U a,U p){U v=power(a%p,(p-1)/2,p);return v==0?0:v==1?1:-1;}
U sqrtmod(U a,U p){a%=p;if(!a)return 0;if(leg(a,p)!=1)return p;if(p%4==3)return power(a,(p+1)/4,p);U q=p-1;int s=0;while(!(q&1)){q>>=1;++s;}U z=2;while(leg(z,p)!=-1)++z;U c=power(z,q,p),r=power(a,(q+1)/2,p),t=power(a,q,p);int m=s;while(t!=1){int i=1;U v=mul(t,t,p);while(v!=1){v=mul(v,v,p);++i;}assert(i<m);U b=c;for(int j=0;j<m-i-1;++j)b=mul(b,b,p);r=mul(r,b,p);c=mul(b,b,p);t=mul(t,c,p);m=i;}assert(mul(r,r,p)==a);return r;}
U inv(U a,U m){int64_t r=m,s=a,t=0,u=1;while(s){int64_t q=r/s,z=r-q*s;r=s;s=z;z=t-q*u;t=u;u=z;}assert(r==1);return (t%int64_t(m)+m)%m;}
U cheb(U n,U x,U p){U a=1,b=x;if(!n)return a;for(int j=63-__builtin_clzll(n);j>=0;--j){U t=(2*mul(a,b,p)+p-x)%p;if((n>>j)&1){a=t;b=(2*mul(b,b,p)+p-1)%p;}else{a=(2*mul(a,a,p)+p-1)%p;b=t;}}return a;}
struct P{U a,b;};U C;
P gmul(P x,P y,U m){return {U((W(x.a)*y.a+W(C)*x.b*y.b)%m),U((W(x.a)*y.b+W(x.b)*y.a)%m)};}
P step(P x,P y,U m){P z=gmul(x,y,m);return {(2*z.a+m-1)%m,2*z.b%m};}
P gcheb(U n,U m){P a={1,0},b={1,1};if(!n)return a;for(int j=63-__builtin_clzll(n);j>=0;--j){P t=step(a,b,m);t.b=(t.b+m-1)%m;if((n>>j)&1){a=t;b=step(b,b,m);}else{a=step(a,a,m);b=t;}}return a;}
vector<int> spf,primes;
void sieve(int N){spf.assign(N+3,0);for(int i=2;i<=N+2;++i)if(!spf[i]){primes.push_back(i);for(U j=i;j<=U(N+2);j+=i)if(!spf[j])spf[j]=i;}}
vector<pair<U,U>> factor(U d){vector<pair<U,U>> v;while(d>1){U p=spf[d],m=1;while(d%p==0){m*=p;d/=p;}v.push_back({p,m});}return v;}
// All roots of x^2 = +1 or -1 modulo d, by CRT across prime powers.
vector<U> roots(U d,int sign){vector<U> r{0};U M=1;for(auto[p,m]:factor(d)){vector<U>s;if(sign==1){s={1%m,(m-1)%m};if(p==2&&m>=8){s.push_back(m/2+1);s.push_back(m/2-1);}}else if(p==2){if(m==2)s={1};else return {};}else{U a=sqrtmod(p-1,p);if(a==p)return {};for(U q=p;q<m;q*=p){U w=(U((W(a)*a+1)%(q*p)))/q;U b=(p-mul(w,inv(2*a%p,p),p))%p;a+=q*b;}s={a,m-a};}sort(s.begin(),s.end());s.erase(unique(s.begin(),s.end()),s.end());vector<U> t;for(U a:r)for(U b:s)t.push_back(a+M*mul((b+m-a%m)%m,inv(M%m,m),m));r.swap(t);M*=m;}return r;}
struct S{U p,d;vector<U> m;};
vector<S> split(U N){vector<S> out;U passed=0;for(U p:primes){if(p>N)break;if(p%4!=1||p==C||leg(C,p)!=1||leg((4+p-C%p)%p,p)!=1)continue;U b=sqrtmod(C%p,p);U x=(1+b)%p,y=(1+p-b)%p;int e=leg((x*x+p-1)%p,p);assert(e);U d=p-e,dy=d;for(auto[q,m]:factor(d)){while(d%q==0&&cheb(d/q,x,p)==1)d/=q;while(dy%q==0&&cheb(dy/q,y,p)==1)dy/=q;}if(d!=dy)continue;++passed;vector<U> good;for(int sign:{1,-1})for(U j:roots(d,sign)){if(!(j&1)&&!(d&1))continue;if(cheb(j,x,p)==y&&cheb(j,y,p)==x)good.push_back(j);}sort(good.begin(),good.end());good.erase(unique(good.begin(),good.end()),good.end());if(good.size()){out.push_back({p,d,good});cout<<"SPLIT c="<<C<<" p="<<p<<" d="<<d<<" residues";for(U j:good)cout<<" "<<j;cout<<"\n";}}
 cerr<<"c="<<C<<" N="<<N<<" equal-orders="<<passed<<" swap-primes="<<out.size()<<"\n";return out;}
U least(U a,U b){for(U c:primes){if(c<3)continue;if(leg(c,a)*leg(c,b)==-1)return c;if(c>=C)return 0;}return 0;}
void semi(const vector<S>&s,U N){for(const auto&a:s)for(U r:a.m){for(U p=r;p<=N;p+=a.d){if(p<3||p==a.p||spf[p]!=int(p)||leg(C,p)!=-1)continue;auto v=gcheb(a.p,p);if(v.a==1&&v.b==1){U c0=least(p,a.p);cout<<"SEMIPRIME c="<<C<<" factors="<<p<<","<<a.p<<" least="<<c0<<"\n";if(c0==C)cout<<"COUNTEREXAMPLE\n";}}}}
int main(int argc,char**argv){assert(argc>=4);U N=stoull(argv[1]);U c0=stoull(argv[2]),c1=stoull(argv[3]);assert(N<=100000000&&c1<=N);sieve(N);for(C=c0;C<=c1;++C)if(C>=3&&spf[C]==int(C)){auto s=split(N);semi(s,N);}}
