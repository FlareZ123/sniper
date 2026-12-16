// Exact scalar certificate for collision-free rank-two minimal counterexamples.
// Build: g++ -O3 -std=c++17 CollisionFreeRankTwo94.cpp -o cfr2 && ./cfr2
#include <algorithm>
#include <cassert>
#include <array>
#include <iostream>
#include <vector>
#include <cmath>
using namespace std; using ll=long long;
ll F(ll m){return 1+(m+1)*(m+1)/4;}
ll isqrt(ll a){if(a<=0)return 0;ll b=sqrt((long double)a);while((b+1)*(b+1)<=a)++b;while(b*b>a)--b;return b;}
ll cap(ll z){return z>=1?isqrt(4*z-1)-1:-1;}
ll Q(ll c,ll L){assert(c>=0 && L>=1);ll k=c/L,r=c%L;return 1+(L-r)*(F(k)-1)+r*(F(k+1)-1);}
ll ceildiv(ll x,ll y){return x>0?(x+y-1)/y:x/y;}
ll lowbit(ll x){return x&-x;}
vector<ll> divs(ll x){vector<ll> a;for(ll h=1;h*h<=x;h++)if(x%h==0){a.push_back(h);if(h*h!=x)a.push_back(x/h);}sort(a.begin(),a.end());return a;}
ll grow(ll z,ll c,ll j,const vector<ll>& f,ll a2=0){for(ll i=0;i<j;++i){ll x=c-i,g=f[x];assert(x>0);ll step=x>a2?min((z+2)/2,(x+5)/4):0;ll avg=max(0LL,ceildiv(z*(x-z+1),x));ll den=(4*z+g-2)*(4*z+g-2);ll extra=g>=2?ceildiv(8*g*z*z,den):0;z+=max({step,avg,extra});}return z;}
vector<ll> faith(ll m,ll lo,ll hi){vector<pair<ll,ll>> hh;vector<ll> hs;if(lo==hi)hs=divs(lo);else for(ll h=2;h<=min(m,hi/2);++h)hs.push_back(h);
 for(ll h:hs){if(h<=1||h>=m||h>=hi)continue;ll qlo=max(2LL,ceildiv(lo,h)),qhi=hi/h,step=4/min(4LL,lowbit(h));qlo=ceildiv(qlo,step)*step;qhi=qhi/step*step;if(qlo>qhi)continue;
 for(ll s=0;s<4;s++){ll q1=qlo+(s-qlo%4+4)%4,q2=qhi-(qhi%4-s+4)%4;if(q1>q2)continue;ll p2=max((h%2?1LL:2LL),s%2?4LL:(s%4==2?2LL:1LL));if(h%p2)continue;ll a=min(h/p2-1,cap(min(h-1,(F(m)-1)/q1)));if(a>=0)hh.emplace_back(h,a);}}
 vector<ll> f(m+1);for(ll x=1;x<=m;x++){ll g=x;for(auto [h,a]:hh)if(h<x)g=min(g,h*max(1LL,ceildiv(x-a,h)));f[x]=g;}return f;}
// r=0: no reserve, residual generates G. r=1: reserve two parity-basis terms;
// remaining count exceeds the index-three origin bound, so c>=1 for q>=3.
bool cert(ll m,ll b,ll lo,ll hi,ll r){ll u=m-b;if(r==0 && u<=cap((F(m)-1)/2))return false;ll qmin=max(3LL,r+2);ll hmax=hi/qmin,A=cap((F(m)-1)/qmin);
 while(true){ll a=min(A,cap(hmax-1)),hh=min(hmax,hi/(max({r,0LL,u-a})+2));if(hh==hmax)break;hmax=hh;}
 vector<ll> hs;if(lo==hi)hs=divs(lo);else for(ll h=2;h<=hmax;h+=2)hs.push_back(h);
 for(ll h:hs){if(h%2||h>hmax)continue;ll qlo=max(qmin,ceildiv(lo,h)),qhi=hi/h;if(h%4){qlo+=qlo%2;qhi-=qhi%2;}if(qlo>qhi)continue;
 for(ll s=0;s<2;s++){ll q1=qlo+(s-qlo%2+2)%2,q2=qhi-(qhi%2-s+2)%2;if(q1>q2)continue;ll p2=s?4:2;if(h%p2)continue;ll L=h/p2,a=min(L-1,cap(min(h-1,(F(m)-1)/q1)));if(a<0)continue;if(lo==hi){for(ll aa=0;aa<=a;aa++){ll z=Q(max({r,0LL,u-aa}),L),B=max(F(aa),h-h/p2);if(z>=q2 || h*z+(q1-z)*B>=F(m) || (q1-z)*h/p2 < max(1LL,lo-F(m)+1))continue;return false;}}else{ll z=Q(max({r,0LL,u-a}),L);if(z>=q2||h*z>=F(m)||h*((p2-1)*q1+z)>=p2*F(m))continue;return false;}}}
 return true;}
ll maxb(ll m,ll lo,ll hi,ll r,ll k){ll l=0,h=r?m-k-cap((F(m)-1)/3):m-cap((F(m)-1)/2);while(h-l>1){ll b=(h+l)/2;if(cert(m,b,lo,hi,r))l=b;else h=b;}return l;}
ll growth(ll m,ll b,ll k,const vector<ll>& f,ll stop){ll z=0;for(ll n=0;n<=b;n++){z=max(z,grow(F(n),m-k-n,b-n,f,k?cap((F(m)-1)/2):0));if(z>stop)break;}return z;}
ll checked=0,covered=0,leaves=0;vector<array<ll,4>> bad;
void rec(ll m,ll lo,ll hi){checked++;auto f=faith(m,lo,hi);ll b=0,z=0;for(ll r=0;r<=1;r++){ll k=2*r;if(r && m-k<=cap((F(m)-1)/3))break;if(m-k<1)break;ll b1=maxb(m,lo,hi,r,k),z1=growth(m,b1,k,f,hi/4);if(z1>z){z=z1;b=b1;}if(z>hi/4){covered+=(hi-lo)/4+1;return;}}
 if(lo==hi){leaves++;bad.push_back({m,lo,b,z});return;}ll mid=4*((lo/4+hi/4)/2);rec(m,lo,mid);rec(m,mid+4,hi);}
int main(){const ll end=4000;for(ll m=14;m<308;m++){ll lo=max({100LL,4*((F(m-1)+4)/4),4*(m+1)}),hi=4*((F(m)-1)/3);if(lo<=hi)rec(m,lo,hi);}ll maxM=0;for(auto a:bad)maxM=max(maxM,a[1]);cout<<"total "<<checked<<" covered "<<covered<<" residual "<<leaves<<" max m "<<(bad.empty()?0:bad.back()[0])<<" max M "<<maxM<<"\n";assert(leaves==573 && (bad.empty()||bad.back()[0]<=56) && maxM<=864);for(auto a:bad)cout<<a[0]<<","<<a[1]<<","<<a[2]<<","<<a[3]<<"\n";vector<ll> g(end+1);for(ll x=1;x<=end;x++){ll v=x;for(ll h=2;h<x;h++){ll a=min(h/(h%2?1:2)-1,cap(h-1));v=min(v,h*max(1LL,ceildiv(x-a,h)));}g[x]=v;}
for(ll m=308;m<end;m++){ll b=2*m/7;ll target=(F(m)-1)/3;ll n=isqrt(4*m)+1;ll z=grow(F(n),m-n,b-n,g);if(z<=target)z=growth(m,b,0,g,target);assert(z>target);}cout<<"PASS 3692 tail rows\n";}
