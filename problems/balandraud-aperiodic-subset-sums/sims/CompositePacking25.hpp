#pragma once
#include <algorithm>
#include <cassert>
#include <climits>
#include <cstdint>
#include <limits>
#include <numeric>
#include <utility>
#include <vector>
namespace packing25 {
// primary_factors lists orders of cyclic primary direct factors of H.
// If only the order and some cyclic primary components are known,
// use the elementary (all exponent-one) refinement for unknown primes.
inline std::vector<int> relaxed_factors(int h,const std::vector<int>&cyclic_primes){
 assert(h>1);std::vector<int>a;int n=h;
 for(int p=2;p<=n/p;++p)if(n%p==0){int w=1,k=0;while(n%p==0)n/=p,w*=p,++k;
  if(std::find(cyclic_primes.begin(),cyclic_primes.end(),p)!=cyclic_primes.end())a.push_back(w);
  else for(int i=0;i<k;++i)a.push_back(p);
 }
 if(n>1)a.push_back(n);
 return a;
}
// options: (index of a possible fibre period, nonnegative scaled cost).
// Return least cost to cover every primary cyclic factor, using at most
// q nonempty discharge bins. q<=0 means no count cap. LLONG_MAX = infeasible.
// Identical factors are compressed into mixed-radix counts.
inline long long joint_bonus(std::vector<int>factors,
 const std::vector<std::pair<int,long long>>&options,int q=0){
 std::sort(factors.begin(),factors.end());std::vector<int>v,cnt;
 for(int a:factors){assert(a>1);if(v.empty()||v.back()!=a)v.push_back(a),cnt.push_back(1);else ++cnt.back();}
 int r=int(v.size()),N=1;std::vector<int>str(r),rad(r);
 for(int i=0;i<r;++i){str[i]=N;rad[i]=cnt[i]+1;assert(N<=INT_MAX/rad[i]);N*=rad[i];}
 std::vector<int>need(N,1);std::vector<std::vector<int>>digits(N,std::vector<int>(r));
 for(int x=1;x<N;++x)for(int i=0;i<r;++i){int t=x/str[i]%rad[i];digits[x][i]=t;for(int a=0;a<t;++a){assert(need[x]<=INT_MAX/v[i]);need[x]*=v[i];}}
 std::vector<long long>cost(N,LLONG_MAX);cost[0]=0;
 for(int x=1;x<N;++x)for(auto [index,g]:options){assert(index>=1&&g>=0);if(index%need[x]==0)cost[x]=std::min(cost[x],g);}
 int n=int(factors.size());int K=q<=0?n:std::min(q,n);
 // No-count-cap recurrence: partition the factor multiset into nonempty
 // feasible discharge groups. Canonically require one smallest outstanding
 // factor in the first group; this loses no set partition.
 if(K==n){
  std::vector<long long>dp(N,LLONG_MAX);dp[0]=0;
  for(int x=1;x<N;++x){int j=0;while(!digits[x][j])++j;
   // Enumerate submultisets of x by mixed-radix recursion, no borrow.
   auto sub=[&](auto&&self,int i,int y)->void{if(i==r){if(cost[y]!=LLONG_MAX&&dp[x-y]!=LLONG_MAX&&cost[y]<=LLONG_MAX-dp[x-y])dp[x]=std::min(dp[x],cost[y]+dp[x-y]);return;}
    for(int t=(i==j);t<=digits[x][i];++t)self(self,i+1,y+t*str[i]);};sub(sub,0,0);
  }
  return dp.back();
 }
 std::vector<long long>prev(N,LLONG_MAX),dp(N);prev[0]=0;
 for(int k=1;k<=K;++k){dp=prev;for(int x=1;x<N;++x){int j=0;while(!digits[x][j])++j;
   auto sub=[&](auto&&self,int i,int y)->void{if(i==r){if(cost[y]!=LLONG_MAX&&prev[x-y]!=LLONG_MAX&&cost[y]<=LLONG_MAX-prev[x-y])dp[x]=std::min(dp[x],cost[y]+prev[x-y]);return;}
    for(int t=(i==j);t<=digits[x][i];++t)self(self,i+1,y+t*str[i]);};sub(sub,0,0);
  }prev.swap(dp);}
 return prev.back();
}
// Standalone option interface is deliberately compatible with any object
// with fields d and x (e.g. mass25::Option from CompositeMass25.hpp).
template<class Option> int bound(int h,int f,int z,int B,const std::vector<Option>&ops,
 const std::vector<int>&factors,int q=0){
 constexpr int INF=100000000;
 auto up=[](int a,int b){return (a+b-1)/b;};
 assert(h>=2&&f>=1&&f<=h&&z>=1&&B>=1);
 long long prod=1;for(int a:factors)prod*=a;assert(prod==h);
 z=std::max(z,up(B,h));B=std::max(B,z);if(q>0&&(z>q||B>1LL*h*q))return INF;
 std::vector<int>g(h+1,INF);std::vector<std::vector<int>>gds(ops.size(),std::vector<int>(h+1,INF));
 for(size_t i=0;i<ops.size();++i){auto o=ops[i];assert(o.d>=1&&h%o.d==0&&o.x>=1);
  for(int b=1;b<=h;++b){int y=o.d==h?h:o.d*std::max(up(f,o.d),o.x+up(b,o.d)-1);if(o.d<h&&y>=h)continue;gds[i][b]=y;g[b]=std::min(g[b],y);}}
 assert(g[h]==h);std::vector<int>v;
 for(int b=1;b<=h;++b){assert(g[b]>=std::max(b,f)&&g[b]<=h);if(b>1)assert(g[b]>=g[b-1]);while(v.size()>1){int a=v[v.size()-2],c=v.back();if(1LL*(g[c]-g[a])*(b-c)<1LL*(g[b]-g[c])*(c-a))break;v.pop_back();}v.push_back(b);}
 int ans=std::max(f*z,B);
 auto line=[&](int n,int ell){assert(0<=n&&n<=ell&&ell>0);long long beta=LLONG_MAX;
  for(int b=1;b<=h;++b)beta=std::min(beta,1LL*ell*g[b]-1LL*n*b);
  assert(beta>=0);
  std::vector<std::pair<int,long long>>opts;
  for(size_t i=0;i<ops.size();++i){long long mn=LLONG_MAX;for(int b=1;b<=h;++b)if(gds[i][b]<INF)mn=std::min(mn,1LL*ell*gds[i][b]-1LL*n*b-beta);if(mn!=LLONG_MAX){assert(mn>=0);opts.emplace_back(h/ops[i].d,mn);}}
  long long bonus=joint_bonus(factors,opts,q);if(bonus==LLONG_MAX)return INF;
  long long total=1LL*n*B+beta*z+bonus;assert(total>=0&&total<1LL*INF*ell);return int((total+ell-1)/ell);
 };
 ans=std::max(ans,line(0,1));ans=std::max(ans,line(1,1));
 for(size_t j=1;j<v.size();++j){int a=v[j-1],b=v[j];ans=std::max(ans,line(g[b]-g[a],b-a));}
 return ans;
}
} // namespace packing25
