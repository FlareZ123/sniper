#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using u64=uint64_t;
struct Poly { int lo=0; vector<u64> a; };
int main(int argc,char**argv){
 int T=argc>1?atoi(argv[1]):14;
 assert(T>=2 && T<=17);
 u64 fact=1;
 for(int t=1;t<=T;t++){
  fact*=t;
  if(t==1)continue;
  int g=gcd((t+1)*(t+1),4),c=(t+1)*(t+1)/g,d=4/g;
  unsigned all=(1u<<t)-1;
  vector<Poly> dp(all+1);dp[0].a={1};
  for(unsigned mask=1;mask<=all;mask++){
   int j=__builtin_popcount(mask),lo=1000000000,hi=-1;
   for(unsigned v=mask;v;v&=v-1){
    unsigned b=v&-v,old=mask^b;int value=__builtin_ctz(b)+1;
    int shift=c*__builtin_popcount(old&(b-1))+d*j*value;
    auto &p=dp[old];assert(!p.a.empty());
    lo=min(lo,p.lo+shift);hi=max(hi,p.lo+(int)p.a.size()-1+shift);
   }
   auto &p=dp[mask];p.lo=lo;p.a.resize(hi-lo+1);
   for(unsigned v=mask;v;v&=v-1){
    unsigned b=v&-v,old=mask^b;int value=__builtin_ctz(b)+1;
    int shift=c*__builtin_popcount(old&(b-1))+d*j*value;
    auto &q=dp[old];
    for(size_t i=0;i<q.a.size();i++)p.a[q.lo+shift-lo+i]+=q.a[i];
   }
   // Each mask is used by all larger masks with exactly one more bit.
   // Free its predecessor only after its numerically last child is processed.
   for(unsigned v=mask;v;v&=v-1){
    unsigned b=v&-v,old=mask^b;
    unsigned missing=all^old;
    unsigned highest=1u<<(31-__builtin_clz(missing));
    if(b==highest)vector<u64>().swap(dp[old].a);
   }
  }
  auto &p=dp[all]; u64 mx=*max_element(p.a.begin(),p.a.end());
  assert(accumulate(p.a.begin(),p.a.end(),u64(0))==fact);
  u64 den=(u64)(t+2)*(t+1)/2;
  u64 lower=(fact-mx+den-1)/den;
  cout<<"t="<<t<<" total="<<fact<<" maxLevel="<<mx<<" defectBound="<<lower<<" scoreRange="<<p.a.size()<<endl;
 }
}
