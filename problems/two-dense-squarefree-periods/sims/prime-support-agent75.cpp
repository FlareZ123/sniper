// Exact bounded least-dirty-prime exclusion, Agent75.
#include <cstdio>
#include <numeric>
#include <algorithm>
#include <cstdint>
#include <utility>
using namespace std;
using U=uint64_t;
bool force(U u,unsigned p,unsigned &maxsteps) {
  for(unsigned r=1;r<p;r+=2) {
    if(gcd<U>(r,u)!=1) continue;
    U x=r, start=x;
    unsigned steps=0;
    do {
      for(unsigned k=0;k<4;k++) if((x+k*u)%p==0) {
        maxsteps=max(maxsteps,steps);return true;
      }
      x=(2*x)%u; ++steps;
    }while(x!=start);
  }
  return false;
}
int main() {
  const pair<unsigned,U> cases[]={
    {11,2048},{13,2048},{17,2048},{19,2048},{23,6029312},
    {29,4194304},{31,1048576},{37,1048576},{41,1048576},
    {43,1048576},{47,1048576},{53,1048576},{59,1048576},
    {61,1048576},{67,1048576},{71,1048576},{73,1048576},
    {79,1048576},{83,1048576},{89,2097152},{97,1048576},
    {101,1048576},{103,1048576},{107,1048576},{109,1048576},
    {113,1048576},{127,4194304},{131,1048576},{137,1048576},{139,1048576}
  };
  U total=0,failures=0;
  for(auto [p,B]:cases){
    unsigned steps=0;U count=0,fail=0;
    for(U u=2*p+1;u<=B;u+=2){
      if(u%p==0)continue;
      ++count;
      if(!force(u,p,steps)){++fail;if(fail<=30)printf("FAIL p=%u u=%llu\n",p,(unsigned long long)u);}
    }
    printf("p=%u B=%llu count=%llu fail=%llu maxsteps=%u\n",p,(unsigned long long)B,(unsigned long long)count,(unsigned long long)fail,steps);
    total+=count;failures+=fail;
  }
  printf("TOTAL=%llu FAIL=%llu\n",(unsigned long long)total,(unsigned long long)failures);
  return failures||total!=19390345;
}
