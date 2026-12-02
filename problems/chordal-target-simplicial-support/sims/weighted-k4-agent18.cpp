#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using A4=array<int,4>;
struct Solver{
 int a,b,t,N,M; vector<int8_t> cache; long long visited=0;
 Solver(int aa,int bb,int tt,int nn):a(aa),b(bb),t(tt),N(nn),M(nn+1),cache(size_t(M)*M*M*M,0){}
 size_t idx(A4 c){return (((size_t(c[0])*M+c[1])*M+c[2])*M+c[3]);}
 bool dfs(A4 c){
  if(*min_element(c.begin(),c.end())>=t)return true;
  if(c[0]+c[1]+c[2]+c[3]<4*t)return false;
  size_t id=idx(c);int8_t &ans=cache[id];if(ans)return ans==1;visited++;
  for(int s=0;s<4;s++)for(int u=0;u<4;u++)if(u!=s){int cost=(s/2==u/2?a:b);if(c[s]>=cost){auto d=c;d[s]-=cost;d[u]++;if(dfs(d)){ans=1;return true;}}}
  ans=-1;return false;
 }
};
int main(){long long cases=0,visited=0,threshold=0,low=0;
 for(int a=2;a<=4;a++)for(int b=a;b<=10;b++)for(int t=1;t<=3;t++){
  int K=0;for(int r=0;r<b;r++)for(int s=0;s<b;s++)if(r+a*s<a*b&&a*r+s<a*b)K=max(K,r+s);
  int W=(1+a+2*b)*t,N=max(W,(2+2*b)*t+K-b+1);
  Solver solver(a,b,t,N);bool bad=false;
  for(int i=0;i<=N;i++)for(int j=0;j<=N-i;j++)for(int k=0;k<=N-i-j;k++){A4 c{i,j,k,N-i-j-k};assert(solver.dfs(c));threshold++;}
  int L=N-1;
  for(int i=0;i<=L;i++)for(int j=0;j<=L-i;j++)for(int k=0;k<=L-i-j;k++){A4 c{i,j,k,L-i-j-k};bool ok=solver.dfs(c);bad|=!ok;low++;}
  assert(bad);cases++;visited+=solver.visited;
 }
 cout<<"weighted K4 parameter cases="<<cases<<" threshold configurations="<<threshold<<" lower-level configurations="<<low<<" recursively visited states="<<visited<<" PASS\n";
}
