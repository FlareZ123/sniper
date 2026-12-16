// Independent exact checker: bitset compatibility + residual-deficit propagation.
// C++20, no external libraries or symmetry reductions.
#include <array>
#include <bit>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
#include <map>
#include <set>
using U=uint64_t;
constexpr int M=741;
using BS=std::bitset<M>;
struct Pair {int u,v; U cells; std::vector<U> clauses;};
std::vector<Pair> edges;
std::array<BS,63> incident;
std::array<std::array<int,63>,63> id;
std::vector<BS> compat;
std::vector<int> chosen;
std::map<int,uint64_t> rowHist,degHist;
uint64_t visited=0,solutions=0;
std::vector<std::array<int,63>> autos;
std::map<U,uint64_t> supportCount;
std::set<std::vector<int>> familyOrbits;
std::map<int,uint64_t> stabilizerHist;
int target=9;bool countAll=false;
U bit(int u){return 1ULL<<u;}
int first(U x){return std::countr_zero(x);}
int pop(U x){return std::popcount(x);}
U cell(int r,int c){return bit(7*r+c);}
bool allowed(int a,U X){for(U f:edges[a].clauses)if((f&X)==f)return false;return true;}
// Filter any next pair which, together with current occupancy, would
// complete a forbidden pattern of a chosen pair. A nonzero residual deficit
// of size 1 forbids every incident pair; one of size 2 forbids that exact pair.
void propagate(BS& P,U X){
  U forbidden=0;
  for(int e:chosen)for(U f:edges[e].clauses){U d=f&~X;int n=pop(d);assert(n>0);
    if(n==1)forbidden|=d;
    else if(n==2){int u=first(d),v=first(d&(d-1));int a=id[u][v];if(a>=0)P.reset(a);}
  }
  while(forbidden){int u=first(forbidden);forbidden&=forbidden-1;P&=~incident[u];}
  for(size_t a=P._Find_first();a<M;a=P._Find_next(a))if(!allowed(a,X))P.reset(a);
}
void color(BS P,std::vector<int>& order,std::vector<int>& bounds){
  int k=0;
  while(P.any()){
    ++k;BS independent=P;
    while(independent.any()){
      int a=independent._Find_first();order.push_back(a);bounds.push_back(k);
      independent.reset(a);P.reset(a);independent&=~compat[a];
    }
  }
}
bool search(BS P,U X){
  ++visited;int k=chosen.size();
  if(k==target){++solutions;
    if(solutions==1){for(int a:chosen)std::cout<<edges[a].u<<","<<edges[a].v<<" ";std::cout<<"\n";}
    int deg=0;std::array<int,9> rc{};
    for(int a:chosen){const auto&e=edges[a];deg+=(e.u/7==e.v/7||e.u%7==e.v%7);++rc[e.u/7];++rc[e.v/7];}
    ++degHist[deg];++rowHist[*std::max_element(rc.begin(),rc.end())];
    ++supportCount[X];
    std::vector<int> original,best;
    for(int a:chosen)original.push_back(63*edges[a].u+edges[a].v);
    std::sort(original.begin(),original.end());best=original;
    int stab=0;
    for(const auto&perm:autos){std::vector<int> now;
      for(int a:chosen){int u=perm[edges[a].u],v=perm[edges[a].v];if(u>v)std::swap(u,v);now.push_back(63*u+v);}
      std::sort(now.begin(),now.end());stab+=(now==original);if(now<best)best=now;
    }
    familyOrbits.insert(best);++stabilizerHist[stab];
    return !countAll;
  }
  if(P.count()+k<(size_t)target)return false;
  U possible=0;for(size_t a=P._Find_first();a<M;a=P._Find_next(a))possible|=edges[a].cells;
  if(pop(possible)/2+k<target)return false;
  std::vector<int> order,bound;color(P,order,bound);
  for(int i=(int)order.size()-1;i>=0;--i){
    if(bound[i]+k<target)return false;
    int a=order[i];assert(P[a]);P.reset(a); // earlier order only
    U Y=X|edges[a].cells;
    // P was filtered for every chosen pair; a is locally valid.
    assert(!(X&edges[a].cells));assert(allowed(a,Y));
    for(int b:chosen)assert(allowed(b,Y));
    chosen.push_back(a);BS Q=P&compat[a];propagate(Q,Y);
    if(search(Q,Y))return true;
    chosen.pop_back();
  }
  return false;
}
int main(int argc,char**argv){if(argc>1)target=std::stoi(argv[1]);countAll=argc>2;
  const std::array<std::vector<int>,9> rows={{{0,1},{0,2},{1,2},{0,3,4},{0,5,6},{1,3,5},{1,4,6},{2,3,6},{2,4,5}}};
  U B=0;for(int i=0;i<9;i++)for(int j:rows[i])B|=cell(i,j);
  assert(pop(B)==24);
  // Every permutation of the four outside columns induces the unique
  // permutation of the three triangle columns by its action on matchings.
  // Construct all row/column automorphisms by testing the 6 possible maps
  // on the triangle and all 24 outside maps against the actual row masks.
  std::array<int,3> tr={0,1,2};
  std::array<int,4> ou={3,4,5,6};
  do { do {
    std::array<int,7> col{};std::copy(tr.begin(),tr.end(),col.begin());std::copy(ou.begin(),ou.end(),col.begin()+3);
    std::array<int,63> perm{};bool ok=true;
    for(int i=0;i<9;i++){
      auto mapped=rows[i];for(int&j:mapped)j=col[j];std::sort(mapped.begin(),mapped.end());
      int k=-1;for(int l=0;l<9;l++)if(mapped==rows[l])k=l;
      if(k<0){ok=false;break;}
      for(int j=0;j<7;j++)perm[7*i+j]=7*k+col[j];
    }
    if(ok)autos.push_back(perm);
  }while(std::next_permutation(ou.begin(),ou.end()));}while(std::next_permutation(tr.begin(),tr.end()));
  assert(autos.size()==24);
  for(int j=0;j<7;j++)for(int q=j+1;q<7;q++){int c=0;for(int i=0;i<9;i++)c+=((B&cell(i,j))&&(B&cell(i,q)));assert(c==1);}
  for(auto &r:id)r.fill(-1);
  for(int u=0;u<63;u++)if(!(B&bit(u)))for(int v=u+1;v<63;v++)if(!(B&bit(v))){
    int i=u/7,j=u%7,p=v/7,q=v%7;U S=bit(u)|bit(v),O=B|S;
    std::vector<U> pats;
    if(i!=p&&j!=q)pats.push_back((cell(i,q)|cell(p,j))&~O);
    for(int k=0;k<9;k++)if(k!=i&&k!=p)for(int l=0;l<7;l++)if(l!=j&&l!=q)
      pats.push_back((cell(k,l)|cell(k,j)|cell(k,q)|cell(i,l)|cell(p,l))&~O);
    if(std::find(pats.begin(),pats.end(),0)!=pats.end())continue;
    std::sort(pats.begin(),pats.end());std::vector<U> reduced;
    for(U p:pats){bool dominated=false;for(U r:reduced)if((r&p)==r){dominated=true;break;}if(!dominated)reduced.push_back(p);}
    int a=edges.size();id[u][v]=id[v][u]=a;incident[u].set(a);incident[v].set(a);edges.push_back({u,v,S,reduced});
  }
  compat.resize(edges.size());uint64_t adj=0;
  for(int a=0;a<(int)edges.size();a++)for(int b=a+1;b<(int)edges.size();b++){
    U A=edges[a].cells,C=edges[b].cells;
    if(!(A&C)&&allowed(a,C)&&allowed(b,A)){compat[a].set(b);compat[b].set(a);++adj;}
  }
  BS P;for(int a=0;a<(int)edges.size();a++)P.set(a);
  std::cout<<"candidates "<<edges.size()<<", compatibility edges "<<adj<<", target "<<target<<", exhaustive "<<countAll<<"\n";
  search(P,0);
  std::cout<<"nodes "<<visited<<", solutions "<<solutions<<"\n";
  for(auto [k,v]:degHist)std::cout<<"degenerate "<<k<<": "<<v<<"\n";
  for(auto [k,v]:rowHist)std::cout<<"max row endpoints "<<k<<": "<<v<<"\n";
  std::cout<<"distinct supports "<<supportCount.size()<<", family orbits "<<familyOrbits.size()<<"\n";
  std::map<uint64_t,uint64_t> mult;for(auto [s,v]:supportCount)++mult[v];
  for(auto [k,v]:mult)std::cout<<"support matchings "<<k<<": "<<v<<"\n";
  for(auto [k,v]:stabilizerHist)std::cout<<"stabilizer order "<<k<<": "<<v<<"\n";
  if(countAll){uint64_t mass=0;for(auto [k,v]:stabilizerHist)mass+=k*v;assert(mass==24*familyOrbits.size());}
}
