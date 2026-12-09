// Exhaustive exact census of two-chain width-two posets with given numbers
// of positive jumps in the lower and upper forbidden corners (upper 0 or 1).
// Usage: census maxN g right nlo nhi [first-jump-lo first-jump-hi]
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <numeric>
using namespace std;
using I=__int128_t; using U=uint64_t;
U C[50][50],D[50]; I W[50][50];
alignas(64) U dp[46][46][48];
int L[46],n,maxm,maxg,r,c,qlo,qhi;
unsigned long long visited=0,neg=0;
void print128(I x){if(x<0){putchar('-');x=-x;}if(x>=10)print128(x/10);putchar('0'+x%10);}
void report(int m,I val){printf("NEG N=%d m=%d n=%d numerator=",m+n,m,n);print128(val);printf(" denominator=%llu L:",(unsigned long long)D[m+n]);for(int i=1;i<=m;i++)printf(" %d",L[i]);printf(" R=%d repeated %d\n",r,c);fflush(stdout);}
inline void row(int i,int l,int u){
 auto&a=dp[i-1];auto&b=dp[i];b[0][0]=1;for(int s=1;s<=i+1;s++)b[0][s]=0;
 for(int j=1;j<=n;j++){
  b[j][0]=1;int p=min(i,j);const bool ok=j>l&&j<=u;
  if(ok)for(int s=1;s<=p;s++)b[j][s]=a[j][s]+b[j-1][s]-a[j-1][s]+a[j-1][s-1];
  else for(int s=1;s<=p;s++)b[j][s]=a[j][s]+b[j-1][s]-a[j-1][s];
  for(int s=p+1;s<=i+1;s++)b[j][s]=0;
 }
}
void dfs(int i,int l,int g){
 if(i>=1&&i>=c&&g==maxg){
  ++visited; I val=0;for(int s=0;s<=i;s++)val+=I(dp[i][n][s])*W[i+n][s];
  if(val<0){++neg;report(i,val);}
 }
 if(i>=maxm||maxm-i<maxg-g)return;
 int u=i+1<=c?n-r:n; assert(l<=u);
 L[i+1]=l;row(i+1,l,u);dfs(i+1,l,g);
 if(g<maxg){int lo=g==0?max(l+1,qlo):l+1,hi=g==0?min(u,qhi):u;
  for(int q=lo;q<=hi;q++){L[i+1]=q;row(i+1,q,u);dfs(i+1,q,g+1);}
 }
}
int main(int argc,char**argv){
 if(argc!=6&&argc!=8){fprintf(stderr,"usage: %s maxN g right nlo nhi [qlo qhi]\n",argv[0]);return 2;}
 int maxN=atoi(argv[1]);maxg=atoi(argv[2]);int right=atoi(argv[3]),nlo=atoi(argv[4]),nhi=atoi(argv[5]);
 qlo=argc==8?atoi(argv[6]):1;qhi=argc==8?atoi(argv[7]):maxN;
 if(maxN<2||maxN>43||maxg<0||maxg>4||(right!=0&&right!=1)||nlo<1||nhi>=maxN||nlo>nhi||qlo<1||qhi<qlo)return 2;
 for(int i=0;i<50;i++){C[i][0]=C[i][i]=1;for(int j=1;j<i;j++)C[i][j]=C[i-1][j]+C[i-1][j-1];}
 for(int N=2;N<=maxN;N++){U d=1;for(int s=0;s<=N/2;s++)d=lcm(d,C[N-1][s]);D[N]=d;for(int s=0;s<=N/2;s++)W[N][s]=I(d/C[N-1][s])*(s%2?-1:1);}
 for(n=nlo;n<=nhi;n++){maxm=min(n,maxN-n);if(maxm<1)continue;for(int j=0;j<=n;j++)dp[0][j][0]=1;
  if(right){for(c=1;c<=maxm;c++)for(r=1;r<=n;r++)dfs(0,0,0);}else{c=r=0;dfs(0,0,0);}
  printf("done n=%d visited=%llu neg=%llu\n",n,visited,neg);fflush(stdout);
 }
}
