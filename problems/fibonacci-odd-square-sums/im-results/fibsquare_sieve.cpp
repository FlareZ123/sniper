// Exact odd-n search using the prime-divisor obstruction (17/p)=+1.
#include <cstdio>
#include <cstdint>
#include <utility>
#include <cstdlib>
#include <vector>
using u=uint64_t;using w=__uint128_t;
u mm(u a,u b,u m){return (w(a)*b)%m;}
std::pair<u,u> fib(u n,u m){if(!n)return {0,1};auto[a,b]=fib(n>>1,m);u c=mm(a,(w(2)*b+m-a)%m,m),d=(w(mm(a,a,m))+mm(b,b,m))%m;return n&1?std::pair<u,u>{d,(w(c)+d)%m}:std::pair<u,u>{c,d};}
u luc(u n,u m){auto[a,b]=fib(n,m);return (w(2)*b+m-a)%m;}
int main(int argc,char**argv){u B=argc>1?strtoull(argv[1],0,10):100000000;
 if(B>1000000000){fprintf(stderr,"bound too large\n");return 2;}
 bool qr[17]={};for(int i=1;i<17;i++)qr[i*i%17]=true;
 std::vector<bool> composite(B/2+1),bad(B/2+1);
 for(u p=3;p<=B;p+=2){if(composite[p/2])continue;
  if(p<=B/p)for(u k=p*p;k<=B;k+=2*p)composite[k/2]=true;
  if(p==5||p==17||!qr[p%17])for(u k=p;k<=B;k+=2*p)bad[k/2]=true;
 }
 u count=0;
 for(u n=3;n<=B;n+=2){if(bad[n/2]||!composite[n/2])continue;count++;u m=20*n;
  if(luc(6*n+1,m)==9)printf("minus1 %llu\n",(unsigned long long)n);
  if(luc(6*n-1,m)==m-9)printf("minus2 %llu\n",(unsigned long long)n);
 }
 printf("tested %llu surviving odd composite candidates through %llu\n",(unsigned long long)count,(unsigned long long)B);
}
