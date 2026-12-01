// Exact stable rank-four bases and all one-center extension polynomial pairs.
// Compile C++17 without -DNDEBUG. Canonical augmentation adapted from Agent41.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using Graph=vector<int>;using U=uint64_t;using Poly=array<int,6>;
int pc(int x){return __builtin_popcount((unsigned)x);}int low(int x){return __builtin_ctz((unsigned)x);}
U canon(const Graph&g){vector<int> p;int n=g.size();vector<vector<int>>groups(5);for(int i=0;i<n;++i)groups[pc(g[i])].push_back(i);for(auto&grp:groups)for(int i:grp)p.push_back(i);U best=~U(0);auto rec=[&](auto&&self,int d,int j)->void{if(d==5){U x=0;for(int a=1;a<n;++a)for(int b=0;b<a;++b)x=(x<<1)|((g[p[a]]>>p[b])&1);best=min(best,x);return;}int k=j+groups[d].size();do{self(self,d+1,k);}while(next_permutation(p.begin()+j,p.begin()+k));};rec(rec,0,0);return best;}
struct R{int n;vector<Poly>p;vector<char>cl;R(const Graph&g):n(g.size()),p(1<<n),cl(1<<n){p[0][0]=1;cl[0]=1;for(int s=1;s<(1<<n);++s){int v=low(s),t=s^(1<<v);cl[s]=cl[t]&&!(t&~g[v]);for(int b=t;;b=(b-1)&t){if(cl[b|(1<<v)]){int k=pc(b);for(int j=0;j+k<=5;++j)p[s][j+k]+=p[t^b][j];}if(!b)break;}}}int rank(int s){for(int i=5;i>=0;--i)if(p[s][i])return i;abort();}};
bool connected(const Graph&g){if(g.empty())return false;int s=1,t=0;while(s!=t){t=s;for(int i=0;i<(int)g.size();++i)if(s>>i&1)s|=g[i];}return pc(s)==(int)g.size();}
map<pair<Poly,Poly>,pair<Graph,int>> pairs;
void emit(const Graph&g){R r(g);int n=g.size(),f=(1<<n)-1;Poly q=r.p[f];assert(q[4]&&q[5]==0);for(int N=0;N<=f;++N){Poly p{};for(int S=N;;S=(S-1)&N){if(r.cl[S]){int k=pc(S);for(int j=0;j+k<=5;++j)p[j+k]+=r.p[f^S][j];}if(!S)break;}pairs.emplace(make_pair(q,p),make_pair(g,N));}}
int main(){vector<Graph> gs(1);int stableTotal=0;for(int n=0;n<=9;++n){int st=0;for(auto&g:gs){R r(g);int f=(1<<n)-1;if(r.rank(f)!=4||!connected(g))continue;bool stable=true;for(int i=0;i<n;++i)if(r.rank(f^(1<<i))!=4)stable=false;if(stable){++st;emit(g);}}stableTotal+=st;cerr<<n<<" "<<gs.size()<<" "<<st<<"\n";if(n==9)break;map<U,Graph> next;for(auto&g:gs){int forbidden=0;for(int i=0;i<n;++i)if(pc(g[i])==4)forbidden|=1<<i;for(int s=0;s<(1<<n);++s){if(pc(s)>4||(s&forbidden))continue;Graph h=g;for(int i=0;i<n;++i)if(s>>i&1)h[i]|=1<<n;h.push_back(s);R r(h);if(r.rank((1<<(n+1))-1)>4)continue;next.emplace(canon(h),move(h));}}gs.clear();for(auto&kv:next)gs.push_back(move(kv.second));}assert(stableTotal==236);Graph two(10);for(int j=0;j<2;++j)for(int i=0;i<5;++i){int u=5*j+i,v=5*j+(i+1)%5;two[u]|=1<<v;two[v]|=1<<u;}emit(two);cerr<<"pairs "<<pairs.size()<<"\n";for(auto&kv:pairs){for(int x:kv.first.first)cout<<x<<' ';for(int x:kv.first.second)cout<<x<<' ';auto&g=kv.second.first;cout<<g.size()<<' '<<kv.second.second<<' ';for(int a:g)cout<<a<<' ';cout<<'\n';}}
