#include <bits/stdc++.h>
using namespace std; using V=array<int,3>;
V add(V a,V b){for(int i=0;i<3;i++)a[i]+=b[i];return a;} V sub(V a,V b){for(int i=0;i<3;i++)a[i]-=b[i];return a;}
struct Graph{vector<V>v;vector<vector<int>>adj;map<V,int>ind;int insert(V x){auto [it,ok]=ind.emplace(x,v.size());if(ok)v.push_back(x);return it->second;}void finish(vector<V>moves,bool reflect){adj.resize(v.size());for(int i=0;i<(int)v.size();i++)for(V a:moves){auto it=ind.find(reflect?sub(a,v[i]):add(v[i],a));if(it!=ind.end()&&it->second!=i)adj[i].push_back(it->second);}}};
Graph make(int r,vector<V>roots,vector<V>steps,bool reflect){Graph g;vector<int>d;for(auto x:roots){g.insert(x);d.push_back(0);}for(int i=0;i<(int)g.v.size();i++)if(d[i]<r)for(auto a:steps){auto y=reflect?sub(a,g.v[i]):add(g.v[i],a);if(!g.ind.count(y)){g.insert(y);d.push_back(d[i]+1);}}g.finish(steps,reflect);return g;}
struct Solve{Graph G,H; int n,m; vector<vector<char>>adjH;unsigned long long nodes=0,lim;bool timeout=false;vector<int>sol;int maxdepth=0;
Solve(Graph g,Graph h,unsigned long long l):G(move(g)),H(move(h)),n(G.v.size()),m(H.v.size()),lim(l){adjH.assign(m,vector<char>(m));for(int j=0;j<m;j++)for(int k:H.adj[j])adjH[j][k]=1;}
vector<int>dist(Graph &g,int x){vector<int>d(g.v.size(),INT_MAX);d[x]=0;vector<int>q={x};for(int i=0;i<(int)q.size();i++)for(int y:g.adj[q[i]])if(d[y]==INT_MAX){d[y]=d[q[i]]+1;q.push_back(y);}return d;}
using Dom=vector<vector<int>>;
bool propagate(Dom &D){bool changed=true;vector<int>seen(m);while(changed){changed=false;fill(seen.begin(),seen.end(),-1);for(int i=0;i<n;i++){if(D[i].empty())return false;if(D[i].size()==1){int x=D[i][0];if(seen[x]>=0)return false;seen[x]=i;}}
 for(int i=0;i<n;i++)if(D[i].size()>1){auto &d=D[i];int sz=d.size();d.erase(remove_if(d.begin(),d.end(),[&](int x){return seen[x]>=0;}),d.end());if(d.empty())return false;if((int)d.size()!=sz)changed=true;}
 vector<int>mark(m,-1);int stamp=0;
 for(int j=0;j<n;j++){for(int x:D[j])mark[x]=stamp;for(int i:G.adj[j]){auto &d=D[i];int sz=d.size();d.erase(remove_if(d.begin(),d.end(),[&](int x){for(int y:H.adj[x])if(mark[y]==stamp)return false;return true;}),d.end());if(d.empty())return false;if((int)d.size()!=sz)changed=true;}stamp++;}
 }return true;}
bool dfs(Dom D,int depth){if(++nodes>lim){timeout=true;return false;}maxdepth=max(maxdepth,depth);if(!propagate(D))return false;int i=-1;for(int j=0;j<n;j++)if(D[j].size()>1&&(i<0||make_pair(D[j].size(),-(int)G.adj[j].size())<make_pair(D[i].size(),-(int)G.adj[i].size())))i=j;
 if(i<0){sol.resize(n);for(int j=0;j<n;j++)sol[j]=D[j][0];return true;}
 vector<pair<int,int>>c;for(int x:D[i]){int score=0;for(int j:G.adj[i])for(int y:D[j])score+=adjH[x][y];c.emplace_back(-score,x);}sort(c.begin(),c.end());
 for(auto [s,x]:c){Dom E=D;E[i]={x};if(dfs(move(E),depth+1))return true;if(timeout)return false;}return false;}
bool run(){Dom D(n);for(int i=0;i<n;i++){for(int x=0;x<m;x++)D[i].push_back(x);}auto dg=dist(G,0),dh=dist(H,0);for(int i=0;i<n;i++){auto &d=D[i];d.erase(remove_if(d.begin(),d.end(),[&](int x){return dh[x]>dg[i];}),d.end());}return dfs(move(D),0);}
};
int main(int argc,char**argv){ios::sync_with_stdio(false);cin.tie(nullptr);int rad=argc>1?atoi(argv[1]):3;unsigned long long lim=argc>2?stoull(argv[2]):ULLONG_MAX;vector<V> refl={{0,0,0},{2,0,0},{0,2,0},{0,0,2}},tri={{1,1,0}};auto g=make(rad,tri,refl,true);int N;cin>>N;for(int z=0;z<N;z++){int id;cin>>id;vector<V>step(4),root={{0,0,0}};for(auto &a:step)for(int &x:a)cin>>x;for(int i=0;i<4;i++)step.push_back(sub({0,0,0},step[i]));auto h=make(rad,root,step,false);Solve sol(g,h,lim);auto start=chrono::steady_clock::now();bool ok=sol.run();cout<<id<<" "<<(ok?"YES":sol.timeout?"TIME":"NO")<<" "<<sol.nodes<<" "<<sol.maxdepth<<" "<<h.v.size()<<" "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}}
