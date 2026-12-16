// Exact rank-one quotient obstruction, using integer vectors with no symmetry reduction.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <bitset>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using X=array<int,3>; using W=array<int,5>;
X operator+(X a,const X&b){for(int i=0;i<3;i++)a[i]+=b[i];return a;}
X operator-(X a,const X&b){for(int i=0;i<3;i++)a[i]-=b[i];return a;}
vector<W> all_rows(){set<W> out;for(int a=-4;a<=4;a++)for(int b=-4;b<=4;b++)for(int c=-4;c<=4;c++)for(int d=-4;d<=4;d++){
 W w={-a-b-c-d,a,b,c,d};int mass=0,supp=0,g=0;for(int x:w){mass+=max(0,x);supp+=(x!=0);g=gcd(g,x);}if(mass>4||supp<3||g!=1)continue;W z=w;for(int&x:z)x=-x;sort(w.begin(),w.end());sort(z.begin(),z.end());out.insert(min(w,z));}return {out.begin(),out.end()};}
vector<X> palette(const W&w,bool support){int p=1;while(!w[p])p++;vector<X> q;for(int i=0;i<5;i++){if(support&&!w[i])continue;X x{};int k=0;for(int j=1;j<5;j++)if(j!=p)x[k++]=w[p]*(i==j)-w[j]*(i==p);q.push_back(x);}assert(set<X>(q.begin(),q.end()).size()==q.size());return q;}
struct Graph{
 int n,half;vector<vector<int>> adj;vector<vector<uint8_t>> edge;
 Graph(int h,const set<pair<int,int>>& del):n(2*h),half(h),adj(n),edge(n,vector<uint8_t>(n)){
  for(int d:{0,1,4})for(int i=0;i<h-d;i++)if(!del.count({d,i})){int j=h+i+d;adj[i].push_back(j);adj[j].push_back(i);edge[i][j]=edge[j][i]=1;}
  vector<int> seen(n),q{0};seen[0]=1;for(size_t i=0;i<q.size();i++)for(int j:adj[q[i]])if(!seen[j])seen[j]=1,q.push_back(j);assert(q.size()==(size_t)n);
 }
 bool side(int v)const{return v>=half;}
};
// Enumerate all simple cycles of length <=10; certify they span the binary cycle space.
int short_cycle_rank(const Graph&g){
 vector<vector<int>> eid(g.n,vector<int>(g.n,-1));int m=0;
 for(int i=0;i<g.half;i++)for(int j:g.adj[i])eid[i][j]=eid[j][i]=m++;
 assert(m<128);vector<bitset<128>> piv(m);int rank=0;
 auto insert=[&](bitset<128> a){for(int i=m-1;i>=0;i--)if(a[i]){if(piv[i].none()){piv[i]=a;rank++;return;}a^=piv[i];}};
 vector<int> seen(g.n);
 for(int r=0;r<g.n;r++){
  seen[r]=1;function<void(int,int,bitset<128>)> go=[&](int v,int len,bitset<128> a){
   for(int u:g.adj[v]){if(u==r&&len>=3){auto b=a;b.flip(eid[v][u]);insert(b);}else if(u>r&&!seen[u]&&len<9){seen[u]=1;auto b=a;b.flip(eid[v][u]);go(u,len+1,b);seen[u]=0;}}
  };go(r,0,{});seen[r]=0;
 }
 assert(rank==m-g.n+1);return rank;
}
struct Search{
 const Graph&g;vector<X> q,x;vector<int> used,ids,first;uint64_t nodes=0;
 Search(const Graph&g,vector<X>q):g(g),q(q),x(g.n),used(g.n),first(g.n,-1){}
 bool in(X z)const{return find(q.begin(),q.end(),z)!=q.end();}
 bool allowed(int i,X a)const{for(int j:ids){if(g.side(i)==g.side(j)){if(a==x[j])return false;}else if(in(g.side(i)?a-x[j]:x[j]-a)!=g.edge[i][j])return false;}return true;}
 bool dfs(){assert(nodes<UINT64_MAX);++nodes;if((int)ids.size()==g.n)return true;
  int best=-1,nb=6,maxdeg=-1;array<X,5> poss{};
  for(int i=0;i<g.n;i++)if(!used[i]&&first[i]>=0){int k=first[i],na=0;array<X,5>a{};for(X c:q){X z=g.side(i)?x[k]+c:x[k]-c;if(allowed(i,z))a[na++]=z;}if(!na)return false;if(na<nb||(na==nb&&(int)g.adj[i].size()>maxdeg)){best=i;nb=na;poss=a;maxdeg=g.adj[i].size();if(nb==1)break;}}
  assert(best>=0);used[best]=1;ids.push_back(best);vector<int> changed;for(int i:g.adj[best])if(first[i]<0)first[i]=best,changed.push_back(i);
  bool yes=false;for(int i=0;i<nb&&!yes;i++){x[best]=poss[i];yes=dfs();}used[best]=0;ids.pop_back();for(int i:changed)first[i]=-1;return yes;
 }
 bool run(){int root=0;for(int i=1;i<g.n;i++)if(g.adj[i].size()>g.adj[root].size())root=i;x[root]={0,0,0};used[root]=1;ids.push_back(root);for(int j:g.adj[root])first[j]=root;return dfs();}
};
struct Test{int n;bool support;set<pair<int,int>> del;};
int main(){const vector<W> expected={{-4,0,0,1,3},{-4,0,1,1,2},{-4,1,1,1,1},{-3,-1,0,1,3},{-3,-1,0,2,2},{-3,-1,1,1,2},{-3,0,0,1,2},{-3,0,1,1,1},{-2,-2,1,1,2},{-2,-1,0,1,2},{-2,-1,1,1,1},{-2,0,0,1,1},{-1,-1,0,1,1}};auto rows=all_rows();assert(rows==expected);
 const vector<Test> tests={{12,false,{{0,10},{4,5}}},{18,false,{{0,12},{0,13},{1,2},{1,3}}},{12,false,{{0,3},{0,7},{4,0},{4,1}}},{15,false,{{1,6},{1,7}}},{15,false,{{1,7},{1,8}}},{18,false,{{0,6},{0,8},{1,10}}},{9,true,{}},{9,true,{}},{27,false,{{0,6},{0,7},{0,18}}},{9,true,{}},{9,true,{}},{9,true,{}},{9,true,{}}};
 uint64_t total=0;int whole_rank=short_cycle_rank(Graph(22,{}));for(size_t t=0;t<rows.size();t++){auto c=tests[t];Graph g(c.n,c.del);if(!c.support)whole_rank+=short_cycle_rank(g);Search s(g,palette(rows[t],c.support));bool result=s.run();cout<<"type "<<t<<" n "<<c.n<<" support "<<c.support<<" nodes "<<s.nodes<<" "<<(result?"SAT":"UNSAT")<<endl;assert(!result);total+=s.nodes;}
 assert(whole_rank==87);cout<<"PASS "<<total<<"; assembled short-cycle rank "<<whole_rank<<endl;
}
