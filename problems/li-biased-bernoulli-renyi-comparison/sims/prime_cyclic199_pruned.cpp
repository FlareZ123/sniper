// Exact all-short-multiset verifier for cyclic prime groups p<=199.
// Build: g++ -std=c++17 -O3 prime_cyclic131_pruned.cpp -o primes
// Run:   ./primes 127  (one prime) or ./primes (all supported primes)
// Every pruned subtree is certified by either p*M^2<=4^m, or
// p*(M1+M2)^2<=4^(m+1), since a nonzero next step averages
// two DISTINCT residues and later convolutions cannot raise the peak.
#include <array>
#include <cstdint>
#include <iostream>
#include <algorithm>
#include <vector>
#include <utility>
#include <cstdlib>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using u128=unsigned __int128;
using u256=boost::multiprecision::uint256_t;
using Hist=array<u128,201>;
int p,limit;
unsigned long long nodes=0,pruned=0;
bool failed=false;
u256 wide(u128 x){u256 z=(uint64_t)(x>>64);z<<=64;z+=(uint64_t)x;return z;}
void dfs(int minw,int depth,const Hist& a){
 ++nodes;
 int L=0;u128 peak=0,second=0;
 for(int i=0;i<p;i++){if(a[i])L++;if(a[i]>=peak){second=peak;peak=a[i];}else if(a[i]>second){second=a[i];}}
 bool safe=false;
 if(depth<=58){
    u128 sq=peak*peak, rhs=(u128)1<<(2*depth);
    if((u128)L*sq>rhs){
      cerr<<"FAIL p="<<p<<" depth="<<depth<<endl;failed=true;return;
    }
    safe=(u128)p*sq<=rhs;
    if(!safe){u128 z=peak+second;safe=(u128)p*z*z<=rhs*4;}
 }else{
    u256 sq=wide(peak)*wide(peak), rhs=u256(1)<<(2*depth);
    if(u256(L)*sq>rhs){
      cerr<<"FAIL p="<<p<<" depth="<<depth<<endl;failed=true;return;
    }
    safe=u256(p)*sq<=rhs;
    if(!safe){u256 z=wide(peak+second);safe=u256(p)*z*z<=rhs*4;}
 }
 if(safe){++pruned;return;}
 if(depth==limit)return;
 for(int w=minw;w<=(p-1)/2;w++){
   Hist b{};
   for(int i=0;i<p;i++) b[i]=a[i]+a[(i+p-w)%p];
   dfs(w,depth+1,b);
   if(failed)return;
 }
}
int main(int argc,char**argv){
 vector<pair<int,int>> cases={
 {5,2},{7,3},{11,6},{13,7},{17,10},{19,11},{23,14},
 {29,17},{31,19},{37,23},{41,25},{43,26},{47,29},{53,33},
 {59,37},{61,38},{67,42},{71,44},{73,45},{79,49},{83,52},
 {89,56},{97,61},{101,63},{103,65},{107,67},{109,68},
 {113,71},{127,80},{131,82},{137,86},{139,88},
 {149,94},{151,95},{157,99},{163,102},{167,105},
 {173,109},{179,113},{181,114},{191,120},{193,122},
 {197,124},{199,124}};
 int only=argc>1?atoi(argv[1]):0;
 bool found=(only==0);
 for(auto [pp,mm]:cases){
   if(only && only!=pp)continue;
   found=true;p=pp;limit=mm;nodes=0;pruned=0;failed=false;
   Hist a{};a[0]=1;dfs(1,0,a);
   cout<<"p="<<p<<" checked="<<nodes<<" pruned="<<pruned
       <<" last-depth="<<limit<<" "<<(failed?"FAIL":"PASS")<<endl;
   if(failed)return 1;
 }
 if(!found){cerr<<"unsupported prime; see table"<<endl;return 2;}
 return 0;
}
