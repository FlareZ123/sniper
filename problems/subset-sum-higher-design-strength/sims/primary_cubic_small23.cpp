#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using boost::multiprecision::cpp_int;
using ll=long long;
ll isqrt(ll n){assert(n>=0);ll l=0,r=1;while(r<=n/r)r*=2;while(r-l>1){ll m=(l+r)/2;if(m<=n/m)l=m;else r=m;}return l;}
int main(){ll profiles=0,foreign=0,exact=0,maxp=0;std::vector<std::vector<ll>> hits;
 for(ll D=3;D<48;D+=2){ll C=(D-1)*(D-2);
  for(ll j=0;j<46;++j){ll neg=((4*j+2)*(4*j+2)+12)/(12*23);ll pos=6*(j+1)/(D-1);
   for(ll c=1;c<=(D-2)*(j+1);++c){for(ll w=-neg;w<=pos;++w){if(!w)continue;++profiles;
    ll A=3*c-w*C,B=w*C-c*(4*j+2),C0=-c*(1+w);std::vector<ll> roots;
    if(!A){assert(B||C0);if(B&&-C0%B==0)roots.push_back(-C0/B);}
    else{ll disc=B*B-4*A*C0;if(disc<0)continue;ll r=isqrt(disc);if(r*r!=disc)continue;for(ll z:{-B-r,-B+r})if(z%(2*A)==0&&(roots.empty()||roots.back()!=z/(2*A)))roots.push_back(z/(2*A));}
    for(ll a:roots){if(a<2)continue;cpp_int ca=cpp_int(C)*a*(a-1);if(ca%c)continue;cpp_int p=ca/c+1;
     assert(p<=INT64_MAX);
     if(p<23||a>p-2||std::gcd((ll)p,D)!=1||(a-1+p*j)%2)continue;
     cpp_int ell=(a-1+p*j)/2,M=D*p*p,u=p*ell+a;
     if(!(0<ell&&ell<23*p))continue;
     if((M-2)*a*(a-1)>=2*p*(p-1)*ell)continue;
     if(u%D||cpp_int(a)*(p-a)%(D*D))continue;
     ++foreign;maxp=std::max(maxp,(ll)p);hits.push_back({D,(ll)p,a,j,c,w});
     cpp_int F=(M-2)*(cpp_int(a)*(a-1)*(M-1-ell)+(p-a)*(p-a-1)*ell)-2*p*(p-1)*ell*(M-1-ell);
     if(F==0){++exact;std::cerr<<"SURVIVOR "<<D<<" "<<(ll)p<<" "<<a<<" "<<j<<"\n";}
    }
   }}
  }
 }
 std::cout<<"quadratic profiles "<<profiles<<" foreign-filtered "<<foreign<<" max p "<<maxp<<" exact survivors "<<exact<<"\n";
 for(auto& h:hits){for(ll x:h)std::cout<<x<<" ";std::cout<<"\n";}
 assert(!exact);
}
