#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
using U = uint64_t;
using Poly = std::array<U,16>;
using Bits = uint32_t;
// Bit i (least significant first) is one iff car i+1 parks above n.
// Insert the two new high users; clear the first one (new slot n+1).
int main(){
  std::unordered_map<Bits,Poly> dp, next;
  dp.emplace(0, Poly{1});
  U total=1;
  for(int n=1;n<=15;++n){
    Poly sum{};
    total *= 2*n-1;
    if(n<15) { next.clear(); next.reserve(dp.size()*4+1); }
    for(auto const& [w,a]:dp){
      for(int i=0;i<2*n-1;++i){
        Bits low=(Bits(1)<<i)-1;
        Bits inserted=(w&low)|((w&~low)<<2)|(Bits(3)<<i);
        int first=__builtin_ctz(inserted);
        Bits out=inserted & (inserted-1);
        int lucky=(first==i);
        Poly &b=(n<15 ? next[out] : sum);
        for(int k=0;k<n;++k) b[k+lucky]+=a[k];
      }
    }
    if(n<15){
      for(auto const& [w,a]:next) for(int k=0;k<=n;++k) sum[k]+=a[k];
      dp.swap(next);
    }
    U check=0; for(int k=0;k<=n;++k)check+=sum[k]; assert(check==total);
    std::cout << n; for(int k=0;k<=n;++k) std::cout << ' ' <<sum[k];
    std::cout<<std::endl;
  }
}
