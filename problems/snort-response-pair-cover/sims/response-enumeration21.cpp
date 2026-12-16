#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using Mask=uint16_t;
struct Graph{int n=0;array<Mask,12> adj{};};
// Closed neighborhoods for game. Graph object stores open adjacency.
struct Game{
 int n;Mask all;array<Mask,12> nb{};vector<Mask> forb;vector<int8_t> memo;vector<Mask> pairs;vector<int> order,perm;bool policy=false,opp=false;
 Game(const Graph&g):n(g.n),all((1<<n)-1),forb(1<<n),memo(1<<(2*n),-1),pairs(n),order(n),perm(n,-1){for(int i=0;i<n;i++)nb[i]=g.adj[i]|(1<<i);for(int m=1;m<=all;m++){int x=__builtin_ctz(m);forb[m]=forb[m&(m-1)]|nb[x];}}
 bool win(Mask a,Mask b){int idx=(a<<n)|b;int8_t &ans=memo[idx];if(ans!=-1)return ans;Mask legal=all&~(a|forb[b]);while(legal){Mask x=legal&-legal;legal^=x;if(!win(b,a|x))return ans=1;}return ans=0;}
 bool symmetric(int x,int y,int z,int w){return !!(nb[x]&(1<<w))==!!(nb[z]&(1<<y));}
 void rec(int k,Mask used){if(opp)return;if(k==n){policy=true;opp=true;for(int x=0;x<n;x++)if(perm[perm[x]]!=x){opp=false;break;}return;}int x=order[k];Mask avail=pairs[x]&~used;while(avail&&!opp){int y=__builtin_ctz(avail);avail&=avail-1;bool ok=true;for(int j=0;j<k;j++){int z=order[j];if(!symmetric(x,y,z,perm[z])){ok=false;break;}}if(ok){perm[x]=y;rec(k+1,used|(1<<y));perm[x]=-1;}}}
 // 0 FP, 1 SP/no cover, 2 cover/no policy, 3 policy/no opposition, 4 opposition.
 int classify(){if(win(0,0))return 0;for(int x=0;x<n;x++)for(int y=x+1;y<n;y++)if(!(nb[x]&(1<<y))&&!win(1<<x,1<<y)&&!win(1<<y,1<<x)){pairs[x]|=1<<y;pairs[y]|=1<<x;}for(auto x:pairs)if(!x)return 1;iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int a,int b){return __builtin_popcount(pairs[a])<__builtin_popcount(pairs[b]);});rec(0,0);return opp?4:policy?3:2;}
};
// Degree and iterative exact color refinement. Every isomorphic graph has the same key.
struct Sig{string key;array<int,12> colors{};};
Sig signature(const Graph&g){Sig s;int n=g.n;for(int i=0;i<n;i++)s.colors[i]=__builtin_popcount(g.adj[i]);for(int round=0;round<n;round++){vector<pair<vector<int>,int>> v;for(int i=0;i<n;i++){vector<int>a{ s.colors[i] };vector<int>b;for(int j=0;j<n;j++)if(g.adj[i]&(1<<j))b.push_back(s.colors[j]);sort(b.begin(),b.end());a.insert(a.end(),b.begin(),b.end());v.emplace_back(a,i);}sort(v.begin(),v.end());int c=-1;vector<int> prev;for(auto&[a,i]:v){if(c<0||a!=prev){c++;prev=a;}s.colors[i]=c; // Store the signatures themselves to make color IDs comparable across graphs.
 s.key.push_back(char(a.size()));for(int x:a)s.key.push_back(char(x+1));s.key.push_back(char(0));}}
 return s;}
bool iso_rec(const Graph&a,const Graph&b,const Sig&sa,const Sig&sb,const vector<int>&order,array<int,12>&p,int k,Mask used){if(k==a.n)return true;int x=order[k];for(int y=0;y<a.n;y++)if(!(used&(1<<y))&&sa.colors[x]==sb.colors[y]){bool ok=true;for(int j=0;j<k;j++){int z=order[j];if(!!(a.adj[x]&(1<<z))!=!!(b.adj[y]&(1<<p[z]))){ok=false;break;}}if(ok){p[x]=y;if(iso_rec(a,b,sa,sb,order,p,k+1,used|(1<<y)))return true;}}return false;}
bool iso(const Graph&a,const Graph&b,const Sig&sa,const Sig&sb){int n=a.n;array<int,12>count{};for(int i=0;i<n;i++)count[sa.colors[i]]++;vector<int> order(n);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int x,int y){return count[sa.colors[x]]<count[sa.colors[y]];});array<int,12>p{};return iso_rec(a,b,sa,sb,order,p,0,0);}
bool connected(const Graph&g){Mask seen=1,old=0;while(seen!=old){old=seen;for(int i=0;i<g.n;i++)if(old&(1<<i))seen|=g.adj[i];}return seen==((1<<g.n)-1);}
void print_graph(const Graph&g,int cls,const Game&gm){cout<<"WITNESS n="<<g.n<<" class="<<cls<<" connected="<<connected(g)<<" edges=";for(int i=0;i<g.n;i++)for(int j=i+1;j<g.n;j++)if(g.adj[i]&(1<<j))cout<<i<<','<<j<<';';cout<<" pairs=";for(int i=0;i<g.n;i++)for(int j=i+1;j<g.n;j++)if(gm.pairs[i]&(1<<j))cout<<i<<','<<j<<';';cout<<endl;}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):8;vector<Graph> old(1);old[0].n=0;for(int n=1;n<=N;n++){vector<Graph> next;vector<Sig> signatures;unordered_map<string,vector<int>> buckets;array<long long,5> stats{},conn{};array<array<bool,2>,5> shown{};long long generated=0;for(auto a:old){for(int mask=0;mask<(1<<(n-1));mask++){Graph g=a;g.n=n;g.adj[n-1]=mask;for(int i=0;i<n-1;i++)if(mask&(1<<i))g.adj[i]|=1<<(n-1);generated++;Sig s=signature(g);auto &bucket=buckets[s.key];bool dup=false;for(int idx:bucket)if(iso(g,next[idx],s,signatures[idx])){dup=true;break;}if(dup)continue;bucket.push_back(next.size());next.push_back(g);signatures.push_back(move(s));Game gm(g);int c=gm.classify(),co=connected(g);stats[c]++;conn[c]+=co;if((c==2||c==3)){print_graph(g,c,gm);shown[c][co]=true;}}}cout<<"ORDER "<<n<<" generated="<<generated<<" classes="<<next.size()<<" counts=";for(auto x:stats)cout<<x<<',';cout<<" connected=";for(auto x:conn)cout<<x<<',';cout<<endl;old=move(next);}}
