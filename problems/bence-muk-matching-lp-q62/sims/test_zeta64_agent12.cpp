#include "zeta64.hpp"
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>

using namespace std;
using namespace zeta64;

template<class W>
static void check_random(int l,int k,int K,uint64_t seed) {
  const u32 n=1u<<l;
  mt19937_64 rng(seed);
  vector<int> f(n),g(n);
  for(u32 a=(1u<<k)-1;a<n;a=next(a)) {
    f[a]=int(rng()%(K+1));
    g[a]=int(rng()%(K+1));
  }
  auto z=all<W>(l,k,K,[&](u32 a){return f[a];},[&](u32 a){return g[a];});
  long long queries=0;
  for(u32 c=(1u<<(2*k))-1;c<n;c=next(c)) {
    vector<uint64_t> exact(K,0);
    int best=K;
    for(u32 a=c;a;a=(a-1)&c) if(__builtin_popcount(a)==k) {
      int v=f[a]+g[c^a];
      if(v<K) { ++exact[v]; best=min(best,v); }
    }
    assert(cost(z[c],k,K)==best);
    for(int j=0;j<K;j++) assert(count(z[c],k,j)==exact[j]);
    ++queries;
  }
  cout<<"random l="<<l<<" k="<<k<<" K="<<K<<" queries="<<queries<<" PASS\n";
}

template<class W>
static void check_no_carry(int k,int K) {
  const int w=digitbits(k), l=2*k+2;
  const u32 n=1u<<l;
  vector<int> f(n,0),g(n,0);
  auto z=all<W>(l,k,K,[&](u32 a){return f[a];},[&](u32 a){return g[a];});
  const uint64_t choose= [&](){uint64_t q=1;for(int i=1;i<=k;i++)q=q*(k+i)/i;return q;}();
  for(u32 c=(1u<<(2*k))-1;c<n;c=next(c)) {
    assert(count(z[c],k,0)==choose);
    assert(cost(z[c],k,K)==0);
  }
  for(u32 a=(1u<<k)-1;a<n;a=next(a)) f[a]=K-1;
  z=all<W>(l,k,K,[&](u32 a){return f[a];},[&](u32 a){return g[a];});
  for(u32 c=(1u<<(2*k))-1;c<n;c=next(c)) {
    assert(count(z[c],k,K-1)==choose);
    assert(cost(z[c],k,K)==K-1);
  }
  assert(w*K<=int(8*sizeof(W)));
  cout<<"no-carry k="<<k<<" K="<<K<<" word_bits="<<8*sizeof(W)<<" top_digit="<<w*(K-1)<<" PASS\n";
}

int main() {
  uint64_t seed=0x12a64f1bULL;
  for(int k=1;k<=5;k++) {
    int w=digitbits(k);
    int K64=64/w, K128=128/w;
    check_no_carry<uint64_t>(k,K64);
    check_no_carry<u128>(k,K128);
    for(int l=2*k;l<=2*k+3;l++) {
      for(int K: {1,2,4,8}) {
        if(w*K<=128) check_random<u128>(l,k,K,seed++);
      }
    }
  }
  cout<<"AGENT12 exact packed subset-convolution regression PASS\n";
}
