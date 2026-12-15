// Exact, parallel odd-only segmented continuation for MO 518397.
// g++ -O3 -march=native -fopenmp -std=c++17 prime_frontier97.cpp -o frontier97
// ./frontier97 END_PRIME PRIOR_BLOCK UPPER_LIMIT ORDER_CAP [CHUNK_ODDS] [THREADS]
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <limits>
#include <queue>
#include <stdexcept>
#include <string>
#include <utility>
#include <vector>
#include <omp.h>
using U=uint64_t;using I=uint32_t;using W=__uint128_t;
struct Montgomery{
 U p, neginv, one;
 explicit Montgomery(U mod):p(mod){
  U inv=1;for(int j=0;j<6;++j)inv*=2-p*inv;
  neginv=0-inv;one=U((W(1)<<64)%p);
 }
 U sq(U x)const{W z=W(x)*x;U y=U(z)*neginv;U t=U((z+W(y)*p)>>64);return t>=p?t-p:t;}
 bool pow2_one(U e)const{
  if(e==0)return true;
  if(e<64&&(U(1)<<e)<p)return false;
  U x=one;int b=63-__builtin_clzll(e);
  for(;b>=0;--b){x=sq(x);if((e>>b)&1){x+=x;if(x>=p)x-=p;}}
  return x==one;
 }
};
struct Factors{std::array<U,16> q;uint8_t n=0;void add(U x){if(n==q.size())throw std::runtime_error("factor buffer overflow");q[n++]=x;}};
struct Result{std::vector<U> primes;std::vector<std::pair<U,U>> active;U tests=0,rejected=0;};
std::vector<I> base_primes(U hi){
 U r=U(sqrtl((long double)hi));while(W(r+1)*(r+1)<=hi)++r;while(W(r)*r>hi)--r;
 if(r>std::numeric_limits<I>::max())throw std::runtime_error("base sieve overflow");
 std::vector<uint8_t> good(r+1,1);good[0]=0;if(r)good[1]=0;std::vector<I> out;
 for(U x=2;x<=r;++x)if(good[x]){out.push_back(I(x));if(x*x<=r)for(U y=x*x;y<=r;y+=x)good[y]=0;}
 return out;
}
Result segment(U lo,U hi,U cap,const std::vector<I>& base){
 // lo and hi odd, inclusive; integers in (0,2^62).
 const size_t len=(hi-lo)/2+1;std::vector<uint8_t> sieve(len,1);
 for(U q:base){if(q==2)continue;if(q*q>hi)break;U x=std::max(q*q,((lo+q-1)/q)*q);if(!(x&1))x+=q;for(;x<=hi;x+=2*q)sieve[(x-lo)/2]=0;}
 Result out;out.primes.reserve(len/8);std::vector<I> index(len,std::numeric_limits<I>::max());
 for(size_t i=0;i<len;++i)if(sieve[i]){U p=lo+2*i;if(p>2){index[i]=I(out.primes.size());out.primes.push_back(p);}}
 const size_t np=out.primes.size();std::vector<U> rem(np);std::vector<Factors> fac(np);
 for(size_t i=0;i<np;++i){U d=out.primes[i]-1;fac[i].add(2);rem[i]=d>>__builtin_ctzll(d);}
 // Every odd prime factor of p-1 is stripped, then any residual is prime.
 for(U q:base){if(q==2)continue;if(q*q>hi-1)break;U j=((lo-1+q-1)/q)*q+1;if(!(j&1))j+=q;
  for(;j<=hi;j+=2*q){I i=index[(j-lo)/2];if(i==std::numeric_limits<I>::max()||rem[i]%q)continue;fac[i].add(q);do{rem[i]/=q;}while(rem[i]%q==0);}
 }
 for(size_t i=0;i<np;++i){U p=out.primes[i];if(rem[i]>1)fac[i].add(rem[i]);U d=p-1,mandatory=1;Montgomery mod(p);bool possible=true;
  // Descending prime factors. A failed strip proves the remaining q-adic
  // part is mandatory in the multiplicative order, independent of later strips.
  for(int j=fac[i].n-1;j>=0;--j){U q=fac[i].q[j];while(d%q==0){++out.tests;if(mod.pow2_one(d/q))d/=q;else{U z=d;do{mandatory*=q;z/=q;}while(z%q==0);if(mandatory>cap){possible=false;break;}break;}}if(!possible)break;}
  if(!possible){++out.rejected;continue;}
  U h=(d&1)?2*d:d;if(h>cap)continue;
  if(!mod.pow2_one(d))throw std::runtime_error("order certificate failed");
  for(int j=0;j<fac[i].n;++j){U q=fac[i].q[j];if(d%q==0&&mod.pow2_one(d/q))throw std::runtime_error("nonminimal order");}
  out.active.emplace_back(p,h);
 }
 return out;
}
struct Accumulator{
 U n,cap,first=0,last=0,used=0,completed=0,positions=0,actives=0,arcs=0,maxspan=0;
 std::vector<std::pair<U,U>> active;
 Accumulator(U n0,U cap0):n(n0+1),cap(cap0){}
 bool block(){
  U span=last-first;if(span>cap){std::cout<<"SPAN_EXCEEDS_CAP n="<<n<<" span="<<span<<" cap="<<cap<<"\n";return false;}
  maxspan=std::max(maxspan,span);active.erase(std::remove_if(active.begin(),active.end(),[&](auto x){return x.second>span;}),active.end());
  size_t k=active.size();std::vector<std::vector<size_t>> adj(k);std::vector<size_t> indeg(k,0);U arc=0;
  for(size_t i=0;i<k;++i)for(size_t j=0;j<k;++j)if(i!=j&&(active[i].first-1)%active[j].second==0){adj[i].push_back(j);++indeg[j];++arc;}
  std::queue<size_t> q;for(size_t j=0;j<k;++j)if(!indeg[j])q.push(j);size_t gone=0;
  while(!q.empty()){auto i=q.front();q.pop();++gone;for(auto j:adj[i])if(--indeg[j]==0)q.push(j);}
  std::cout<<"block="<<n<<" first="<<first<<" last="<<last<<" span="<<span<<" active="<<k<<" arcs="<<arc<<" cyclic="<<(k-gone)<<" nodes=";
  for(auto [p,h]:active)std::cout<<p<<":"<<h<<",";std::cout<<"\n";
  if(gone!=k){std::cout<<"CYCLE_FOUND n="<<n<<"\n";return false;}
  ++completed;positions+=n;actives+=k;arcs+=arc;++n;used=0;active.clear();return true;
 }
 bool add(const Result& r){size_t j=0;for(U p:r.primes){if(!used)first=p;last=p;++used;if(j<r.active.size()&&r.active[j].first==p)active.push_back(r.active[j++]);if(used==n&&!block())return false;}if(j!=r.active.size())throw std::runtime_error("candidate ordering");return true;}
};
int main(int argc,char**argv){
 if(argc<5||argc>7){std::cerr<<"usage: frontier97 END_PRIME PRIOR_BLOCK HI CAP [CHUNK_ODDS] [THREADS]\n";return 2;}
 U end=std::stoull(argv[1]),n=std::stoull(argv[2]),hi=std::stoull(argv[3]),cap=std::stoull(argv[4]);U chunk=argc>5?std::stoull(argv[5]):(1<<21);int threads=argc>6?std::stoi(argv[6]):4;
 if(!(end&1)||end<3||hi<=end||hi>=(U(1)<<62)||!cap||!chunk||chunk>(U(1)<<30)||threads<1||threads>64)return 2;
 if(!(hi&1))--hi;U lo=end+2;auto base=base_primes(hi);Accumulator acc(n,cap);U tests=0,rejected=0,primes=0;
 auto start=std::chrono::steady_clock::now();
 while(lo<=hi){std::vector<std::pair<U,U>> ranges;for(int j=0;j<threads&&lo<=hi;++j){U last=std::min(hi,lo+2*(chunk-1));ranges.emplace_back(lo,last);lo=last+2;}
  std::vector<Result> rs(ranges.size());
  #pragma omp parallel for num_threads(threads) schedule(static)
  for(int j=0;j<(int)ranges.size();++j)rs[j]=segment(ranges[j].first,ranges[j].second,cap,base);
  for(auto& r:rs){primes+=r.primes.size();tests+=r.tests;rejected+=r.rejected;if(!acc.add(r))return 3;}
  std::cout.flush();double t=std::chrono::duration<double>(std::chrono::steady_clock::now()-start).count();std::cerr<<"progress next="<<lo<<" complete="<<acc.n-1<<" primes="<<primes<<" seconds="<<t<<"\n";
 }
 std::cout<<"PASS first="<<n+1<<" last="<<acc.n-1<<" blocks="<<acc.completed<<" positions="<<acc.positions<<" active="<<acc.actives<<" arcs="<<acc.arcs<<" maxspan="<<acc.maxspan<<" incomplete="<<acc.used<<" final_seen="<<acc.last<<" powtests="<<tests<<" early_reject="<<rejected<<"\n";
 return 0;
}
