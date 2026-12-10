#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <cstdio>
#include <vector>
#include <algorithm>
#include <bit>
using U=uint64_t;
struct Pair {int u,v; U cells; std::vector<U> patterns;};
std::vector<Pair> edges;std::vector<int> selected,solution;
U B,holes;std::array<uint64_t,40> nodes{},cut{};
U bit(int u){return 1ULL<<u;}
U cell(int r,int c){return bit(7*r+c);}
bool valid(const Pair &e,U X){for(U p:e.patterns)if((p&X)==p)return false;return true;}
int pop(U x){return std::popcount(x);}
// All selected constraints are tested directly in the current occupancy.
// A residual pattern with one missing cell bans that endpoint; one with two
// missing cells bans their being chosen together at the next match.
struct Ban {U single=0;std::array<U,63> pair{};};
Ban bans(U X){Ban r;for(int a:selected)for(U p:edges[a].patterns){U q=p&~X;assert(q);int w=pop(q);if(w==1)r.single|=q;else if(w==2){int u=std::countr_zero(q),v=std::countr_zero(q&(q-1));r.pair[u]|=bit(v);r.pair[v]|=bit(u);}}return r;}
int goal=9;
bool dfs(U avail,U X,const std::vector<int>& prior){int depth=selected.size();nodes[depth]++;int need=goal-depth;if(!need){solution=selected;return true;}if(pop(avail)<2*need){cut[depth]++;return false;}
 auto ban=bans(X);avail&=~ban.single;if(pop(avail)<2*need){cut[depth]++;return false;}
 std::vector<int> p;std::array<U,63> partners{};U unionv=0;for(int a:prior){auto &e=edges[a];if((e.cells&avail)!=e.cells||(ban.pair[e.u]&bit(e.v))||!valid(e,X|e.cells))continue;p.push_back(a);partners[e.u]|=bit(e.v);partners[e.v]|=bit(e.u);unionv|=e.cells;}
 avail&=unionv;if(pop(avail)<2*need){cut[depth]++;return false;}
 // Every matching is bounded by the size of any vertex cover.  Greedily
 // construct an independent set; its complement is a vertex cover.
 U left=avail;int independent=0;while(left){int best=-1,deg=64;for(U w=left;w;w&=w-1){int u=std::countr_zero(w),d=pop(partners[u]&left);if(d<deg){best=u;deg=d;}}++independent;left&=~(bit(best)|partners[best]);}
 if(pop(avail)-independent<need){cut[depth]++;return false;}
 // Branch on a hole rather than an ordered clique vertex.  Every matching
 // either omits it or uses exactly one of the currently feasible partners.
 int pivot=-1,deg=64;for(U w=avail;w;w&=w-1){int u=std::countr_zero(w),d=pop(partners[u]);if(d<deg){pivot=u;deg=d;}}
 for(int a:p){auto&e=edges[a];if(!(e.cells&bit(pivot)))continue;selected.push_back(a);if(dfs(avail&~e.cells,X|e.cells,p))return true;selected.pop_back();}
 return dfs(avail&~bit(pivot),X,p);
}
int main(int argc,char** argv){if(argc>1)goal=atoi(argv[1]);int rows[]={3,5,6,25,97,42,82,76,52};for(int i=0;i<9;i++)B|=U(rows[i])<<(7*i);holes=((1ULL<<63)-1)&~B;
 for(int u=0;u<63;u++)if(holes&bit(u))for(int v=u+1;v<63;v++)if(holes&bit(v)){int i=u/7,j=u%7,p=v/7,q=v%7;Pair e{u,v,bit(u)|bit(v),{}};if(i!=p&&j!=q)e.patterns.push_back(cell(i,q)|cell(p,j));for(int k=0;k<9;k++)if(k!=i&&k!=p)for(int l=0;l<7;l++)if(l!=j&&l!=q)e.patterns.push_back(cell(k,l)|cell(k,j)|cell(k,q)|cell(i,l)|cell(p,l));for(U& f:e.patterns)f&=~(B|e.cells);std::sort(e.patterns.begin(),e.patterns.end());e.patterns.erase(std::unique(e.patterns.begin(),e.patterns.end()),e.patterns.end());if(valid(e,e.cells)){std::vector<U> minimal;for(U f:e.patterns){bool redundant=false;for(U g:minimal)if((f&g)==g){redundant=true;break;}if(!redundant)minimal.push_back(f);}e.patterns=std::move(minimal);edges.push_back(e);}}
 std::vector<int> all;for(int i=0;i<(int)edges.size();i++)all.push_back(i);printf("pairs=%zu target=%d\n",edges.size(),goal);fflush(stdout);// Independently generate all 24 row/column automorphisms, then cover all
 // nonempty solutions by the orbit representative of any one of their pairs.
 std::vector<std::array<int,63>> autos;std::array<int,4> perm{3,4,5,6};
 do{std::array<int,7> c{};for(int j=0;j<4;j++)c[j+3]=perm[j];
  // Matchings indexed by the partner of outside point 3: 4,5,6.
  for(int j=0;j<3;j++){int a=c[3],b=c[4+j];int mask=(1<<a)|(1<<b);if(!(mask&8))mask=120^mask;c[j]=std::countr_zero(unsigned(mask&~8))-4;}
  std::array<int,63> map{};for(int i=0;i<9;i++){int mask=0;for(int j=0;j<7;j++)if(rows[i]>>j&1)mask|=1<<c[j];int r=0;while(r<9&&rows[r]!=mask)++r;assert(r<9);for(int j=0;j<7;j++)map[7*i+j]=7*r+c[j];}autos.push_back(map);
 }while(std::next_permutation(perm.begin(),perm.end()));
 std::array<std::array<int,63>,63> lookup{};for(auto&r:lookup)r.fill(-1);for(int a:all){auto&e=edges[a];lookup[e.u][e.v]=lookup[e.v][e.u]=a;}
 std::vector<int> reps;for(int a:all){int lo=a;for(auto&m:autos){auto&e=edges[a];int b=lookup[m[e.u]][m[e.v]];assert(b>=0);lo=std::min(lo,b);}if(lo==a)reps.push_back(a);}
 printf("automorphisms=%zu first_pair_reps=%zu\n",autos.size(),reps.size());fflush(stdout);bool found=false;for(int a:reps){selected.push_back(a);if(dfs(holes&~edges[a].cells,edges[a].cells,all)){found=true;break;}selected.pop_back();printf("root %d done\n",a);fflush(stdout);}printf("found=%d\n",found);for(int a:solution)printf("%d,%d ",edges[a].u,edges[a].v);puts("");for(int d=0;d<=goal;d++)printf("%d %llu %llu\n",d,(unsigned long long)nodes[d],(unsigned long long)cut[d]);}
