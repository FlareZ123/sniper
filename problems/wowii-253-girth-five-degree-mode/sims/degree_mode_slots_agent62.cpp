// Independent per-(k,t) replay of Agent70's marked-slot dual menu,
// and Agent62's weak-largest-mode extension.
// Does not use blocks, author residual list, or solver output.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <string>
using I=int64_t; using W=__int128_t;
I choose2(I n){return n*(n-1)/2;}
I choose3(I n){return n*(n-1)*(n-2)/6;}
I root(I n){assert(n>=0);I l=0,h=n+1;while(h-l>1){I m=l+(h-l)/2;if(m<=n/m)l=m;else h=m;}return l;}
I moment4(I k,I j,I r){const I q=j-r, L=(2*j<=k), marked=(r>1);const I a=L?3*k-2*k*marked:k-k*marked;const I b=L?k:2*k;return q*(4*j-a-std::max<I>(0,b-4*q));}
struct P{I th,mu,nu,h;};
constexpr P menu[]={
{40,60,82,2},{40,80,82,2},{40,100,82,2},{45,60,85,2},{45,80,88,2},{42,100,91,2},{48,70,88,2},{50,60,85,2},{45,40,82,2},{42,40,82,2},{40,40,82,2},{40,50,82,2},{45,90,90,2},{47,75,87,2},{50,75,88,2},
{30,110,93,3},{32,90,90,3},{35,60,88,3},{38,50,85,3},{28,120,95,3},
{55,60,85,2},{60,50,80,2},{45,110,93,2},{42,115,95,2},{40,120,93,2}};
bool cheap(I k,I t,bool weak){const I B=t-!weak,K=k+weak,a=k/2;
 const I L=weak?std::max({I(0),K*t-choose2(t)-k,2*t-choose2(t),(2*K*t-t*t+2*t-2*k+1)/2}):(B*(2*k-t)+1)/2;
 const I U=B*(k-1)-(weak?0:k-t);if(U<L)return true;const I R=U+std::min(choose2(k)-(k+1)/2,root(U*k*(k-1)));return L*(L+B)>2*B*(B*a*(a+1)+R);}
bool dual(I k,I t,P p,bool weak){const I B=t-!weak,K=k+weak,z=4*t/5,D=100*t*k*k;
 const I L=p.th*(2*B-t+z)*k*k, mu=p.mu*t*k,nu=p.nu*t,bonus=p.th*t*k*k;assert(L>0);
 const I peak=D/L+1;
 // Derivative of K4 in q is at most 8k (looser than author 6k).
 const I rc=std::min(k-1,std::max({I(2),peak,p.h+1,(8*p.nu+p.mu-1)/p.mu}));
 std::array<I,128> benefit{};assert(rc<(I)benefit.size());
 auto v=[&](I m){return D*m-L*choose2(m)+(m>p.h?bonus:0);};
 for(I r=1;r<=rc;++r){I b=v(std::clamp(peak,I(0),std::min(r,p.h)));if(r>p.h)b=std::max(b,v(std::clamp(peak,p.h+1,r)));benefit[r]=b-mu*choose2(r);}
 I sum=0;for(I j=1;j<k;++j){I best=0;for(I r=1;r<=std::min(j,rc);++r)best=std::max(best,benefit[r]-nu*moment4(k,j,r));sum+=best;}
 const I C=B*t*(k+p.h)-K*t*(t+1)/2+choose3(z+1)-t*(t-1)/2-B*t;
 const W a=W(K)*t*D-W(B)*sum-W(mu)*(choose2(k)-(k+1)/2)-W(p.th)*k*k*C;
 return a*4*p.th*B>W(k)*k*k*t*t*(100+p.th)*(100+p.th);
}
int main(int argc,char**argv){bool weak=argc>1&&std::string(argv[1])=="weak";assert(argc<=2);I lower=2,upper=1023;assert(2<=lower&&lower<=upper&&upper<=1023);I a=0,b=0;std::vector<std::pair<I,I>> missing;
 for(I k=lower;k<=upper;++k){for(I t=2;t<=k;++t){if(cheap(k,t,weak)){++a;continue;}bool pass=false;for(P p:menu)if(dual(k,t,p,weak)){pass=true;break;}if(pass)++b;else missing.emplace_back(k,t);}}
 assert(a+b+(I)missing.size()==upper*(upper-1)/2-(lower-1)*(lower-2)/2);
 std::cout<<a<<' '<<b<<' '<<missing.size()<<'\n';for(auto [k,t]:missing)std::cout<<k<<' '<<t<<'\n';
}
