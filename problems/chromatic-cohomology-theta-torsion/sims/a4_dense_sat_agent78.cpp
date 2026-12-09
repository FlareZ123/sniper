#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_set>
#include <utility>
#include <vector>
using namespace std;
using Mask=uint32_t;
using G=vector<Mask>;
int pc(Mask x){return __builtin_popcount(x);}
int first(Mask x){return __builtin_ctz(x);}
Mask bit(int i){return Mask(1)<<i;}
int edges(const G&g){int e=0;for(auto a:g)e+=pc(a);return e/2;}
int mindeg(const G&g){int d=g.size();for(auto a:g)d=min(d,pc(a));return d;}
bool hasedge(const G&g,Mask s){while(s){int u=first(s);s^=bit(u);if(g[u]&s)return true;}return false;}
array<int,3> triangle(const G&g,Mask s){while(s){int u=first(s);s^=bit(u);Mask q=g[u]&s;while(q){int v=first(q);q^=bit(v);Mask r=g[v]&q;if(r)return {u,v,first(r)};}}return {-1,-1,-1};}
bool saturated(const G&g){int n=g.size();Mask all=(bit(n)-1);for(int u=0;u<n;u++){Mask s=all&~(g[u]|(bit(u+1)-1));while(s){int v=first(s);s^=bit(v);if(!hasedge(g,g[u]&g[v]))return false;}}return true;}
bool k4free(const G&g){for(auto a:g)if(triangle(g,a)[0]>=0)return false;return true;}
bool nonjoin(const G&g){int n=g.size();Mask all=bit(n)-1,reached=1,front=1;while(front){int u=first(front);front^=bit(u);Mask q=all&~(g[u]|reached);front|=q;reached|=q;}return reached==all;}
int alpha(const G&g){int best=0;function<void(Mask,int)> rec=[&](Mask s,int a){while(a+pc(s)>best){int v=first(s);s^=bit(v);rec(s&~g[v],a+1);}best=max(best,a);};rec(bit(g.size())-1,0);return best;}
// Canonical exact key of weighted false-twin quotient.
using Partition=vector<vector<int>>;
Partition refine(const G&q,Partition p){while(true){Partition r;vector<Mask>cells;for(auto &v:p){Mask m=0;for(int u:v)m|=bit(u);cells.push_back(m);}for(auto&v:p){map<vector<int>,vector<int>> groups;for(int u:v){vector<int>s;for(Mask m:cells)s.push_back(pc(q[u]&m));groups[s].push_back(u);}for(auto &kv:groups)r.push_back(kv.second);}if(r.size()==p.size())return r;p=move(r);}}
string key_rec(const G&q,const vector<int>&w,Partition p){p=refine(q,move(p));int c=-1;for(int i=0;i<(int)p.size();i++)if(p[i].size()>1&&(c<0||p[i].size()<p[c].size()))c=i;if(c<0){string s;for(auto&v:p)s+=char(w[v[0]]);for(int i=0;i<(int)p.size();i++)for(int j=0;j<i;j++)s+=char(bool(q[p[i][0]]&bit(p[j][0])));return s;}
 string best;vector<int>prev;for(int u:p[c]){bool twin=false;for(int v:prev)if((q[u]&~bit(v))==(q[v]&~bit(u)))twin=true;if(twin)continue;prev.push_back(u);Partition a=p;a[c].erase(find(a[c].begin(),a[c].end(),u));a.insert(a.begin()+c,vector<int>{u});string s=key_rec(q,w,move(a));if(best.empty()||s<best)best=move(s);}return best;
}
vector<vector<int>> false_twins(const G&g){map<Mask,vector<int>> groups;for(int i=0;i<(int)g.size();i++)groups[g[i]].push_back(i);vector<vector<int>> a;for(auto &kv:groups)a.push_back(kv.second);return a;}
string key(const G&g){auto a=false_twins(g);int k=a.size();G q(k);vector<int>w(k);map<int,vector<int>> byweight;for(int i=0;i<k;i++){w[i]=a[i].size();byweight[w[i]].push_back(i);for(int j=0;j<k;j++)if(g[a[i][0]]&bit(a[j][0]))q[i]|=bit(j);}Partition p;for(auto&kv:byweight)p.push_back(kv.second);return char(k)+key_rec(q,w,move(p));}
// Literal F2 incidence rank: no use of the degree-codegree objective.
int b4(const G&g){int n=g.size();int id[21][21][21];int rows=0;auto tri=[&](int a,int b,int c){return bool(g[a]&bit(b))&&bool(g[a]&bit(c))&&bool(g[b]&bit(c));};for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)id[a][b][c]=tri(a,b,c)?-1:rows++;
 int words=(rows+63)/64;vector<vector<uint64_t>> basis(rows);int rank=0,cols=0;
 for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)for(int c=b+1;c<n;c++)for(int d=c+1;d<n;d++){
  int t[4]={id[a][b][c],id[a][b][d],id[a][c][d],id[b][c][d]};if(t[0]>=0&&t[1]>=0&&t[2]>=0&&t[3]>=0)continue;cols++;vector<uint64_t> v(words);for(int r:t)if(r>=0)v[r/64]^=uint64_t(1)<<(r%64);
  for(int j=words-1;j>=0;){if(!v[j]){j--;continue;}int i=64*j+63-__builtin_clzll(v[j]);if(basis[i].empty()){basis[i]=move(v);rank++;break;}for(int k=0;k<=j;k++)v[k]^=basis[i][k];}
 }return cols-rank;
}
long long B(int n){return (long long)n*(n/3-1)*((n+1)/3-1)*((n+2)/3-1)/2;}
// Required lower thresholds propagated from residual LP cases.
const int L[]={0,0,0,0,0,0,0,0,16,22,27,34,42,49,59,69,78,90,102,114,128};
long long visits=0,sets=0,satchecks=0,duplicates=0;
string labeled_key(const G&g,Mask S){string s;while(S){int u=first(S);S^=bit(u);Mask a=g[u]&S;for(int i=0;i<4;i++)s+=char(a>>(8*i));}return s;}
void extend(const G&parent,int n,vector<G>&out,unordered_set<string>&seen){
 int ep=edges(parent),dmax=min((2*(n*n/3))/n,mindeg(parent)+1);auto tw=false_twins(parent);
 int dmin=max(2,L[n]-ep);if(dmin>dmax)return;
 for(int d=dmin;d<=dmax;d++){
  int budget=ep+d-L[n];Mask must=0;for(int u=0;u<n-1;u++)if(pc(parent[u])<d)must|=bit(u);
  function<void(Mask)> process=[&](Mask S){sets++;if((S&must)!=must)return;G g=parent;g.push_back(S);for(int u=0;u<n-1;u++)if(S&bit(u))g[u]|=bit(n-1);unordered_set<string> memo;
   function<void(int)> search=[&](int rem){visits++;int es=0;for(Mask q=S;q;q&=q-1)es+=pc(g[first(q)]&S);es/=2;if(es-d*d/4>rem)return;auto t=triangle(g,S);if(t[0]<0){satchecks++;if(!saturated(g))return;assert(k4free(g)&&mindeg(g)==d&&edges(g)>=L[n]);string k=key(g);if(seen.insert(k).second)out.push_back(g);else duplicates++;return;}if(!rem)return;
    string k=labeled_key(g,S);if(!memo.insert(k).second)return;
    // Greedy packing of edge-disjoint triangles supplies a valid lower bound.
    G tmp=g;int pack=0;while(true){auto z=triangle(tmp,S);if(z[0]<0)break;if(++pack>rem)return;for(int i=0;i<3;i++){int u=z[i],v=z[(i+1)%3];tmp[u]^=bit(v);tmp[v]^=bit(u);}}
    for(int i=0;i<3;i++){int u=t[i],v=t[(i+1)%3];if(pc(g[u])<=d||pc(g[v])<=d)continue;g[u]^=bit(v);g[v]^=bit(u);search(rem-1);g[u]^=bit(v);g[v]^=bit(u);}
   };search(budget);
  };
  function<void(int,int,Mask)> subsets=[&](int i,int left,Mask S){if(left<0)return;if(i==(int)tw.size()){if(!left)process(S);return;}int rest=0;for(int j=i+1;j<(int)tw.size();j++)rest+=tw[j].size();Mask a=S;for(int k=0;k<=(int)tw[i].size()&&k<=left;k++){if(left-k<=rest)subsets(i+1,left-k,a);if(k<(int)tw[i].size())a|=bit(tw[i][k]);}};
  subsets(0,d,0);
 }
}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):20;assert(3<=maxn&&maxn<=20);G k3={6,5,3};vector<G> prev={k3};for(int n=4;n<=maxn;n++){assert(L[n-1]<=L[n]-2*L[n]/n);vector<G> next;unordered_set<string> seen;visits=sets=satchecks=duplicates=0;for(auto &g:prev)extend(g,n,next,seen);int m=-1,nn=0,ne=0;G extrem;for(auto &g:next)if(nonjoin(g)){if(argc>2){cerr<<n;for(auto a:g)cerr<<","<<a;cerr<<"\n";}nn++;int v=b4(g);if(v>m){m=v;extrem=g;}if(v>=B(n)&&n>=6){cerr<<"COUNTEREXAMPLE n="<<n<<" b4="<<v<<" edges="<<edges(g)<<" graph=";for(auto a:g)cerr<<a<<",";cerr<<"\n";return 1;}ne=max(ne,edges(g));}cout<<n<<" L="<<L[n]<<" graphs="<<next.size()<<" nonjoin="<<nn<<" maxb4="<<m<<" maxe="<<ne<<" B="<<B(n)<<" sets="<<sets<<" visits="<<visits<<" satchecks="<<satchecks<<" dup="<<duplicates<<endl;prev=move(next);} }
