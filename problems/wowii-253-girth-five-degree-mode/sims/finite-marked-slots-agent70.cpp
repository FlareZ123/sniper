// Agent70: exact finite marked-slot dual proof, no graph enumeration.
// Integer arithmetic only; signed 64-bit intermediates and signed 128-bit final gaps.
#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <cstdint>
#include <iostream>
#include <vector>
using ll=long long;using i128=__int128_t;
struct Par{int th,mu,nu,h;};
ll C2(ll n){return n*(n-1)/2;}
ll C3(ll n){return n*(n-1)*(n-2)/6;}
ll isqrt(ll n){assert(n>=0);ll lo=0,hi=1;while(hi*hi<=n)hi*=2;while(hi-lo>1){ll z=(lo+hi)/2;if(z*z<=n)lo=z;else hi=z;}return lo;}
ll K4(int k,int j,int r){ll q=j-r;bool m=r>=2;if(2*j<=k)return q*(4*j-3*k+2*k*m)-q*std::max(0LL,k-4*q);return q*(4*j-k+k*m)-q*std::max(0LL,2*k-4*q);}
// Returns exact phi upper bound numerator and denominator for a t interval.
std::pair<ll,ll> phi(int k,int lo,int hi,Par p){
 int T=lo;auto f=[](int t){return t-2+4*t/5;};
 for(int t=lo+1;t<=hi;++t)if(ll(f(t))*T<ll(f(T))*t)T=t;
 ll D=100LL*T*k*k, L=ll(p.th)*f(T)*k*k, bonus=ll(p.th)*T*k*k;
 ll mu=ll(p.mu)*T*k,nu=ll(p.nu)*T;assert(L>0&&mu>0);
 int mcap=std::max(p.h+1,int((D+L-1)/L));
 int rcap=std::max({2,mcap,(6*p.nu+p.mu-1)/p.mu});
 rcap=std::min(rcap,k-1);
 std::vector<ll> best(rcap+1);ll bm=0;
 for(int r=1;r<=rcap;++r){if(r<=mcap)bm=std::max(bm,D*r-L*C2(r)+(r>p.h?bonus:0));best[r]=bm-mu*C2(r);}
 ll sum=0;for(int j=1;j<k;++j){ll mx=0;for(int r=1;r<=std::min(j,rcap);++r)mx=std::max(mx,best[r]-nu*K4(k,j,r));sum+=mx;}
 return {sum,D};
}
bool gap(int k,int t,Par p,ll sum,ll D){ll B=t-1,z=4*t/5, P=C2(k)-(k+1)/2;
 ll C=B*t*(k+p.h)-ll(k)*t*(t+1)/2+C3(z+1)-ll(t)*(t-1)/2-B*t;
 i128 a=i128(k)*t*D-i128(B)*sum-i128(D/(100*k))*p.mu*P;
 i128 m1=100LL*t,m2=400LL*p.th*B;
 return a*m1*m2-i128(D)*p.th*C*m2-i128(D)*k*(100+p.th)*(100+p.th)*t*m1>0;
}
bool cheap(int k,int t){ll B=t-1,m=k/2,Nlo=B*k-B*t/2,Nhi=B*(k-1)-(k-t);if(Nlo>Nhi)return true;ll Rhi=Nhi+std::min(C2(k)-(k+1)/2,isqrt(Nhi*k*(k-1LL)));return Nlo*Nlo+B*Nlo>2*B*B*m*(m+1)+2*B*Rhi;}
std::vector<Par> menu={
{40,60,82,2},{40,80,82,2},{40,100,82,2},{45,60,85,2},{45,80,88,2},{42,100,91,2},{48,70,88,2},{50,60,85,2},{45,40,82,2},{42,40,82,2},{40,40,82,2},{40,50,82,2},{45,90,90,2},{47,75,87,2},{50,75,88,2},
{30,110,93,3},{32,90,90,3},{35,60,88,3},{38,50,85,3},{28,120,95,3},
{55,60,85,2},{60,50,80,2},{45,110,93,2},{42,115,95,2},{40,120,93,2}
};
ll countCheap=0,countDual=0;std::vector<std::pair<int,int>> fails;
void cover(int k,int lo,int hi){if(lo>hi)return;
 for(Par p:menu){auto [s,d]=phi(k,lo,hi,p);bool ok=true;for(int t=lo;t<=hi;++t)if(!gap(k,t,p,s,d)){ok=false;break;}if(ok){countDual+=hi-lo+1;return;}}
 if(lo==hi){fails.push_back({k,lo});return;}
 int mid=(lo+hi)/2;cover(k,lo,mid);cover(k,mid+1,hi);
}
int main(){const int a=2,b=1023;for(int k=a;k<=b;++k){int lo=0;for(int t=2;t<=k;++t){if(cheap(k,t)){++countCheap;if(lo){cover(k,lo,t-1);lo=0;}}else{if(!lo)lo=t;if(t-lo+1>=std::max(1,k/25)){cover(k,lo,t);lo=0;}}}if(lo)cover(k,lo,k);}
 assert(countCheap+countDual+ll(fails.size())==522753);
 std::cout<<countCheap<<" "<<countDual<<" "<<fails.size()<<"\n";for(auto [k,t]:fails)std::cout<<k<<" "<<t<<"\n";
}
