// Standalone C++17 exact replay of five support-palette exclusions.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using X=array<int,4>; using W=array<int,5>;
X operator+(X a,const X&b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
X operator-(X a,const X&b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}
const array<X,5> SIMPLEX={{{0,0,0,0},{1,0,0,0},{0,1,0,0},{0,0,1,0},{0,0,0,1}}};
const vector<W> types={{-3,0,0,1,2},{-3,0,1,1,1},{-2,-1,0,1,2},{-2,-1,1,1,1},{-2,0,0,1,1},{-1,-1,0,1,1}};
array<X,5> quotient(const W&w){
 array<X,5> q{};X r={w[1],w[2],w[3],w[4]};int p=0;while(!r[p])p++;
 for(int i=0;i<5;i++){int j0=0;for(int j=0;j<4;j++)if(j!=p)q[i][j0++]=r[p]*SIMPLEX[i][j]-r[j]*SIMPLEX[i][p];}
 assert(set<X>(q.begin(),q.end()).size()==5);return q;
}
struct Graph{
 int n,half;vector<vector<int>> adj;vector<vector<uint8_t>> edge;
 Graph(int h):n(2*h),half(h),adj(n),edge(n,vector<uint8_t>(n)){
  for(int d:{0,1,8})for(int i=0;i<h-d;i++){int j=h+i+d;adj[i].push_back(j);adj[j].push_back(i);edge[i][j]=edge[j][i]=1;}
 }
 bool side(int v)const{return v>=half;}
};
struct Search{
 const Graph&g;vector<X>q,x;vector<int>used,ids,first;uint64_t nodes=0;
 Search(const Graph&g,vector<X>q):g(g),q(q),x(g.n),used(g.n),first(g.n,-1){}
 bool in(X z)const{return find(q.begin(),q.end(),z)!=q.end();}
 bool allowed(int i,X a)const{for(int j:ids){if(g.side(i)==g.side(j)){if(a==x[j])return false;}else if(in(g.side(i)?a-x[j]:x[j]-a)!=g.edge[i][j])return false;}return true;}
 bool dfs(){
  assert(nodes<UINT64_MAX);++nodes;if((int)ids.size()==g.n)return true;
  int best=-1,nb=6,maxdeg=-1;array<X,5>poss{};
  for(int i=0;i<g.n;i++)if(!used[i]&&first[i]>=0){
   int k=first[i],na=0;array<X,5>a{};for(X c:q){X z=g.side(i)?x[k]+c:x[k]-c;if(allowed(i,z))a[na++]=z;}
   if(!na)return false;if(na<nb||(na==nb&&(int)g.adj[i].size()>maxdeg)){best=i;nb=na;poss=a;maxdeg=g.adj[i].size();if(nb==1)break;}
  }
  assert(best>=0);used[best]=1;ids.push_back(best);vector<int> changed;for(int i:g.adj[best])if(first[i]<0)first[i]=best,changed.push_back(i);
  bool yes=false;for(int i=0;i<nb&&!yes;i++){x[best]=poss[i];yes=dfs();}
  used[best]=0;ids.pop_back();for(int i:changed)first[i]=-1;return yes;
 }
 bool run(){int root=0;for(int i=1;i<g.n;i++)if(g.adj[i].size()>g.adj[root].size())root=i;x[root]={0,0,0,0};used[root]=1;ids.push_back(root);for(int j:g.adj[root])first[j]=root;return dfs();}
};
int main(){
 const vector<pair<int,int>> cases={{0,17},{1,20},{2,17},{4,17},{5,17}};
 const vector<uint64_t> expected={110,120311,133005,20,65};
 uint64_t total=0;
 for(size_t j=0;j<cases.size();j++){
  auto [t,n]=cases[j];Graph g(n);auto z=quotient(types[t]);vector<X> p;
  for(int k=0;k<5;k++)if(types[t][k])p.push_back(z[k]);
  Search s(g,p);bool r=s.run();assert(!r&&s.nodes==expected[j]);total+=s.nodes;
  cout<<"type "<<t<<" n "<<n<<" nodes "<<s.nodes<<" UNSAT"<<endl;
 }
 assert(total==253511);cout<<"PASS "<<total<<endl;
}
