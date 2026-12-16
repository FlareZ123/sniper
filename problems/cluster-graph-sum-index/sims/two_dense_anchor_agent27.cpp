#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <algorithm>
using U=uint64_t;
int pc(U x){return __builtin_popcountll(x);}
U restricted(U x){U ans=0;while(x){int i=__builtin_ctzll(x);x &= x-1;ans |= x<<i;}return ans;}
struct Stat{long long A=0,pal=0,inner=0,hull=0;};
// A normalized to [0,N-1], C has l left and r right external vertices.
// A & C integer, B half-integer. A's sum palette has size 3t-k-3,
// R(B) and the internal C pair sums are in R(A).
void examine(int t,int k,int l,int r,int eb,Stat &st){
 int N=2*t-k, nB=t+eb; U full=(1ULL<<N)-1;
 U fixed=((1ULL<<(l+1))-1)|(((1ULL<<(r+1))-1)<<(N-r-1));
 U free=full^fixed; int need=t-pc(fixed);
 assert(N<32 && 2*N-1<64 && need>=0);
 std::vector<int> idx; for(int i=0;i<N;i++) if(free>>i&1)idx.push_back(i);
 auto test=[&](U am){
  st.A++;U ar=restricted(am);if(pc(ar)!=3*t-k-3)return;st.pal++;
  U cm=full^am,cr=restricted(cm);if(cr&~ar)return;st.inner++;
  // q=2 min(B) odd, I_B=[q+1,q+2*nB-3], extension at most 2.
  for(int q=-1;q+2*nB-3<=2*N-1;q+=2){
   int lo=q+1,hi=q+2*nB-3;
   if(std::max(0,1-lo)+std::max(0,hi-(2*N-3))>2)continue;
   assert(lo>=0&&hi<64);
   U iB=((1ULL<<(hi-lo+1))-1)<<lo;
   if(pc(ar&iB)>=2*t-3+eb){st.hull++;return;}
  }
 };
 auto rec=[&](auto&&self,int i,int left,U m)->void{if(left==0){test(m|fixed);return;} if((int)idx.size()-i<left)return;self(self,i+1,left-1,m|(1ULL<<idx[i]));self(self,i+1,left,m);};
 rec(rec,0,need,0);
}
int main(){long long total=0;for(int t=11;t<=14;t++)for(int k=2;k<=4;k++)for(int eb=0;eb<=k-2;eb++)if(t<=14-k+2*eb){int l=k==2?1:k==3?1:2,r=k-l;Stat st;examine(t,k,l,r,eb,st);std::cout<<t<<' '<<k<<' '<<eb<<" A "<<st.A<<" pal "<<st.pal<<" inner "<<st.inner<<" hull "<<st.hull<<'\n';total+=st.hull;}std::cout<<"TOTAL survivors "<<total<<'\n';return total?1:0;}
