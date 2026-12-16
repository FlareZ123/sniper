// Exhaustive differential certificate for the mixed-cap packing formula.
// Input: N followed by 3N/2 unordered edges, whitespace separated, until EOF.
// Enumerates every edge subset, every O/P/D coloring, and all cut subsets.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <utility>
#include <vector>
using namespace std;
using Mask=uint32_t;
int pc(Mask x){return __builtin_popcount(x);}
int first(Mask x){assert(x);return __builtin_ctz(x);}
struct Graph{
 int n,m; Mask all,full; vector<pair<int,int>> edges;
 explicit Graph(int N):n(N),m(3*N/2),all((1u<<N)-1),full((1u<<m)-1){assert(4<=n&&n<=12&&n%2==0); edges.resize(m); for(auto&[u,v]:edges){cin>>u>>v; assert(0<=u&&u<n&&0<=v&&v<n&&u!=v);if(u>v)swap(u,v);}sort(edges.begin(),edges.end());assert(unique(edges.begin(),edges.end())==edges.end()); vector<int>d(n);for(auto[u,v]:edges){d[u]++;d[v]++;}for(int x:d)assert(x==3);}
 vector<Mask> adj(Mask s)const{vector<Mask>a(n);while(s){int i=first(s);s&=s-1;auto[u,v]=edges[i];a[u]|=1u<<v;a[v]|=1u<<u;}return a;}
 vector<Mask> comps(const vector<Mask>&a,Mask avail)const{vector<Mask>cs;while(avail){Mask c=0,f=1u<<first(avail);avail^=f;while(f){c|=f;Mask t=f;f=0;while(t){int u=first(t);t&=t-1;f|=a[u]&avail;}avail&=~f;}cs.push_back(c);}return cs;}
};
void check(Graph const&g){int n=g.n;Mask M=g.all;int colorCount=1;for(int i=0;i<n;++i)colorCount*=3;
 struct Coloring{Mask O,D;int s;};vector<Coloring>cols;for(Mask O=0;O<=M;++O){Mask caps=M^O;for(Mask D=caps;;D=(D-1)&caps){cols.push_back({O,D,pc(caps)});if(!D)break;}}assert((int)cols.size()==colorCount);
 vector<int> unrestricted(colorCount,100),paths(colorCount,100),cotree(colorCount,100);
 long long connected=0,trees=0,packings=0;vector<int>delta(M+1);for(Mask K=0;K<=g.full;++K){if(pc(K)<n-1)continue;auto a=g.adj(K);if(g.comps(a,M).size()!=1)continue;++connected;Mask odd=0,goodD=0;for(int v=0;v<n;++v){int d=pc(a[v]);if(d%2)odd|=1u<<v;if(d==3)goodD|=1u<<v;}
 // Cut formula maximum over every subset X, then max-zeta transform.
 delta[0]=0;for(Mask X=1;X<=M;++X){int e=0;for(Mask t=X;t;t&=t-1)e+=pc(a[first(t)]&X);assert(e%2==0);delta[X]=e/2+(int)g.comps(a,M^X).size()-pc(X)-1;}
 for(int v=0;v<n;++v)for(Mask X=0;X<=M;++X)if(X>>v&1)delta[X]=max(delta[X],delta[X^(1u<<v)]);
 for(Mask D=0;D<=M;++D)assert(delta[D]==delta[D&goodD]);
 Mask F=g.full^K;auto b=g.adj(F);auto cc=g.comps(b,M);Mask endpoint=0;bool noCycle=true;int num=0;vector<Mask>pathcs;for(Mask c:cc){if(pc(c)==1){pathcs.push_back(c);continue;}int cnt=0;Mask ep=0;for(Mask t=c;t;t&=t-1){int v=first(t),d=pc(b[v]);assert(1<=d&&d<=2);cnt+=d;if(d==1)ep|=1u<<v;}if(cnt==2*pc(c)){assert(!ep);noCycle=false;}else{assert(cnt==2*(pc(c)-1)&&pc(ep)==2);endpoint|=ep;++num;pathcs.push_back(c);}}
 bool isTree=pc(K)==n-1;if(isTree)++trees;if(noCycle)++packings;
 for(int i=0;i<colorCount;++i){auto[O,D,s]=cols[i];int q=pc((M^O)^odd);assert((s+q)%2==0);int val=max(2,1+(s+q)/2+delta[D]);unrestricted[i]=min(unrestricted[i],val);if(noCycle&&(endpoint&~O)==0){int val2=max(2,n/2+1-num+delta[D]);assert(val==val2);paths[i]=min(paths[i],val2);}if(isTree){int A=0,B=0;for(Mask c:pathcs){A+=((c&~D)==0);B+=(pc(c&O)>=2);}cotree[i]=min(cotree[i],n/2+1+A-B);}}
 }
 for(int i=0;i<colorCount;++i)if(unrestricted[i]!=paths[i]||paths[i]!=cotree[i]){auto[O,D,s]=cols[i];cerr<<"mismatch n="<<n<<" O="<<O<<" D="<<D<<" unrestricted="<<unrestricted[i]<<" path="<<paths[i]<<" cotree="<<cotree[i]<<'\n';abort();}
 cout<<"PASS n="<<n<<" colorings="<<colorCount<<" connected="<<connected<<" path-eligible="<<packings<<" trees="<<trees<<'\n';
}
int main(){int n;while(cin>>n){Graph g(n);check(g);}}
