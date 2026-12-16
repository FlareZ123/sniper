#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
using U=uint32_t;
// Exact enumeration of the cycle space of the simple binary geometry.
// A cycle is indexed by the nonbasis portion: its basis portion is forced
// by the XOR of those nonbasis elements. Deleting any circuit removes at
// least one nonbasis vector, so the recurrence is acyclic in mask order.
int main(int argc,char**argv){int r=argc>1?atoi(argv[1]):5;if(r<2||r>5)return 2;U q=1u<<r;vector<U> v;for(U x=1;x<q;x++)if(__builtin_popcount(x)!=1)v.push_back(x);int n=v.size();U L=1u<<n;vector<unsigned char> parity(L),dp(L);vector<vector<U>> circuits(n);uint64_t ccount=0;
 // A nonempty cycle is a circuit iff its full vector set has rank size-1.
 // Enumerate candidate nonbasis subsets of size <=r+1 with Gosper's hack.
 for(int k=1;k<=r+1&&k<=n;k++){U S=(1u<<k)-1;while(S<L){U a=S,sum=0;while(a){int j=__builtin_ctz(a);sum^=v[j];a&=a-1;}if(k+__builtin_popcount(sum)>=3&&k+__builtin_popcount(sum)<=r+1){U basis[8]={};int rank=0;auto add=[&](U x){while(x){int i=31-__builtin_clz(x);if(basis[i])x^=basis[i];else{basis[i]=x;rank++;break;}}};a=S;while(a){int j=__builtin_ctz(a);add(v[j]);a&=a-1;}for(int j=0;j<r;j++)if(sum>>j&1)add(1u<<j);if(rank+1==k+__builtin_popcount(sum)){circuits[__builtin_ctz(S)].push_back(S);ccount++;}}U low=S&-S,next=S+low;if(next>=L)break;S=next|(((next^S)>>2)/low);}}
 // Larger circuits first often achieve the universal cardinality lower bound.
 for(auto& list:circuits)sort(list.begin(),list.end(),[&](U a,U b){auto size=[&](U x){int k=__builtin_popcount(x);U s=0;while(x){s^=v[__builtin_ctz(x)];x&=x-1;}return k+__builtin_popcount(s);};return size(a)>size(b);});
 int maxc=0;uint64_t hist[32]={};hist[0]=1;U witness=0;for(U S=1;S<L;S++){int j=__builtin_ctz(S);parity[S]=parity[S&(S-1)]^v[j];int m=__builtin_popcount(S)+__builtin_popcount(parity[S]);int lb=(m+r)/(r+1),best=m/3;if(best==lb){dp[S]=best;hist[best]++;if(best>maxc){maxc=best;witness=S;}continue;}for(U C:circuits[j])if((C&S)==C){ // The basis portion of C must also lie in the cycle S.
 U cs=parity[C];if((cs&parity[S])!=cs)continue;best=min(best,1+dp[S^C]);if(best==lb)break;}
 if((S&((1u<<22)-1))==0)cerr<<S<<"/"<<L<<" max="<<maxc<<"\n";if(best==32){cerr<<"Missing circuit at "<<S<<"\n";return 3;}dp[S]=best;hist[best]++;if(best>maxc){maxc=best;witness=S;}}
 cout<<"VERIFIED rank="<<r<<" states="<<L<<" circuits="<<ccount<<" maximum="<<maxc<<" bound="<<(q-1+r)/(r+1)<<" witness="<<witness<<" histogram=";for(int i=0;i<=maxc;i++)cout<<(i?",":"")<<hist[i];cout<<"\n";return maxc>(q-1+r)/(r+1);
}
