#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <numeric>
#include <random>
#include <string>
#include <vector>
using namespace std;
using ll=long long;
struct Check {
 int n; vector<int> col; vector<array<int,4>> adj; vector<int> deg;
 vector<int> comp,idx,inL,inR;
 int cc=0;ll visits=0,bfsvis=0,forced=0,branches=0;
 Check(const string&s):n(s.size()),col(n),adj(n),deg(n),comp(n*n),idx(n*n),inL(n),inR(n){
  for(int i=0;i<n;i++){col[i]=s[i]-'0';
   for(int j:{i-3,i+3,i%3?i-1:-1,i%3<2?i+1:-1})if(j>=0&&j<n)adj[i][deg[i]++]=j;}
 }
 template<class F> void next(int s,F f){
  int x=s/n,y=s%n;
  for(int i=0;i<deg[x];i++){int u=adj[x][i];
   for(int j=0;j<deg[y];j++){int v=adj[y][j];if(u!=v&&col[u]==col[v])f(u*n+v,u,v);}}
 }
 struct Search {
  Check&ck;int m,S,T,n;const vector<int>&q;const vector<vector<int>>&G;
  vector<int> ban,dist,par,queue,stamp,first,where,low,dfsnum,parent,mandatory,trail;
  vector<vector<int>> inc;int serial=0,clock=0;
  Search(Check&c,const vector<int>&qq,const vector<vector<int>>&g):ck(c),m(qq.size()),S(m),T(m+1),n(c.n),q(qq),G(g),ban(m+2),dist(m+2),par(m+2),stamp(m+2),first(n),where(n),low(m+2),dfsnum(m+2),parent(m+2),inc(n){
   for(int s=0;s<m;s++){inc[q[s]/n].push_back(s);inc[q[s]%n].push_back(s);}
  }
  void block(int s){if(!ban[s]){ban[s]=1;trail.push_back(s);}}
  void rollback(size_t t){while(trail.size()>t){ban[trail.back()]=0;trail.pop_back();}}
  bool flood(){
   ++serial;queue.clear();queue.push_back(S);stamp[S]=serial;par[S]=-1;
   for(size_t h=0;h<queue.size();h++){int v=queue[h];++ck.bfsvis;
    for(int u:G[v])if(!ban[u]&&stamp[u]!=serial){stamp[u]=serial;par[u]=v;queue.push_back(u);if(u==T)return true;}}
   return false;
  }
  bool artdfs(int v,int prev){
   dfsnum[v]=low[v]=++clock;bool has=v==T;
   for(int u:G[v])if(!ban[u]&&u!=prev){
    if(dfsnum[u])low[v]=min(low[v],dfsnum[u]);
    else{bool f=artdfs(u,v);low[v]=min(low[v],low[u]);
     if(f&&low[u]>=dfsnum[v]&&v<S)mandatory.push_back(v);has|=f;}}
   return has;
  }
  bool force(){
   fill(dfsnum.begin(),dfsnum.end(),0);clock=0;mandatory.clear();if(!artdfs(S,-1))return false;
   fill(first.begin(),first.end(),-1);
   for(int s:mandatory)for(int v:{q[s]/n,q[s]%n}){if(first[v]>=0&&first[v]!=s)return false;first[v]=s;}
   for(int s:mandatory)for(int v:{q[s]/n,q[s]%n})for(int u:inc[v])if(u!=s)block(u);
   ck.forced+=mandatory.size();return true;
  }
  bool solve(int depth=0){
   ++ck.visits;size_t save=trail.size();if(!flood())return false;
   fill(first.begin(),first.end(),-1);int conflict=-1,score=-1;
   for(int s=par[T];s!=S;s=par[s])for(int v:{q[s]/n,q[s]%n}){
    if(first[v]>=0){int t=first[v];
     int sa=inc[q[s]/n].size()+inc[q[s]%n].size(),sb=inc[q[t]/n].size()+inc[q[t]%n].size();
     if(max(sa,sb)>score){score=max(sa,sb);conflict=sa>=sb?s:t;}}
    else first[v]=s;
   }
   if(conflict<0)return true;
   if(!force()){rollback(save);return false;}
   if(trail.size()>save){bool ans=solve(depth+1);rollback(save);return ans;}
   ++ck.branches;block(conflict);if(solve(depth+1)){rollback(save);return true;}rollback(save);
   for(int v:{q[conflict]/n,q[conflict]%n})for(int u:inc[v])if(u!=conflict)block(u);
   bool ans=solve(depth+1);rollback(save);return ans;
  }
 };
 bool badcomp(int s){
  ++cc;vector<int> q{s};comp[s]=cc;vector<int> left,right;
  for(size_t i=0;i<q.size();i++){int z=q[i],x=z/n,y=z%n;
   if(inL[x]!=cc){inL[x]=cc;left.push_back(x);}
   if(inR[y]!=cc){inR[y]=cc;right.push_back(y);}
   next(z,[&](int w,int u,int v){if(!comp[w]){comp[w]=cc;q.push_back(w);}});}
  vector<pair<int,int>> middles;
  for(int a:left)for(int j=0;j<deg[a];j++){int b=adj[a][j];if(inR[b]==cc)middles.emplace_back(a,b);}
  if(middles.empty())return false;
  int m=q.size();vector<vector<int>> G(m+2);
  for(int i=0;i<m;i++)idx[q[i]]=i;
  for(int i=0;i<m;i++)next(q[i],[&](int t,int x,int y){G[i].push_back(idx[t]);});
  for(auto [a,b]:middles){
   int S=m,T=m+1;
   // Source and target state sets are disjoint by properness, so these pop-backs remove precisely the added edges.
   for(int v:G[S])G[v].pop_back();for(int v:G[T])G[v].pop_back();G[S].clear();G[T].clear();
   Search ss(*this,q,G);
   for(int i=0;i<m;i++){int x=q[i]/n,y=q[i]%n;
    if(x==b||y==a)ss.block(i);
    else if(y==b){G[i].push_back(S);G[S].push_back(i);}
    else if(x==a){G[i].push_back(T);G[T].push_back(i);}}
   if(ss.solve())return true;
  }
  return false;
 }
 bool bad(int start){
  for(int x=start;x<n;x++)for(int j=0;j<deg[x];j++)if(col[x]==col[adj[x][j]])return true;
  for(int x=start;x<n;x++)for(int y=0;y<n;y++)
   if(x!=y&&col[x]==col[y]&&!comp[x*n+y])if(badcomp(x*n+y))return true;
  return false;
 }
};
