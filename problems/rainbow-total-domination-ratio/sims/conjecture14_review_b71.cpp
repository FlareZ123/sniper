#include <array>
#include <vector>
#include <queue>
#include <iostream>
#include <algorithm>
#include <cassert>
#include <cstdint>
using namespace std;
constexpr int n=19,N=1<<n,INF=100;
const array<array<int,4>,36> T={{
{0,3,7,15},{0,3,7,16},{0,3,8,15},{0,3,8,16},
{0,4,9,16},{0,4,10,16},{0,4,11,15},{0,4,12,15},
{0,5,8,17},{0,5,8,18},{0,6,8,14},
{1,3,9,16},{1,3,10,16},{1,3,11,15},{1,3,12,15},
{1,4,9,16},{1,4,10,16},{1,4,11,15},{1,4,12,15},
{1,5,7,17},{1,5,7,18},{1,5,8,17},{1,5,8,18},
{1,6,7,13},{1,6,7,14},{1,6,8,13},{1,6,8,14},
{2,3,7,15},{2,3,7,16},{2,3,8,15},{2,3,8,16},
{2,4,7,13},{2,4,7,14},{2,4,8,13},{2,4,8,14},{2,6,8,13}
}};
int color(int v){return v<3?0:v<7?1:v<13?2:3;}
int pc(int m){return __builtin_popcount((unsigned)m);}
int main(){
 vector<vector<int>> adj(55); int edges=0;
 auto edge=[&](int a,int b){assert(a!=b&&find(adj[a].begin(),adj[a].end(),b)==adj[a].end());adj[a].push_back(b);adj[b].push_back(a);edges++;};
 edge(0,1);edge(0,2);for(int j=3;j<19;j+=2)edge(j,j+1);
 array<int,36> t{};for(int k=0;k<36;k++)for(int j=0;j<4;j++){int v=T[k][j];assert(color(v)==j);t[k]|=1<<v;edge(v,19+k);}
 auto sorted=t;sort(sorted.begin(),sorted.end());assert(adjacent_find(sorted.begin(),sorted.end())==sorted.end());assert(edges==154);
 vector<int> seen(55);queue<int> q;q.push(0);seen[0]=1;while(!q.empty()){int u=q.front();q.pop();for(int v:adj[u])if(!seen[v]){seen[v]=1;q.push(v);}}assert(count(seen.begin(),seen.end(),1)==55);
 // Validate actual coloring directly on all 55 vertices.
 for(int u=0;u<55;u++){int c=0;for(int v:adj[u])if(v<n)c|=1<<color(v);if(u<n)assert(c&(1<<color(u)));else assert(c==15);}
 // DP over exact unions, using each independent vertex once. No recursive set-cover solver.
 vector<uint8_t> f(N,INF);f[0]=0;
 for(int z:t){auto g=f;for(int m=0;m<N;m++)if(f[m]<INF)g[m|z]=min(g[m|z],uint8_t(f[m]+1));f.swap(g);}
 int exact=count_if(f.begin(),f.end(),[](int x){return x<INF;});
 // Superset-min transform: f[R]=min_{U superset R} exact[U].
 for(int i=0;i<n;i++)for(int m=0;m<N;m++)if(!(m&(1<<i)))f[m]=min(f[m],f[m|(1<<i)]);
 array<int,n> cn{};for(int v=0;v<n;v++){cn[v]=1<<v;for(int w:adj[v])if(w<n)cn[v]|=1<<w;}
 vector<int> cover(N);array<int,n+1> minima;minima.fill(INF);array<int,n+1> hist{};
 long long qualifying=0;
 for(int S=0;S<N;S++){
  if(S){int b=__builtin_ctz((unsigned)S);cover[S]=cover[S^(1<<b)]|cn[b];}
  int k=pc(S),forced=0,allcover=cover[S];
  for(int z:t)if(!(z&S)){forced++;allcover|=z;}
  int residual=(N-1)^allcover;
  int cost=k+forced+f[residual];
  minima[k]=min(minima[k],cost);
  if(cost==11){hist[k]++;qualifying++;}
 }
 assert(*min_element(minima.begin(),minima.end())==11);
 cout<<"connected 55 vertices, 154 edges, valid weight-19 labeling\n";
 cout<<"exact attainable leaf unions="<<exact<<", all support subsets="<<N<<"\nminima by support size:";for(int x:minima)cout<<' '<<x;cout<<"\nnumber of support parts attaining gamma=11: "<<qualifying<<"\nby support size:";for(int x:hist)cout<<' '<<x;cout<<'\n';
 int S=0;for(int v:{0,1,2,3,5,7,9,11,13,15,17})S|=1<<v;assert(pc(S)==11&&cover[S]==N-1&&all_of(t.begin(),t.end(),[&](int z){return z&S;}));
 cout<<"PASS 4*19 < 7*11\n";
}
