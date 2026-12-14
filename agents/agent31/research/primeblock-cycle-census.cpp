// Exact directed-cycle census for literal MO 518397 prime blocks.
// Build: g++ -O3 -std=c++17 primeblock-cycle-census.cpp -o cycle
// Run: ./cycle 7000 500000000
#include <algorithm>
#include <chrono>
#include <cstdint>
#include <functional>
#include <iostream>
#include <vector>
using namespace std;
using u32=uint32_t;using u64=uint64_t;
static inline u32 pow2(u32 e,u32 p){
  u64 r=1;
  for(int b=31-__builtin_clz(e|1);b>=0;--b){
    r=r*r%p;
    if((e>>b)&1){r+=r;if(r>=p)r-=p;}
  }
  return (u32)r;
}
struct Factor{u32 q,pw;};
// 0 iff order exceeds W; otherwise exact order, with complete SPF factorization.
static u32 bounded_order(u32 p,u32 W,const vector<uint16_t>& spf){
  u32 D=p-1,x=D,known=1;
  Factor fac[16];int nf=0;
  unsigned e2=__builtin_ctz(x);
  fac[nf++]={2,1u<<e2};x>>=e2;
  while(x>1){
    u32 q=spf[x>>1];if(!q)q=x;
    u32 pw=1;do{x/=q;pw*=q;}while(x%q==0);
    fac[nf++]={q,pw};
  }
  for(int j=nf-1;j>=0;--j){
    u32 q=fac[j].q,pw=fac[j].pw;
    if(q>W){
      u32 d=D/pw;
      if(pow2(d,p)!=1)return 0;
      D=d;continue;
    }
    while(pw>1 && pow2(D/q,p)==1){D/=q;pw/=q;}
    known*=pw;
    if(known>W)return 0;
  }
  return D<=W?D:0;
}
int main(int argc,char**argv){
  int N=argc>1?atoi(argv[1]):7000;
  u32 limit=argc>2?stoul(argv[2]):500000000;
  if(N<3||N>20162||limit<100||limit>4294967295ULL)return 2;
  auto t0=chrono::steady_clock::now();
  vector<uint16_t> spf(limit/2+1,0);
  for(u64 q=3;q*q<=limit/2;q+=2)
    if(!spf[q>>1])
      for(u64 x=q*q;x<=limit/2;x+=2*q)
        if(!spf[x>>1])spf[x>>1]=q;
  vector<bool> composite(limit/2+1,false);
  composite[0]=true;
  for(u64 q=3;q*q<=limit;q+=2)
    if(!composite[q>>1])
      for(u64 x=q*q;x<=limit;x+=2*q)composite[x>>1]=true;
  u64 need=(u64)N*(N+1)/2-1;
  vector<u32> primes;primes.reserve(need);primes.push_back(2);
  for(u64 p=3;p<=limit && primes.size()<need;p+=2)
    if(!composite[p>>1])primes.push_back((u32)p);
  if(primes.size()!=need){
    cerr<<"INCOMPLETE PRIME TABLE "<<primes.size()<<" < "<<need<<"\n";
    return 3;
  }
  vector<bool>().swap(composite);
  u64 baseline=0,endpoint=0,parity_endpoint=0,active_total=0,cycles=0;
  u32 max_active=0;vector<int> distribution(32,0);
  for(int n=3;n<=N;++n){
    u64 a=(u64)n*(n-1)/2-1;
    u32 lo=primes[a],hi=primes[a+n-1],W=hi-lo;
    vector<pair<u32,u32>> active;
    for(int j=0;j<n;++j){
      u32 p=primes[a+j],d=bounded_order(p,W,spf);
      if(!d)continue;
      ++baseline;
      u32 T=max(p-lo,hi-p);
      if(d<=T)++endpoint;
      u32 q=d%2?2*d:d;
      if(q>T)continue;
      ++parity_endpoint;
      bool hit=false;
      for(u64 x=(u64)p+q;x<=hi;x+=q)
        if(binary_search(primes.begin()+a,primes.begin()+a+n,(u32)x)){hit=true;break;}
      for(int64_t x=(int64_t)p-q;!hit&&x>=lo;x-=q)
        if(binary_search(primes.begin()+a,primes.begin()+a+n,(u32)x)){hit=true;break;}
      if(hit)active.push_back({p,d});
    }
    active_total+=active.size();
    max_active=max(max_active,(u32)active.size());
    if(active.size()<distribution.size())distribution[active.size()]++;
    int k=(int)active.size();
    vector<vector<int>> edges(k);
    for(int i=0;i<k;++i)
      for(int j=0;j<k;++j)
        if(i!=j&&(active[j].first-1)%active[i].second==0)edges[i].push_back(j);
    vector<int> color(k,0);
    function<bool(int)>dfs=[&](int i){
      color[i]=1;
      for(int j:edges[i]){
        if(color[j]==1)return true;
        if(color[j]==0&&dfs(j))return true;
      }
      color[i]=2;return false;
    };
    bool cyclic=false;
    for(int i=0;i<k&&!cyclic;++i)if(color[i]==0)cyclic=dfs(i);
    if(cyclic){
      ++cycles;
      cout<<"CYCLE n="<<n<<" low=";
      for(auto [p,d]:active)cout<<p<<":"<<d<<",";
      cout<<"\n";
    }
  }
  cerr<<"N="<<N<<" baseline="<<baseline<<" endpoint="<<endpoint
      <<" parity_endpoint="<<parity_endpoint<<" exact_active="<<active_total
      <<" max_active="<<max_active<<" cyclic_blocks="<<cycles
      <<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";
  for(int k=0;k<(int)distribution.size();++k)if(distribution[k])
    cerr<<"active="<<k<<" blocks="<<distribution[k]<<"\n";
  return 0;
}
