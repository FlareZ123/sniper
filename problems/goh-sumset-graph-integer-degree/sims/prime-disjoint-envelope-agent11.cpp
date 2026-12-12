#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
using namespace std;
using ll=long long;
bool prime(int n){for(int i=2;i*i<=n;i++)if(n%i==0)return false;return n>1;}
ll ceildiv(ll a,ll b){return (a+b-1)/b;}
int main(int argc,char**argv){int maxp=argc>1?stoi(argv[1]):1000;ll rows=0,base=0,low=0,high=0,unresolved=0;for(int p=29;p<maxp;++p){if(!prime(p))continue;int m=(p+1)/2;ll fn=0,fd=1;for(int e=1;3*e<=m;++e){ll n=ll(e)*(m-2*e),den=p-2*e;if(n*fd>fn*den){fn=n;fd=den;}}int rp=0;for(int b=2;3*b+2<=p+1;++b)for(int c=2;3*b+c-2<p;++c){++rows;int s=3*b+c-2,u=p-s;int d=(int)ceildiv(fn*s,fd*b);if(d>min(c-1,u))continue;++base;int L=min(p,2*c-1);if(ll(L-1)*max(0,2*d-u)>ll(c)*(c-1))continue;
// Pollard complement constraint: quadratic on k, capped by p.
bool cc=true;for(int k=1;k<=c;++k)if(ll(k)*(min(p,2*c-k)-u)>ll(c)*(c-d)){cc=false;break;}if(!cc)continue;
// global disjoint mixed supports exclude B-B
bool bp=true;int g=c-d;for(int k=1;k<=min(b,c);++k)if(2LL*k*(b+c-k)>ll(max(k,2*g))*(p-min(p,2*b-1))){bp=false;break;}if(!bp)continue;
// enumerate actual d and s only for remaining candidates, not set placements.
for(int D=d;D<=min(c-1,u);++D){int G=c-D;if(2*G<=min(b,c)&&2*b+4*c-6*G>p)continue;
for(int S=s;S<=p-D&&ll(b)*D*fd>=fn*S;++S){int U=p-S;bool hi=3*D>U+c;int cap=p-min(p,2*b-1);if(hi)cap=p-max(min(p,2*b-1),min(p,2*c-1));if(cap<=0)continue;bool pass=true;for(int k=1;k<=min(b,c);++k)if(2LL*k*(b+c-k)>ll(max(k,2*G))*cap){pass=false;break;}if(!pass)continue;
if(ll(L-1)*max(0,2*D-U)>ll(c)*(c-1))continue;for(int k=1;k<=c;++k)if(ll(k)*(min(p,2*c-k)-U)>ll(c)*G){pass=false;break;}if(!pass)continue;
if(hi&&2*G<=min(b,c)&&2*b+4*D>p+1)continue;
if(hi&&2*G>min(b,c)&&b<=c&&ll(b)*c>ll(G)*(p-2*c+1))continue;
assert(S==3*b+c-2 && D<c-1); ++unresolved;++rp;cout<<"ROW "<<p<<' '<<b<<' '<<c<<' '<<D<<' '<<S<<" high="<<hi<<" g="<<G<<'\n';
}}}if(rp)cerr<<"p="<<p<<" residual="<<rp<<'\n';}cerr<<"rows="<<rows<<" base="<<base<<" unresolved="<<unresolved<<'\n';if(maxp==1000)assert(unresolved==3);}
