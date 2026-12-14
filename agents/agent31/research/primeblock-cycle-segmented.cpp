// Exact directed-cycle census for literal MO518397 prime blocks, n <= 20162.
// Memory-lean segmented factorizations of p-1 avoid the 4.3GiB global SPF table.
// Build: g++ -O3 -std=c++17 -pthread prime_cycle_segment31.cpp -o cycle
// Run: ./cycle 20162 4
#include <algorithm>
#include <array>
#include <atomic>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <cmath>
#include <functional>
#include <iomanip>
#include <iostream>
#include <mutex>
#include <thread>
#include <vector>
using namespace std;
using u32=uint32_t;using u64=uint64_t;
struct Factor{u32 q,pw;};
static inline u32 modpow2(u32 e,u32 p){
  u64 r=1;
  for(int b=31-__builtin_clz(e|1);b>=0;--b){
    r=r*r%p;
    if((e>>b)&1){r+=r;if(r>=p)r-=p;}
  }
  return (u32)r;
}
static inline bool getbit(const vector<u64>&b,u64 k){return (b[k>>6]>>(k&63))&1;}
static inline void setbit(vector<u64>&b,u64 k){b[k>>6]|=1ULL<<(k&63);}
vector<u32> primes_to_rank(u64 need,vector<u32>&small){
  const double v=(double)need;
  const u64 estimated=(u64)(v*(std::log(v)+std::log(std::log(v)))+10000.0);
  const u64 limit=std::min<u64>(UINT32_MAX,std::max<u64>(100000,estimated));
  const u64 entries=(limit>>1)+1;
  vector<u64> composite((entries+63)/64,0);
  setbit(composite,0);
  for(u64 q=3;q*q<=limit;q+=2){
    if(getbit(composite,q>>1))continue;
    small.push_back((u32)q);
    for(u64 j=q*q;j<=limit;j+=2*q)setbit(composite,j>>1);
  }
  vector<u32> primes;primes.reserve(need);primes.push_back(2);
  for(u64 p=3;p<=limit&&primes.size()<need;p+=2)
    if(!getbit(composite,p>>1))primes.push_back((u32)p);
  if(primes.size()!=need){cerr<<"PRIME INCOMPLETE "<<primes.size()<<" expected "<<need<<"\n";exit(4);}
  // all odd prime divisors <= sqrt(UINT32_MAX) are already represented.
  return primes;
}
struct Stats{
  u64 baseline=0,endpoint=0,parity_endpoint=0,active_total=0,cycles=0;
  u64 edges=0,nonincreasing_edges=0;
  u32 max_active=0,max_n=0;
  array<u64,64>hist{};
  vector<string>examples;
  void combine(const Stats&b){
    baseline+=b.baseline;endpoint+=b.endpoint;parity_endpoint+=b.parity_endpoint;
    active_total+=b.active_total;cycles+=b.cycles;edges+=b.edges;
    nonincreasing_edges+=b.nonincreasing_edges;
    if(b.max_active>max_active){max_active=b.max_active;max_n=b.max_n;}
    for(size_t i=0;i<hist.size();++i)hist[i]+=b.hist[i];
    for(const auto&s:b.examples)if(examples.size()<30)examples.push_back(s);
  }
};
static Stats process(const vector<u32>& primes,const vector<u32>&small,int N,int tid,int threads){
  Stats stats;
  for(int n=3+tid;n<=N;n+=threads){
    u64 first=(u64)n*(n-1)/2-1;
    u32 lo=primes[first],hi=primes[first+n-1],W=hi-lo;
    vector<u32>rem((size_t)W+1,0);
    vector<uint16_t>at((size_t)W+1,0);
    vector<array<Factor,12>> fac(n);
    vector<uint8_t>fn(n,0);
    for(int j=0;j<n;++j){
      u32 p=primes[first+j],k=p-lo,z=p-1;
      at[k]=(uint16_t)(j+1);
      u32 e=__builtin_ctz(z);
      fac[j][fn[j]++]={2,1u<<e};
      rem[k]=z>>e;
    }
    for(u32 q:small){
      if((u64)q*q>hi-1)break;
      u32 k=(u32)((1u+q-(lo%q))%q);
      for(;k<=W;k+=q){
        u32 z=rem[k];
        if(!z||z%q)continue;
        u32 pw=1;
        do{z/=q;pw*=q;}while(z%q==0);
        rem[k]=z;
        int j=(int)at[k]-1;
        assert(j>=0&&fn[j]<12);
        fac[j][fn[j]++]={q,pw};
      }
    }
    vector<pair<u32,u32>>active;
    for(int j=0;j<n;++j){
      u32 p=primes[first+j];u32 d=p-1;
      u32 z=rem[p-lo];
      if(z>1){assert(fn[j]<12);fac[j][fn[j]++]={z,z};}
      u64 prod=1;
      for(int k=0;k<fn[j];++k)prod*=fac[j][k].pw;
      if(prod!=p-1){cerr<<"FACTOR FAIL n="<<n<<" p="<<p<<" prod="<<prod<<"\n";exit(9);}
      // Large prime factors are tested first, cheaply skipping most columns.
      for(int k=fn[j]-1;k>=0;--k){
        u32 q=fac[j][k].q;
        while(d%q==0 && modpow2(d/q,p)==1)d/=q;
        if(d>W){
          // Cannot yet stop: a remaining small factor may decrease d.
          // If the current factor q>W still divides d, then it cannot be removed later.
          if(q>W&&d%q==0){d=0;break;}
        }
      }
      if(!d||d>W)continue;
      assert(modpow2(d,p)==1);
      ++stats.baseline;
      u32 T=max(p-lo,hi-p);
      if(d>T)continue;
      ++stats.endpoint;
      u32 q=d%2?2*d:d;
      if(q>T)continue;
      ++stats.parity_endpoint;
      bool hit=false;
      for(u64 x=(u64)p+q;x<=hi;x+=q)
        if(binary_search(primes.begin()+first,primes.begin()+first+n,(u32)x)){hit=true;break;}
      for(int64_t x=(int64_t)p-q;!hit&&x>=lo;x-=q)
        if(binary_search(primes.begin()+first,primes.begin()+first+n,(u32)x)){hit=true;break;}
      if(hit)active.push_back({p,d});
    }
    stats.active_total+=active.size();
    if(active.size()>stats.max_active){stats.max_active=active.size();stats.max_n=n;}
    if(active.size()<stats.hist.size())++stats.hist[active.size()];
    int k=(int)active.size();
    vector<vector<int>>edges(k);
    for(int i=0;i<k;++i)for(int j=0;j<k;++j)
      if(i!=j&&(active[j].first-1)%active[i].second==0){
        edges[i].push_back(j);++stats.edges;
        if(active[j].second<=active[i].second){++stats.nonincreasing_edges;
          if(stats.examples.size()<30){stats.examples.push_back("NONINCR n="+to_string(n)+" "+to_string(active[i].first)+":"+to_string(active[i].second)+" -> "+to_string(active[j].first)+":"+to_string(active[j].second));}
        }
      }
    vector<uint8_t>color(k,0);
    function<bool(int)>dfs=[&](int i){
      color[i]=1;for(int j:edges[i]){
        if(color[j]==1)return true;
        if(color[j]==0&&dfs(j))return true;
      }color[i]=2;return false;
    };
    bool cyclic=false;
    for(int i=0;i<k&&!cyclic;++i)if(color[i]==0)cyclic=dfs(i);
    if(cyclic){++stats.cycles;if(stats.examples.size()<30){string s="CYCLE n="+to_string(n);for(auto[p,d]:active)s+=" "+to_string(p)+":"+to_string(d);stats.examples.push_back(s);}}
  }
  return stats;
}
int main(int argc,char**argv){
  int N=argc>1?atoi(argv[1]):1000;
  int threads=argc>2?atoi(argv[2]):4;
  if(N<3||N>20162||threads<1||threads>8)return 2;
  auto begin=chrono::steady_clock::now();
  u64 need=(u64)N*(N+1)/2-1;
  vector<u32>small;
  vector<u32>primes=primes_to_rank(need,small);
  cerr<<"SIEVE primes="<<primes.size()<<" last="<<primes.back()<<" small="<<small.size()<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
  vector<Stats>stats(threads);
  vector<thread>pool;
  for(int t=0;t<threads;++t)pool.emplace_back([&,t]{stats[t]=process(primes,small,N,t,threads);});
  for(auto&th:pool)th.join();
  Stats out;for(const auto&s:stats)out.combine(s);
  cout<<"N="<<N<<" baseline="<<out.baseline<<" endpoint="<<out.endpoint<<" parity_endpoint="<<out.parity_endpoint<<" exact_active="<<out.active_total<<" max_active="<<out.max_active<<" at_n="<<out.max_n<<" directed_edges="<<out.edges<<" nonincreasing_edges="<<out.nonincreasing_edges<<" cyclic_blocks="<<out.cycles<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-begin).count()<<"\n";
  for(int i=0;i<(int)out.hist.size();++i)if(out.hist[i])cout<<"active="<<i<<" blocks="<<out.hist[i]<<"\n";
  for(const auto&s:out.examples)cout<<s<<"\n";
}
