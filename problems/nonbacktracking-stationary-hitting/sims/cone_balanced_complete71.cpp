#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t; using W=__int128_t;
I gcdW(I a,W b){ W t=b%a; if(t<0)t=-t; return gcd(a,(I)t); }
int main(){const I M=10000000; I profiles=0,passed=0,ratios=0; for(I r=21;r*r<=M;++r){I k=r%2?2:1, zm=(M-1)/(k*r*r);if(!zm)continue;for(I s=r/21+1;s<r;++s){if(gcd(r,s)!=1)continue;
// q < 3/4+4/u; for any z>=1, (4s-3r)*k*r*z <16.
I c=4*s-3*r;if(c>0&&c*k*r>=16)break;
++ratios;W r2=r*r,r3=r2*r,r4=r3*r,r5=r4*r,s2=s*s,s3=s2*s,s4=s3*s,s5=s4*s;
W f[]={2,r,s,r+s,r+7*s,2*r2+3*r*s+3*s2,7*s2+7*r*s-6*r2,2*r3+13*r2*s+26*r*s2+11*s3,r2+2*r*s+5*s2,9*s5+58*s4*r+74*s3*r2-36*s2*r3-35*s*r4-6*r5};
for(I z=1;z<=zm;++z){I u=k*r*r*z,p=k*r*s*z,v=k*s*s*z,X=u+4,e=v+p,b=p-1;
if(21*b<=X||4*b>=3*X||b<13)continue;
++profiles;I J=e*(2*u+7)-2*u-8,rem=J; if(J<=0)abort();
for(W x:f){if(!x)abort();I g;while(rem>1&&(g=gcdW(rem,x))>1)rem/=g;if(rem==1)break;}
if(rem==1){++passed;cout<<r<<' '<<s<<' '<<z<<' '<<u<<' '<<p<<' '<<v<<' '<<J<<'\n';}
}
}}
cerr<<"ratios "<<ratios<<" profiles "<<profiles<<" passed "<<passed<<'\n';}
