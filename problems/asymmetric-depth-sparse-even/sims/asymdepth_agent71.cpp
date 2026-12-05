#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using U=uint32_t;
using W=uint64_t;
static int pop(U x){return __builtin_popcount(x);}
static int bit(U x){return __builtin_ctz(x);}
static U low(U x){return x&-x;}
struct Graph{int n=0;std::array<U,32>a{}; U all()const{return (U(1)<<n)-1;}void check()const{for(int i=0;i<n;++i){assert(!(a[i]>>i&1));assert(!(a[i]&~all()));for(int j=0;j<n;++j)assert((a[i]>>j&1)==(a[j]>>i&1));}}int delta(int i,int j)const{return pop((a[i]^a[j])&~((1u<<i)|(1u<<j)));}};
struct MatchSolver{
 const Graph &g; int target;uint64_t calls=0; MatchSolver(const Graph &gg,int tt):g(gg),target(tt){} std::vector<std::pair<int,int>>path,witness;
 // Domains independently represented as bitsets; choosing a source either
 // omits it or assigns an unused target consistent with every earlier pair.
 // Exact Hall bound from disjoint equal-signature components.
 // A seed u<v is the least moved vertex after possibly inverting the map.
 bool dfs(std::array<U,32> d,int need){++calls;if(need<=0){witness=path;return true;}int rows=0;U targets=0;int u=-1,best=33;for(int i=0;i<g.n;++i){if(!d[i])continue;++rows;targets|=d[i];int z=pop(d[i]);if(z<best){best=z;u=i;}}if(rows<need||pop(targets)<need)return false;
 // The domains are equal or disjoint: initially there are two signature
 // classes and each assignment splits every class by one adjacency bit.
 // Thus maximum bipartite matching cardinality is the sum of min sizes.
 int cap=0;U unprocessed=0;for(int i=0;i<g.n;++i)if(d[i])unprocessed|=1u<<i;
 while(unprocessed){int x=bit(unprocessed),nr=0;U rem=unprocessed;for(U l=rem;l;l^=low(l))if(d[bit(l)]==d[x]){++nr;unprocessed^=low(l);}cap+=std::min(nr,pop(d[x]));}if(cap<need)return false;
 U fixed=0;for(int i=0;i<g.n;++i)if(d[i]>>i&1)fixed|=1u<<i;
 if(pop(fixed)>=need){witness=path;for(int i=0;i<g.n&&need;i++)if(fixed>>i&1){witness.emplace_back(i,i);--need;}return true;}
 U choices=d[u];d[u]=0;for(U z=choices;z;z^=low(z)){int v=bit(z);auto e=d;U a=g.a[v],b=g.all()^a;for(int i=0;i<g.n;++i)if(e[i])e[i]&=((g.a[u]>>i&1)?a:b)&~(1u<<v);path.emplace_back(u,v);if(dfs(e,need-1))return true;path.pop_back();}
 return rows>need&&dfs(d,need);
 }
 bool seeded(int u,int v){std::array<U,32>d{};for(int i=0;i<g.n;++i)if(i!=u)d[i]=((g.a[u]>>i&1)?g.a[v]:(g.all()^g.a[v]))&~(1u<<v);for(int i=0;i<g.n;++i)if(i<u)d[i]&=1u<<i;else d[i]&=~((1u<<u)-1);path={{u,v}};return dfs(d,target-1);}
 bool any(){for(int u=0;u<g.n;++u){for(int v=u+1;v<g.n;++v)if(seeded(u,v))return true;if(g.n==30&&u%5==4)std::cerr<<"seeds through u="<<u<<" calls="<<calls<<"\n";}return false;}
 void check_witness(){assert((int)witness.size()==target);U src=0,dst=0;bool move=false;for(auto [i,j]:witness){assert(!(src>>i&1));assert(!(dst>>j&1));src|=1u<<i;dst|=1u<<j;move|=i!=j;for(auto [k,l]:witness)assert((g.a[i]>>k&1)==(g.a[j]>>l&1));}assert(move);}
};
// Complete representatives on k<=7 vertices, marking entire orbits under
// all k! permutations. No external graph census required.
std::vector<Graph> reps(int k){int e=k*(k-1)/2;std::vector<uint8_t>seen(W(1)<<e);int idx[8][8]{};int t=0;for(int i=0;i<k;++i)for(int j=i+1;j<k;++j)idx[i][j]=idx[j][i]=t++;std::vector<Graph>out;for(W mask=0;mask<(W(1)<<e);++mask){if(seen[mask])continue;Graph g;g.n=k;std::vector<std::pair<int,int>>edges;for(int i=0;i<k;++i)for(int j=i+1;j<k;++j)if(mask>>idx[i][j]&1){g.a[i]|=1u<<j;g.a[j]|=1u<<i;edges.emplace_back(i,j);}out.push_back(g);std::vector<int>p(k);std::iota(p.begin(),p.end(),0);do{W m=0;for(auto [i,j]:edges)m|=W(1)<<idx[p[i]][p[j]];seen[m]=1;}while(std::next_permutation(p.begin(),p.end()));}return out;}
Graph add(Graph g,U mask){int k=g.n++;g.a[k]=mask;for(int i=0;i<k;++i)if(mask>>i&1)g.a[i]|=1u<<k;return g;}
Graph sw(const Graph&g,U s){Graph h=g;for(int i=0;i<g.n;++i)h.a[i]^=(s>>i&1)?(g.all()^s):s;h.check();return h;}
uint64_t checked=0,feasible=0,switches=0,certified=0; std::set<std::array<U,32>>unique;
void normalized(Graph g){g=add(g,0); // isolated last vertex, switching-normalized
 ++checked;int n=g.n,m=n/2-1;int budget=n*m; // sum over unordered pairs of absolute off-diagonal S^2 entries
 // Compute signs required to make S^2 offdiagonal nonpositive.
 std::array<U,32>same{},opp{};int sum=0;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){int x=m-g.delta(i,j);if(!x)continue;sum+=2*std::abs(x);if(sum>budget)return;if(x>0){opp[i]|=1u<<j;opp[j]|=1u<<i;}else{same[i]|=1u<<j;same[j]|=1u<<i;}}
 // n=2h. Sum |S^2_ij| <= 2 h(h-1)=n*(h-1), from sum delta bound.
 U known=0,positive=0;std::vector<U>components;for(int root=n-1;root>=0;--root){if(known>>root&1)continue;U comp=1u<<root,q=comp;known|=comp;while(q){int i=bit(q);q^=low(q);bool val=positive>>i&1;U require1=val?same[i]:opp[i],require0=val?opp[i]:same[i];if((known&require1&~positive)||(known&require0&positive))return;U newly=(require1|require0)&~known;positive|=require1&newly;known|=newly;comp|=newly;q|=newly;}components.push_back(comp);}++feasible;
 for(U v=0;v<(1u<<(components.size()-1));++v){U s=positive;for(size_t j=1;j<components.size();++j)if(v>>(j-1)&1)s^=components[j];auto h=sw(g,s);++switches;if(!unique.insert(h.a).second)continue;for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)assert(h.delta(i,j)>=m);MatchSolver solver{h,n-m+1};if(!solver.any()){std::cerr<<"SURVIVOR";for(int i=0;i<n;++i)std::cerr<<" "<<h.a[i];std::cerr<<"\n";std::exit(2);}solver.check_witness();++certified;}
}
void small(int n){auto v=reps(n-3);std::cerr<<"representatives "<<n-3<<" "<<v.size()<<"\n";for(auto g:v)for(U a=0;a<(1u<<g.n);++a){auto h=add(g,a);for(U b=0;b<(1u<<h.n);++b)normalized(add(h,b));}std::cout<<"n="<<n<<" normalized="<<checked<<" feasible="<<feasible<<" switches="<<switches<<" unique="<<unique.size()<<" witness_certified="<<certified<<"\n";}
void order30(){Graph g;g.n=30;g.a={452667404,624634096,144051825,323986801,730825422,961953230,842845246,952148018,674051624,694406420,618324844,422244967,1066289440,161074603,865189440,502034136,834036507,902372927,498176380,782417243,803562599,1012763459,1060275881,1008727189,240646714,693653593,33461250,603765685,552065257,452679666};g.check();for(int i=0;i<g.n;++i)for(int j=i+1;j<g.n;++j)assert(g.delta(i,j)==14);MatchSolver solver{g,17};if(solver.any()){solver.check_witness();std::cerr<<"FAIL rank17 witness\n";std::exit(1);}std::cout<<"PASS order30 rank16 exact: "<<solver.calls<<" recursive states\n";}
int main(int argc,char**argv){if(argc!=2)return 1;int n=atoi(argv[1]);if(n==30)order30();else if(n==6||n==10)small(n);else return 1;}
