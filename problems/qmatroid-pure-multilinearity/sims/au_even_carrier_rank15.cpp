// Exact affine-orbit census for characteristic-two inverse-slope ranks.
// g++ -std=c++17 -O3 au_even_carrier_rank15.cpp -o /tmp/even15
// /tmp/even15 3 3 0x211
// /tmp/even15 4 4 0x1100b
// /tmp/even15 5 4 0x100009
// /tmp/even15 5 5 0x2000009
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <map>
#include <algorithm>
using u32=uint32_t;using u64=uint64_t;
int main(int argc,char**argv){
 assert(argc==4);int h=atoi(argv[1]),d=atoi(argv[2]),m=h*d;
 assert(h>=1 && d>=2 && m<31);
 u32 poly=strtoul(argv[3],nullptr,0),q=1u<<h,Q=1u<<m;
 assert((poly>>m)==1); std::vector<u32> exp(Q-1),log(Q,UINT32_MAX);u32 x=1;
 for(u32 i=0;i<Q-1;i++){if(log[x]!=UINT32_MAX){fprintf(stderr,"not primitive: repeat at %u\n",i);return 1;}exp[i]=x;log[x]=i;x<<=1;if(x&Q)x^=poly;}assert(x==1);
 auto mul=[&](u32 a,u32 b)->u32{return a&&b?exp[(u64(log[a])+log[b])%(Q-1)]:0;};
 auto inv=[&](u32 a)->u32{assert(a);return exp[(Q-1-log[a])%(Q-1)];};
 std::vector<u32> F{0};for(u32 i=0;i<q-1;i++)F.push_back(exp[i*((Q-1)/(q-1))]);
 std::vector<int> primes;for(int p=2;p<=d;p++){bool prime=true;for(int j=2;j*j<=p;j++)if(p%j==0)prime=false;if(prime&&d%p==0)primes.push_back(p);}
 std::vector<uint8_t> visited(Q); std::map<int,u64> hist;std::map<int,u32> first;
 for(u32 a=1;a<Q;a++){
  if(visited[a])continue;
  bool full=true;for(int p:primes){u32 n=1u<<(h*(d/p));if(u64(log[a])*(n-1)%(Q-1)==0){full=false;break;}}if(!full)continue;
  for(u32 b:F)if(b){u32 c=mul(a,b);for(u32 k:F){u32 v=c^k;assert(!visited[v]);visited[v]=1;}}
  u32 piv[32]={};int r=0;for(u32 b:F){u32 y=inv(a^b);while(y){int k=31-__builtin_clz(y);if(piv[k])y^=piv[k];else{piv[k]=y;r++;break;}}}
  hist[r]+=u64(q)*(q-1);if(!first.count(r))first[r]=a;
 }
 u64 tot=0;printf("q=%u d=%d poly=0x%x threshold=%llu\n",q,d,poly,(unsigned long long)(2ull*(Q-1)/(q-1)));for(auto [r,c]:hist){printf("rank=%d elements=%llu affine_orbits=%llu first=0x%x\n",r,(unsigned long long)c,(unsigned long long)(c/(u64(q)*(q-1))),first[r]);tot+=c;}printf("degree_d_total=%llu\n",(unsigned long long)tot);
 if(q==8 && d==3){assert(tot==504 && hist.size()==1 && hist[8]==504);}
 if(q==16 && d==4){assert(tot==65280 && hist.size()==2 && hist[15]==32640 && hist[16]==32640);}
 if(q==32 && d==4){assert(tot==1047552 && hist.size()==1 && hist[20]==1047552);}
 if(q==32 && d==5){assert(tot==33554400 && hist.size()==1 && hist[25]==33554400);}
}
