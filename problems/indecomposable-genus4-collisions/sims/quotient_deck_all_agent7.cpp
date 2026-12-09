#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <map>
#include <vector>
using namespace std;
using u32=uint32_t;using u64=uint64_t;using u16=uint16_t;
// AGL generators: e0 translation, cyclic coordinate permutation,
// swap first two coordinates, and transvection second ^= first.
static int transform(int p,int k,int a){
  if(a==0)return p^1;
  if(a==1)return ((p<<1)&((1<<k)-1))|(p>>(k-1));
  if(a==2)return (p&~3)|((p&1)<<1)|((p&2)>>1);
  return p^((p&1)<<1);
}
static u32 lo5[4][65536],hi5[4][65536];
static u16 tab4[4][65536];static u32 t3[65536];
static void init(){
 for(int a=0;a<4;a++)for(int x=1;x<65536;x++){
  int i=__builtin_ctz(x), y=x&(x-1);
  lo5[a][x]=lo5[a][y]|(u32(1)<<transform(i,5,a));
  hi5[a][x]=hi5[a][y]|(u32(1)<<transform(i+16,5,a));
  tab4[a][x]=tab4[a][y]|(u16(1)<<transform(i,4,a));
 }
 int pow3[16];pow3[0]=1;for(int i=1;i<16;i++)pow3[i]=pow3[i-1]*3;
 for(int x=1;x<65536;x++)t3[x]=t3[x&(x-1)]+pow3[__builtin_ctz(x)];
}
static inline u32 trans5(u32 x,int a){return lo5[a][x&65535]|hi5[a][x>>16];}
// encode disjoint masks for trits 1 and 2 as base-3 integer.
static inline u32 tern(u32 x){return t3[x&65535]+2*t3[x>>16];}
static inline u32 trans4(u32 x,int a){return u32(tab4[a][x&65535])|(u32(tab4[a][x>>16])<<16);}
static vector<u16> orb3(43046721);static vector<u32> queue3;static u16 n3=0;
static u16 classify4(u32 x){
 u16 cl=orb3[tern(x)];if(cl)return cl;
 cl=++n3;assert(cl);queue3.clear();queue3.push_back(x);orb3[tern(x)]=cl;
 for(size_t i=0;i<queue3.size();i++)for(int a=0;a<4;a++){
  u32 y=trans4(queue3[i],a),idx=tern(y);if(!orb3[idx]){orb3[idx]=cl;queue3.push_back(y);}else assert(orb3[idx]==cl);
 }
 return cl;
}
static array<u16,31> deck(u32 x){
 array<u16,31> res{};
 for(int v=1;v<32;v++){
  int pivot=__builtin_ctz(v);u32 a=0,b=0;int t=0;
  for(int p=0;p<32;p++)if(!(p&(1<<pivot))){int n=((x>>p)&1)+((x>>(p^v))&1);if(n==1)a|=1u<<t;if(n==2)b|=1u<<t;t++;}
  res[v-1]=classify4(a|(b<<16));
 }
 sort(res.begin(),res.end());return res;
}
// All binary subsets of the 32-point affine space, modulo complement.
static vector<u64> seen(1ull<<26); // 2^32 bits
static inline bool has(u32 z){return (seen[z>>6]>>(z&63))&1;}
static inline void set(u32 z){seen[z>>6]|=1ull<<(z&63);}
static inline bool mark(u32 z){if(has(z))return false;set(z);set(~z);return true;}
static vector<u32> queue5;
int main(){init();map<array<u16,31>,u32> decks;u64 total=0;u32 reps=0,collisions=0;
 for(u64 z=0;z<(1ull<<31);z++){
  if(has(z))continue;
  u32 x=z;assert(mark(x));queue5.clear();queue5.push_back(x);
  for(size_t j=0;j<queue5.size();j++)for(int a=0;a<4;a++){u32 y=trans5(queue5[j],a);if(mark(y))queue5.push_back(y);}
  total+=queue5.size()*2;reps++;
  for(u32 y: {x,~x}){auto key=deck(y);auto [it,new_]=decks.emplace(key,y);if(!new_ && it->second!=~y){collisions++;printf("COLLISION %08x %08x weight=%d orbit=%zu\n",it->second,y,__builtin_popcount(y),queue5.size());fflush(stdout);}if(!new_&&it->second==~y){printf("COMPLEMENT %08x %08x weight=%d orbit=%zu\n",it->second,y,__builtin_popcount(y),queue5.size());fflush(stdout);}}
  if(reps%10==0){fprintf(stderr,"reps=%u visited=%llu trit_orbits=%u last=%08x orbit=%zu\n",reps,(unsigned long long)total,n3,x,queue5.size());fflush(stderr);}
 }
 printf("DONE reps=%u total=%llu quotient_orbits=%u collisions=%u\n",reps,(unsigned long long)total,n3,collisions);
 assert(total==(1ull<<32));
}
