// Exact all single-replacement test for the 28-vertex complement witness.
// g++ -O3 -std=c++17 golden-ratio-replacement-agent43.cpp -o check && ./check
#include <array>
#include <vector>
#include <iostream>
#include <cstdint>
#include <cstdlib>
#include <cassert>
#include <algorithm>
#include <unordered_map>
using namespace std;
using R=array<int32_t,4>; using S=array<int16_t,4>;
uint64_t mix(uint64_t a){a^=a>>30;a*=0xbf58476d1ce4e5b9ULL;a^=a>>27;a*=0x94d049bb133111ebULL;return a^(a>>31);}
struct Hash {size_t operator()(const R&a) const {return mix((uint64_t(uint32_t(a[0]))<<32)|uint32_t(a[1]))^mix(0x9e3779b97f4a7c15ULL+((uint64_t(uint32_t(a[2]))<<32)|uint32_t(a[3])));}};
int main(){
const vector<uint32_t> M={8191,2722,40,4376,3703,1153,3895,3925,11,3415,268,3933,138,4225,2072}, A={17024,32296,3416,14646,7916,29786,32436,15185,30348,3539,13174,8926,1530,19946,8547};
vector<uint32_t>a(28);for(int i=0;i<13;i++)a[i]=8191^(1u<<i);
for(int i=0;i<15;i++){a[13+i]=M[i]|(A[i]<<13);for(int j=0;j<13;j++)if(M[i]>>j&1)a[j]|=1u<<(13+i);}
for(int i=0;i<28;i++){assert(!(a[i]>>i&1));for(int j=0;j<28;j++)assert(((a[i]>>j)&1)==((a[j]>>i)&1));}
const uint32_t N=1u<<28,ALL=N-1;vector<S> dp(N);dp[0]={1,0,0,0};
int ma=0;
for(uint32_t s=1;s<N;s++){
 int i=__builtin_ctz(s);uint32_t t=s&(s-1);auto A=dp[t],B=dp[t&a[i]];
 R z={A[0]-B[3],A[1]+B[0],A[2]+B[1]-3*B[3],A[3]+B[2]};
 for(int k=0;k<4;k++){int c=abs(z[k]);ma=max(ma,c);if(c>32767){cerr<<"OVERFLOW"<<endl;return 1;}dp[s][k]=z[k];}
}
assert((dp[ALL]==S{0,0,0,0}));
unordered_map<R,vector<uint32_t>,Hash>targets;const size_t SZ=1u<<20;vector<uint8_t> filter(SZ);Hash hash;
for(int i=0;i<28;i++)for(int j=i+1;j<28;j++){uint32_t d=(1u<<i)|(1u<<j);auto r=dp[ALL^d];R q={-r[1],3*r[0]-r[2],-r[3],r[0]};targets[q].push_back(d);filter[hash(q)&(SZ-1)]=1;}
uint64_t matches=0;for(uint32_t s=0;s<N;s++){auto r=dp[s];R q={r[0],r[1],r[2],r[3]};if(!filter[hash(q)&(SZ-1)])continue;auto it=targets.find(q);if(it==targets.end())continue;matches++;for(auto d:it->second)if(!(d&s)){cout<<"WITNESS deleted mask "<<d<<" neighbor mask "<<s<<endl;return 2;}}
cout<<"NO all 378 pairs, distinct targets "<<targets.size()<<", unrestricted subset matches "<<matches<<", max absolute coefficient "<<ma<<endl;
}
