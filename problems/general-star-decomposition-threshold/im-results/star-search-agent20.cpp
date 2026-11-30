#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <iostream>
#include <numeric>
#include <random>
#include <vector>
using namespace std;
mt19937_64 rng(20261130);
bool allowed(int a){return a==0||a==3||a==4||a>=6;}
struct Graph{int n;vector<pair<int,int>>edges;vector<vector<int>> inc;vector<int>d;Graph(int N,vector<pair<int,int>>E):n(N),edges(move(E)),inc(n),d(n){for(int i=0;i<(int)edges.size();++i){auto[u,v]=edges[i];inc[u].push_back(i);inc[v].push_back(i);d[u]++;d[v]++;}}};
struct Solve{Graph&G;vector<int>st,a,b,trail;long long nodes=0;bool timeout=false;long long lim;Solve(Graph&g,long long L=50000):G(g),st(g.edges.size(),-1),a(g.n),b(g.d),lim(L){}
 void set(int e,int tail){assert(st[e]<0);st[e]=tail;trail.push_back(e);auto [u,v]=G.edges[e];b[u]--;b[v]--;a[tail]++;}
 void undo(int pos){while((int)trail.size()>pos){int e=trail.back();trail.pop_back();auto [u,v]=G.edges[e];b[u]++;b[v]++;a[st[e]]--;st[e]=-1;}}
 bool dfs(){if(++nodes>lim){timeout=true;return false;}int pos=trail.size();bool change=true;while(change){change=false;for(int v=0;v<G.n;v++){int mn=10000,mx=-1;for(int k=0;k<=b[v];++k)if(allowed(a[v]+k)){mn=min(mn,k);mx=k;}if(mx<0){undo(pos);return false;}if(b[v]&&(mx==0||mn==b[v])){for(int e:G.inc[v])if(st[e]<0){auto[x,y]=G.edges[e];set(e,mx==0?x^y^v:v);}change=true;}}}
 int best=-1,nways=1e9;for(int v=0;v<G.n;v++)if(b[v]){int ways=0,c=1;for(int j=0;j<=b[v];j++){if(allowed(a[v]+j))ways+=c;if(j<b[v])c=c*(b[v]-j)/(j+1);}if(ways<nways){best=v;nways=ways;}}
 if(best<0)return true;vector<int>es;for(int e:G.inc[best])if(st[e]<0)es.push_back(e);int U=es.size();vector<int>ms;for(int m=0;m<(1<<U);m++)if(allowed(a[best]+__builtin_popcount(m)))ms.push_back(m);shuffle(ms.begin(),ms.end(),rng);int cur=trail.size();for(int m:ms){for(int j=0;j<U;j++){auto[x,y]=G.edges[es[j]];set(es[j],m>>j&1?best:x^y^best);}if(dfs())return true;undo(cur);if(timeout)break;}undo(pos);return false;}
};
// degree-constrained configuration model, repair via switching, reject invalid
bool gen(vector<int>d,int sig,vector<pair<int,int>>&out){int n=d.size();vector<int>stubs;for(int i=0;i<n;++i)for(int j=0;j<d[i];++j)stubs.push_back(i);if(stubs.size()%2)return false;shuffle(stubs.begin(),stubs.end(),rng);int m=stubs.size()/2;vector<pair<int,int>>es(m);vector<vector<int>>adj(n,vector<int>(n));for(int e=0;e<m;e++){int u=stubs[2*e],v=stubs[2*e+1];es[e]={u,v};adj[u][v]++;adj[v][u]++;}
 auto bad=[&](int u,int v){return u==v||d[u]+d[v]<sig||adj[u][v]>1;};
 for(int it=0;it<3000;it++){int a=-1;for(int e=0;e<m;e++)if(bad(es[e].first,es[e].second)){a=e;break;}if(a<0){out=move(es);return true;}auto[u,v]=es[a];int b=rng()%m;if(a==b)continue;auto[x,y]=es[b];if(rng()&1)swap(x,y);if(u==x||v==y||d[u]+d[x]<sig||d[v]+d[y]<sig)continue;adj[u][v]--;adj[v][u]--;adj[x][y]--;adj[y][x]--;bool ok=adj[u][x]==0&&adj[v][y]==0&&!(u==y&&v==x)&&!(u==v&&x==y);if(ok){es[a]={u,x};es[b]={v,y};adj[u][x]++;adj[x][u]++;adj[v][y]++;adj[y][v]++;}else{adj[u][v]++;adj[v][u]++;adj[x][y]++;adj[y][x]++;}}
 return false;
}
int main(int argc,char**argv){int sig=argc>1?stoi(argv[1]):9;int trials=argc>2?stoi(argv[2]):1000000;long long checked=0,touts=0,hard=0;for(int it=0;it<trials;it++){int n=6+rng()%35;vector<int>d(n);int low=0,high=0;int mode=rng()%7;for(int i=0;i<n;i++){if(mode<=2)d[i]=4+(rng()%((mode==0)?2:3));else if(mode==3)d[i]=(rng()%2)?4:6;else if(mode==4)d[i]=(rng()%2)?3:7;else if(mode==5)d[i]=2+rng()%7;else d[i]=1+rng()%8;d[i]=min(d[i],n-1);}int sum=accumulate(d.begin(),d.end(),0);if(sum%2){int i=rng()%n;if(d[i]<n-1)d[i]++;else d[i]--;}vector<pair<int,int>>es;if(!gen(d,sig,es))continue;Graph g(n,es);int mn=100;for(auto[u,v]:es)mn=min(mn,d[u]+d[v]);if(mn!=sig)continue;Solve s(g,50000);bool ok=s.dfs();checked++;if(s.nodes>hard){hard=s.nodes;if(hard>=100)cout<<"HARD "<<sig<<" n="<<n<<" nodes="<<hard<<" checked="<<checked<<"\n"<<flush;}if(!ok){if(s.timeout)touts++;else{cout<<"COUNTER sig="<<sig<<" n="<<n<<" m="<<es.size()<<"\n";for(auto[u,v]:es)cout<<u<<" "<<v<<"\n";return 0;}}if(checked%10000==0)cout<<"checked="<<checked<<" timeouts="<<touts<<" hard="<<hard<<" it="<<it<<"\n"<<flush;}
cout<<"FINISHED checked="<<checked<<" timeouts="<<touts<<" hard="<<hard<<"\n";}
