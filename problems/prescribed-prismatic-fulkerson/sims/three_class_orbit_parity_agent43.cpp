#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
#include <utility>
using U=uint32_t;
int main() {
  for(int n=1;n<=6;n++) {
    std::vector<std::pair<int,int>> pairs;
    for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)pairs.push_back({u,v});
    std::vector<std::array<U,3>> partitions;
    std::array<U,3> blocks{1,0,0};
    auto enumerate=[&](auto&& self,int v,int k)->void {
      if(v==n){partitions.push_back(blocks);return;}
      for(int b=0;b<k;b++){blocks[b]|=1u<<v;self(self,v+1,k);blocks[b]^=1u<<v;}
      if(k<3){blocks[k]=1u<<v;self(self,v+1,k+1);blocks[k]=0;}
    };
    enumerate(enumerate,1,1);
    uint64_t checked=0;
    for(U bits=0;bits<(1u<<pairs.size());bits++) {
      std::array<U,6> adj{};
      uint64_t expected=(n+__builtin_popcount(bits))&1u;
      for(size_t e=0;e<pairs.size();e++)if(bits>>e&1u) {
        auto [u,v]=pairs[e];adj[u]|=1u<<v;adj[v]|=1u<<u;
        expected^=1ULL<<((1u<<u)|(1u<<v));
      }
      uint64_t got=0;
      for(auto const& p:partitions) {
        U defect=0;
        for(U block:p)for(int v=0;v<n;v++)
          if((block>>v&1u)&&__builtin_parity(adj[v]&~block))defect|=1u<<v;
        got^=1ULL<<defect;
      }
      if(got!=expected){std::cerr<<"FAIL n="<<n<<" graph="<<bits<<"\n";return 1;}
      checked++;
    }
    std::cout<<n<<" graphs "<<checked<<" partitions "<<partitions.size()<<" PASS\n";
  }
}
