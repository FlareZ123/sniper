#include <algorithm>
#include <cstdint>
#include <iostream>
#include <queue>
#include <vector>
using namespace std;
int n,m,seen,evenTotal; vector<pair<int,int>> E; vector<uint32_t> adj; vector<int> deg; vector<unsigned char> feasible; uint32_t all;
bool conn(){uint32_t found=1,front=1;while(front){int v=__builtin_ctz(front);front&=front-1;uint32_t z=adj[v]&~found;found|=z;front|=z;}return found==all;}
void rec(int i,uint32_t q){if(seen==evenTotal)return;if(i==m){if(!feasible[q]&&conn()){feasible[q]=1;seen++;}return;}rec(i+1,q);auto [a,b]=E[i];if(deg[a]>1&&deg[b]>1){deg[a]--;deg[b]--;adj[a]^=1u<<b;adj[b]^=1u<<a;rec(i+1,q^(1u<<a)^(1u<<b));deg[a]++;deg[b]++;adj[a]^=1u<<b;adj[b]^=1u<<a;}}
int main(){while(cin>>n){m=3*n/2;E.resize(m);adj.assign(n,0);deg.assign(n,3);for(auto &[a,b]:E){cin>>a>>b;adj[a]|=1u<<b;adj[b]|=1u<<a;}all=(1u<<n)-1;feasible.assign(1u<<n,0);seen=0;evenTotal=1<<(n-1);rec(0,0);vector<int> d(1u<<n,-1);queue<int>q;for(int u=0;u<=all;u++)if(feasible[u]){d[u]=0;q.push(u);}while(!q.empty()){int u=q.front();q.pop();for(int i=0;i<n;i++){int v=u^(1u<<i);if(d[v]<0){d[v]=d[u]+1;q.push(v);}}}int maxEven=-1,maxOdd=-1,bad=-1;for(int u=0;u<=all;u++){int t=__builtin_popcount(u),s=n-t,nn=n+8*s,leaf=(n+d[u]-t)/2+1,bound=(nn+23)/16;if(t%2)maxOdd=max(maxOdd,d[u]);else maxEven=max(maxEven,d[u]);if(s>0&&leaf>bound)bad=u;}cout<<seen<<' '<<maxEven<<' '<<maxOdd<<' '<<bad<<' '<<(bad>=0?d[bad]:-1)<<endl;}}
