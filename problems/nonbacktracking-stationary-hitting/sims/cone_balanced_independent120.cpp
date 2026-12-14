#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <algorithm>
using namespace std;
using I=int64_t;using W=__int128_t;
I gcdW(I a,W b){ W t=b%a;return gcd(a,(I)(t<0?-t:t));}
// All raw polynomial factors reduced mod J before products, to keep 128-bit bounds.
bool support(I X,I b,I a,I Y,I v0){
 W d=X+a-3,e=v0+b+1,N=X+Y,M=X*d+Y*e,E=M+N;
 W Ji=N*d-N-d,J=N*e-N-e,cd=d*e-d-e;
 assert(J>0&&J<INT64_MAX);
 auto mul=[&](W a,W b){return (a%J)*(b%J)%J;};
 W wn=(mul(mul(N-2,M),mul(e,e))+mul(mul(N-e,N-e),E))%J;
 W ln=(mul(mul(N,d),mul(d-2,cd))+mul(mul(X-3,d),mul(Ji,cd))+mul(mul(a,d),mul(e,mul(Ji,d-2))))%J;
 W fac[]={2,N,d,e,d-2,e-2,cd,E,N-1,Ji,wn,ln};
 I rem=(I)J;
 for(W f:fac){while(rem>1){I g=gcdW(rem,f);if(g==1)break;rem/=g;}if(rem==1)return true;}
 return false;
}
int main(int argc,char**argv){
 I lo=argc>1?stoll(argv[1]):2,hi=argc>2?stoll(argv[2]):3162;
 I pairs=0,profiles=0,rejected=0,survivors=0;
 for(I r=lo;r<=hi;++r){I k=r%2?2:1, zm=(10000000-1)/(k*r*r);if(!zm)continue;
 for(I s=r/21+1;s<r;++s){if(gcd(r,s)!=1)continue;I q=4*s-3*r;if(q>0&&q*k*r>=16)break;++pairs;
  for(I z=1;z<=zm;++z){I u=k*r*r*z,p=k*r*s*z,v0=k*s*s*z,X=u+4,b=p-1,Y=X,g=Y-1-v0;
   if(21*b<=X||4*b>=3*X||b<13)continue;
   // Use exactly the A71 superset, not degree parity/size refinements.
   ++profiles;
   if(!support(X,b,b,Y,v0)){++rejected;continue;}
   ++survivors;cout<<0<<' '<<X<<' '<<b<<' '<<b<<' '<<Y<<' '<<g<<' '<<v0<<' '<<r<<' '<<s<<' '<<z<<'\n';
  }
 }
 }
 cerr<<lo<<' '<<hi<<" ratios "<<pairs<<" profiles "<<profiles<<" support "<<rejected<<" survivors "<<survivors<<'\n';
}
