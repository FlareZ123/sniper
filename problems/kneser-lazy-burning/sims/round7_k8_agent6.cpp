#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using U=__uint128_t; using M=uint32_t;
struct Hash {size_t operator()(U x)const{return uint64_t(x)^(uint64_t(x>>64)*0x9e3779b97f4a7c15ull);}};
int main(){constexpr int k=8,n=25;constexpr M G=(1u<<n)-1;
 // Sources in rounds 1 through 6; round 7 source arbitrary.
 const std::array<M,6> S{255,65280,20110,26561,17124880,205198};
 for(size_t j=0;j<S.size();j++){assert((S[j]&~G)==0&&__builtin_popcount(S[j])==k);for(size_t i=0;i<j;i++)assert(S[i]!=S[j]);}
 std::array<int,64> count{};for(int u=0;u<n;u++){int t=0;for(int j=0;j<6;j++)if(S[j]>>u&1)t|=1<<j;count[t]++;}
 std::vector<int> sizes;std::vector<U> units;std::array<U,6> src{};U cap=0,hi=0;
 for(int t=0;t<64;t++)if(count[t]){int i=sizes.size();assert(i<25&&count[t]<16);U unit=U(1)<<(5*i);sizes.push_back(count[t]);units.push_back(unit);cap+=unit*count[t];hi+=unit*16;for(int j=0;j<6;j++)if(t>>j&1)src[j]+=unit*count[t];}
 int C[26][26]={};for(int i=0;i<=n;i++){C[i][0]=C[i][i]=1;for(int j=1;j<i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}
 std::vector<U> burned;std::unordered_set<U,Hash> seen;
 auto add=[&](U x){if(seen.insert(x).second)burned.push_back(x);};
 for(int r=0;r<7;r++){size_t before=burned.size();for(size_t i=0;i<before;i++)for(size_t j=0;j<=i;j++){U a=burned[i],b=burned[j];if((((cap|hi)-a-b)&hi)!=hi)continue;U l=cap-a-b;for(size_t h=0;h<sizes.size();h++)if((l>>(5*h))&31)add(l-units[h]);}if(r<6)add(src[r]);long long volume=0;for(U a:burned){long long v=1;int sum=0;for(size_t i=0;i<sizes.size();i++){int x=(a>>(5*i))&31;assert(x<=sizes[i]);sum+=x;v*=C[sizes[i]][x];}assert(sum==k);volume+=v;}std::cout<<"round="<<r+1<<" profiles="<<burned.size()<<" volume="<<volume<<"/"<<C[n][k]<<"\n";if(r==6)assert(volume==C[n][k]);}
}
