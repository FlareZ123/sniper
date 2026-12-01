#include <algorithm>
#include <array>
#include <cassert>
#include <fstream>
#include <iostream>
#include <set>
#include <vector>
using namespace std;using ll=long long;constexpr int K=7,N=1<<K,R=K*40;
struct W{ll c,f[2][K+1][R+1];};vector<W> weights;int fac[K+1],bin[K+1],d[K],lo[N],hi[N],sz[N];ll dp[N][R+1];
ll bound(W const&w){for(int s=N-1;s;s--){int j=sz[s],L=lo[s],H=hi[s];for(int u=L;u<=H;u++)dp[s][u]=ll(fac[K-j])*bin[j]*w.f[s&1][j][u];for(int a=(N-1)^s;a;a&=a-1){int v=__builtin_ctz(a),t=s|(1<<v),q[R+1],head=0,tail=0,pos=lo[t];for(int u=L;u<=H;u++){int l=max(lo[t],u),h=min(hi[t],u+d[v]);assert(l<=h);while(pos<=h){while(tail>head&&dp[t][q[tail-1]]>=dp[t][pos])--tail;q[tail++]=pos++;}while(tail>head&&q[head]<l)++head;assert(head<tail);dp[s][u]+=dp[t][q[head]];}}}ll ans=w.c*fac[K];for(int i=0;i<K;i++)ans+=dp[1<<i][d[i]];return ans;}
int main(int argc,char**argv){assert(argc==3);ifstream f(argv[1]);int nw;f>>nw;weights.resize(nw);for(auto&w:weights){f>>w.c;for(int m=0;m<2;m++)for(int s=1;s<=K;s++)for(int u=s;u<=40*s;u++)f>>w.f[m][s][u];}assert(f);fac[0]=1;for(int i=1;i<=K;i++)fac[i]=fac[i-1]*i;for(int i=0;i<=K;i++)bin[i]=fac[K]/fac[i]/fac[K-i];ifstream in(argv[2]);set<array<int,K>> cases;int m;while(in>>m){array<int,8>a;for(int&v:a)in>>v;assert(m==268435455&&a[0]==1);for(int j=1;j<8;j++){if(a[j]<=1)continue;array<int,K>b;b[0]=a[j]-1;int p=1;for(int i=1;i<8;i++)if(i!=j)b[p++]=a[i];cases.insert(b);}}int fail=0;ll least=1LL<<60;for(auto a:cases){copy(a.begin(),a.end(),d);bool ok=1;for(int s=1;s<N;s++){int t=s&(s-1),v=__builtin_ctz(s);sz[s]=__builtin_popcount(s);lo[s]=max({lo[t],d[v],sz[s]});hi[s]=hi[t]+d[v];if(lo[s]>hi[s]){ok=0;break;}}if(!ok)continue;ok=0;for(auto&w:weights){ll b=bound(w);if(b>0){least=min(least,b);ok=1;break;}}if(!ok){fail++;for(int v:a)cout<<v<<' ';cout<<'\n';}}cerr<<"cases "<<cases.size()<<" fail "<<fail<<" least "<<least<<'\n';return fail!=0;}
