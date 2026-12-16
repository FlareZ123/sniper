// Agent 14, 2026-11-30. Exact Q6 set-cover search, no solver needed.
// g++ -O3 -std=c++17 q6-exact-agent14.cpp -o /tmp/q6 && /tmp/q6
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <array>
using U=uint64_t;
std::vector<U> req;
long long nodes=0;
int pc(U x){return __builtin_popcountll(x);}
U ball(int x){U b=1ULL<<x;for(int j=0;j<6;j++)b|=1ULL<<(x^(1<<j));return b;}
bool dfs(U C,U avail,int k){
 ++nodes;
 std::array<U,256> rem{};int nr=0,best=65;U split=0;
 for(U r:req){
   if(r&C)continue;
   U s=r&avail;int p=pc(s);
   if(!p)return false;
   if(p<best){best=p;split=s;}
   rem[nr++]=s;
 }
 if(!nr){printf("FOUND %llx\n",(unsigned long long)C);return true;}
 if(!k)return false;
 // Each pairwise disjoint remaining requirement needs a different point.
 std::sort(rem.begin(),rem.begin()+nr,[](U a,U b){return pc(a)<pc(b);});
 U used=0;int lb=0;
 for(int i=0;i<nr;i++){
   if(!(used&rem[i])){used|=rem[i];if(++lb>k)return false;}
 }
 // Each of the remaining k points satisfies at most maxcov requirements.
 int cov[64]={};int maxcov=0;
 for(int i=0;i<nr;i++)
   for(U x=rem[i];x;x&=x-1){
     int j=__builtin_ctzll(x);maxcov=std::max(maxcov,++cov[j]);
   }
 if(nr>k*maxcov)return false;
 // Branch on the first selected point of an unmet requirement.
 // Excluding earlier candidates partitions all possible completions.
 while(split){
   int j=-1;
   for(U x=split;x;x&=x-1){
     int z=__builtin_ctzll(x);if(j<0||cov[z]>cov[j])j=z;
   }
   U b=1ULL<<j;split^=b;avail^=b;
   if(dfs(C|b,avail,k-1))return true;
 }
 return false;
}
int main(){
 for(int x=0;x<64;x++){
   req.push_back(ball(x));
   for(int j=0;j<6;j++)if(!(x&(1<<j)))req.push_back(ball(x)^ball(x^(1<<j)));
 }
 assert(req.size()==256);
 U c=(1ULL<<0)|(1ULL<<1)|(1ULL<<2);
 bool ok=dfs(c,~c,10);
 printf("k<=13: %s, nodes=%lld\n",ok?"YES":"NO",nodes);
 U witness=0;
 for(int j:{0,4,15,23,26,29,31,33,35,36,41,49,58,62})witness|=1ULL<<j;
 assert(pc(witness)==14);
 for(U r:req)assert(witness&r);
 puts("14-word witness verified");
 return ok;
}
