// Independently implemented attack-oriented game fixed point; exact integer arithmetic.
#include <array>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <cassert>
#include <algorithm>
using U=uint32_t;
constexpr unsigned n=27;
constexpr U full=(1u<<n)-1;
using E=std::array<int,3>;
E decode(int a){return {a%3,a/3%3,a/9%3};}
int encode(E a){return a[0]+3*a[1]+9*a[2];}
E add(E a,E b){for(int k=0;k<3;++k)a[k]=(a[k]+b[k])%3;return a;}
E neg(E a){for(int &x:a)x=(3-x)%3;return a;}
E scale(int s,E a){for(int &x:a)x=s*x%3;return a;}
E mul_t(E a){return {a[2],(a[0]+a[2])%3,a[1]};}
E multiply(E a,E b){return add(add(scale(a[0],b),scale(a[1],mul_t(b))),scale(a[2],mul_t(mul_t(b))));}
std::array<U,n> in;
void graph(){
 U sq=0; for(int a=1;a<27;++a)sq|=1u<<encode(multiply(decode(a),decode(a)));
 assert(__builtin_popcount(sq)==13);
 for(unsigned a=0;a<n;++a)for(unsigned b=0;b<n;++b){if(sq&(1u<<encode(add(decode(b),neg(decode(a))))))in[b]|=1u<<a;}
 for(unsigned a=0;a<n;++a){assert(__builtin_popcount(in[a])==13);assert(!(in[a]&(1u<<a)));for(unsigned b=a+1;b<n;++b)assert(bool(in[a]&(1u<<b))!=bool(in[b]&(1u<<a)));}
}
struct Bits { std::vector<uint64_t> data; Bits():data(size_t(1u<<n)/64){} bool has(U m)const{return data[m>>6]>>(m&63)&1;} void insert(U m){data[m>>6]|=1ull<<(m&63);} void erase(U m){data[m>>6]&=~(1ull<<(m&63));} };
std::vector<U> configs(U V,int g){
 std::vector<U> out; U S=(1u<<g)-1;
 // Gosper combinations on all 27 bits, followed by active-subset filtering.
 while(S<=full){if((S&V)==S)out.push_back(S);U l=S&-S, r=S+l;if(r>full)break;S=(((r^S)>>2)/l)|r;}
 return out;
}
std::vector<size_t> solve(U active,int g){
 Bits alive;
 std::vector<U> states;
 for(U S:configs(active,g)){
  bool good=true;
  for(U a=active&~S;a;a&=a-1){int v=__builtin_ctz(a);if(!(S&in[v])){good=false;break;}}
  if(good){states.push_back(S);alive.insert(S);}
 }
 std::vector<size_t> counts{states.size()};
 while(!states.empty()){
  std::vector<U> keep; keep.reserve(states.size());
  for(U S:states){bool good=true;
   for(U a=active&~S;a;a&=a-1){int v=__builtin_ctz(a);U vb=1u<<v;bool response=false;
    for(U p=S&in[v];p;p&=p-1){U pb=p&-p;if(alive.has((S^pb)|vb)){response=true;break;}}
    if(!response){good=false;break;}
   }
   if(good)keep.push_back(S);
  }
  if(keep.size()==states.size())break;
  // Synchronous iteration, rebuild bitset from scratch.
  alive=Bits();for(U S:keep)alive.insert(S);
  states.swap(keep);counts.push_back(states.size());
 }
 printf("active=%08x g=%d:",active,g);for(auto c:counts)printf(" %zu",c);puts("");fflush(stdout);
 return counts;
}
int main(){graph();
 assert((solve(full,5)==std::vector<size_t>{48087,19656,0}));
 assert((solve(full^1u,5)==std::vector<size_t>{40313,18200,26,0}));
 assert((solve(full^3u,5)==std::vector<size_t>{33480,16566,246,0}));
 for(int z=2;z<27;++z){auto c=solve(full^3u^(1u<<z),5);assert(c.back()==0);}
 assert((solve(full,6)==std::vector<size_t>{250029,235287,234234,231075,223704,203697,134550,14040,0}));
 assert((solve(full,7)==std::vector<size_t>{841698,839241}));
 puts("PASS");
}
