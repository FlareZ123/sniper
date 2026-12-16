#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <string>
#include <unordered_map>
using Z=__uint128_t;
constexpr int N=13;
using P=std::array<Z,N+1>;
using Layer=std::unordered_map<uint64_t,P>;
static std::string decimal(Z x){if(!x)return "0";std::string s;while(x){s.insert(s.begin(),char('0'+x%10));x/=10;}return s;}
static void add(P& q,const P& p,int shift=0){for(int j=1;j+shift<=N;++j)q[j+shift]+=p[j];}
int main(){
  // Independent time-layer DP, two bits per historical rank.  Unlike the
  // author's b/h sweep, each layer contains all b with a fixed prefix length.
  Layer cur;cur[(uint64_t(1)<<32)|1][1]=1;
  std::array<P,N+1> answer{};
  uint64_t visited=0;
  for(int step=1;!cur.empty();++step){
    assert(step<2*N); Layer next;
    for(const auto& entry:cur){
      ++visited; const int b=entry.first>>32;
      const uint32_t mask=uint32_t(entry.first);
      int height=0,top=-1;
      for(int j=0;j<b;++j){int digit=(mask>>(2*j))&3;assert(digit<=2);height+=digit;if(digit)top=j;}
      assert(top>=0 && height==2*b-step);
      uint32_t down=mask-(uint32_t(1)<<(2*top));
      if(height==1)add(answer[b],entry.second);
      else add(next[(uint64_t(b)<<32)|down],entry.second);
      if(b<N)for(int r=0;r<=b;++r){
        uint32_t lowMask=(uint32_t(1)<<(2*r))-1;
        uint32_t inserted=(mask&lowMask)+((mask&~lowMask)<<2)+(uint32_t(2)<<(2*r));
        int maximum=r>top?r:top+1;
        inserted-=uint32_t(1)<<(2*maximum);
        add(next[(uint64_t(b+1)<<32)|inserted],entry.second,r>top);
      }
    }
    cur.swap(next);
  }
  for(int b=1;b<=N;++b){std::cout<<b;for(int k=1;k<=b;++k)std::cout<<','<<decimal(answer[b][k]);std::cout<<'\n';}
  std::cerr<<"independent prefix states "<<visited<<" PASS\n";
}
