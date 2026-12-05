// Independent exact finite check for ribbon/tossprint equality at n=8,16,18.
// Direct interval histogram + complete homogeneous symmetric-function expansion.
// No interleaving decomposition, DSU, irreducible factorization, or hash-only test.
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using Mask=uint32_t;
using Partition=array<unsigned char,18>;
using Expansion=map<Partition,int>;

Mask reverse_bits(Mask w,int L){Mask v=0;for(int i=0;i<L;++i)v=(v<<1)|((w>>i)&1u);return v;}
string tossprint(Mask w,int L){
 // Each coordinate (length,ones) has maximum L<=17, so one byte is exact.
 // Enumerate every substring directly, maintaining its number of ones.
 vector<int> offset(L+1);int K=0;
 for(int d=1;d<=L;++d){offset[d]=K;K+=d+1;}
 string key(K,'\0');
 for(int i=0;i<L;++i){int ones=0;for(int j=i;j<L;++j){ones+=(w>>j)&1u;++key[offset[j-i+1]+ones];}}
 return key;
}
Expansion ribbon(Mask cuts,int n){
 // A composition of n is given by its cut-set among {1,...,n-1}.
 // All coarsenings have cut-sets U subset cuts. The expansion in h_lambda
 // has sign (-1)^(|cuts|-|U|) and multiplicity for the sorted part sizes.
 Expansion ans;
 for(Mask U=cuts;;U=(U-1)&cuts){
  Partition p{};int prev=0;
  for(int j=1;j<n;++j)if((U>>(j-1))&1u){++p[j-prev-1];prev=j;}
  ++p[n-prev-1];
  int sign=(__builtin_popcount(cuts^U)&1)?-1:1;
  ans[p]+=sign;
  if(U==0)break;
 }
 for(auto it=ans.begin();it!=ans.end();)if(!it->second)it=ans.erase(it);else ++it;
 return ans;
}
void test(int n){
 if(n<1||n>18)throw runtime_error("n outside finite certificate range");
 int L=n-1;Mask N=1u<<L;
 struct Entry{Mask word;unsigned count;};
 map<string,Entry> classes;
 unsigned long long canonical=0,comparisons=0,subsets=0;
 unsigned max_reversal_orbits=0;
 map<unsigned,unsigned> hist;
 for(Mask w=0;w<N;++w){
  Mask rev=reverse_bits(w,L);if(w>rev)continue;
  ++canonical;
  string key=tossprint(w,L);
  auto it=classes.find(key);
  if(it==classes.end()){classes.emplace(move(key),Entry{w,1});continue;}
  ++comparisons;++it->second.count;
  Mask v=it->second.word;
  subsets+=(1ULL<<__builtin_popcount(w))+(1ULL<<__builtin_popcount(v));
  if(ribbon(w,n)!=ribbon(v,n))throw runtime_error("different exact h-expansions at n="+to_string(n)+", cuts="+to_string(w)+","+to_string(v));
 }
 for(auto const& kv:classes){++hist[kv.second.count];max_reversal_orbits=max(max_reversal_orbits,kv.second.count);}
 cout<<"n="<<n<<" words="<<N<<" reversal_orbits="<<canonical<<" tossprints="<<classes.size()<<" direct_h_comparisons="<<comparisons<<" coarsenings="<<subsets<<" max_reversal_orbits="<<max_reversal_orbits<<" histogram=";
 for(auto [k,v]:hist)cout<<k<<":"<<v<<",";
 cout<<" PASS\n";
}
int main(){for(int n:{1,2,8,16,18})test(n);}
