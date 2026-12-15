#include <algorithm>
#include <cstdint>
#include <functional>
#include <iostream>

int main() {
    constexpr int n = 3, q = 3, N = 27, M = 9, A_SIZE = M - 1;
    int adjacency[N] = {};
    for (int x = 0; x < N; ++x) for (int y = 0; y < N; ++y) {
        int a=x,b=y,distance=0;
        for(int i=0;i<n;++i){distance+=(a%q!=b%q);a/=q;b/=q;}
        if(distance==1) adjacency[x]|=(1<<y);
    }
    int best_mu=-1;
    std::uint64_t subsets=0;
    std::function<void(int,int,std::uint32_t)> enumerate =
      [&](int start,int left,std::uint32_t mask){
        if(left==0){
          ++subsets; int mu=2*n;
          for(int x=0;x<N;++x) if((mask&(1u<<x))==0)
            mu=std::min(mu,__builtin_popcount(static_cast<unsigned>(adjacency[x])&mask));
          best_mu=std::max(best_mu,mu); return;
        }
        for(int x=start;x<=N-left;++x) enumerate(x+1,left-1,mask|(1u<<x));
      };
    enumerate(0,A_SIZE,0);
    std::cout<<"n=3 subsets="<<subsets<<" max_mu="<<best_mu<<" Delta="<<(2*n-best_mu)<<'\\n';
    return (subsets==2220075 && best_mu==1)?0:1;
}
