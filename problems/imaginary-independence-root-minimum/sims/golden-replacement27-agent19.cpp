// Exhaustive 27 -> 26 vertex replacement test for Agent37's explicit witness.
// C++17, no external input. The modular DP is a filter; exact residue checks decide.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>
using U=uint32_t; using L=int64_t; using R=std::array<L,4>;
constexpr U p=1000000009, z=984460694, n=27, full=(1u<<n)-1;
const U A[n]={38322174,30441469,85131259,36683767,53264367,44941279,16809919,44351359,48840447,37584383,7126015,111917055,117878783,36478975,115573318,50166973,85117736,32856076,116045496,120893241,82543110,119467960,118932739,85379490,116068438,23919545,33380356};
U mul(U a,U b){return uint64_t(a)*b%p;}
U powmod(U a,U b){U r=1;for(;b;b>>=1,a=mul(a,a))if(b&1)r=mul(r,a);return r;}
R add(R a,R b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
R shift(R a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
R exact(U s){if(!s)return {1,0,0,0}; int v=__builtin_ctz(s);s^=1u<<v;return add(exact(s),shift(exact(s&A[v])));}
int main(){
 for(U d=2;uint64_t(d)*d<=p;d++)assert(p%d);
 assert((1ull+3ull*mul(z,z)+mul(mul(z,z),mul(z,z)))%p==0);
 for(U i=0;i<n;i++){assert(!(A[i]>>i&1));assert(A[i]<=full);for(U j=0;j<n;j++)assert((A[i]>>j&1)==(A[j]>>i&1));}
 assert(exact(full)==R({0,0,0,0}));
 std::vector<U> dp(size_t(full)+1);dp[0]=1;
 for(U s=1;s<=full;s++){int v=__builtin_ctz(s);U t=s&(s-1);dp[s]=(dp[t]+mul(z,dp[t&A[v]]))%p;}
 assert(dp[full]==0);
 U iz=powmod(z,p-2);assert(mul(z,iz)==1);
 std::unordered_map<U,std::vector<U>> targets;
 for(U i=0;i<n;i++)for(U j=i+1;j<n;j++){U d=(1u<<i)|(1u<<j);U t=mul((p-dp[full^d])%p,iz);targets[t].push_back(d);}
 uint64_t hits=0,eligible=0,zeros=0;std::array<uint64_t,n+1> bysize{};
 // One pass over all subsets of the original graph serves all deletion pairs.
 for(U s=0;s<=full;s++){
   auto it=targets.find(dp[s]);if(it==targets.end())continue;
   for(U d:it->second){hits++;if(s&d)continue;eligible++;bysize[__builtin_popcount(s)]++;
     if(add(exact(full^d),shift(exact(s)))==R({0,0,0,0})){
       zeros++;std::cout<<"WITNESS deleted="<<d<<" neighborhood="<<s<<'\n';
     }
   }
 }
 std::cout<<"subsets="<<dp.size()<<" deletion_pairs="<<n*(n-1)/2<<" distinct_targets="<<targets.size()<<" modular_hits="<<hits<<" eligible_hits="<<eligible<<" exact_zeros="<<zeros<<'\n';
 for(U i=0;i<=n;i++)if(bysize[i])std::cout<<"eligible_size["<<i<<"]="<<bysize[i]<<'\n';
}
