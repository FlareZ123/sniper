// Orbit enumeration of the second bit of m=a+2b, for one fixed a.
#include <cstdint>
#include <cstdio>
#include <vector>
#include <array>
#include <algorithm>
#include <fstream>
#include <string>
using U=uint32_t;
struct LUT{U z[4][256];U act(U m) const{return z[0][m&255]|z[1][(m>>8)&255]|z[2][(m>>16)&255]|z[3][m>>24];}};
int main(int argc,char**argv){
 if(argc!=3)return 1;U wanted=std::stoul(argv[1],nullptr,16);
 std::ifstream f(argv[2]);std::string astr;int rhs,ng;U a=0;std::vector<LUT> ls;bool found=false;
 while(f>>astr>>rhs>>ng){a=std::stoul(astr,nullptr,16);ls.clear();for(int g=0;g<ng;g++){int p[32];for(int j=0;j<32;j++)f>>p[j];LUT l;for(int j=0;j<4;j++)for(int x=0;x<256;x++){U y=0;for(int b=0;b<8;b++)if(x>>b&1)y|=U(1)<<p[8*j+b];l.z[j][x]=y;}ls.push_back(l);}if(a==wanted){found=true;break;}}
 if(!found)return 2;
 std::vector<uint64_t> visited(1ULL<<26,0);
 auto mark=[&](U x){uint64_t &v=visited[x>>6], b=1ULL<<(x&63);bool fresh=!(v&b);v|=b;return fresh;};
 std::array<U,26> gens{};int k=0;
 for(int p=0;p<32;p++){if(p==0||!(p&(p-1)))continue;U g=U(1)<<p;for(int j=0;j<5;j++)if(p>>j&1)g^=U(1)<<(1<<j);if(__builtin_popcount(g)&1)g^=1;gens[k++]=g;}
 U sol=0;for(int j=0;j<5;j++)if(rhs>>j&1)sol|=U(1)<<(1<<j);if((__builtin_popcount(sol)&1)!=(rhs>>5))sol|=1;
 std::vector<U> queue; queue.reserve(1<<20);
 U m=sol;uint64_t seen=0,total=0;int classes=0;int aw=__builtin_popcount(a);
 for(U i=0;i<(1u<<26);i++){
  if(i)m^=gens[__builtin_ctz(i)];
  int n=aw+2*__builtin_popcount(m);if(__builtin_popcount(a|m)<25||n>=96)continue;
  total++;
  if(!mark(m))continue;
  queue.clear();queue.push_back(m);U rep=m;
  for(size_t p=0;p<queue.size();p++){
   U x=queue[p];rep=std::min(rep,x);
   for(const auto& l:ls){U y=l.act(x);if(mark(y))queue.push_back(y);}
  }
  seen+=queue.size();classes++;
  printf("%08x %08x %d %zu\n",a,rep,n,queue.size());
 }
 fprintf(stderr,"a=%08x classes=%d seen=%llu total=%llu\n",a,classes,(unsigned long long)seen,(unsigned long long)total);
 return seen!=total;
}
