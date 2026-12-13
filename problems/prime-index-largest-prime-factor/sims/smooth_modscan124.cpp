// Exact modular recurrence sieve for MO 518420 (no floating-point proof step).
// Build: g++ -O3 -march=native -fopenmp -std=c++17 smooth_modscan124.cpp -lgmpxx -lgmp -o smooth_modscan124
// Usage: ./smooth_modscan124 N [A=1] [threads=4]
#include <gmpxx.h>
#include <omp.h>
#include <algorithm>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <stdexcept>
#include <vector>
using namespace std;
using U=uint64_t;
using W=__uint128_t;
using Z=mpz_class;
vector<uint32_t> first_primes(uint32_t n) {
  U lim=max<U>(64,ceil((double)n*(log(max(3u,n))+log(log(max(3u,n))))+64));
  for(;;) {
    if(lim>INT32_MAX)throw runtime_error("sieve bound exceeds 2^31-1");
    vector<bool> c(lim+1);
    for(U p=2;p*p<=lim;++p)if(!c[p])for(U k=p*p;k<=lim;k+=p)c[k]=true;
    vector<uint32_t> p;p.reserve(n);
    for(U j=2;j<=lim&&p.size()<n;++j)if(!c[j])p.push_back(j);
    if(p.size()==n)return p;
    lim*=2;
  }
}
U mulmod(U a,U b,U m){return (W)a*b%m;}
U powmod(U a,U n,U m){U r=1;for(;n;n>>=1,a=mulmod(a,a,m))if(n&1)r=mulmod(r,a,m);return r;}
unsigned valuation(uint32_t q,uint32_t n,uint32_t p) {
  // Called only for a proven hit at q. Exact 64-bit modulus until overflow.
  U mod=U(q)*q;unsigned e=1;
  for(;;) {
    if(mulmod(powmod(2,n,mod),p,mod)!=mod-1)return e;
    ++e;
    if(mod>UINT64_MAX/q) {
      Z v=p;mpz_mul_2exp(v.get_mpz_t(),v.get_mpz_t(),n);++v;
      unsigned z=0;while(mpz_divisible_ui_p(v.get_mpz_t(),q)){mpz_divexact_ui(v.get_mpz_t(),v.get_mpz_t(),q);++z;}
      assert(z>=e);return z;
    }
    mod*=q;
  }
}
struct Stats {U hits=0,repeat=0;unsigned maxe=0;};
int main(int argc,char**argv){
  uint32_t N=argc>1?stoul(argv[1]):100000,A=argc>2?stoul(argv[2]):1;
  int threads=argc>3?stoi(argv[3]):4;
  if(!A||A>N||threads<1)throw runtime_error("invalid arguments");
  auto start=chrono::steady_clock::now();auto ps=first_primes(N);
  omp_set_num_threads(threads);
  vector<vector<U>> masses(threads,vector<U>(N-A+1,0));vector<Stats> stats(threads);
  const uint32_t pmax=ps.back();
  #pragma omp parallel
  {
    int tid=omp_get_thread_num();auto &mass=masses[tid];auto &s=stats[tid];
    #pragma omp for schedule(dynamic,32)
    for(uint32_t j=2;j<=N;++j){
      uint32_t q=ps[j-1], n0=max(A,j),r=q-(uint32_t)powmod((q+1)/2,n0,q);
      // p_n >= q for n >= j. If q > pmax/2, just one quotient.
      unsigned bits=32-__builtin_clz(q);
      if(U(q)*2>pmax){
        for(uint32_t n=n0;n<=N;++n){
          uint32_t p=ps[n-1];
          if(p-q==r){unsigned e=valuation(q,n,p);mass[n-A]+=U(bits)*e;++s.hits;s.repeat+=(e>1);s.maxe=max(s.maxe,e);}
          r=(r+(r&1)*q)>>1;
        }
      } else {
        U magic=(U(1)<<32)/q;
        for(uint32_t n=n0;n<=N;++n){
          uint32_t p=ps[n-1];
          // floor(p*magic/2^32) is the true quotient or one less.
          uint32_t v=p-(uint32_t)((U(p)*magic)>>32)*q;
          if(v==r||v==r+q){unsigned e=valuation(q,n,p);mass[n-A]+=U(bits)*e;++s.hits;s.repeat+=(e>1);s.maxe=max(s.maxe,e);}
          r=(r+(r&1)*q)>>1;
        }
      }
    }
  }
  U totalhits=0,repeated=0,maxmass=0;unsigned maxe=0,ambiguous=0,bad=0;
  long double maxratio=0;unsigned argmax=A;
  for(auto s:stats){totalhits+=s.hits;repeated+=s.repeat;maxe=max(maxe,s.maxe);}
  for(uint32_t n=A;n<=N;++n){
    U mass=0;for(auto &v:masses)mass+=v[n-A];maxmass=max(maxmass,mass);
    if((long double)mass/n>maxratio){maxratio=(long double)mass/n;argmax=n;}
    if(mass<=n)continue; // product of all q<=p_n prime powers is <2^n<N_n
    ++ambiguous;
    // Exact fallback by trial division (rare, typically only small n).
    Z val=ps[n-1];mpz_mul_2exp(val.get_mpz_t(),val.get_mpz_t(),n);++val;
    for(uint32_t j=0;j<n;++j){uint32_t q=ps[j];while(mpz_divisible_ui_p(val.get_mpz_t(),q))mpz_divexact_ui(val.get_mpz_t(),val.get_mpz_t(),q);}
    if(val==1){++bad;cerr<<"COUNTEREXAMPLE n="<<n<<" p_n="<<ps[n-1]<<endl;}
  }
  cout<<"range="<<A<<".."<<N<<" p_N="<<pmax<<" hits="<<totalhits<<" repeated="<<repeated<<" max_valuation="<<maxe<<" max_bitmass="<<maxmass<<" max_mass_ratio="<<(double)maxratio<<" argmax="<<argmax<<" exact_fallback="<<ambiguous<<" failures="<<bad<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
  return bad?1:0;
}
