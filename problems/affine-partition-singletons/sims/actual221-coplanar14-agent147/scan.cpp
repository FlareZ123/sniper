// Exact bounded composition filter for coplanar twelve-line classes.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
using namespace std;
int H,e,K,T,D;
int W[90];
long long stages[12];
int lowmin[18];
int bal(int k,int c){int a=k/c,b=k%c;return c*a*(a-1)/2+b*a;}
int cap(int a,int b){return (a+b<=17)+(a+b<=16);}
int ceildiv(int a,int b){return (a+b-1)/b;}
void prep(){
 for(int M=1;M<=17;M++){
  vector<int> dp(D+1,100000);dp[0]=0;
  for(int z=0;z<17-H;z++){
   vector<int> nd(D+1,100000);
   for(int s=0;s<=D;s++)if(dp[s]<100000)for(int d=1;s+d<=D;d++){
    int cmax=min(K,17);
    if(M>5+d)cmax=min(cmax,5+d);
    for(int c=5;c<=cmax;c++)if(min(c,ceildiv(T,c))<=5+d){
      // If the maximum class cannot fit a nonparallel row, C<=5+d.
      nd[s+d]=min(nd[s+d],dp[s]+bal(K,c));
    }
   }
   dp.swap(nd);
  }
  lowmin[M]=dp[D];
 }
}
void check(){
 stages[0]++;
 int M=W[K-1];int c[90][90]={},inc[90]={},mass[90]={};int total=0;
 for(int i=0;i<K;i++)for(int j=i+1;j<K;j++){
  int x=cap(W[i],W[j]);c[i][j]=c[j][i]=x;total+=x;inc[i]+=x;inc[j]+=x;mass[i]+=x*W[j];mass[j]+=x*W[i];
 }
 int base=bal(K,5)*H+lowmin[M];
 if(K%5==0 && K>5)base+=max(0,H-10); // power interpolation
 if(total<base)return;stages[1]++;
 for(int i=0;i<K;i++){
  if(W[i]<17-e && inc[i]<H)return;
  if(mass[i]<H*max(0,17-e-W[i]))return;
  // At most total-base meetings can be unused, and each incident missed
  // meeting reduces companion mass by at most 17.
  if(mass[i]-(total-base)*17 > 17*(17-W[i])) return;
 }
 stages[2]++;
 stages[3]++; // no eight-point rigidity hypothesis
 int heavy=0;for(int i=0;i<K;i++)if(W[i]>=9)heavy++;if(heavy>5)return;stages[4]++;
 for(int a=1;a<=17;a++)if(count_if(W,W+K,[&](int w){return w>=a;})>5*(17/a))return;
 stages[5]++;
 // Minimum number of distinct companions needed to meet high-row lower mass.
 for(int i=0;i<K;i++){
  int need=17-e-W[i];if(need<=0)continue;int k=0,s=0;
  for(int j=K-1;j>=0;j--)if(j!=i&&c[i][j]){s+=W[j];++k;if(s>=need)break;}
  if(s<need||inc[i]<H*k)return;
 }
 stages[6]++;
 // Saturated high-only pair capacity: all available pair meetings at highs.
 if(total==bal(K,5)*H){
  for(int i=0;i<K;i++)if(mass[i]>H*(17-W[i]))return;
 }
 stages[7]++;
 printf("SURV H=%d e=%d K=%d cap=%d base=%d M=%d :",H,e,K,total,base,M);
 for(int i=0;i<K;i++)printf(" %d",W[i]);printf("\n");
}
void rec(int i,int rem,int lo){if(i==K){assert(rem==0);check();return;}for(int a=max(lo,rem-17*(K-i-1));a<=min(17,rem/(K-i));a++){W[i]=a;rec(i+1,rem-a,a);}}
int main(int argc,char**argv){H=atoi(argv[1]);int lo=argc>2?atoi(argv[2]):5,hi=argc>3?atoi(argv[3]):85;for(K=lo;K<=hi;K++){if(H*bal(K,5)>K*(K-1))continue;for(e=0;e<=H-4;e++){T=85-e;D=13-e;if(K>T||K*17<T)continue;fill(stages,stages+12,0);prep();rec(0,T,1);printf("COUNT H=%d e=%d K=%d",H,e,K);for(int j=0;j<=7;j++)printf(" %lld",stages[j]);printf("\n");fflush(stdout);}}}
