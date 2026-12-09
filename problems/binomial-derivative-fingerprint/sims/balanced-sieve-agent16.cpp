// Balanced-gap finite sieve. No floating-point exclusions: sqrt estimate corrected exactly.
#include <algorithm>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using U=uint64_t;using W=__uint128_t;
constexpr U P=(U(1)<<61)-1;
U mul(U a,U b){W t=W(a)*b;U z=U(t&P)+U(t>>61);return z>=P?z-P:z;}
U power(U a,U b){U x=1;while(b){if(b&1)x=mul(x,a);a=mul(a,a);b>>=1;}return x;}
U isqrt(U x){U s=sqrt((long double)x);while(W(s)*s>x)--s;while(W(s+1)*(s+1)<=x)++s;return s;}
int main(int argc,char**argv){int first=atoi(argv[1]),last=atoi(argv[2]);int N=32*last*last+2*last+2;assert(N>0&&U(N)<P);
 vector<U> f(N+1),inv(N+1);f[0]=1;for(int i=1;i<=N;i++)f[i]=mul(f[i-1],i);inv[N]=power(f[N],P-2);for(int i=N;i>0;i--)inv[i-1]=mul(inv[i],i);assert(inv[0]==1);
 auto range=[&](int a,int b){assert(1<=a&&a<=b+1&&b<=N);return mul(f[b],inv[a-1]);};
 U total=0,hits=0;
 for(int m=first;m<=last;m++){U cnt=0,nh=0;
  for(int k=m+4;k<=32*m*m;k++){
   int lo=m+1,hi=(k+m-2)/2;U K=U(2)*k+m+1;
   if(K>=U(8)*m){
    // Real reference r0=(3K+2m-4-sqrt(5K^2-4K))/4.
    U d=5*K*K-4*K,s=isqrt(d);long long guess=(3*K+2*m-4-s)/4;
    int rad=(9*U(m)*m+4*K-1)/(4*K)+2;
    lo=max(lo,int(guess)-rad);hi=min(hi,int(guess)+rad);
   }
   if(lo>hi)continue;U C=range(k+1,k+m);
   for(int r=lo;r<=hi;r++){
    ++cnt;
    if(range(k-r,k-r+2*m-1)==mul(C,range(r-m+1,r))){cout<<"HIT "<<m<<" "<<k<<" "<<r<<"\n";nh++;}
   }
  }
  total+=cnt;hits+=nh;cout<<"PASS "<<m<<" candidates "<<cnt<<" modular_hits "<<nh<<endl;
 }
 cout<<"TOTAL "<<total<<" modular_hits "<<hits<<endl;
}
