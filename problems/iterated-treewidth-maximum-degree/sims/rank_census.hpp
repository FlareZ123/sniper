#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using Mask=uint32_t;using Code=__uint128_t;
int pc(Mask x){return __builtin_popcount(x);}int first(Mask x){return __builtin_ctz(x);}int bitpos(int i,int j){if(i>j)swap(i,j);return j*(j-1)/2+i;}
struct Graph{
 int n;array<Mask,16>a{};
 Graph(int n=0):n(n){assert(n>=0&&n<=16);}
 void add(int i,int j){a[i]|=1u<<j;a[j]|=1u<<i;}
 Code encode()const{Code c=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(a[i]&(1u<<j))c|=Code(1)<<bitpos(i,j);return c;}
 static Graph decode(int n,Code c){Graph g(n);for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(c&(Code(1)<<bitpos(i,j)))g.add(i,j);return g;}
 void print()const{cerr<<"n="<<n<<" edges=";for(int j=1;j<n;j++)for(int i=0;i<j;i++)if(a[i]&(1u<<j))cerr<<" "<<i<<"-"<<j;cerr<<"\n";}
};
// Equitable refinement followed by complete individualization in a nonsingleton cell.
// Leaf codes are actual adjacency codes, so equality cannot identify nonisomorphic graphs.
// The partition order is invariant under isomorphism by degree sorting and refinement signatures.
Code canon(const Graph& g){
 vector<Mask> cells;for(int d=0;d<g.n;d++){Mask s=0;for(int v=0;v<g.n;v++)if(pc(g.a[v])==d)s|=1u<<v;if(s)cells.push_back(s);}
 auto refine=[&](vector<Mask> cells){for(;;){vector<Mask>next;for(Mask s:cells){map<vector<int>,Mask>sub;for(Mask t=s;t;t&=t-1){int v=first(t);vector<int>sig;for(Mask c:cells)sig.push_back(pc(g.a[v]&c));sub[sig]|=1u<<v;}for(auto&[sig,c]:sub)next.push_back(c);}if(next.size()==cells.size())return cells;cells.swap(next);}};
 auto dfs=[&](auto&&self,vector<Mask> cells)->Code{cells=refine(move(cells));int chosen=-1;for(int i=0;i<(int)cells.size();i++)if(pc(cells[i])>1&&(chosen<0||pc(cells[i])<pc(cells[chosen])))chosen=i;
  if(chosen<0){Code c=0;for(int j=1;j<g.n;j++)for(int i=0;i<j;i++)if(g.a[first(cells[i])]&cells[j])c|=Code(1)<<bitpos(i,j);return c;}
  Code best=~Code(0);Mask s=cells[chosen],seen=0;for(Mask t=s;t;t&=t-1){int v=first(t);bool twin=false;for(Mask q=seen;q;q&=q-1){int w=first(q);if(((g.a[v]^g.a[w])&~((1u<<v)|(1u<<w)))==0){twin=true;break;}}if(twin)continue;seen|=1u<<v;vector<Mask>next=cells;next[chosen]=1u<<v;next.insert(next.begin()+chosen+1,s^(1u<<v));best=min(best,self(self,move(next)));}return best;};return dfs(dfs,move(cells));
}
struct RankChecker{
 const Graph&g;Mask full;vector<int8_t>cliques,chordals;vector<vector<int8_t>>levels;
 RankChecker(const Graph&g,int k):g(g),full((1u<<g.n)-1),cliques(full+1,-1),chordals(full+1,-1),levels(k+1,vector<int8_t>(full+1,-1)){cliques[0]=chordals[0]=1;for(auto&v:levels)v[0]=1;}
 bool clique(Mask s){if(cliques[s]>=0)return cliques[s];for(Mask t=s;t;t&=t-1){int v=first(t);if(s&~(g.a[v]|(1u<<v)))return cliques[s]=0;}return cliques[s]=1;}
 bool chordal(Mask s){if(chordals[s]>=0)return chordals[s];for(Mask t=s;t;t&=t-1){int v=first(t);if(clique(g.a[v]&s)&&chordal(s^(1u<<v)))return chordals[s]=1;}return chordals[s]=0;}
 Mask bag(Mask s,Mask r,int v){Mask gone=s^r,reached=g.a[v]&s,seen=0,todo=reached&gone;while(todo){int u=first(todo);seen|=1u<<u;reached|=g.a[u]&s;todo=(reached&gone)&~seen;}return (reached&r)|(1u<<v);}
 bool rank(Mask s,int k){if(k==0)return clique(s);if(k==1)return chordal(s);if(levels[k][s]>=0)return levels[k][s];if(pc(s)<=2*k+1)return levels[k][s]=1;if(clique(s))return levels[k][s]=1;
  for(Mask t=s;t;t&=t-1){int v=first(t);if((s&~(g.a[v]|(1u<<v)))==0)return levels[k][s]=rank(s^(1u<<v),k);}
  Mask conn=s&-s,todo=conn;while(todo){int u=first(todo);todo&=todo-1;Mask add=(g.a[u]&s)&~conn;conn|=add;todo|=add;}if(conn!=s)return levels[k][s]=rank(conn,k)&&rank(s^conn,k);
  vector<int8_t>memo(full+1,-1);memo[0]=1;auto order=[&](auto&&self,Mask r)->bool{if(memo[r]>=0)return memo[r];for(Mask t=r;t;t&=t-1){int v=first(t);Mask b=bag(s,r,v);if(rank(b,k-1)&&self(self,r^(1u<<v)))return memo[r]=1;}return memo[r]=0;};return levels[k][s]=order(order,s);}
};
