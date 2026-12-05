// Independent restricted event replay for the one-constrained-endpoint stratum.
// g++ -std=c++17 -O3 one-endpoint-critic.cpp -o check && ./check 8
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_map>
using U=uint64_t;
int k; U full;
std::array<std::array<U,10>,10>bit{};
std::array<U,10>erase{};
std::unordered_map<U,U> memo;
// seen holds pair bits (a,b), both open, for a larger b already emitted in a's span.
// Exactly one constrained opening allowed; no constrained closing. All ordinary
// closing events pop the minimum open letter, and each marker consumes one credit.
U count(U unused,U open,U seen,int markers,bool anomaly){
 if(!open)return unused==0 && markers==k-1 && anomaly;
 U key=seen | (unused<<36) | (open<<45) | (U(markers)<<54) | (U(anomaly)<<58);
 auto it=memo.find(key);if(it!=memo.end())return it->second;
 int x=__builtin_ctzll(open);
 U ans=count(unused,open^(1ULL<<x),seen&~erase[x],markers,anomaly);
 for(int y=0;y<k;y++)if((unused>>y&1)&&y<x)
  ans+=count(unused^(1ULL<<y),open|(1ULL<<y),seen,markers,anomaly);
 for(int y=x+1;y<k;y++)if(((open|unused)>>y&1)){
  U add=0;for(int a=0;a<y;a++)if(open>>a&1)add|=bit[a][y];
  if(add&seen)continue;
  if((unused>>y&1)&&!anomaly)
   ans+=count(unused^(1ULL<<y),open|(1ULL<<y),seen|add,markers,true);
  if((open>>y&1)&&markers<k-1)ans+=count(unused,open,seen|add,markers+1,anomaly);
 }
 return memo.emplace(key,ans).first->second;
}
int main(int argc,char**argv){
 int maxk=argc>1?atoi(argv[1]):8;if(maxk<1||maxk>8)return 2;
 const U expected[]={0,0,0,2,62,2016,75384,3252192,160182000};
 for(k=1;k<=maxk;k++){
  memo.clear();bit={};erase={};int b=0;
  for(int a=0;a<k;a++)for(int y=a+1;y<k;y++){
   bit[a][y]=1ULL<<b++;erase[a]|=bit[a][y];erase[y]|=bit[a][y];
  }
  full=(1ULL<<k)-1;
  U v=count(full^(1ULL<<(k-1)),1ULL<<(k-1),0,0,false);
  std::cout<<k<<" "<<2*v<<" "<<memo.size()<<std::endl;
  if(2*v!=expected[k])return 1;
 }
}
