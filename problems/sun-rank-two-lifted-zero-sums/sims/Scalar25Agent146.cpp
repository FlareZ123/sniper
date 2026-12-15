// Exact p=17 scalar 9-short-bad threshold at height cap 25, mass 65.
#include <array>
#include <vector>
#include <algorithm>
#include <cstdio>
#include <cstdlib>
using namespace std;
constexpr int P=17,Q=P*P;
int K=9,U=25,target=65,inv[Q],ans[17],cnt[17];long long nodes=0;bool found=false;
int mod(int x){x%=Q;return x<0?x+Q:x;}
using DP=array<array<short,P>,P>;
struct Candidate{int b,cap,h,lift;};
Candidate cap(const DP&dp,int b,int ub){int first=0,forced=-1;for(int h=1;h<=min(K,ub);h++){int r=17-(h*b)%17;r%=17;int l=-1;for(int i=0;i+h<=K;i++){int v=dp[i][r];if(v==-2)return {b,h-1,first,forced};if(v>=0){int w=mod(-v*inv[h]);if(l>=0&&w!=l)return {b,h-1,first,forced};l=w;}}if(l>=0){if(forced>=0&&forced!=l)return {b,h-1,first,forced};if(forced<0){forced=l;first=h;}}}return {b,ub,first,forced};}
DP extend(const DP&dp,int b,int lift,int h){DP a=dp;for(int t=0;t<=K;t++)for(int r=0;r<P;r++)if(dp[t][r]!=-1)for(int z=1;z<=h&&t+z<=K;z++){int i=t+z,j=(r+z*b)%P;int v=dp[t][r]==-2?-2:mod(dp[t][r]+z*lift);if(a[i][j]==-1)a[i][j]=v;else if(a[i][j]!=v)a[i][j]=-2;}return a;}
void dfs(const DP&dp,const array<int,17>& caps,int mass){++nodes;if(mass>=target){found=true;printf("WITNESS mass=%d\n",mass);for(int b=1;b<P;b++)if(cnt[b])printf(" %d:%d@%d",b,cnt[b],ans[b]);puts("");return;}
 vector<Candidate> a;int sum=0;for(int b=1;b<P;b++)if(caps[b]){auto c=cap(dp,b,caps[b]);if(c.cap){a.push_back(c);sum+=c.cap;}}if(mass+sum<target)return;
 sort(a.begin(),a.end(),[](auto a,auto b){return a.cap!=b.cap?a.cap>b.cap:a.h!=b.h?a.h<b.h:a.b<b.b;});auto c=a[0];array<int,17>next{};for(auto t:a)next[t.b]=t.cap;next[c.b]=0;sum-=c.cap;
 for(int h=c.cap;h>=0&&!found;--h){if(mass+h+sum<target)break;cnt[c.b]=h;if(!h){dfs(dp,next,mass);continue;}int l=c.h&&h>=c.h?c.lift:c.b;int end=c.h&&h>=c.h?l:Q-1;for(;l<=end&&!found;l+=P){ans[c.b]=l;dfs(extend(dp,c.b,l,h),next,mass+h);}}cnt[c.b]=0;
}
int main(){for(int a=1;a<Q;a++)for(int b=1;b<Q;b++)if(a*b%Q==1){inv[a]=b;break;}for(int h=U;h>=1&&!found;--h){if(h*16<target)break;DP dp;for(auto&a:dp)a.fill(-1);dp[0][0]=0;dp=extend(dp,1,1,h);array<int,17>caps{};for(int b=2;b<P;b++)caps[b]=h;cnt[1]=h;ans[1]=1;dfs(dp,caps,h);printf("max height %d nodes %lld\n",h,nodes);fflush(stdout);}printf("k=%d cap=%d target=%d nodes=%lld feasible=%d\n",K,U,target,nodes,found);return found||nodes!=5592?1:0;}
