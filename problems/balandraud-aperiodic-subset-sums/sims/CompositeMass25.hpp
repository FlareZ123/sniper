#pragma once
#include <algorithm>
#include <cassert>
#include <climits>
#include <utility>
#include <vector>
namespace mass25 {
// Lower bounds for |X+Y| in a coset of an h-point subgroup H.
// A period option (d,x) means a possible stabilizer order d, and a
// certified lower bound x for the size of the image of X modulo it.
// A proper stabilizer cannot give a full H-coset. Full option d=h
// is always permitted. No group realization of a scalar option is assumed.
constexpr int INF=100000000;
inline int up(int a,int b){assert(a>=0&&b>0);return (a+b-1)/b;}
struct Option{int d,x;};
inline int val(int h,int f,int b,const Option&o){
 assert(h%o.d==0&&o.x>=1&&b>=1&&b<=h&&f>=1&&f<=h);
 if(o.d==h)return h;
 int k=o.d*std::max(up(f,o.d),o.x+up(b,o.d)-1);
 return k<h?k:INF;
}
// unique: primes p for which H has a unique subgroup of order p.
// Aperiodicity of the total output implies at least one fiber period
// not divisible by each such p. The largest single bonus is safe.
inline int bound(int h,int f,int z,int B,const std::vector<Option>&ops,
                 const std::vector<int>&unique){
 assert(h>=2&&f>=1&&f<=h&&z>=1&&B>=1);
 z=std::max(z,up(B,h));B=std::max(B,z);
 std::vector<int>g(h+1,INF);
 std::vector<std::vector<int>>avoid(unique.size(),std::vector<int>(h+1,INF));
 for(auto o:ops)for(int b=1;b<=h;++b){int y=val(h,f,b,o);g[b]=std::min(g[b],y);
  for(size_t j=0;j<unique.size();++j)if(o.d%unique[j])avoid[j][b]=std::min(avoid[j][b],y);}
 assert(g[h]==h);std::vector<int>v;
 for(int b=1;b<=h;++b){assert(g[b]>=std::max(b,f)&&g[b]<=h);if(b>1)assert(g[b]>=g[b-1]);
  while(v.size()>1){int a=v[v.size()-2],c=v.back();
   if(1LL*(g[c]-g[a])*(b-c)<1LL*(g[b]-g[c])*(c-a))break;
   v.pop_back();}v.push_back(b);}
 int ans=std::max(f*z,B);
 auto line=[&](int n,int d){assert(0<=n&&n<=d&&d>0);long long beta=LLONG_MAX;
  for(int b=1;b<=h;++b)beta=std::min(beta,1LL*d*g[b]-1LL*n*b);
  assert(beta>=0);long long bonus=0;
  for(auto &a:avoid){
   long long mn=LLONG_MAX;
   for(int b=1;b<=h;++b)if(a[b]<INF)mn=std::min(mn,1LL*d*a[b]-1LL*n*b-beta);
   if(mn==LLONG_MAX)return INF;
   assert(mn>=0);bonus=std::max(bonus,mn);
  }
  long long total=1LL*n*B+beta*z+bonus;
  assert(total>=0&&total<1LL*INF*d);return int((total+d-1)/d);
 };
 ans=std::max(ans,line(0,1));ans=std::max(ans,line(1,1));
 for(size_t j=1;j<v.size();++j){int a=v[j-1],b=v[j];ans=std::max(ans,line(g[b]-g[a],b-a));}
 return ans;
}
} // namespace mass25
