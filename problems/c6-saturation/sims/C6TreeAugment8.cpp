#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <map>
#include <string>
#include <vector>
using namespace std;
using Mask=uint32_t;
constexpr int MAXN=20;
using Graph=array<Mask,MAXN>;
struct Edge{int u,v;};
int low(Mask x){return __builtin_ctz(x);}
int pop(Mask x){return __builtin_popcount(x);}
void toggle(Graph&g,int u,int v){g[u]^=Mask(1)<<v;g[v]^=Mask(1)<<u;}
string rooted(const Graph&g,int u,int p){vector<string> a;Mask ch=g[u];if(p>=0)ch&=~(Mask(1)<<p);while(ch){int v=low(ch);ch&=ch-1;a.push_back(rooted(g,v,u));}sort(a.begin(),a.end());string s="(";for(auto &t:a)s+=t;return s+")";}
// Canonicalize over ALL possible roots; unlike the frozen author's generator,
// no center classification, rooted-tree multiset census, or external graph library.
string canon(const Graph&g,int n){string s=rooted(g,0,-1);for(int u=1;u<n;u++)s=min(s,rooted(g,u,-1));return s;}
vector<Graph> trees(int n){vector<Graph>a(1);for(int k=1;k<n;k++){map<string,Graph>b;for(auto g:a)for(int u=0;u<k;u++){toggle(g,u,k);b.emplace(canon(g,k+1),g);toggle(g,u,k);}a.clear();for(auto&[s,g]:b)a.push_back(g);}return a;}
// Enumerate exactly five-edge vertex-simple paths from s by branching through
// four internal vertices, then include every admissible final neighbor at once.
Mask endpoints(const Graph&g,int u,Mask seen,int remaining){if(remaining==1)return g[u]&~seen;Mask r=0, cand=g[u]&~seen;while(cand){int v=low(cand);cand&=cand-1;r|=endpoints(g,v,seen|(Mask(1)<<v),remaining-1);}return r;}
bool sat(const Graph&g,int n,bool countFree,bool &free6){Mask all=(Mask(1)<<n)-1;bool ok=true;free6=true;
 // A pair of leaves sharing a parent is never joined by a simple 5-path.
 if(!countFree){Mask used=0;for(int u=0;u<n;u++)if(pop(g[u])==1){if(used&g[u])return false;used|=g[u];}}
 // Low-degree first: the cheap obstruction typically appears early.
 for(int d=1;d<n;d++)for(int u=0;u<n;u++)if(pop(g[u])==d){Mask r=endpoints(g,u,Mask(1)<<u,5);if(r&g[u]){free6=false;return false;}if(r!=(all&~(g[u]|(Mask(1)<<u)))){ok=false;if(!countFree)return false;}}
 return ok;
}
void emit(const Graph&g,int n){for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(g[u]&(Mask(1)<<v))cout<<u<<'-'<<v<<' ';cout<<'\n';}
int main(int argc,char**argv){if(argc<3){cerr<<"usage: n maxedges [first-tree last-tree] [count-free]\n";return 2;}int n=atoi(argv[1]),m=atoi(argv[2]);assert(n>1&&n<=MAXN&&m>=n-1);auto ts=trees(n);int lo=argc>3?atoi(argv[3]):0,hi=argc>4?min((int)ts.size(),atoi(argv[4])):(int)ts.size();bool cf=argc>5?atoi(argv[5]):n==9;assert(0<=lo&&lo<=hi);int maxc=m-(n-1);vector<uint64_t> tested(maxc+1),free6(maxc+1),saturated(maxc+1);cout<<"n="<<n<<" trees="<<ts.size()<<" range=["<<lo<<","<<hi<<") maxedges="<<m<<" count_free="<<cf<<endl;
 for(int i=lo;i<hi;i++){Graph g=ts[i];vector<Edge>e;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(!(g[u]&(Mask(1)<<v)))e.push_back({u,v});
  auto rec=[&](auto&&self,int start,int d)->void{tested[d]++;bool f=false;bool yes=sat(g,n,cf,f);if(cf&&f)free6[d]++;if(yes){saturated[d]++;if(saturated[d]<=1000000){cout<<"SAT m="<<(n-1+d)<<" tree="<<i<<" ";emit(g,n);}}
   if(d==maxc)return;
   for(int j=start;j<(int)e.size();j++){auto [u,v]=e[j];toggle(g,u,v);self(self,j+1,d+1);toggle(g,u,v);}};rec(rec,0,0);
 }
 for(int d=0;d<=maxc;d++)cout<<"c="<<d<<" tested="<<tested[d]<<" free="<<(cf?to_string(free6[d]):"not_counted")<<" saturated="<<saturated[d]<<endl;
}
