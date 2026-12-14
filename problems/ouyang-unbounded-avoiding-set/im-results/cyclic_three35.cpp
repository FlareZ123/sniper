#include <cstdint>
#include <cstdio>
#include <cstdlib>
using U=uint64_t;
int main(int argc,char**argv){
 int n=argc>1?atoi(argv[1]):17; if(n>31)return 2;U mask=(U(1)<<n)-1;
 auto rot=[&](U x,int a){a=(a%n+n)%n;return a?((x<<a)&mask)|(x>>(n-a)):x;};
 int global=0,bs=0,bt=0;U wx=0;
 for(int s=1;s<n;s++)for(int t=s+1;t<n;t++){
  int best=0;U witness=0;
  for(U x=0;x<=mask;x++){
   U a=x,b=rot(x,s),c=rot(x,t),u=a|b|c;
   U pr=(a&~(b|c))|rot(b&~(a|c),-s)|rot(c&~(a|b),-t);
   int val=__builtin_popcountll(x)+n-__builtin_popcountll(u)+__builtin_popcountll(pr);
   if(val>best){best=val;witness=x;}
  }
  if(best>global){global=best;bs=s;bt=t;wx=witness;}
  if(best==9*n/8)goto done;
 }
 done:
 printf("n=%d maximum=%d targets=0,%d,%d witness=%llu\n",n,global,bs,bt,(unsigned long long)wx);
 U a=wx,b=rot(a,bs),c=rot(a,bt),u=a|b|c; U chosen=mask^u;
 for(int i=0;i<n;i++)if((a>>i)&1){U z=U(1)<<i,possible=(z&~(b|c))|(rot(z,bs)&~(a|c))|(rot(z,bt)&~(a|b));if(possible)chosen|=possible&-possible;}
 printf("D=");for(int i=0;i<n;i++)if((a>>i)&1)printf("%d,",i);printf("\nA=");for(int i=0;i<n;i++)if((chosen>>i)&1)printf("%d,",i);puts("");
}
