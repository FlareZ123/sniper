// C++17: enumerate explicit length-10 support, verify alignment counts and SCC.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <queue>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using U = uint64_t;
const int d=5,q=4,m=10;
const int typ[9]={0,0,1,2,2,2,2,3,4}; // A, B0, B1, X, Y
const bool nextType[5][5]={{1,0,0,1,0},{0,0,1,0,1},{0,1,0,0,0},{0,1,0,0,0},{1,0,0,0,0}};
vector<array<int,q>> colors;
unordered_set<U> support;
long long totalWords=0,totalExt=0;
long long binom(int n,int k){long long z=1;for(int j=1;j<=k;j++)z=z*(n-j+1)/j;return z;}
U pattern(const int *p,int n){U z=0;for(int i=0;i<n;i++){int rank=1;for(int j=0;j<n;j++)rank+=p[j]<p[i];z=(z<<4)|rank;}return z;}
void decode(U z,int *p,int n){for(int i=n-1;i>=0;i--){p[i]=z&15;z>>=4;}}
struct Enum {
 int b,n,values[15];uint32_t pred[15]={};long long count=0;
 Enum(const vector<int>&word):b(word.size()),n(d*b){
  auto edge=[&](int a,int c){pred[c]|=1u<<a;};
  for(int j=0;j<b;j++){
   int s=d*j,anchor=s+q;const auto &col=colors[word[j]];
   for(int a=0;a<q;a++)edge(anchor,s+a);
   for(int a=0;a<q;a++)for(int c=0;c<q;c++)if(col[a]<col[c])edge(s+a,s+c);
   if(j+1<b){edge(anchor,anchor+d);if(typ[word[j]]>=3)for(int a=0;a<q;a++)edge(s+a,anchor+d);}
  }
 }
 void go(uint32_t used,int r){
  if(r==n){count++;for(int i=0;i<=n-m;i++)support.insert(pattern(values+i,m));return;}
  for(int i=0;i<n;i++)if(!(used>>i&1)&&!(pred[i]&~used)){values[i]=r+1;go(used|(1u<<i),r+1);}
 }
};
void words(vector<int>&w,int b){
 if((int)w.size()==b){
  Enum en(w);en.go(0,0);long long count=1;
  for(int j=0;j<b;j++)if(typ[w[j]]<3)count*=binom(d*(b-1-j)+q,q);
  assert(en.count==count);totalWords++;totalExt+=count;return;
 }
 for(int c=0;c<9;c++)if(w.empty()||nextType[typ[w.back()]][typ[c]]){w.push_back(c);words(w,b);w.pop_back();}
}
int main(){
 array<int,q> p={1,2,3,4};for(int i=0;i<9;i++){colors.push_back(p);next_permutation(p.begin(),p.end());}
 vector<int>w;for(int b:{2,3}){words(w,b);cout<<"through "<<b<<" blocks: words "<<totalWords<<", permutations "<<totalExt<<", support "<<support.size()<<"\n";}
 unordered_map<U,int> ids;vector<vector<int>> adj,rev;
 auto id=[&](U x){auto it=ids.find(x);if(it!=ids.end())return it->second;int i=ids.size();ids[x]=i;adj.emplace_back();rev.emplace_back();return i;};
 for(U x:support){int p[m];decode(x,p,m);int u=id(pattern(p,m-1)),v=id(pattern(p+1,m-1));adj[u].push_back(v);rev[v].push_back(u);}
 auto bfs=[&](const vector<vector<int>>&G){vector<int>dist(G.size(),-1);queue<int>Q;dist[0]=0;Q.push(0);while(!Q.empty()){int u=Q.front();Q.pop();for(int v:G[u])if(dist[v]<0){dist[v]=dist[u]+1;Q.push(v);}}return dist;};
 auto D=bfs(adj),R=bfs(rev);assert(count(D.begin(),D.end(),-1)==0&&count(R.begin(),R.end(),-1)==0);
 int period=0;for(int u=0;u<(int)adj.size();u++)for(int v:adj[u])period=gcd(period,abs(D[u]+1-D[v]));
 cout<<"one SCC: "<<ids.size()<<" nonisolated states, "<<support.size()<<" edges; period "<<period<<"\n";
 assert(period==d);
}
