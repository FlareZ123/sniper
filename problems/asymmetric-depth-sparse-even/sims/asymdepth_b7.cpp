// Standalone exact moved-map enumeration; no author verifier dependencies.
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <algorithm>
using U=uint32_t;
constexpr int N=30,K=17;
constexpr U ALL=(U(1)<<N)-1;
const std::array<U,N> A={452667404,624634096,144051825,323986801,730825422,961953230,842845246,952148018,674051624,694406420,618324844,422244967,1066289440,161074603,865189440,502034136,834036507,902372927,498176380,782417243,803562599,1012763459,1060275881,1008727189,240646714,693653593,33461250,603765685,552065257,452679666};
inline U bit(int i){return U(1)<<i;}
inline int pc(U x){return __builtin_popcount(x);}
inline int first(U x){return __builtin_ctz(x);}
struct Cell {U L,R;}; // signatures: remaining movable source/unused target labels
uint64_t nodes=0, boundprune=0;
std::vector<std::pair<int,int>> moved;
// Fixed labels may be added at once at ANY node; excluded sources remain
// eligible for fixed assignments, but cannot move later.
// A fixed label is in F iff neither role is used and all assigned moves agree.
// Cells partition unprocessed movable sources and unused targets by signatures.
// Locked fixed labels P=F minus union L can only map to themselves.
bool dfs(const Cell *cs,int nc,U F,int d){
 ++nodes;
 if(d+pc(F)>=K){
  std::cerr<<"BAD";for(auto [u,v]:moved)std::cerr<<" "<<u<<":"<<v;
  for(U x=F;x;x&=x-1){int u=first(x);std::cerr<<" "<<u<<":"<<u;}std::cerr<<"\n";return true;
 }
 int ub=pc(F), minwidth=N+1, sel=-1, u=-1;
 U allL=0;for(int i=0;i<nc;i++)allL|=cs[i].L;
 U locked=F&~allL;
 ub=pc(locked);
 for(int i=0;i<nc;i++){
  U l=cs[i].L,r=cs[i].R;
  // if a locked target is used, it cannot also be used for a fixed label
  ub+=std::min(pc(l),pc(r&~locked));
  for(U x=l;x;x&=x-1){int w=first(x);int width=pc(r&~bit(w));
   if(width>0 && width<minwidth){minwidth=width;sel=i;u=w;}
  }
 }
 // Cells whose L vanished are discarded. Their R may contain locked labels;
 // all such labels already counted exactly once in pc(locked).
 if(d+ub<K || sel<0){++boundprune;return false;}
 U bu=bit(u), targets=cs[sel].R&~bu;
 for(U x=targets;x;x&=x-1){int v=first(x);U bv=bit(v);
  U f=F&~(bu|bv)&~(A[u]^A[v]);
  Cell next[N];int nn=0;
  for(int i=0;i<nc;i++){
   U l=cs[i].L&~bu,r=cs[i].R&~bv;
   U l0=l&~A[u],r0=r&~A[v],l1=l&A[u],r1=r&A[v];
   if(l0&&r0)next[nn++]={l0,r0};
   if(l1&&r1)next[nn++]={l1,r1};
  }
  moved.push_back({u,v});
  if(dfs(next,nn,f,d+1))return true;
  moved.pop_back();
 }
 // u never moves; no need to decide now whether to include its fixed map.
 Cell next[N];int nn=0;for(int i=0;i<nc;i++){U l=cs[i].L&~bu;if(l)next[nn++]={l,cs[i].R};}
 return dfs(next,nn,F,d);
}
int main(){
 for(int i=0;i<N;i++){
  if(A[i]&~ALL || A[i]&bit(i))return 2;
  for(int j=i+1;j<N;j++){
   if(bool(A[i]&bit(j))!=bool(A[j]&bit(i)))return 2;
   if(pc((A[i]^A[j])&~(bit(i)|bit(j)))!=14)return 2;
  }
 }
 // Any nonidentity map has a least moved SOURCE. Enumerate all directed
 // seeds (a,b), with all later moved sources >a. No inversion symmetry used.
 for(int a=0;a<N;a++){
  for(int b=0;b<N;b++)if(a!=b){
   U L=ALL&~((bit(a)<<1)-1),R=ALL&~bit(b);
   U F=ALL&~(bit(a)|bit(b))&~(A[a]^A[b]);
   Cell cs[2];int nc=0;
   for(int sign=0;sign<2;sign++){
    U l=L&(sign?A[a]:~A[a]),r=R&(sign?A[b]:~A[b]);
    if(l&&r)cs[nc++]={l,r};
   }
   moved={{a,b}};
   if(dfs(cs,nc,F,1))return 1;
  }
  std::cout<<a<<" "<<nodes<<" "<<boundprune<<std::endl;
 }
 std::cout<<"PASS 870 directed seeds, exact rank 16, nodes="<<nodes<<" pruned="<<boundprune<<"\n";
}
