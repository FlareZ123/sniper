#include <cstdio>
#include <vector>
#include <array>
#include <cassert>
#include <algorithm>
#include <numeric>
#include <cstdint>
using namespace std;using ll=long long;
int p,P;constexpr int m=16,r=8,N=12870;
int n[13];ll w[13][r+1],inv[r+1],power[r+1];
long long tested=0,modpass=0,exact=0;vector<vector<int>> ans;
ll powm(ll a,int k){ll b=1;for(;k;k>>=1,a=a*a%P)if(k&1)b=b*a%P;return b;}
bool prime(int x){for(int d=2;(ll)d*d<=x;d++)if(x%d==0)return false;return true;}
bool eq(){ll e[r+1]={1};for(int k=1;k<=r;k++){ll v=0;for(int j=1;j<=k;j++){ll t=power[j]*e[k-j]%P;v+=(j%2?t:-t);}e[k]=(v%P+P)%P*inv[k]%P;}return e[r]==0;}
bool exact_uniform(){int f[r+1][13]={};f[0][0]=1;for(int x=0;x<p;x++)for(int j=0;j<n[x];j++)for(int k=r;k>=1;k--)for(int y=0;y<p;y++)f[k][(y+x)%p]+=f[k-1][y];for(int y=0;y<p;y++)if(f[r][y]!=N/p)return false;return true;}
vector<int> canonical(){vector<int> a(n,n+p);for(int u=1;u<p;u++)for(int b=0;b<p;b++){vector<int> v(p);for(int i=0;i<p;i++)v[i]=n[(u*i+b)%p];a=min(a,v);}return a;}
void rec(int x,int rem,int lo,int hi){if(x==p){if(rem)return;tested++;if(!eq())return;modpass++;if(!exact_uniform())return;exact++;ans.push_back(canonical());return;}
 for(int k=max(lo,rem-(p-x-1)*hi);k<=min(hi,rem-(p-x-1)*lo);k++) {n[x]=k;for(int j=1;j<=r;j++)power[j]=(power[j]+k*w[x][j])%P;rec(x+1,rem-k,lo,hi);for(int j=1;j<=r;j++)power[j]=(power[j]+(ll)(P-k)*w[x][j])%P;}}
int main(int argc,char**argv){p=atoi(argv[1]);assert(p==11||p==13);P=1000000000-(999999999%p);while(!prime(P))P+=p;assert(P%p==1);ll u=2;while(powm(u,(P-1)/p)==1)u++;u=powm(u,(P-1)/p);assert(u!=1&&powm(u,p)==1);for(int j=1;j<=r;j++){inv[j]=powm(j,P-2);for(int x=0;x<p;x++)w[x][j]=powm(u,(x*j)%p);}for(int lo=0;lo<=m/p;lo++)for(int hi=max(lo+1,(m+p-1)/p);hi<=m-(p-1)*lo;hi++){n[0]=lo;n[1]=hi;for(int j=1;j<=r;j++)power[j]=(lo*w[0][j]+hi*w[1][j])%P;rec(2,m-lo-hi,lo,hi);}sort(ans.begin(),ans.end());ans.erase(unique(ans.begin(),ans.end()),ans.end());fprintf(stderr,"p=%d P=%d tested=%lld modpass=%lld exact=%lld orbits=%zu\n",p,P,tested,modpass,exact,ans.size());for(auto &a:ans){for(int i:a)printf("%d ",i);puts("");}}
