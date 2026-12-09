#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <queue>
#include <vector>
using namespace std;using ll=long long;
constexpr int K=8,N=1<<K,R=K*100;const ll INF=1LL<<58;
struct Weight{ll c,norm;ll f[K+1][R+1];};vector<Weight> W;int lo[N],hi[N],sz[N],adj[K],off[N],deg[K];bool good[N];
struct Flow{struct E{int v,rev;ll cap;};vector<vector<E>> g;vector<int> level,it;int n;Flow(int n):g(n),level(n),it(n),n(n){}void edge(int u,int v,ll c){if(u==v||!c)return;int a=g[u].size(),b=g[v].size();g[u].push_back({v,b,c});g[v].push_back({u,a,0});}bool bfs(int s,int t){fill(level.begin(),level.end(),-1);queue<int> q;q.push(s);level[s]=0;while(!q.empty()){int u=q.front();q.pop();for(auto&e:g[u])if(e.cap>0&&level[e.v]<0)level[e.v]=level[u]+1,q.push(e.v);}return level[t]>=0;}ll dfs(int u,int t,ll v){if(u==t)return v;for(int &i=it[u];i<(int)g[u].size();i++){auto&e=g[u][i];if(e.cap>0&&level[e.v]==level[u]+1){ll z=dfs(e.v,t,min(v,e.cap));if(z){e.cap-=z;g[e.v][e.rev].cap+=z;return z;}}}return 0;}ll maxflow(int s,int t){ll ans=0;while(bfs(s,t)){fill(it.begin(),it.end(),0);ll z;while((z=dfs(s,t,INF)))ans+=z;}return ans;}};
int init(int m,const array<int,K>&l,const array<int,K>&h){fill(adj,adj+K,0);for(int j=1;j<K;j++)for(int i=0;i<j;i++)if(m>>(j*(j-1)/2+i)&1)adj[i]|=1<<j,adj[j]|=1<<i;good[0]=1;lo[0]=hi[0]=0;int nodes=2;for(int s=1;s<N;s++){int a=s&(s-1),v=__builtin_ctz(s);sz[s]=__builtin_popcount(s);good[s]=good[a]&&((adj[v]&a)==a);lo[s]=max({lo[a],l[v],sz[s]});hi[s]=hi[a]+h[v];if(good[s]){assert(lo[s]<=hi[s]);off[s]=nodes;nodes+=hi[s]-lo[s];}}return nodes;}
// 0=always true/source; 1=always false/sink.
int node(int s,int d){if(d<=lo[s])return 0;if(d>hi[s])return 1;return off[s]+d-lo[s]-1;}
void implication(Flow&g,int a,int b){if(a==1||b==0||a==b)return;g.edge(a,b,INF);}
ll lower(const Weight&w,int nodes,const array<int,K>&h){Flow g(nodes);ll base=w.c,absum=0;for(int s=1;s<N;s++)if(good[s]){int j=sz[s];base+=w.f[j][lo[s]];for(int d=lo[s]+1;d<=hi[s];d++){int u=node(s,d);ll c=w.f[j][d]-w.f[j][d-1];absum+=abs(c);if(c>=0)g.edge(u,1,c);else g.edge(0,u,-c),base+=c;implication(g,u,node(s,d-1));}for(int a=(N-1)^s;a;a&=a-1){int v=__builtin_ctz(a),t=s|(1<<v);if(!good[t])continue;for(int d=lo[s]+1;d<=hi[s];d++)implication(g,node(s,d),node(t,d));for(int d=lo[t]+1;d<=hi[t];d++)implication(g,node(t,d),node(s,d-h[v]));}}assert(absum<INF);return base+g.maxflow(0,1);}
int main(int argc,char**argv){assert(argc==3||argc==4);int cap=argc==4?stoi(argv[3]):40;assert(cap>=1&&cap<=100);ifstream in(argv[1]);int n;in>>n;W.resize(n);for(auto&w:W){in>>w.c>>w.norm;for(int s=1;s<=K;s++)for(int d=s;d<=cap*s;d++)in>>w.f[s][d];}assert(in);ifstream p(argv[2]);int m;long long passed=0,failed=0;vector<int> order(n),counts(n);for(int j=0;j<n;j++)order[j]=j;while(p>>m){array<int,K>d;for(int&i:d)p>>i;assert(p);int nodes=init(m,d,d);bool ok=false;for(int j:order){ll val=lower(W[j],nodes,d);if(val>0){counts[j]++;passed++;ok=true;break;}}if(!ok){failed++;cout<<m;for(int i:d)cout<<" "<<i;cout<<"\n";}if((passed+failed)%100==0){stable_sort(order.begin(),order.end(),[&](int a,int b){return counts[a]>counts[b];});cerr<<passed<<" "<<failed<<"\n";}}cerr<<"total "<<passed<<" "<<failed<<"\n";}
