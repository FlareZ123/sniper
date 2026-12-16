#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <limits>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
using ld=long double;
struct Target {int n,k; ld best; int a; vector<vector<ld>> h;};
constexpr int M=18;
ld ch[401][401];
int main(int argc,char**argv){
 int trials=argc>1?atoi(argv[1]):100000, mode=argc>2?atoi(argv[2]):0; unsigned seed=argc>3?atoi(argv[3]):56261212;
 mt19937 rng(seed); vector<Target> targets;
 for(int n=0;n<=400;n++){ch[n][0]=ch[n][n]=1;for(int k=1;k<n;k++)ch[n][k]=ch[n-1][k-1]+ch[n-1][k];}
 vector<int> ns={37,53,71,101,151,199,251,399}; if(mode==1)ns={101};if(mode==2)ns={31,32,33,34,35,36,37,38,39,40};
 for(int n:ns)for(int k=n/4+1;k*2<n;k++)if(n%k){
  Target z={n,k,1,-1,vector<vector<ld>>(M+1,vector<ld>(M+1))};
  for(int a=1;a<n;a++){
   ld p=0;for(int t=max(0,k-(n-a));t<=min(k*a/n,min(a,k));t++)p+=ch[a][t]*ch[n-a][k-t]/ch[n][k];
   if(p<z.best){z.best=p;z.a=a;}
  }
  for(int m=1;m<=min(n,M);m++)for(int j=0;j<=m;j++)if(k>=j&&k-j<=n-m)z.h[m][j]=ch[n-m][k-j]/ch[n][k];
  targets.push_back(move(z));
 }
 printf("targets %zu, trials %d, seed %u\n",targets.size(),trials,seed);fflush(stdout);
 ld bestRatio=1e9;
 for(int it=0;it<trials;it++){
  int m=3+rng()%(M-2), maxv=2+rng()%12; if(it%4==0)m=3+rng()%7;
  vector<int>w(m);int sum=0,lo=0,hi=0;
  int kind=rng()%5;
  for(auto &a:w){a=1+rng()%maxv;if(kind==0||kind==3)a=-a;else if(kind==1||kind==4)if(rng()%2)a=-a;sum+=a;lo+=min(0,a);hi+=max(0,a);}
  if(kind==3||kind==4){
   for(auto&a:w)a=(a>0?1:-1)*(1+rng()%3);
   int a=(rng()%2?1:-1)*(4+rng()%40);w[0]=a;w[1]=a+(int(rng()%3)-1);if(w[1]==0)w[1]=a;
   sum=lo=hi=0;for(int x:w){sum+=x;lo+=min(0,x);hi+=max(0,x);}
  }
  int width=hi-lo+1;vector<vector<unsigned>> dp(m+1,vector<unsigned>(width));dp[0][-lo]=1;
  int used=0,l=0,h=0;
  for(int x:w){for(int j=used;j>=0;j--)for(int s=l;s<=h;s++)if(dp[j][s-lo])dp[j+1][s+x-lo]+=dp[j][s-lo];used++;l+=min(x,0);h+=max(x,0);}
  for(auto& d:dp)for(int i=width-2;i>=0;i--)d[i]+=d[i+1];
  for(auto& t:targets){int cut=t.k*sum;cut=cut>=0?(cut+t.n-1)/t.n:cut/t.n;int off=max(0,cut-lo);if(off>=width)continue;
   ld p=0;for(int j=0;j<=m;j++)p+=dp[j][off]*t.h[m][j];
   ld ratio=p/t.best;
   if(ratio<bestRatio-1e-10L){bestRatio=ratio;printf("best %.15Lf p=%.15Lf bound=%.15Lf n=%d k=%d a=%d m=%d weights",ratio,p,t.best,t.n,t.k,t.a,m);for(int x:w)printf(" %d",x);puts("");fflush(stdout);}
   if(ratio<1-1e-12L){printf("CANDIDATE n=%d k=%d m=%d weights",t.n,t.k,m);for(int x:w)printf(" %d",x);puts("");return 0;}
  }
  if(it%10000==9999){printf("progress %d best %.15Lf\n",it+1,bestRatio);fflush(stdout);}
 }
 printf("done trials %d best %.15Lf\n",trials,bestRatio);
}
