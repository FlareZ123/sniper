#include <array>
#include <cassert>
#include <cstdio>
#include <utility>
using namespace std;
// Every labeled graph of orders 6 and 7; exact monotone simple-path test.
template<int N> struct Census {
 static constexpr int M=N*(N-1)/2;
 array<pair<int,int>,M> es{};
 array<int,N> a{},d{};
 array<long long,M+1> total{},oldfree{},sat{};
 bool dfs(int v,int seen,int k) {
  if(k==6)return true;
  int rem=a[v]&~seen;
  while(rem){int w=__builtin_ctz((unsigned)rem);rem&=rem-1;if(d[v]<=d[w]&&dfs(w,seen|(1<<w),k+1))return true;}
  return false;
 }
 bool has6(){for(int v=0;v<N;v++)if(dfs(v,1<<v,1))return true;return false;}
 void add(int i){auto [u,v]=es[i];a[u]|=1<<v;a[v]|=1<<u;++d[u];++d[v];}
 void del(int i){auto [u,v]=es[i];a[u]&=~(1<<v);a[v]&=~(1<<u);--d[u];--d[v];}
 void visit(int i,int e,unsigned mask){
  if(i==M){++total[e];if(has6())return;++oldfree[e];for(int j=0;j<M;j++)if(!(mask>>j&1)){add(j);bool ok=has6();del(j);if(!ok)return;}++sat[e];return;}
  visit(i+1,e,mask);add(i);visit(i+1,e+1,mask|(1u<<i));del(i);
 }
 int run(){int j=0;for(int u=0;u<N;u++)for(int v=u+1;v<N;v++)es[j++]={u,v};visit(0,0,0);long long sum=0;int m=M+1;for(int e=0;e<=M;e++){sum+=total[e];if(sat[e]&&e<m)m=e;printf("n=%d e=%d total=%lld oldfree=%lld sat=%lld\n",N,e,total[e],oldfree[e],sat[e]);}assert(sum==(1ll<<M));printf("n=%d minimum=%d total=%lld\n",N,m,sum);return m;}
};
int main(){Census<6> c6;Census<7> c7;assert(c6.run()==14);assert(c7.run()==13);}
