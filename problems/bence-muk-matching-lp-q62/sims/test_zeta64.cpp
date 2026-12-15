#include "zeta64.hpp"
#include <cassert>
#include <iostream>
#include <random>
#include <array>
using namespace std; using namespace zeta64;
int main(){mt19937 rng(64);long long checks=0;for(int k=1;k<=5;k++){int l=3*k+1,n=1<<l;for(int K:{1,2,4,8}){vector<int> f(n),g(n);for(int i=0;i<n;i++){f[i]=rng()%(K+1);g[i]=rng()%(K+1);}auto z=all<u128>(l,k,K,[&](u32 x){return f[x];},[&](u32 x){return g[x];});for(u32 c=(1u<<(2*k))-1;c<(u32)n;c=next(c)){array<int,16> counts{};int best=K;for(u32 a=c;a;a=(a-1)&c)if(__builtin_popcount(a)==k){int v=f[a]+g[c^a];if(v<K){counts[v]++;best=min(best,v);}}assert(cost(z[c],k,K)==best);for(int j=0;j<K;j++)assert(count(z[c],k,j)==(u64)counts[j]);checks++;}}}cout<<"EXACT packed zeta checks="<<checks<<endl;}
