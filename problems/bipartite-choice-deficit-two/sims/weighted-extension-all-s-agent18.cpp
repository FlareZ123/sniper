// Exact deterministic witness, s=11,k=13. C++17, no solver or random search.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;
int main(){
 const int s=11,k=13,n=22,full=(1<<n)-1,deg=10;
 vector<int> F,P,idx(1<<n,-1);
 for(int m=0;m<=full;m++)if(__builtin_popcount((unsigned)m)==k-1)F.push_back(m);
 for(int m=0;m<=full;m++)if(__builtin_popcount((unsigned)m)==k){idx[m]=P.size();P.push_back(m);}
 assert(F.size()==646646&&P.size()==497420);
 vector<int> col(F.size()),links(F.size()*deg);
 vector<uint8_t> counts(P.size()*s,0);
 int M=s*P.size();
 for(size_t i=0;i<F.size();i++){
  int r=0;for(int u=F[i];u;u&=u-1)r+=__builtin_ctz((unsigned)u);
  r%=n;col[i]=min(r,n-1-r);
  int j=0;for(int u=full^F[i];u;u&=u-1){
   int p=idx[F[i]|(u&-u)];assert(p>=0);links[i*deg+j++]=p;
   if(counts[p*s+col[i]]++==0)M--;
  }assert(j==deg);
 }
 assert(M==852720);
 for(size_t i=0;i<F.size();i++){
  int b=col[i],loss=0,gain[s]={};
  for(int j=0;j<deg;j++){
   auto*a=&counts[links[i*deg+j]*s];loss+=a[b]==1;
   for(int c=0;c<s;c++)gain[c]+=a[c]==0;
  }
  int best=b,bg=loss;
  for(int c=0;c<s;c++)if(gain[c]>bg){bg=gain[c];best=c;}
  if(best!=b){
   for(int j=0;j<deg;j++){auto*a=&counts[links[i*deg+j]*s];if(--a[b]==0)M++;if(a[best]++==0)M--;}
   col[i]=best;
  }
 }
 assert(M==803039);
 // Independent recount from literal face labels, not the incremental counts.
 for(size_t i=0;i<F.size();i++)idx[F[i]]=i;
 int literal=0;
 for(int T:P){unsigned seen=0;for(int u=T;u;u&=u-1){int i=idx[T^(u&-u)];assert(i>=0);seen|=1u<<col[i];}literal+=s-__builtin_popcount(seen);}
 assert(literal==803039);
 assert((646646LL*s+literal)*163 < (646646LL+497420)*s*103);
 printf("PASS s=11 k=13: M=%d ratio numerator=%lld denominator=%lld\n",literal,646646LL*s+literal,(646646LL+497420)*s);
}
