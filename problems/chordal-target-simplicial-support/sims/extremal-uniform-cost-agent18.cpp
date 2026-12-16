#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
using C6=array<int,6>;
struct Solver{
 int n,q,N,M;C6 D,W;int adj[6]{},dist[6][6]{},cost[6][6]{};unordered_map<uint64_t,bool> cache; long long visited=0;
 uint64_t key(const C6 &c){uint64_t x=0;for(int i=0;i<n;i++)x=(x<<9)|c[i];return x;}
 bool dfs(C6 c){
  int need=0,total=0;for(int i=0;i<n;i++){need+=max(D[i]-c[i],0);total+=c[i];}if(!need)return true;
  int demand=0;for(int i=0;i<n;i++)demand+=D[i];if(total<demand)return false;
  // Sufficient direct shortest-path delivery; independent of the stacking theorem.
  for(int s=0;s<n;s++)if(c[s]>D[s]){int req=D[s];for(int v=0;v<n;v++)req+=max(D[v]-c[v],0)*cost[s][v];if(c[s]>=req)return true;}
  uint64_t id=key(c);auto it=cache.find(id);if(it!=cache.end())return it->second;visited++;
  vector<pair<int,pair<int,int>>> moves;
  for(int s=0;s<n;s++)if(c[s]>=q)for(int v=0;v<n;v++)if(adj[s]&(1<<v)){
   int score=10*(c[v]<D[v])+5*(c[s]-q>=D[s]);
   moves.push_back({score,{s,v}});
  }
  sort(moves.rbegin(),moves.rend());
  for(auto mv:moves){auto [s,v]=mv.second;C6 d=c;d[s]-=q;d[v]++;if(dfs(d)){cache[id]=true;return true;}}
  cache[id]=false;return false;
 }
 bool predicted(C6 c){
  vector<int> F;for(int s=0;s<n;s++)if(c[s])F.push_back(s);
  if(F.size()==1)return W[F[0]]==M;
  for(int s:F){if(D[s]!=1||W[s]!=M||c[s]%q)return false;for(int v:F)if((adj[s]|(1<<s))!=(adj[v]|(1<<v)))return false;}
  return true;
 }
};
int main(){int cases;cin>>cases;long long tests=0,ext=0,multi=0,visited=0;
 for(int j=0;j<cases;j++){
  Solver s;int m;cin>>s.n>>s.q>>s.N>>m;s.M=s.N+1;int n=s.n;assert(n<=6&&s.N<512);
  for(int i=0;i<n;i++)cin>>s.D[i];for(int i=0;i<n;i++)cin>>s.W[i];
  for(int i=0;i<m;i++){int a,b;cin>>a>>b;s.adj[a]|=1<<b;s.adj[b]|=1<<a;}
  for(int i=0;i<n;i++)for(int k=0;k<n;k++)s.dist[i][k]=i==k?0:(s.adj[i]&(1<<k))?1:100;
  for(int k=0;k<n;k++)for(int i=0;i<n;i++)for(int v=0;v<n;v++)s.dist[i][v]=min(s.dist[i][v],s.dist[i][k]+s.dist[k][v]);
  for(int i=0;i<n;i++)for(int v=0;v<n;v++){int p=1;for(int k=0;k<s.dist[i][v];k++)p*=s.q;s.cost[i][v]=p;}
  C6 c{};auto rec=[&](auto&& self,int i,int left)->void{
   if(i==n-1){c[i]=left;bool pred=s.predicted(c);bool ok=s.dfs(c);tests++;
    if(pred==ok){cerr<<"MISMATCH case "<<j<<" q="<<s.q<<" N="<<s.N<<" counts ";for(int u=0;u<n;u++)cerr<<c[u]<<",";cerr<<" predicted unsolv="<<pred<<" actual solv="<<ok<<"\n";abort();}
    if(!ok){ext++;int support=0;for(int u=0;u<n;u++)support+=c[u]>0;multi+=support>1;}return;
   }
   for(int a=0;a<=left;a++){c[i]=a;self(self,i+1,left-a);}
  };rec(rec,0,s.N);visited+=s.visited;
  if(j%25==0)cerr<<"case "<<j<<" / "<<cases<<" checks "<<tests<<" states "<<visited<<"\n";
 }
 cout<<"cases="<<cases<<" configurations="<<tests<<" extremal="<<ext<<" multistack="<<multi<<" recursive_states="<<visited<<" PASS\n";
}
