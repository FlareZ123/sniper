#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <utility>
using namespace std;
constexpr int N=7,M=21;
array<pair<int,int>,M> es;
array<int,N> a,d;
bool dfs(int v,int seen,int k) {
 if(k==6)return true;
 int rem=a[v]&~seen;
 while(rem){int w=__builtin_ctz((unsigned)rem);rem&=rem-1;if(d[v]<=d[w]&&dfs(w,seen|(1<<w),k+1))return true;}
 return false;
}
bool has6(){for(int v=0;v<N;v++)if(dfs(v,1<<v,1))return true;return false;}
void add(int i){auto [u,v]=es[i];a[u]|=1<<v;a[v]|=1<<u;++d[u];++d[v];}
void del(int i){auto [u,v]=es[i];a[u]&=~(1<<v);a[v]&=~(1<<u);--d[u];--d[v];}
long long total=0,oldfree=0,sat=0;
void visit(int i,int left,unsigned mask){
 if(left<0||left>M-i)return;
 if(i==M){++total;if(has6())return;++oldfree;for(int e=0;e<M;e++)if(!(mask>>e&1)){add(e);bool ok=has6();del(e);if(!ok)return;}++sat;printf("SAT %u\n",mask);return;}
 visit(i+1,left,mask);add(i);visit(i+1,left-1,mask|(1u<<i));del(i);
}
int main(){int j=0;for(int u=0;u<N;u++)for(int v=u+1;v<N;v++)es[j++]={u,v};visit(0,11,0);printf("total=%lld oldfree=%lld sat=%lld\n",total,oldfree,sat);assert(total==352716&&sat==0);}
