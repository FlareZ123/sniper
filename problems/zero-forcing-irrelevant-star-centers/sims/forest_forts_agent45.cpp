// Exhaustive certificate for subdivision-fort characterization and rooted gluing.
// g++ -O3 -std=c++17 forest_forts_agent45.cpp -o check && ./check
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using Mask=uint64_t;
struct DSU {
 vector<int> p;
 DSU(int n):p(n){iota(p.begin(),p.end(),0);}
 int find(int x){return p[x]==x?x:p[x]=find(p[x]);}
 bool join(int x,int y){x=find(x);y=find(y);if(x==y)return false;p[x]=y;return true;}
};
struct Graph {
 int n; vector<pair<int,int>> edges;
 bool connected()const {DSU d(n);for(auto [u,v]:edges)d.join(u,v);for(int v=1;v<n;v++)if(d.find(v)!=d.find(0))return false;return true;}
};
struct Subdiv {
 int n,m,N,root; Mask full,ports; vector<int> orig; vector<Mask> adj;
 Subdiv(const Graph& g,int r=-1):n(g.n),m(g.edges.size()),N(n+m-(r>=0)),root(r),full((Mask(1)<<N)-1),ports(0),orig(n,-1),adj(N){
  int t=0;for(int u=0;u<n;u++)if(u!=r)orig[u]=t++;
  for(int j=0;j<m;j++) {auto [u,v]=g.edges[j];int e=t+j;for(int w:{u,v})if(w==r)ports|=Mask(1)<<e;else {adj[orig[w]]|=Mask(1)<<e;adj[e]|=Mask(1)<<orig[w];}}
 }
 int offset()const{return n-(root>=0);}
 bool fort(Mask f)const {if(!f)return false;for(int u=0;u<N;u++)if(!(f>>u&1)&&__builtin_popcountll(f&adj[u])==1)return false;return true;}
 Mask closure(Mask blue)const {for(Mask old=~blue;old!=blue;){old=blue;for(int u=0;u<N;u++)if(blue>>u&1){Mask w=adj[u]&~blue;if(w&&!(w&(w-1)))blue|=w;}}return blue;}
 vector<Mask> brute(bool oneport)const {vector<Mask> ms;for(Mask f=1;f<=full;f++){if(oneport&&__builtin_popcountll(f&ports)>1)continue;if(!fort(f))continue;bool minimal=true;for(Mask z:ms)if((f&z)==z){minimal=false;break;}if(minimal)ms.push_back(f);}return ms;}
};
// Unique possible original-vertex part of a minimal fort with forest edge part.
Mask forest_candidate(const Graph& g,const Subdiv& s,Mask B){
 DSU in(g.n),out(g.n);vector<int> deg(g.n);for(int j=0;j<(int)g.edges.size();j++){auto [u,v]=g.edges[j];if(B>>j&1){if(!in.join(u,v))return 0;deg[u]++;deg[v]++;}else out.join(u,v);}
 vector<bool> take(g.n);for(int u=0;u<g.n;u++)if(u!=s.root&&deg[u]==1)take[out.find(u)]=true;
 if(s.root>=0&&take[out.find(s.root)])return 0;
 Mask f=B<<s.offset();for(int u=0;u<g.n;u++)if(u!=s.root&&take[out.find(u)])f|=Mask(1)<<s.orig[u];
 assert(s.fort(f));return f;
}
vector<Mask> forest_minimal(const Graph& g,const Subdiv& s,bool oneport){
 vector<Mask> ms; int m=g.edges.size(); if(s.root<0)ms.push_back((Mask(1)<<g.n)-1);
 for(Mask B=1;B<(Mask(1)<<m);B++) {
  Mask E=B<<s.offset();if(oneport&&__builtin_popcountll(E&s.ports)>1)continue;
  Mask f=forest_candidate(g,s,B);
  if(!f){ // the only other minimal forts are pure midpoint cycles
   DSU d(g.n);vector<int> degree(g.n);int first=-1;for(int j=0;j<m;j++)if(B>>j&1){auto [u,v]=g.edges[j];d.join(u,v);degree[u]++;degree[v]++;first=u;}
   bool cycle=true;for(int u=0;u<g.n;u++)if(degree[u]&&(degree[u]!=2||d.find(u)!=d.find(first)))cycle=false;
   if(cycle){assert(s.fort(E));ms.push_back(E);}continue;
  }
  // No proper fort with unchanged edge set can occur, by forced original part.
  bool minimal=true;for(Mask X=E;X;X&=X-1){Mask e=X&-X;if(s.closure((s.full^f)|e)!=s.full){minimal=false;break;}}
  if(minimal)ms.push_back(f);
 }
 sort(ms.begin(),ms.end());return ms;
}
bool D(const Graph& g,int r){
 Subdiv s(g,r);for(Mask B=1;B<(Mask(1)<<g.edges.size());B++){Mask e=(B<<s.offset())&s.ports;if(!e||(e&(e-1)))continue;Mask f=forest_candidate(g,s,B);if(f&&s.closure((s.full^f)|e)==s.full)return true;}return false;
}
vector<int> components(const Graph& g,int w){DSU d(g.n);for(auto [u,v]:g.edges)if(u!=w&&v!=w)d.join(u,v);vector<int> ans(g.n,-1);for(int u=0;u<g.n;u++)if(u!=w)ans[u]=d.find(u);return ans;}
pair<Graph,int> induced(const Graph& g,vector<bool> take,int root){Graph h{0,{}};vector<int> idx(g.n,-1);for(int u=0;u<g.n;u++)if(take[u])idx[u]=h.n++;for(auto [u,v]:g.edges)if(take[u]&&take[v])h.edges.push_back({idx[u],idx[v]});return {h,idx[root]};}
bool gluing_D(const Graph& g,int root){
 for(int w=0;w<g.n;w++){auto c=components(g,w);int a=-1;for(int u=0;u<g.n;u++)if(u!=w&&(a<0||u==root))a=c[u];vector<bool> l(g.n),r(g.n);int nl=0,nr=0;for(int u=0;u<g.n;u++){l[u]=u==w||c[u]==a;r[u]=u==w||c[u]!=a;nl+=l[u];nr+=r[u];}if(nl<2||nr<2)continue;
  auto [g0,u0]=induced(g,l,root);auto [g1,u1]=induced(g,r,w);assert(u0>=0&&u1>=0);return gluing_D(g0,u0)||gluing_D(g1,u1);
 }return D(g,root);
}
bool two_connected(const Graph&g){if(g.n<3)return false;for(int v=0;v<g.n;v++){auto c=components(g,v);int first=-1;for(int u=0;u<g.n;u++)if(u!=v){if(first<0)first=c[u];else if(first!=c[u])return false;}}return true;}
bool nearuniv(const Graph&g,int r){
 vector<vector<int>>adj(g.n);for(auto[u,v]:g.edges)adj[u].push_back(v),adj[v].push_back(u);
 int w=-1;for(int u=0;u<g.n;u++)if(u!=r&&find(adj[r].begin(),adj[r].end(),u)==adj[r].end()){assert(w<0);w=u;}assert(w>=0);
 if(adj[w].size()!=2)return false;for(int v:adj[w])if(adj[v].size()==3){int t=adj[w][0]==v?adj[w][1]:adj[w][0];int s=-1;for(int x:adj[v])if(x!=w&&x!=r)s=x;assert(s>=0);DSU d(g.n);for(auto[x,y]:g.edges)if(x!=r&&y!=r&&x!=w&&y!=w&&x!=v&&y!=v)d.join(x,y);if(d.find(s)==d.find(t))return true;}return false;
}
int main(){uint64_t connected=0,rooted=0,forts=0,positive=0,split=0;for(int n=1;n<=5;n++){vector<pair<int,int>> es;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)es.push_back({u,v});for(Mask gmask=0;gmask<(Mask(1)<<es.size());gmask++){Graph g{n,{}};for(int j=0;j<(int)es.size();j++)if(gmask>>j&1)g.edges.push_back(es[j]);if(!g.connected())continue;connected++;Subdiv s(g);auto a=s.brute(false),b=forest_minimal(g,s,false);assert(a==b);forts+=a.size();Mask rel=0;for(Mask f:a)rel|=f;for(int i=0;i<n;i++)assert(rel>>i&1);
  int bridges=0;for(int j=0;j<(int)g.edges.size();j++){Graph h=g;h.edges.erase(h.edges.begin()+j);if(!h.connected())bridges++;else assert(rel>>(n+j)&1);}if(bridges!=1)assert(rel==s.full);
  for(int r=0;r<n;r++){rooted++;Subdiv t(g,r);auto v=t.brute(true),w=forest_minimal(g,t,true);assert(v==w);bool expected=false;for(Mask f:v)if(f&t.ports)expected=true;assert(expected==D(g,r));assert(expected==gluing_D(g,r));positive+=expected;if(bridges)assert(expected);}
 }cout<<"n<="<<n<<" connected="<<connected<<" rooted="<<rooted<<" unrooted minimal forts="<<forts<<" positive rooted="<<positive<<"\n";}
 uint64_t d2=0,nu=0,univ=0;
 for(int n=3;n<=6;n++){vector<pair<int,int>>es;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)es.push_back({u,v});for(Mask m=0;m<(Mask(1)<<es.size());m++){Graph g{n,{}};for(int j=0;j<(int)es.size();j++)if(m>>j&1)g.edges.push_back(es[j]);if(!g.connected()||!two_connected(g))continue;int deg=0;for(auto[u,v]:g.edges)if(u==0||v==0)deg++;bool d=D(g,0);if(deg==2){d2++;assert(d==(g.edges.size()!=n));}if(deg==n-2){nu++;assert(d==nearuniv(g,0));}if(deg==n-1){univ++;assert(!d);}}}
 cout<<"2-connected n<=6 rooted checks: degree2="<<d2<<" near-universal="<<nu<<" universal="<<univ<<"\nPASS\n";
}
