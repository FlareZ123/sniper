// Exact maximum coverage tests for Q6: no 10 balls cover 59; no 11 cover 63.
// g++ -O3 -std=c++17 q6-coverage-agent14.cpp -o /tmp/cover6 && /tmp/cover6
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
using U=uint64_t;
U B[64];long long nodes=0;
int pc(U x){return __builtin_popcountll(x);}
bool dfs(U uncovered,U avail,int k,int h){
 ++nodes;
 int m=pc(uncovered);
 if(m<=h)return true;
 if(!k)return false;
 U r=0;int best=65;
 for(U x=uncovered;x;x&=x-1){
   int j=__builtin_ctzll(x);U s=B[j]&avail;int p=pc(s);
   if(!p){if(!h)return false;return dfs(uncovered^(1ULL<<j),avail,k,h-1);}
   if(p<best){best=p;r=1ULL<<j;}
 }
 int cnt[8]={};
 for(U x=avail;x;x&=x-1)cnt[pc(B[__builtin_ctzll(x)]&uncovered)]++;
 int sum=0,budget=k;
 for(int i=7;i>0;i--){int t=std::min(budget,cnt[i]);sum+=t*i;budget-=t;}
 if(sum+h<m)return false;
 std::array<U,64> rem{};int nr=0;
 for(U x=uncovered;x;x&=x-1)rem[nr++]=B[__builtin_ctzll(x)]&avail;
 std::sort(rem.begin(),rem.begin()+nr,[](U a,U b){return pc(a)<pc(b);});
 U used=0;int lb=0;
 for(int i=0;i<nr;i++)if(!(used&rem[i])){used|=rem[i];if(++lb>k+h)return false;}
 U split=B[__builtin_ctzll(r)]&avail;
 while(split){
   int j=-1;
   for(U x=split;x;x&=x-1){int z=__builtin_ctzll(x);if(j<0||pc(B[z]&uncovered)>pc(B[j]&uncovered))j=z;}
   U b=1ULL<<j;split^=b;avail^=b;
   if(dfs(uncovered&~B[j],avail,k-1,h))return true;
 }
 return h && dfs(uncovered^r,avail,k,h-1);
}
int main(){
 for(int j=0;j<64;j++){B[j]=1ULL<<j;for(int i=0;i<6;i++)B[j]|=1ULL<<(j^(1<<i));}
 for(int k:{10,11}){
   int h=k==10?5:1;nodes=0;bool ok=dfs(~B[0],~1ULL,k-1,h);
   printf("%d balls cover at least %d: %s, nodes=%lld\n",k,64-h,ok?"YES":"NO",nodes);
   assert(!ok);
 }
}
