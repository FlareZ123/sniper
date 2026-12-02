#include <boost/graph/adjacency_list.hpp>
#include <boost/graph/boyer_myrvold_planar_test.hpp>
#include <algorithm>
#include <functional>
#include <fstream>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using Edge=pair<int,int>;
using Edges=vector<Edge>;
using G=boost::adjacency_list<boost::vecS,boost::vecS,boost::undirectedS>;
struct Stub{int v,i,s;};
struct Input{int h,d,e,n,m,b,l;vector<int> config;vector<Edge> cells;Edges fixed;vector<Stub> stubs;vector<vector<Edges>> opts;};
struct Part{vector<vector<int>> blocks;Edges added;int n;};
int f(int i,int M){return i==0?3:i==M?0:i%2?2:1;}
bool read(Input &a,istream& in){
 if(!(in>>a.h>>a.d>>a.e>>a.n>>a.m>>a.b>>a.l))return false;
 a.config.resize(a.d==a.e?2:4); for(auto &x:a.config)in>>x;
 a.cells.resize(a.n);for(auto &[u,v]:a.cells)in>>u>>v;
 a.fixed.resize(a.m);for(auto &[u,v]:a.fixed)in>>u>>v;
 a.stubs.resize(a.b);for(auto &[v,i,s]:a.stubs)in>>v>>i>>s;
 a.opts.resize(a.l);for(auto &o:a.opts){int r,m;in>>r>>m;o.resize(r);for(auto &es:o){es.resize(m);for(auto &[u,v]:es)in>>u>>v;}}
 return true;
}
bool planar(int n,const Edges& es){G g(n);for(auto [u,v]:es)boost::add_edge(u,v,g);return boost::boyer_myrvold_planarity_test(g);}
bool connected(int n,const Edges& es){vector<vector<int>> adj(n);for(auto [u,v]:es){adj[u].push_back(v);adj[v].push_back(u);}vector<int> seen(n);int total=0;function<void(int)> dfs=[&](int v){seen[v]=1;total++;for(int w:adj[v])if(!seen[w])dfs(w);};dfs(0);return total==n;}
bool three_edge_connected(int n,const Edges& es){
 vector<vector<pair<int,int>>> adj(n);for(int e=0;e<(int)es.size();e++){auto[u,v]=es[e];adj[u].push_back({v,e});adj[v].push_back({u,e});}
 for(int omit=-1;omit<(int)es.size();omit++){
  vector<int> tin(n,-1),low(n,-1);int tick=0;bool bridge=false;
  function<void(int,int)> dfs=[&](int v,int p){tin[v]=low[v]=tick++;for(auto [w,e]:adj[v])if(e!=p&&e!=omit){if(tin[w]>=0)low[v]=min(low[v],tin[w]);else{dfs(w,e);low[v]=min(low[v],low[w]);if(low[w]>tin[v])bridge=true;}}};
  dfs(0,-1);if(bridge||tick<n)return false;
 }
 return true;
}
bool valid_block(const Input&a,const vector<int>& b){
 if(b.size()==2){auto x=a.stubs[b[0]],y=a.stubs[b[1]];return x.i+x.s==y.i&&y.i+y.s==x.i;}
 if(b.size()<3)return false;
 int M=2*a.h+1;vector<int> delta(M);for(int t:b){auto x=a.stubs[t];delta[min(x.i,x.i+x.s)]+=x.s;}
 int n=0;for(int i=0;i<M;i++){int num=f(i,M)*n+delta[i];int den=3-f(i+1,M);if(num%den)return false;n=num/den;}return true;
}
vector<Part> partitions(const Input&a){
 vector<Part> out;vector<vector<int>> b;
 function<void(int)> rec=[&](int mask){
  if(!mask){int n=a.n;Edges es;for(auto &c:b)if(c.size()==2)es.push_back({a.stubs[c[0]].v,a.stubs[c[1]].v});else{for(int j:c)es.push_back({a.stubs[j].v,n});n++;}
   if(n==a.n&&n%(6*a.h+2))return;
   out.push_back({b,es,n});return;
  }
  int t=__builtin_ctz((unsigned)mask);int rest=mask^(1<<t);
  for(int s=rest;;s=(s-1)&rest){vector<int> c={t};for(int j=0;j<a.b;j++)if(s>>j&1)c.push_back(j);if(valid_block(a,c)){b.push_back(c);rec(rest^s);b.pop_back();}if(!s)break;}
 };rec((1<<a.b)-1);return out;
}
// Ring links of a single state are disjoint 2-regular subgraphs. Their
// outside paths induce a pairing within each contracted component and link.
bool ring_planar(const Input&a,const Edges& es,const Part&p){
 vector<vector<int>> groups;
 for(auto&block:p.blocks){map<int,vector<int>> bylink;for(int j:block){auto x=a.stubs[j];bylink[min(x.i,x.i+x.s)].push_back(x.v);}
  for(auto&[link,v]:bylink){if(v.size()%2)return false;groups.push_back(v);}}
 Edges all=es;
 function<bool(int)> group=[&](int k){if(k==(int)groups.size())return planar(a.n,all);auto &v=groups[k];function<bool(int)> pair=[&](int mask){if(!mask)return group(k+1);int i=__builtin_ctz((unsigned)mask);int rest=mask^(1<<i);for(int j=i+1;j<(int)v.size();j++)if(rest>>j&1){all.push_back({v[i],v[j]});bool ok=pair(rest^(1<<j));all.pop_back();if(ok)return true;}return false;};return pair((1<<v.size())-1);};
 return group(0);
}
int main(int argc,char**argv){
 if(argc<2)return 2;ifstream in(argv[1]);Input a;int idx=0;ofstream witness(argc>=3?argv[2]:"witness.txt");
 while(read(a,in)){
  auto parts=partitions(a);Edges es=a.fixed;long long total=0,conn=0,pl=0,passes=0,full=0,ring_passes=0;map<vector<vector<tuple<int,int>>>,int> types;
  function<void(int)> rec=[&](int k){if(k==(int)a.opts.size()){
    total++;if(!connected(a.n,es))return;conn++;if(!planar(a.n,es))return;pl++;bool found=false,complete=false,ring_found=false;
    for(auto &p:parts){Edges all=es;all.insert(all.end(),p.added.begin(),p.added.end());if(!planar(p.n,all)||!three_edge_connected(p.n,all))continue;
     found=true;ring_found|=ring_planar(a,es,p);complete|=(p.n==a.n);vector<vector<tuple<int,int>>> ty;for(auto&c:p.blocks){vector<tuple<int,int>> z;for(int j:c)z.push_back({a.stubs[j].i,a.stubs[j].s});sort(z.begin(),z.end());ty.push_back(z);}sort(ty.begin(),ty.end());
     if(types[ty]++==0){witness<<"case "<<idx<<" h "<<a.h<<" d "<<a.d<<" e "<<a.e<<" n "<<a.n<<" contracted "<<p.n<<"\n";witness<<"cells ";for(auto[u,v]:a.cells)witness<<u<<","<<v<<" ";witness<<"\nedges ";for(auto[u,v]:es)witness<<u<<","<<v<<" ";witness<<"\nstubs ";for(auto [v,i,s]:a.stubs)witness<<v<<","<<i<<","<<s<<" ";witness<<"\npartition ";for(auto&c:p.blocks){witness<<"[";for(int j:c)witness<<j<<",";witness<<"]";}witness<<"\n";witness.flush();}
    }passes+=found;full+=complete;ring_passes+=ring_found;return;
   }
   for(auto &opt:a.opts[k]){auto old=es.size();es.insert(es.end(),opt.begin(),opt.end());rec(k+1);es.resize(old);}
  };rec(0);
  cout<<"case "<<idx++<<" h="<<a.h<<" d="<<a.d<<","<<a.e<<" config=";for(int z:a.config)cout<<z<<",";cout<<" total="<<total<<" conn="<<conn<<" planar="<<pl<<" partitions="<<parts.size()<<" passes="<<passes<<" ring_passes="<<ring_passes<<" full="<<full<<" types="<<types.size()<<endl;
 }
}
