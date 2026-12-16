#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
constexpr uint32_t mask=(1u<<27)-1;
uint32_t rot(uint32_t x,int k){return ((x<<k)|(x>>(27-k)))&mask;}
uint64_t nodes[11]={},aper[11]={};
void visit(int next,int m,uint32_t s){
  ++nodes[m];
  if(rot(s,9)==s)return; // any nontrivial stabilizer contains subgroup of order 3
  ++aper[m];
  int F=1+(m+1)*(m+1)/4;
  if(__builtin_popcount(s)<F){std::fprintf(stderr,"counterexample m=%d, size=%d\n",m,__builtin_popcount(s));std::abort();}
  if(m==10)return;
  for(int x=next;x<=26;++x)visit(x+1,m+1,s|rot(s,x));
}
int main(){visit(1,0,1);for(int m=0;m<=10;++m)std::printf("%d %llu %llu\n",m,(unsigned long long)nodes[m],(unsigned long long)aper[m]);assert(aper[10]==0);std::puts("PASS");}
