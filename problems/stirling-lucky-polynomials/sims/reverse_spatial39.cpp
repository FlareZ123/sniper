// Reverse decorated spatial-forest census (A39). C++17, exact arithmetic.
// Input: e t #decorated multisets; then for each multiset #types and rows a s multiplicity.
// Node type: even displacement 2a, odd displacement 2s-1 (a=0 for ordinary roots).
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <unordered_map>
#include <vector>
using U=uint64_t;using V=__uint128_t;
static inline U bit(int i){assert(0<=i&&i<64);return 1ULL<<i;}
static inline U low(int i){return bit(i)-1;}
static inline int pc(U x){return __builtin_popcountll(x);}
struct Type{int h,shift,s,n;};
struct Rec{int j,l,r,s;};
struct Key{U mask;V map;bool operator<(const Key& x)const{return mask<x.mask||(mask==x.mask&&map<x.map);}};
static int E,T,P;static U nodes=0,complete=0;static std::vector<Type> types;static std::array<Rec,32> rec;
static std::array<int,32> rights,parents;static std::vector<Key> keys;
static void finish(U mask){
 // exact initial Dyck prefix and rank inversion
 int h=0;for(int j=0;j<P;++j){h+=((mask>>j)&1)?1:-1;if(h<0)return;}assert(h==E);
 std::array<Rec,32> a=rec;std::sort(a.begin(),a.begin()+T,[](Rec a,Rec b){return a.j>b.j;});
 U occupied=low(2*T);V code=0;
 for(int i=0;i<T;++i){auto z=a[i];assert((occupied&bit(z.l))&&(occupied&bit(z.r)));
  int lo=pc(occupied&low(z.l)),hi=pc(occupied&low(z.r));int q=2*pc(mask&low(z.j))-z.j;
  if(hi!=lo+1||lo-z.j<0||lo-z.j>q)return;
  occupied^=bit(z.l)|bit(z.r);code=(code<<5)|z.s;
 }
 assert(!occupied);++complete;keys.push_back({mask,code});
}
static void go(int pos,int depth,int sp,U mask){
 ++nodes;
 // The stack stores lower endpoints of ancestors in a right-to-left traversal.
 // Save popped entries because a sibling can overwrite them.
 int oldsp=sp;while(sp&&rights[sp-1]==pos){--sp;--pos;}
 std::array<int,32> sr,sl;for(int i=sp;i<oldsp;++i){sr[i]=rights[i];sl[i]=parents[i];}
 if(pos<0){assert(!sp&&depth==T);finish(mask);}
 else if(2*pc(mask&~low(pos+1))<=2*T-1-pos){
  // All unchosen labels are <=pos, so the initial suffix >pos is finalized.
  int end=sp?rights[sp-1]:-1,par=sp?parents[sp-1]:-1;assert(pos>end);
  for(auto &ty:types){if(!ty.n)continue;int l=pos-2*ty.h+1,j=l-ty.shift;
   if(l<=end||j<=par||j<0||j>=P||(mask&bit(j)))continue;
   --ty.n;rec[depth]={j,l,pos,ty.s};rights[sp]=l;parents[sp]=j;
   go(pos-1,depth+1,sp+1,mask|bit(j));++ty.n;
  }
 }
 for(int i=sp;i<oldsp;++i){rights[i]=sr[i];parents[i]=sl[i];}
}
int main(){
 int cases;if(!(std::cin>>E>>T>>cases))return 2;P=2*T-E;assert(T<=25&&T>0&&P>0&&E>=0&&2*T<64);
 for(int c=0;c<cases;++c){int n;std::cin>>n;types.clear();int total=0;
  for(int i=0;i<n;++i){int a,s,m;std::cin>>a>>s>>m;assert(a>=0&&s>=1&&s<=T&&m>0);int d=2*a,o=2*s-1;types.push_back({(std::abs(d-o)+1)/2,std::min(d,o),s,m});total+=m;}
  assert(total==T);go(2*T-1,0,0,0);
 }
 std::sort(keys.begin(),keys.end());U states=0,mx=0,distinct=0,lastmask=0,n=0;V lastmap=0;bool first=true;
 for(auto z:keys){if(first||z.mask!=lastmask){mx=std::max(mx,n);++states;n=0;}if(first||z.mask!=lastmask||z.map!=lastmap){++n;++distinct;}first=false;lastmask=z.mask;lastmap=z.map;}
 mx=std::max(mx,n);std::cout<<mx<<" "<<nodes<<" "<<complete<<" "<<states<<" "<<distinct<<"\n";
}
