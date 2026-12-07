// Exact small noncycle-block certificate. Structural enumeration of weighted
// cubic kernels from a 2-factor and complementary perfect matching, NOT a
// census of general graphs, BFS trees or bearing decks. Integer arithmetic.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using E=pair<int,int>;
const int N=13, INF=1000;
struct Run {
 int k; vector<E> ed; bool ban[N][N]{}; int L[20]{};
 uint64_t kernels=0, weights=0; map<int,uint64_t> accepted;
 vector<int> part;
 bool biconnected(){
  for(int skip=0;skip<k;++skip){
   int r=(skip==0?1:0);unsigned vis=1u<<r,old=0;
   while(old!=vis){old=vis;for(auto [u,v]:ed)if(u!=skip&&v!=skip){if(vis>>u&1)vis|=1u<<v;if(vis>>v&1)vis|=1u<<u;}}
   if(vis!=((1u<<k)-1-(1u<<skip)))return false;
  }return true;
 }
 bool metric(){
  int D[N][N];
  for(int a=0;a<k;++a)for(int b=0;b<k;++b)D[a][b]=(a==b?0:INF);
  for(int i=0;i<(int)ed.size();++i){auto [a,b]=ed[i];D[a][b]=D[b][a]=L[i];}
  for(int c=0;c<k;++c)for(int a=0;a<k;++a)for(int b=0;b<k;++b)D[a][b]=min(D[a][b],D[a][c]+D[c][b]);
  // Every branch-to-branch path unique; every segment is a shortest path.
  for(int i=0;i<(int)ed.size();++i){auto [a,b]=ed[i];if(D[a][b]!=L[i])return false;}
  for(int a=0;a<k;++a){int pred[N]{};for(int i=0;i<(int)ed.size();++i){auto [u,v]=ed[i];if(D[a][u]+L[i]==D[a][v])++pred[v];if(D[a][v]+L[i]==D[a][u])++pred[u];}for(int b=0;b<k;++b)if(b!=a&&pred[b]!=1)return false;}
  // For each interior point, two exit choices. For distinct segments all
  // four endpoint combinations; a minimum cannot backtrack through its
  // source or destination. Same-segment subpaths already uniquely shortest.
  struct Pt{int e; int a,b,x,y;};vector<Pt> pts;
  for(int a=0;a<k;++a)pts.push_back({-1,a,-1,0,0});
  for(int i=0;i<(int)ed.size();++i)for(int j=1;j<L[i];++j)pts.push_back({i,ed[i].first,ed[i].second,j,L[i]-j});
  for(int i=k;i<(int)pts.size();++i)for(int j=0;j<i;++j){auto p=pts[i],q=pts[j];if(p.e==q.e)continue;
   int v[4]={p.x+q.x+D[p.a][q.a],p.y+q.x+D[p.b][q.a],INF,INF};int m=2;
   if(q.b>=0){v[2]=p.x+q.y+D[p.a][q.b];v[3]=p.y+q.y+D[p.b][q.b];m=4;}
   int mn=*min_element(v,v+m);if(count(v,v+m,mn)!=1)return false;
  }
  return true;
 }
 bool petersen(){
  // Fixed model: vertices are 2-subsets of {0,...,4}, adjacency disjoint.
  if(k!=10)return false;
  int masks[10],j=0;for(int a=0;a<5;++a)for(int b=a+1;b<5;++b)masks[j++]=(1<<a)|(1<<b);
  bool A[N][N]{};for(auto [a,b]:ed)A[a][b]=A[b][a]=true;
  int f[10];bool used[10]{};
  function<bool(int)> dfs=[&](int i){if(i==10)return true;for(int v=0;v<10;++v)if(!used[v]){bool ok=true;for(int h=0;h<i;++h)if(A[h][i]!=((masks[f[h]]&masks[v])==0))ok=false;if(ok){used[v]=true;f[i]=v;if(dfs(i+1))return true;used[v]=false;}}return false;};
  return dfs(0);
 }
 bool additiveK4(){
  if(k!=4)return false;int a[4][4]{};for(int i=0;i<6;++i){auto [u,v]=ed[i];a[u][v]=a[v][u]=L[i];}
  int s[4];for(int i=0;i<4;++i){int j=(i+1)%4,h=(i+2)%4;int v=a[i][j]+a[i][h]-a[j][h]-1;if(v<0||v%2)return false;s[i]=v/2;}
  for(auto [u,v]:ed)if(a[u][v]!=1+s[u]+s[v])return false;return true;
 }
 void weight(int i,int rem,int total){
  if(i==(int)ed.size()){if(rem)return;++weights;if(!metric())return;++accepted[k+total];
   bool ok=(k==4&&additiveK4())||(k==10&&total==0&&petersen());if(!ok){cerr<<"unexpected weighted block: k="<<k<<" n="<<k+total<<"\n";abort();}return;}
  for(int x=0;x<=rem;++x){L[i]=x+1;weight(i+1,rem-x,total);}
 }
 void matching(unsigned rem){
  if(!rem){if(!biconnected())return;++kernels;for(int m=0;m<=N-k;++m)weight(0,m,m);return;}
  int a=__builtin_ctz(rem);rem^=1u<<a;
  for(int b=a+1;b<k;++b)if((rem>>b&1)&&!ban[a][b]){ed.emplace_back(a,b);matching(rem^(1u<<b));ed.pop_back();}
 }
 void factors(int rem,int low){
  if(!rem){ed.clear();for(auto& row:ban)for(bool& x:row)x=false;int off=0;for(int p:part){for(int i=0;i<p;++i){int a=off+i,b=off+(i+1)%p;ed.emplace_back(min(a,b),max(a,b));ban[a][b]=ban[b][a]=true;}off+=p;}matching((1u<<k)-1);return;}
  for(int p=low;p<=rem;++p){part.push_back(p);factors(rem-p,p);part.pop_back();}
 }
 void run(){factors(k,3);cout<<"k="<<k<<" factor/matching representations="<<kernels<<" length vectors="<<weights<<" accepted";for(auto [n,c]:accepted)cout<<" "<<n<<":"<<c;cout<<"\n";}
};
int main(){for(int k=4;k<=12;k+=2){Run r;r.k=k;r.run();}cout<<"PASS\n";}
