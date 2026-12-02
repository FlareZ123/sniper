// Literal legal-move DP for C3, C5, C7: no signed counts, pruning, or symmetry.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_set>
using U=std::uint64_t;
U choose(int n,int k){ U v=1; for(int j=1;j<=k;++j) v=v*(n-j+1)/j; return v; }
int main(){
 for(int n=1;n<=3;++n){
  int N=2*n+1,T=3*(1<<n)-2;
  assert(N<=7 && T<32);
  std::unordered_set<U> prev;
  // prev contains exactly the nonclearable configurations of size t-1.
  for(int t=1;t<=T;++t){
   std::unordered_set<U> bad;
   U total=0; std::array<int,7> c{};
   auto visit=[&](auto&& self,int i,int left,U code)->void{
    if(i==N-1){
     c[i]=left;code|=U(left)<<(5*i);++total;
     if(t==1)return; // all singletons clear
     for(int j=0;j<N;++j)if(c[j]>=2){
      for(int d:{-1,1}){
       int k=(j+d+N)%N;
       U next=code-(U(2)<<(5*j))+(U(1)<<(5*k));
       if(!prev.count(next))return;
      }
     }
     assert(bad.insert(code).second);return;
    }
    for(int q=0;q<=left;++q){c[i]=q;self(self,i+1,left-q,code|(U(q)<<(5*i)));}
   };
   visit(visit,0,t,0); assert(total==choose(t+N-1,N-1));
   std::cout<<n<<" "<<t<<" "<<total<<" "<<bad.size()<<"\n";
   prev.swap(bad);
  }
  assert(prev.empty());
 }
}
