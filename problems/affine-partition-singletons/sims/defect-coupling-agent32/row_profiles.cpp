#include <array>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <functional>
#include <algorithm>
using Poly=std::array<int,16>;
std::vector<std::vector<int>> affreps(int n){
 std::vector<char> seen(1<<17);std::vector<std::vector<int>> reps;
 for(int m=0;m<1<<17;m++)if(__builtin_popcount((unsigned)m)==n&&!seen[m]){
  std::vector<int>a;for(int x=0;x<17;x++)if(m>>x&1)a.push_back(x);reps.push_back(a);
  for(int s=1;s<17;s++)for(int t=0;t<17;t++){int b=0;for(int x:a)b|=1<<((s*x+t)%17);seen[b]=1;}
 }return reps;
}
Poly fac[17][17];
Poly mul(const Poly&a,const Poly&b){Poly c{};for(int j=0;j<16;j++){int x=0;for(int k=0;k<=j;k++)x+=a[k]*b[j-k];c[j]=x%17;}return c;}
int main(){for(int a=0;a<17;a++){fac[a][0][0]=1;for(int n=1;n<=16;n++){auto p=fac[a][n-1];for(int j=1;j<16;j++)p[j]=(p[j]+(17-a)*fac[a][n-1][j-1])%17;fac[a][n]=p;}}
 auto As=affreps(5);
 for(int e=8;e<=10;e+=2){
  int cnt=0,top=0;for(auto&A:As){int n[5];Poly one{};one[0]=1;std::function<void(int,int,Poly)> rec=[&](int i,int rem,Poly p){if(i==5){if(rem)return;cnt++;for(int j=e+1;j<=e+3;j++)if(p[j])return;top++;printf("WITNESS e=%d A=",e);for(int x:A)printf("%d,",x);printf(" n=");for(int x:n)printf("%d,",x);puts("");return;}
   for(int a=std::max(1,rem-13*(4-i));a<=std::min(13,rem-(4-i));a++){n[i]=a;rec(i+1,rem-a,mul(p,fac[A[i]][a]));}};rec(0,17+e,one);}
  fprintf(stderr,"e=%d cases=%d top=%d\n",e,cnt,top);
 }
}
