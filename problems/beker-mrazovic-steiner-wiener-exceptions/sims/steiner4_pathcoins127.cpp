// Exact attainable interval for all submultisets of path cut sizes.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint64_t;
U binom(U n,U k) {
 if(n<k)return 0;
 U b=1;
 for(U i=1;i<=k;++i)b=b*(n-i+1)/i;
 return b;
}
U f(U n,U a) {
 U p=(a-1)*(n-a-1)*(2*n*n-10*n+12-a*(n-a));
 assert(p%12==0);
 U w=p/12;
 assert(w==binom(n,4)-binom(a,4)-binom(n-a,4)-binom(n-1,3));
 return w;
}
U g(U n) { return (n-1)*binom(n-1,3); }
struct Interval {U lo,hi,total;};
Interval solve(U n) {
 assert(4<=n&&n<=200&&n%2==0);
 std::vector<U> weights; U total=0;
 for(U a=2;2*a<=n;++a){
   U w=f(n,a); weights.push_back(w); total+=w;
   if(2*a<n){weights.push_back(w);total+=w;}
 }
 std::vector<U> dp(total/64+1,0); dp[0]=1; U hi=0;
 for(U w:weights){
   U q=w/64,s=w%64,newhi=hi+w;
   // Descending word order: all source bits are still from previous step.
   for(U j=newhi/64+1;j-->q;){
      U z=dp[j-q]<<s;
      if(s && j>q)z|=dp[j-q-1]>>(64-s);
      dp[j]|=z;
   }
   hi=newhi;
 }
 U best=0,bstart=0,run=0,start=0;
 for(U j=0;j<dp.size();++j){
   U z=dp[j];
   if(z==~U(0)){if(run==0)start=64*j;run+=64;}
   else if(z==0){if(run>best){best=run;bstart=start;}run=0;}
   else {
     for(U k=0;k<64;++k){
       if((z>>k)&1){if(run==0)start=64*j+k;++run;}
       else{if(run>best){best=run;bstart=start;}run=0;}
     }
   }
 }
 if(run>best){best=run;bstart=start;}
 assert(best>0 && bstart+best-1<=total);
 return {g(n)+bstart,g(n)+bstart+best-1,total};
}
int main(){
 const U orders[]={30,32,36,44,56,80,120,200};
 const U lo[]={273872,300510,465095,1032308,2656815,10702115,51996350,377078051};
 const U hi[]={341827,550843,1071671,3163632,11347428,72409914,576965893,7681373020ULL};
 for(unsigned i=0;i<8;++i){
   auto r=solve(orders[i]);
   assert(r.lo==lo[i]&&r.hi==hi[i]);
   if(i)assert(r.lo<=hi[i-1]+1&&lo[i-1]<=r.hi+1);
   std::cout<<orders[i]<<" "<<r.lo<<" "<<r.hi<<" "<<r.total<<std::endl;
 }
 assert(5609135051ULL<=hi[7]+1);
}
