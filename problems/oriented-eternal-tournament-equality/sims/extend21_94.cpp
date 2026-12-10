#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
using U=uint32_t;
constexpr unsigned n=22;
constexpr U full=(1u<<n)-1;
std::array<U,n> in;
struct Bits { std::vector<uint64_t> data; Bits():data(size_t(1u<<n)/64){} bool has(U m)const{return data[m>>6]>>(m&63)&1;} void insert(U m){data[m>>6]|=1ull<<(m&63);} };
std::vector<U> configs(U V,int g){
 std::vector<U> out; U S=(1u<<g)-1;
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
  alive=Bits();for(U S:keep)alive.insert(S);
  states.swap(keep);counts.push_back(states.size());
 }
 return counts;
}
std::vector<std::pair<U,U>> forbidden;
void tt5(U avail,U selected, std::vector<unsigned>& seq){
 if(seq.size()==5){
  // M bits denote arcs from old vertex to new. Any prefix in the transitive
  // source-to-sink order allows insertion of new vertex in a TT6.
  U prefix=0;for(int k=0;k<=5;++k){forbidden.emplace_back(selected,prefix);if(k<5)prefix|=1u<<seq[k];}return;
 }
 for(U v=avail;v;v&=v-1){unsigned x=__builtin_ctz(v);U b=1u<<x;seq.push_back(x);tt5(avail&~in[x]&~b,selected|b,seq);seq.pop_back();}
}
bool containsTT(U avail,int k){
 if(!k)return true;if(__builtin_popcount(avail)<k)return false;
 for(U v=avail;v;v&=v-1){unsigned x=__builtin_ctz(v);U b=1u<<x;if(containsTT(avail&~in[x]&~b,k-1))return true;}return false;
}
void graph(U dm){in.fill(0);for(unsigned a=0;a<21;++a)for(unsigned b=0;b<21;++b)if(dm&(1u<<((b+21-a)%21)))in[b]|=1u<<a;}
std::vector<U> extend(U dm,bool verbose){
 graph(dm);U active=(1u<<21)-1;if(containsTT(active,6))return {};
 auto c=solve(active,5);if(c.back()==0)return {};
 forbidden.clear();std::vector<unsigned> seq;tt5(active,0,seq);
 // Sort clauses by support/pattern, and put diverse early clauses to cheaply reject masks.
 std::vector<U> ext;
 for(U mask=0;mask<=active;++mask){bool good=true;for(auto [S,F]:forbidden)if((mask&S)==F){good=false;break;}if(!good)continue;ext.push_back(mask);}
 printf("dm=%08x winning=%zu TT5=%zu extensions=%zu\n",dm,c.back(),forbidden.size()/6,ext.size());fflush(stdout);
 for(U m:ext){graph(dm);in[21]=m;for(unsigned x=0;x<21;++x)if(!(m&(1u<<x)))in[x]|=1u<<21;
  assert(!containsTT(full,6));auto result=solve(full,5);if(verbose||result.back()){
   printf("extension %08x:",m);for(auto z:result)printf(" %zu",z);puts("");fflush(stdout);
  }if(result.back()){printf("FOUND dm=%08x m=%08x\n",dm,m);return {m};}
 }
 return {};
}
int main(){U dm=72158; if(!extend(dm,true).empty())return 0;
 // All 2^10 possible cyclic tournaments of order 21. Identify isomorphic
 // choices under inversion by units of Z/21 and skip duplicates.
 std::vector<bool> seen(1u<<21);
 for(unsigned pat=0;pat<(1u<<10);++pat){U d=0;for(unsigned j=1;j<=10;++j)d|=1u<<((pat&(1u<<(j-1)))?j:21-j);if(seen[d])continue;
  for(unsigned a:{1u,2u,4u,5u,8u,10u,11u,13u,16u,17u,19u,20u}){U dd=0;for(unsigned j=1;j<21;++j)if(d&(1u<<j))dd|=1u<<(a*j%21);seen[dd]=true;}
  if(d==dm)continue;if(!extend(d,false).empty())return 0;
 }
 puts("No winning extension of a winning cyclic order-21 tournament.");
}
