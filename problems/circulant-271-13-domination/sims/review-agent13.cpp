#include <array>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <unordered_map>
#include <algorithm>
#include <cassert>
using U=uint32_t;
constexpr unsigned N=271, SHIFT=13,W=2*SHIFT, MASK=(1u<<W)-1, ZERO=30, REM=N-ZERO;
// State uses chronological bits with oldest at the high end, unlike A28.
constexpr U TAP=(1u<<25)|(1u<<13)|(1u<<12)|(1u<<11);
int cost(U a,unsigned b){return __builtin_popcount(a&TAP)+b-1;}
U advance(U a,unsigned b){return ((a<<1)&MASK)|b;}
std::vector<std::pair<U,U>> starts;
std::array<U,W> covers;
unsigned prefixCount=0;
void prefixes(unsigned pos,U mask,U x){
 if(pos==W){++prefixCount;U t=x;for(unsigned i=0;i<ZERO;++i){int c=cost(t,0);if(c>0)return;t=advance(t,c<0);}starts.emplace_back(x,t);return;}
 prefixes(pos+1,mask,x<<1);
 if(!(mask&covers[pos]))prefixes(pos+1,mask|covers[pos],(x<<1)|1);
}
// Independently search each start with memoized forward recursion at exact remaining budget.
// Track negative states as a min budget-cost-dominance table, no reverse transitions or bridge.
struct Search{
 U start; std::vector<std::unordered_map<U,uint8_t>> seen;
 unsigned long long visits=0;
 explicit Search(U s):start(s),seen(REM+1){}
 bool dfs(U x,unsigned l,unsigned budget){
  if(l==REM)return x==start;
  // if fewer than 26 steps remain, the already-fixed prefix of final state must match
  unsigned r=REM-l;
  if(r<W && (x & ((1u<<(W-r))-1))!=(start>>r))return false;
  auto it=seen[l].find(x);if(it!=seen[l].end() && it->second>=budget)return false;
  seen[l][x]=uint8_t(budget);++visits;
  for(unsigned b=0;b<2;++b){int c=cost(x,b);if(c>=0 && unsigned(c)<=budget && dfs(advance(x,b),l+1,budget-unsigned(c)))return true;}
  return false;
 }
};
int main(){
 for(unsigned j=0;j<W;++j)for(unsigned i=0;i<ZERO;++i)for(unsigned off:{0u,12u,13u,14u,26u})if(i+off==j)covers[j]|=1u<<i;
 prefixes(0,0,0);
 std::printf("conflict-free initial windows %u; forced pairs %zu\n",prefixCount,starts.size());
 bool covered[N]={}; unsigned ct=0;for(unsigned i=0;i<N;++i)if(i%5==0||i==4||i==9){++ct;for(int off:{0,1,-1,13,-13})covered[(i+N+off)%N]=true;}
 assert(ct==57&&std::all_of(covered,covered+N,[](bool b){return b;}));
 unsigned long long visits=0;unsigned idx=0;for(auto [s,t]:starts){Search search(s);if(search.dfs(t,0,9)){std::printf("FAIL %u\n",s);return 1;}visits+=search.visits;if(++idx%100==0){std::printf("checked %u, visits %llu\n",idx,visits);std::fflush(stdout);}}
 std::printf("PASS %u pairs, %llu memoized visits\n",idx,visits);
}
