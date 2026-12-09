// Exhaustive AGL(5,2) orbits of even-cardinality, XOR-zero subsets.
#include <cstdint>
#include <cstdio>
#include <vector>
#include <array>
#include <algorithm>
using U=uint32_t;
static U lut[4][256];
static inline U trans(U m){return ((m&0x55555555u)<<1)|((m&0xaaaaaaaau)>>1);}
static inline U swap01(U m){return (m&0x99999999u)|((m&0x22222222u)<<1)|((m&0x44444444u)>>1);}
static inline U shear(U m){return (m&0x33333333u)|((m&0x44444444u)<<1)|((m&0x88888888u)>>1);}
static inline U rotate(U m){return lut[0][m&255]|lut[1][(m>>8)&255]|lut[2][(m>>16)&255]|lut[3][m>>24];}
int main(){
 for(int j=0;j<4;j++)for(int x=0;x<256;x++){U y=0;for(int b=0;b<8;b++)if(x>>b&1){int p=8*j+b;int q=((p<<1)|(p>>4))&31;y|=U(1)<<q;}lut[j][x]=y;}
 std::vector<uint64_t> visited(1ULL<<26,0);
 auto mark=[&](U x){uint64_t &v=visited[x>>6], b=1ULL<<(x&63);bool fresh=!(v&b);v|=b;return fresh;};
 std::array<U,26> gens{};int k=0;
 for(int p=0;p<32;p++){if(p==0||!(p&(p-1)))continue;U g=U(1)<<p;for(int j=0;j<5;j++)if(p>>j&1)g^=U(1)<<(1<<j);if(__builtin_popcount(g)&1)g^=1;gens[k++]=g;}
 if(k!=26)return 1;
 std::vector<U> queue; queue.reserve(1<<20);
 U m=0;uint64_t seen=0;int classes=0;
 for(U i=0;i<(1u<<26);i++){
  if(i)m^=gens[__builtin_ctz(i)];
  if(!mark(m))continue;
  queue.clear();queue.push_back(m);U rep=m;
  for(size_t p=0;p<queue.size();p++){
   U x=queue[p];rep=std::min(rep,x);
   for(U y:{trans(x),swap01(x),shear(x),rotate(x)})if(mark(y))queue.push_back(y);
  }
  seen+=queue.size();classes++;
  printf("%08x %d %zu\n",rep,__builtin_popcount(m),queue.size());
 }
 fprintf(stderr,"TOTAL classes=%d seen=%llu\n",classes,(unsigned long long)seen);
 return seen!=(1ULL<<26);
}
