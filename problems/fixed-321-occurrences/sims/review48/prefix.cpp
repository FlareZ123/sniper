#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <chrono>
#include <unordered_map>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using Int=boost::multiprecision::uint128_t;
// counts n<=32 for r<=8 below 2^128 (32! < 2^128).
constexpr int R=8,B=R+2;
using Counts=array<int,B>;
struct Hash { size_t operator()(uint64_t x)const {x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);} };
// Pack histogram digits (six bits) and residual budget (four bits).
unordered_map<uint64_t,Int,Hash> memo;
Int f(Counts c,int m,int r){
 if(m==0)return r==0;
 // cap all positive counts above residual budget, indistinguishable as middle labels.
 for(int j=r+2;j<B;j++){c[r+1]+=c[j];c[j]=0;}
 uint64_t key=r;for(int j=0;j<B;j++)key=(key<<6)|c[j];
 auto it=memo.find(key);if(it!=memo.end())return it->second;
 Int ans=0;
 int greater=m;
 for(int j=0;j<=r+1;j++){
   int count=c[j];greater-=count;
   if(!count)continue;
   // choose a label whose number of larger elements in same bin equals k.
   int maxk=j?min(count-1,r/j-greater):count-1;
   for(int k=0;k<=maxk;k++){
      int cost=j*(greater+k);int rem=r-cost;
      Counts d={};
      for(int l=0;l<j;l++)d[min(l,rem+1)]+=c[l];
      d[min(j,rem+1)]+=count-1-k;
      d[min(j+1,rem+1)]+=k;
      for(int l=j+1;l<=r+1;l++)d[min(l+1,rem+1)]+=c[l];
      ans+=f(d,m-1,rem);
   }
 }
 memo.emplace(key,ans);return ans;
}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):25;int r=argc>2?atoi(argv[2]):8;
 if(maxn>32||r<0||r>8)return 1;
 memo.reserve(1000000);auto t0=chrono::steady_clock::now();
 for(int n=0;n<=maxn;n++){Counts c={};c[0]=n;auto a=f(c,n,r); printf("%d %d %s states=%zu elapsed=%.3f\n",n,r,a.str().c_str(),memo.size(),chrono::duration<double>(chrono::steady_clock::now()-t0).count());fflush(stdout);}
}
