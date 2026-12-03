#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <map>
#include <vector>
using namespace std;using u32=uint32_t;using u64=uint64_t;using u16=uint16_t;
// GL(5,2) acts on nonzero points. Keep bit zero absent.
static int transform(int p,int k,int a){
 if(a==0)return ((p<<1)&((1<<k)-1))|(p>>(k-1));
 if(a==1)return (p&~3)|((p&1)<<1)|((p&2)>>1);
 return p^((p&1)<<1);
}
static u32 lo5[3][65536],hi5[3][65536];static u16 tab4[3][65536];
static void init(){for(int a=0;a<3;a++)for(int x=1;x<65536;x++){
 int i=__builtin_ctz(x),y=x&(x-1);lo5[a][x]=lo5[a][y]|(1u<<transform(i,5,a));hi5[a][x]=hi5[a][y]|(1u<<transform(i+16,5,a));tab4[a][x]=tab4[a][y]|(1u<<transform(i,4,a));}}
static inline u32 trans5(u32 x,int a){return lo5[a][x&65535]|hi5[a][x>>16];}
static u16 cls[65536],nc=0;static vector<u16> q4;
static u16 cl4(u16 x){if(cls[x])return cls[x];u16 c=++nc;cls[x]=c;q4.clear();q4.push_back(x);for(size_t i=0;i<q4.size();i++)for(int a=0;a<3;a++){u16 y=tab4[a][q4[i]];if(!cls[y]){cls[y]=c;q4.push_back(y);}else assert(cls[y]==c);}return c;}
static array<u16,31> deck(u32 x){array<u16,31> d{};for(int v=1;v<32;v++){u16 a=0;int t=0;for(int p=0;p<32;p++)if(!(__builtin_popcount(v&p)&1)){if((x>>p)&1)a|=1u<<t;t++;}d[v-1]=cl4(a);}sort(d.begin(),d.end());return d;}
static vector<u64> seen(1ull<<25);static inline bool has(u32 x){u32 z=x>>1;return (seen[z>>6]>>(z&63))&1;}static inline void set(u32 x){u32 z=x>>1;seen[z>>6]|=1ull<<(z&63);}static inline bool mark(u32 x){if(has(x))return false;set(x);set(x^0xfffffffeu);return true;}
static vector<u32> q5;
static int minsum(u32 x){int m=100;for(int p=0;p<32;p++){int s=0;for(u32 t=x;t;t&=t-1)s+=1-2*(__builtin_popcount(p&__builtin_ctz(t))&1);m=min(m,s);}return m;}
int main(){init();map<array<u16,31>,u32> decks;u64 total=0;u32 reps=0,collisions=0;for(u64 z=0;z<(1ull<<30);z++){
 u32 x=u32(z<<1);if(has(x))continue;assert(mark(x));q5.clear();q5.push_back(x);for(size_t j=0;j<q5.size();j++)for(int a=0;a<3;a++){u32 y=trans5(q5[j],a);if(mark(y))q5.push_back(y);}total+=q5.size()*2;reps++;
 for(u32 y: {x,x^0xfffffffeu}){auto d=deck(y);auto [it,new_]=decks.emplace(d,y);if(!new_){collisions++;printf("COLLISION %08x %08x size=%d minsum=%d,%d rank=%d\n",it->second,y,__builtin_popcount(y),minsum(it->second),minsum(y),32*max(-minsum(it->second),-minsum(y)));fflush(stdout);}}
 if(reps%100==0){fprintf(stderr,"reps=%u visited=%llu GL4_orbits=%u last=%08x orbit=%zu\n",reps,(unsigned long long)total,nc,x,q5.size());fflush(stderr);}
 }printf("DONE reps=%u total=%llu GL4_orbits=%u collisions=%u\n",reps,(unsigned long long)total,nc,collisions);assert(total==(1ull<<31));}
