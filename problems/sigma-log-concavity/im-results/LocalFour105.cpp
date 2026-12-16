// Exact worst conditional equality ratio in a full cubic edge neighbourhood.
#include <cassert>
#include <cstdio>
#include <algorithm>
#include <vector>
using namespace std;
int pc(unsigned x){return __builtin_popcount(x);}
int lists[3][6], nl[3];
int C,sp,cross,bs[4],maxb[4];int den[256],num[256];int bestN,bestD;
void eval(){
 bestN=1;bestD=1;
 // A colour permutation makes the first boundary list canonical.
 int l0=lists[bs[0]][0];
 for(int j=0;j<nl[bs[1]];j++)for(int k=0;k<nl[bs[2]];k++)for(int h=0;h<nl[bs[3]];h++){
  int l1=lists[bs[1]][j],l2=lists[bs[2]][k],l3=lists[bs[3]][h];int n=0,d=0;
  for(int a=l0;a;a&=a-1)for(int b=l1;b;b&=b-1)for(int c=l2;c;c&=c-1)for(int e=l3;e;e&=e-1){
   int z=__builtin_ctz(a)+4*__builtin_ctz(b)+16*__builtin_ctz(c)+64*__builtin_ctz(e);n+=num[z];d+=den[z];
  }
  if(d&&n*bestD<bestN*d){bestN=n;bestD=d;}
 }
 assert(bestD>0&&4*bestN<=bestD);
}
void ext(int i,int a,int multiplicity,int M){
 if(i==4){eval();printf("%d %d %d %d %d %d\n",C,M,a,multiplicity,bestN,bestD);return;}
 for(int b=0;b<=maxb[i];b++){bs[i]=b;ext(i+1,a+b,multiplicity*((maxb[i]==2&&b==1)?2:1),M);}
}
int main(){for(int b=0;b<=2;b++)for(int l=1;l<16;l++)if(pc(l)==4-b)lists[b][nl[b]++]=l;
 for(C=0;C<16;C++){
  for(int i=0;i<2;i++){maxb[i]=2-pc((C>>(2*i))&3);maxb[2+i]=2-pc(C&(5<<i));}
  int M=4+pc(C);for(int b:maxb)M+=b;
  for(sp=0;sp<16;sp++)for(cross=C;;cross=(cross-1)&C){
   for(int z=0;z<256;z++){
    int a[4];for(int i=0;i<4;i++)a[i]=(z>>(2*i))&3;bool ok=true;
    for(int i=0;i<2;i++)for(int j=0;j<2;j++)if((cross>>(2*i+j)&1)&&a[i]==a[2+j])ok=false;
    int U=15,V=15;for(int i=0;i<2;i++){if((sp>>i)&1)U&=~(1<<a[i]);if((sp>>(2+i))&1)V&=~(1<<a[2+i]);}
    den[z]=ok?pc(U)*pc(V):0;num[z]=ok?pc(U&V):0;
   }
   ext(0,pc(sp)+pc(cross),1,M);if(!cross)break;
  }
 }
}
