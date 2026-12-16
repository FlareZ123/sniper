#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <climits>
#include <limits>
using ll=long long;using I=__int128_t;
ll F(ll m){return 1+(m+1)*(m+1)/4;}
ll Q(ll s){return s*(s+1)/2;}
ll ceildiv(I a,I b){assert(a>=0&&b>0);return (a+b-1)/b;}
ll ceilroot(ll n){assert(n>0);ll l=0,r=n;while(l<r){ll mid=(l+r)/2;if(I(mid)*mid>=n)r=mid;else l=mid+1;}return l;}
ll grow(ll z,ll x,ll g,ll i){
 assert(x>=30&&g>=2&&z>=1);
 ll a=ceildiv(I(8)*g*z*z,I(4*z+g-2)*(4*z+g-2));
 if(z<=x+1)a=std::max(a,ceildiv(I(z)*(x-z+1),x));
 return std::max(z+a,F(i+1));
}
ll nearrows=0,steps=0;
bool reject(ll m,ll u0,ll k,bool count=false){
 ll lo=(F(m-1)+2)/2*2,hi=(m*m/3)/2*2;
 ll bmin=m-ceilroot(4*F(m)-2*lo),bmax=m-ceilroot(4*F(m)-2*hi);
 ll z=1;
 for(ll i=0;i<=bmax;i++){
  if(i>=bmin){ll r=m-i,Mhi=std::min(hi,(4*F(m)-(r-1)*(r-1)-1)/2);Mhi=Mhi/2*2;
   if(2*z<=Mhi)return false;if(count)++nearrows;
  }
  if(i==bmax)break;
  ll x=m-k-i,g=x+std::max(0LL,u0-k-i);z=grow(z,x,g,i);if(count)++steps;
 }
 return true;
}
bool rejectu(ll m,ll u){return reject(m,u,1)&&reject(m,u,2);}
ll near(ll m){
 ll lo=80,hi=m/4+1;
 if(!rejectu(m,hi))return m;
 while(lo<hi){ll mid=(lo+hi)/2;if(rejectu(m,mid))hi=mid;else lo=mid+1;}
 assert(reject(m,lo,1,true)&&reject(m,lo,2,true));
 ll u=lo-1;if((u-m)%2)u--;return u;
}
ll alpha(ll s,ll v){
 ll p=s-v;assert(p>=0);ll b=std::min(F(s),Q(p)+1),g=239*(2*s+1)/200,e=g-2*s;
 return ceildiv(I(8)*g*b*b,I(4*b+2*e+g-2)*(4*b+2*e+g-2));
}
int main(){ll mingap=LLONG_MAX,at=0;for(ll m=800;m<8192;m++){
 ll u=near(m),v=(u+1)/2,R=(v<=91?202:std::max(210LL,2*v)),s0=m/2;
 assert(R<s0);
 ll D=0;bool ok=true;
 for(ll s=R+1;s<=(m+1)/2;s++){
  ll a=alpha(s,v);if(a<s)ok=false;
  if(s<=s0)D+=a-s;
 }
 ll gap=D-(Q(R)-F(R));assert(ok&&gap>0);
 if(gap<mingap){mingap=gap;at=m;}
 if(m%50==0&&m<=1500)std::cout<<m<<" u="<<u<<" R="<<R<<" gap="<<gap<<"\n";
 }
 std::cout<<"PASS 800..8191; min gap "<<mingap<<" at "<<at<<" near rows "<<nearrows<<" steps "<<steps<<"\n";
}
