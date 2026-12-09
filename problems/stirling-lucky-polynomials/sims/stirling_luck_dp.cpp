#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
// Exact forward recurrence on ternary prefix counts. n<=16 fits uint64_t.
int main(int argc,char**argv){
 int n=argc>1?stoi(argv[1]):12; if(n<1||n>16)return 1;
 vector<uint32_t> pow3(n+1,1);for(int i=1;i<=n;++i)pow3[i]=pow3[i-1]*3;
 const int K=n+1; uint32_t N=pow3[n];
 vector<uint64_t> dp(size_t(N)*K);dp[0]=1;
 array<int,16> dig,freeSlot;
 int nextReport=1;
 for(uint32_t state=0;state<N;++state){
  uint32_t u=state;int maxOpen=-1,carry=0,opened=0;
  for(int j=0;j<n;++j){int x=u%3;u/=3;dig[j]=x;freeSlot[j]=(carry+x==0);carry=max(0,carry+x-1);if(x==1)maxOpen=j;opened+=(x>0);}
  uint64_t *src=&dp[size_t(state)*K];
  if(nextReport<=n && state==pow3[nextReport]-1){cout<<nextReport;for(int k=0;k<=nextReport;++k)cout<<' '<<src[k];cout<<'\n'<<flush;++nextReport;}
  if(maxOpen>=0){uint64_t*dst=&dp[size_t(state+pow3[maxOpen])*K];for(int k=0;k<=opened;++k)dst[k]+=src[k];}
  for(int j=maxOpen+1;j<n;++j)if(dig[j]==0){int shift=freeSlot[j];uint64_t *dst=&dp[size_t(state+pow3[j])*K];for(int k=0;k<=opened;++k)dst[k+shift]+=src[k];}
 }
}
