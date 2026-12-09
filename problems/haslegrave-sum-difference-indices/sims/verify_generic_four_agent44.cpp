// C++17. Exact certificate for the generic honeycomb four-palette obstruction.
// g++ -O3 -std=c++17 verify_generic_four_agent44.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using X=array<int,3>; using W=array<int,4>; using E=array<int,3>;
X operator+(X a,const X&b){for(int i=0;i<3;i++)a[i]+=b[i];return a;}
X operator-(X a,const X&b){for(int i=0;i<3;i++)a[i]-=b[i];return a;}
const array<array<int,2>,3> DIR={{{0,0},{1,0},{0,1}}};
const array<X,4> SIMPLEX={{{0,0,0},{1,0,0},{0,1,0},{0,0,1}}};
W canonical(W a){sort(a.begin(),a.end());W b=a;reverse(b.begin(),b.end());for(int&z:b)z=-z;return min(a,b);}
vector<W> types(){set<W> s;for(int a=-5;a<=5;a++)for(int b=-5;b<=5;b++)for(int c=-5;c<=5;c++){
 W w={-a-b-c,a,b,c};int m=0,g=0,k=0;for(int z:w){m+=max(z,0);g=gcd(g,abs(z));k+=z!=0;}
 if(m>5||k<3||g!=1)continue;s.insert(canonical(w));}return {s.begin(),s.end()};}
array<X,4> quotient(const W&w){array<X,4> q{};X r={w[1],w[2],w[3]};int p=0;while(!r[p])p++;for(int i=0;i<4;i++){int j0=0;for(int j=0;j<3;j++)if(j!=p)q[i][j0++]=r[p]*SIMPLEX[i][j]-r[j]*SIMPLEX[i][p];}assert(set<X>(q.begin(),q.end()).size()==4);return q;}
struct Motif{int N,M;vector<E> holes;vector<int> targets;};
// Target -1 is the independent simplex; 0..15 are the sorted primitive relation types.
const vector<Motif> MOTIFS={
 {4,4,{{0,1,2},{1,2,1},{2,2,2}}, {-1,14,15}},
 {5,5,{{1,1,3},{2,3,1},{1,2,3},{0,1,2}}, {0,1,4,5,8,10}},
 {5,5,{{1,1,1},{0,3,3},{2,2,2}}, {2}},
 {6,6,{{0,1,1},{2,2,2},{0,4,2},{1,4,3}}, {3}},
 {6,6,{{2,1,2},{0,2,1},{1,3,4},{0,3,3}}, {9}},
 {6,6,{{2,3,3},{0,4,1},{1,2,2},{0,1,4}}, {6}},
 {6,6,{{0,4,4},{1,3,1},{0,1,4},{2,2,2}}, {7}},
 {6,6,{{1,1,2},{0,3,1},{1,4,2},{0,4,4},{0,3,3},{0,1,1}}, {12}},
 {6,6,{{1,2,2},{0,1,4},{0,4,1},{2,1,2},{0,1,1},{1,4,2}}, {13}},
 {7,7,{{1,5,4},{2,3,2},{0,2,5},{2,3,3},{1,1,1},{0,3,1},{0,1,5},{2,1,2},{1,4,2},{0,4,5}}, {11}}
};
array<E,6> face(int i,int j){return {{{1,i,j},{0,i+1,j},{2,i+1,j},{1,i,j+1},{0,i,j+1},{2,i,j}}};}
struct Graph{int n,half;vector<vector<int>> adj;vector<vector<uint8_t>> edge;
 Graph(const Motif&m):n(2*m.N*m.M),half(n/2),adj(n),edge(n,vector<uint8_t>(n)){
  set<E> holes(m.holes.begin(),m.holes.end());assert(holes.size()==m.holes.size());set<array<int,2>> hit;
  for(E e:holes){int k=0;for(int i=0;i<m.N-1;i++)for(int j=0;j<m.M-1;j++){auto f=face(i,j);if(find(f.begin(),f.end(),e)!=f.end()){k++;assert(hit.insert({i,j}).second);}}assert(k==2);}
  for(int d=0;d<3;d++)for(int i=0;i<m.N-DIR[d][0];i++)for(int j=0;j<m.M-DIR[d][1];j++)if(!holes.count({d,i,j})){
   int v=i*m.M+j,u=half+(i+DIR[d][0])*m.M+j+DIR[d][1];adj[v].push_back(u);adj[u].push_back(v);edge[u][v]=edge[v][u]=1;}
  vector<int> seen(n),todo={0};seen[0]=1;for(size_t k=0;k<todo.size();k++)for(int v:adj[todo[k]])if(!seen[v])seen[v]=1,todo.push_back(v);assert((int)todo.size()==n);
 }
 bool side(int v)const{return v>=half;}
};
struct Search{const Graph&g;array<X,4>q;vector<X>x;vector<int>used,ids,first;uint64_t nodes=0;
 Search(const Graph&g,array<X,4>q):g(g),q(q),x(g.n),used(g.n),first(g.n,-1){}
 bool in(X z)const{return find(q.begin(),q.end(),z)!=q.end();}
 bool allowed(int i,X a)const{for(int j:ids){if(g.side(i)==g.side(j)){if(a==x[j])return false;}else if(in(g.side(i)?a-x[j]:x[j]-a)!=g.edge[i][j])return false;}return true;}
 bool dfs(){nodes++;if((int)ids.size()==g.n)return true;int best=-1,nb=5,maxdeg=-1;array<X,4>poss{};
  for(int i=0;i<g.n;i++)if(!used[i]&&first[i]>=0){int k=first[i],na=0;array<X,4>a{};for(X c:q){X z=g.side(i)?x[k]+c:x[k]-c;if(allowed(i,z))a[na++]=z;}if(!na)return false;if(na<nb||(na==nb&&(int)g.adj[i].size()>maxdeg)){best=i;nb=na;poss=a;maxdeg=g.adj[i].size();if(nb==1)break;}}
  assert(best>=0);used[best]=1;ids.push_back(best);vector<int> changed;for(int i:g.adj[best])if(first[i]<0)first[i]=best,changed.push_back(i);
  bool yes=false;for(int i=0;i<nb&&!yes;i++){x[best]=poss[i];yes=dfs();}used[best]=0;ids.pop_back();for(int i:changed)first[i]=-1;return yes;
 }
 bool run(){int root=0;for(int i=1;i<g.n;i++)if(g.adj[i].size()>g.adj[root].size())root=i;x[root]={0,0,0};used[root]=1;ids.push_back(root);for(int j:g.adj[root])first[j]=root;return dfs();}
};
int main(){auto ts=types();assert(ts.size()==16);set<int> done;uint64_t total=0;
 for(size_t j=0;j<MOTIFS.size();j++){Graph g(MOTIFS[j]);for(int i:MOTIFS[j].targets){assert(done.insert(i).second);auto q=i<0?SIMPLEX:quotient(ts.at(i));Search s(g,q);bool yes=s.run();cout<<"motif "<<j<<" type "<<i<<" nodes "<<s.nodes<<" -> "<<(yes?"SAT":"UNSAT")<<endl;assert(!yes);total+=s.nodes;}}
 assert(done.size()==17);for(int i=-1;i<16;i++)assert(done.count(i));
 // The radius-13 scalar exclusion patch. All its U vertices have degree 3.
 set<array<int,2>> U,V;const int r=13;for(int i=-r;i<=r;i++)for(int j=-r;j<=r;j++)if(abs(i+j)<=r){U.insert({i,j});for(auto d:DIR)V.insert({i-d[0],j-d[1]});}
 int F=0;for(int i=-r-1;i<=r;i++)for(int j=-r-1;j<=r;j++)if(U.count({i+1,j})&&U.count({i,j+1})&&U.count({i+1,j+1}))F++;
 assert(U.size()==547&&V.size()==588&&F==2*(int)U.size()-(int)V.size()+1);
 assert(4*((int)U.size()+(int)V.size()-((2*r+1)*25+1))>3*(int)U.size());
 cout<<"PASS 17 nonscalar types; "<<total<<" search nodes; scalar patch "<<U.size()<<'+'<<V.size()<<" vertices, "<<F<<" hexagons."<<endl;
}
