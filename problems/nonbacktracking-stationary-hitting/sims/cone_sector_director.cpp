#include <iostream>
#include <numeric>
#include <algorithm>
using namespace std;
using ll=long long;
ll inv(ll a,ll m){if(m==1)return 0;ll r=m,s=a%m,x=0,y=1;while(s){ll q=r/s;ll t=r-q*s;r=s;s=t;t=x-q*y;x=y;y=t;}if(r!=1)return -1;return (x%m+m)%m;}
int main(){ll pairs=0,crt=0,integral=0,feasible=0;for(ll X=16;X<9050;X+=2){ll u=X-4;for(ll b=max(13LL,X/21+1);5*b<=2*X;++b){++pairs;ll d=gcd(X,b), q=b/d, x=X/d, m=u/gcd(u,b+1);ll lo=(d+2)/3,hi=6*d; // a=q*t and Y=x*t
ll ix=inv(q,m);if(ix<0)continue;ll t0=m==1?0:(m-ix)%m;ll start=lo+(t0-lo%m+m)%m;if(start>hi)continue;++crt;for(ll t=start;t<=hi;t+=m){++integral;ll a=q*t,Y=x*t,v0=(a+1)*(b+1)/u,g=Y-1-v0; if(a>Y||b>X||v0<1||g<=5000||Y*v0%2||u+a+1==v0+b+1)continue; if(u*v0!=(a+1)*(b+1)||X*a!=Y*b) return 2; ++feasible;cout<<X<<' '<<b<<' '<<a<<' '<<Y<<' '<<g<<' '<<v0<<'\n';}}}cerr<<"pairs "<<pairs<<" crt "<<crt<<" integral "<<integral<<" feasible "<<feasible<<'\n';}
