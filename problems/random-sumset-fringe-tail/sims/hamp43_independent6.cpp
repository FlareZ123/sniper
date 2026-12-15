// Independent exact anchored histogram: interval branching and binomial moments.
// g++ -O3 -march=native -fopenmp hamp43_independent6.cpp -o hamp43_independent6
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <algorithm>
#include <chrono>
#include <omp.h>
using U=uint64_t;
using H=std::array<U,64>;
static inline U ones(int len){return (U(1)<<len)-1;}
static inline int pop(U x){return __builtin_popcountll(x);}
struct Node {U old,rev,hit;};
struct Count {
 int n,cap; U universe; U choose[9][9]{};
 Count(int n,int cap):n(n),cap(cap),universe(ones(n)){
  for(int j=0;j<=8;j++){choose[j][0]=choose[j][j]=1;for(int k=1;k<j;k++)choose[j][k]=choose[j-1][k-1]+choose[j-1][k];}
 }
 Node include(Node v,int i)const{
  v.hit|=(v.old>>i)|(v.rev>>(n-1-i));
  v.old|=U(1)<<i;v.rev|=U(1)<<(n-1-i);return v;
 }
 void put(H &h,int k,U count)const{if(k<=cap)h[k]+=count;}
 // Count exact cardinalities from binomial moments, not exact event-subset inversion.
 void terminal(H &h,int l,int r,Node v,U pending,int forced)const{
  const int len=r-l+1,t=pop(pending);U forb[8],un[256]={},moment[9]={},hist[9]={};
  U mid=ones(len)<<l;int j=0;while(pending){int d=__builtin_ctzll(pending);pending&=pending-1;forb[j++]=((v.old<<d)|(v.old>>d))&mid;}
  moment[0]=U(1)<<len;
  for(unsigned s=1;s<(1U<<t);s++){
   unsigned low=s&-s;un[s]=un[s^low]|forb[__builtin_ctz(low)];
   moment[__builtin_popcount(s)]+=U(1)<<(len-pop(un[s]));
  }
  for(int k=t;k>=0;k--){U sum=0;for(int j=k+1;j<=t;j++)sum+=choose[j][k]*hist[j];assert(moment[k]>=sum);hist[k]=moment[k]-sum;put(h,forced+k,hist[k]);}
  U total=0;for(int k=0;k<=t;k++)total+=hist[k];assert(total==(U(1)<<len));
 }
 void rec(H &h,int l,int r,Node v)const{
  if(l>r){put(h,pop(universe&~v.hit),1);return;}
  int len=r-l+1;U missing=universe&~v.hit;
  U unresolved=missing&ones(1+std::max(r,n-1-l));
  int forced=pop(missing^unresolved);if(forced>cap)return;
  if(!unresolved){put(h,forced,U(1)<<len);return;}
  if(!(unresolved&ones(len))&&pop(unresolved)<=8){terminal(h,l,r,v,unresolved,forced);return;}
  if(l==r){put(h,pop(missing),1);put(h,pop(universe&~include(v,l).hit),1);return;}
  Node a=include(v,l),b=include(v,r),ab{a.old|b.old,a.rev|b.rev,a.hit|b.hit|(U(1)<<(r-l))};
  rec(h,l+1,r-1,v);rec(h,l+1,r-1,a);rec(h,l+1,r-1,b);rec(h,l+1,r-1,ab);
 }
 H run()const{
  H total{};int shards=getenv("SHARDS")?atoi(getenv("SHARDS")):1, shard=getenv("SHARD")?atoi(getenv("SHARD")):0;assert(shards>=1&&shard>=0&&shard<shards);int s=std::min(6,(n-2)/2);U end=1|(U(1)<<(n-1));
  #pragma omp parallel for schedule(dynamic)
  for(int x=shard;x<(1<<(2*s));x+=shards){
   Node v{end,end,end};for(int i=1;i<=s;i++){
    if((x>>(i-1))&1)v=include(v,i);
    if((x>>(s+i-1))&1)v=include(v,n-1-i);
   }
   if(v.old>v.rev)continue;
   H h{};rec(h,s+1,n-2-s,v);U mult=v.old==v.rev?1:2;
   #pragma omp critical
   for(int k=0;k<=cap;k++)total[k]+=mult*h[k];
  }return total;
 }
};
H brute(int n){H h{};for(U bits=0;bits<(U(1)<<(n-2));bits++){U a=(bits<<1)|1|(U(1)<<(n-1));int k=0;for(int d=1;d<n;d++)if(!(a&(a>>d)))k++;h[k]++;}return h;}
int main(int argc,char**argv){if(argc!=3)return 2;int lo=atoi(argv[1]),hi=atoi(argv[2]);if(lo<2||hi>47||lo>hi)return 2;
 for(int n=lo;n<=hi;n++){
  auto t=std::chrono::steady_clock::now();int cap=n<=36?n-2:3;H h=Count(n,cap).run();if(!getenv("SHARDS")&&n<=20)assert(h==brute(n));if(!getenv("SHARDS")&&n<=36){U s=0;for(int k=0;k<=cap;k++)s+=h[k];assert(s==(U(1)<<(n-2)));}
  printf("%d",n);for(int k=0;k<=cap;k++)printf(" %llu",(unsigned long long)h[k]);puts("");fflush(stdout);fprintf(stderr,"n=%d %.3fs\n",n,std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count());fflush(stderr);
 }
}
