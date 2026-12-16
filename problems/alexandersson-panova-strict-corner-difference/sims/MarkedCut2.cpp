// Exhaustive one- and multi-corner constrained ascent DP.
// g++ -O3 -std=c++17 MarkedCut2.cpp -o marked; ./marked 8
#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
int n,N; vector<int>a;
long long diagrams,one,feasible,nonrot,nonrotmulti,maxgap,maxgap1;
void check(){
 vector<int> in(n),cin(n),cuts(n),cornerMasks(n); int corn=0,edges=0;
 for(int i=0;i<n;++i){
  for(int j=1;j<=a[i];++j){in[(i+j)%n]|=1<<i; ++edges; for(int z=1;z<=j;++z)cuts[(i+z)%n]++;}
  if(a[i]>=1 && a[i]<n-1 && a[(i+1)%n]>=a[i]){
   corn|=1<<i; cin[(i+a[i]+1)%n]|=1<<i;
   for(int z=1;z<=a[i]+1;++z)cornerMasks[(i+z)%n]|=1<<i;
  }
 }
 if(!corn)return; ++diagrams;
 auto solve=[&](int S){
  vector<int>dp(N,-1000);dp[0]=0;
  for(int m=1;m<N;++m)for(int p=m;p;p&=p-1){
   int v=__builtin_ctz((unsigned)p),old=m^(1<<v);
   if((cin[v]&S&old)==(cin[v]&S))dp[m]=max(dp[m],dp[old]+__builtin_popcount((unsigned)(in[v]&old)));
  }
  return dp.back();
 };
 int B=*min_element(cuts.begin(),cuts.end()),A=edges-B;
 assert(A==solve(0));
 for(int S=corn;S;S=(S-1)&corn){
  int AS=solve(S);if(AS<0)continue;int k=__builtin_popcount((unsigned)S);++feasible;
  int C=1000;for(int g=0;g<n;++g)if(!(cornerMasks[g]&S))C=min(C,cuts[g]);
  if(k==1){
   ++one;int u=__builtin_ctz((unsigned)S),l=a[u]+1,v=(u+l)%n;
   bool reverse=(n-l)<=a[v];
   assert(AS<=A && A-AS<=n-l-!reverse);
   assert((AS+1>A)==(C==B));
  }
  if(C==1000)continue;
  int gap=AS-(edges-C);assert(gap>=0);
  if(gap){++nonrotmulti;maxgap=max(maxgap,(long long)gap);if(k==1){++nonrot;maxgap1=max(maxgap1,(long long)gap);}}
 }
}
void rec(int i){if(i==n){if(a[0]>=a.back()-1)check();return;}for(int x=i?max(0,a[i-1]-1):0;x<n;++x){a[i]=x;rec(i+1);}}
int main(int argc,char**argv){for(n=3;n<=(argc>1?atoi(argv[1]):7);++n){assert(n<20);N=1<<n;a.resize(n);diagrams=one=feasible=nonrot=nonrotmulti=maxgap=maxgap1=0;rec(0);cout<<n<<" diagrams="<<diagrams<<" feasible="<<feasible<<" one="<<one<<" nonrot="<<nonrot<<" nonrotmulti="<<nonrotmulti<<" maxgap1="<<maxgap1<<" maxgap="<<maxgap<<endl;}}
