// Exact all-equal three-extra certificate on 10^6 < p < 10^8.
// Complements the standard-library Python small-prime checker and analytic tail.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using u32=uint32_t;using u64=uint64_t;
static u32 powmod(u32 a,u32 n,u32 q){u64 b=a,r=1;while(n){if(n&1)r=r*b%q;b=b*b%q;n>>=1;}return (u32)r;}
static vector<pair<u32,int>> factor(u32 n,const vector<u32>& spf){vector<pair<u32,int>> f;while(n>1){u32 q=spf[n];assert(q>=2&&n%q==0);int e=0;do{n/=q;e++;}while(n%q==0);f.emplace_back(q,e);}return f;}
static u32 order3(u32 q,const vector<u32>&spf){assert(q!=3);u32 d=q-1;for(auto [l,e]:factor(q-1,spf))while(d%l==0&&powmod(3,d/l,q)==1)d/=l;assert(powmod(3,d,q)==1);return d;}
static int ceil_log2(u64 a){assert(a>0);return a==1?0:64-__builtin_clzll(a-1);}
static u64 primary_order(u32 m,u32 q){u32 r=m/2;u64 a=1;while(m){m/=q;r/=q;assert(m>=2*r&&m<=2*r+1);if(m!=2*r)a*=q;}return a;}
int main(int argc,char**argv){
 const u32 cutoff=argc>1?(u32)stoul(argv[1]):100000000;
 const u32 low=argc>2?(u32)stoul(argv[2]):1000000;
 assert(cutoff<=100000000&&cutoff>=low&&low>=1000);
 const u32 N=cutoff+3,none=UINT32_MAX;
 vector<u32>spf(N+1),primes;primes.reserve(N/15);
 for(u32 i=2;i<=N;i++){
  if(!spf[i]){spf[i]=i;primes.push_back(i);}
  for(u32 q:primes){if(q>spf[i]||u64(i)*q>N)break;spf[i*q]=q;}
 }
 cerr<<"sieve primes "<<primes.size()<<"\n";
 vector<u32>ord(primes.size()),next(primes.size(),none),head(N+1,none);
 for(size_t i=primes.size();i-->0;){u32 q=primes[i];if(q==3)continue;u32 d=order3(q,spf);ord[i]=d;next[i]=head[d];head[d]=(u32)i;}
 cerr<<"orders computed\n";
 u64 cnt=0,maxbits=0,maxratio=0,fail=0;u32 maxp=0;vector<u32>ds;ds.reserve(1024);
 for(size_t i=0;i<primes.size();i++){
  u32 p=primes[i];if(p<=low)continue;if(p>=cutoff)break;
  u32 n=ord[i],L=n%2?n:n/2,m=p+3,h=(p-1)/2;
  bool plus=n%2;assert(powmod(3,L,p)==(plus?1:p-1));
  ds.clear();ds.push_back(1);
  for(auto [q,e]:factor(n,spf)){size_t len=ds.size();u32 a=1;for(int z=1;z<=e;z++){a*=q;for(size_t j=0;j<len;j++)ds.push_back(ds[j]*a);}}
  u64 bits=ceil_log2(p); // p*B <= 2^bits; strict when p is odd.
  for(u32 d:ds){
   bool ok=plus?L%d==0:(d%2==0&&L%d==d/2);
   for(u32 j=head[d];j!=none;j=next[j]){
    u32 q=primes[j];if(q>m)break;if(q==p||(q!=2&&!ok))continue;
    u64 a=primary_order(m,q);assert(a<=m);bits+=ceil_log2(a);
   }
  }
  cnt++;maxbits=max(maxbits,bits);if(1000000*bits/h>maxratio){maxratio=1000000*bits/h;maxp=p;}
  if(bits>h){cerr<<"FAIL "<<p<<" "<<bits<<" "<<h<<"\n";fail++;}
 }
 cout<<"range "<<low<<" < p < "<<cutoff<<"; primes "<<cnt<<"; failures "<<fail<<"; max upper exponent "<<maxbits<<"; max floor(10^6 bits/h) "<<maxratio<<" at "<<maxp<<"\n";
 assert(fail==0);
}
