// Positive-witness generator: no failed search is used as an exclusion.
// g++ -O3 -std=c++17 fault_base.cpp -o fault_base && ./fault_base > paths.txt
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <random>
#include <set>
#include <tuple>
#include <vector>
using namespace std; using U=__uint128_t;
int pc(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
int first(U x){assert(x);uint64_t l=x;return l?__builtin_ctzll(l):64+__builtin_ctzll((uint64_t)(x>>64));}
U bit(int i){return (U)1<<i;}
int pop(U& x){int i=first(x);x^=bit(i);return i;}
struct G {
 int d,n; vector<vector<int>> coords; vector<int> color; vector<U> adj; vector<vector<int>> syms;
 G(int d):d(d),n(1){for(int i=0;i<d;i++)n*=3;coords.resize(n);color.resize(n);adj.resize(n);for(int i=0;i<n;i++){int x=i;for(int j=0;j<d;j++){coords[i].push_back(x%3);color[i]^=(x%3)%2;x/=3;}}
 for(int i=0;i<n;i++)for(int j=i+1;j<n;j++){int dist=0;for(int k=0;k<d;k++)dist+=abs(coords[i][k]-coords[j][k]);if(dist==1){adj[i]|=bit(j);adj[j]|=bit(i);}}
 vector<int> p(d);iota(p.begin(),p.end(),0);do{for(int f=0;f<(1<<d);f++){vector<int> s(n);for(int i=0;i<n;i++){int j=0,m=1;for(int k=0;k<d;k++,m*=3){int a=coords[i][p[k]];if(f>>k&1)a=2-a;j+=m*a;}s[i]=j;}syms.push_back(s);}}while(next_permutation(p.begin(),p.end()));}
 vector<pair<int,int>> reps(int f,int h){set<pair<int,int>> seen;vector<pair<int,int>> r;bool vf=h<0;for(int x=0;x<n;x++)for(int y=x+1;y<n;y++)if((!vf||(x!=f&&y!=f))&&!seen.count({x,y})){r.push_back({x,y});for(auto&s:syms)if(vf?s[f]==f:minmax(s[f],s[h])==minmax(f,h))seen.insert(minmax(s[x],s[y]));}int N=n-vf;assert((int)seen.size()==N*(N-1)/2);return r;}
};
struct Search{
 const G&g; int target; long long nodes=0,limit; vector<int> path; mt19937 rng; Search(const G&g,int target,long long limit,int seed):g(g),target(target),limit(limit),rng(seed){}
 bool dfs(int cur,U rem){if(++nodes>limit)return false;if(!rem)return cur==target;if(cur==target)return false;U opts=g.adj[cur]&rem;if(!opts)return false;U all=rem|bit(cur);int force=-1;for(U s=rem;s;){int v=pop(s);int deg=pc(g.adj[v]&all);if(v==target){if(deg<1)return false;continue;}if(deg<2)return false;if(deg==2&&(opts&bit(v))){if(force>=0)return false;force=v;}}
 if(pc(rem)>1)opts&=~bit(target);if(force>=0)opts&=bit(force);if(!opts)return false;
 U reached=bit(target),front=reached;while(front){int v=pop(front);U more=g.adj[v]&rem&~reached;reached|=more;front|=more;}if(reached!=rem)return false;
 vector<tuple<int,uint32_t,int>> cand;for(U s=opts;s;){int v=pop(s);cand.emplace_back(pc(g.adj[v]&rem),rng(),v);}sort(cand.begin(),cand.end());for(auto [degree,r,v]:cand){path.push_back(v);if(dfs(v,rem^bit(v)))return true;path.pop_back();if(nodes>limit)break;}return false;}
};
int main(){vector<tuple<int,int,int>> cases={{3,0,-1},{3,12,-1},{4,40,-1},{3,0,1},{3,3,4},{3,12,13}};
 int total=0;long long allnodes=0;for(auto [d,f,h]:cases){G g(d);bool vf=h<0;if(vf)assert(g.color[f]==0);else{assert(g.adj[f]&bit(h));g.adj[f]^=bit(h);g.adj[h]^=bit(f);}auto reps=g.reps(f,h);cerr<<"d="<<d<<" f="<<f<<" h="<<h<<" orbits="<<reps.size()<<"\n";
 for(auto[x,y]:reps){vector<U> omit;if(vf){if(g.color[x]!=g.color[y])omit.push_back(0);else for(int v=0;v<g.n;v++)if(v!=f&&g.color[v]!=g.color[x])omit.push_back(bit(v));}else{int k=g.color[x]+g.color[y];if(k==0)omit.push_back(0);else if(k==1){for(int v=0;v<g.n;v++)if(g.color[v]==0&&v!=x&&v!=y)omit.push_back(bit(v));}else{for(int v=0;v<g.n;v++)for(int w=v+1;w<g.n;w++)if(g.color[v]==0&&g.color[w]==0)omit.push_back(bit(v)|bit(w));}}
 bool ok=false;long long thisnodes=0;mt19937 rr(111111+(vf?d*10000:0)+f*100+x*13+y);shuffle(omit.begin(),omit.end(),rr);for(int round=0;round<4&&!ok;round++)for(U z:omit){U rem=((U)1<<g.n)-1;rem&=~(bit(x)|z);if(vf)rem&=~bit(f);Search s(g,y,round==0?100000:round==1?1000000:round==2?10000000:100000000,rr());s.path={x};if(s.dfs(x,rem)){cout<<d<<' '<<f<<' '<<h<<' '<<x<<' '<<y;for(int v:s.path)cout<<' '<<v;cout<<'\n'<<flush;ok=true;}thisnodes+=s.nodes;if(ok)break;}allnodes+=thisnodes;total++;if(!ok){cerr<<"FAILED "<<d<<' '<<f<<' '<<h<<' '<<x<<' '<<y<<" nodes="<<thisnodes<<"\n";return 1;}}}
 cerr<<"PASS total="<<total<<" nodes="<<allnodes<<"\n";
}
