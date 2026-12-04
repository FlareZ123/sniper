#include <algorithm>
#include <array>
#include <climits>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
// Exhaustive semantic check of the exact one-arc reverse recurrence.
// Every good is named by its intended chronological pick position. Other
// agents rank chronologically; an observer ranking realizes this allocation
// iff every observer position is a right-to-left maximum of that ranking.
// The target bundle's worst deletion removes its least-valued good.
int main() {
  std::uint64_t total_words=0,total_profiles=0;
  for(int m=0;m<=7;++m) {
    int n=1<<m,three=1;for(int t=0;t<m;++t)three*=3;
    std::vector<std::vector<int>> id(n,std::vector<int>(n,-1));
    for(int own=0;own<n;++own)for(int tar=(n-1)^own;;tar=(tar-1)&((n-1)^own)) {
      int code=0,p=1;for(int t=0;t<m;++t,p*=3)code+=p*((own>>t&1)?0:(tar>>t&1)?1:2);
      id[own][tar]=code;if(!tar)break;
    }
    std::vector<int> best(three,INT_MIN),sums(n),mins(n);
    std::vector<int> score(m);std::iota(score.begin(),score.end(),1);
    std::uint64_t profiles=0;
    do {
      int records=0,top=0;for(int t=m-1;t>=0;--t)if(score[t]>top){records|=1<<t;top=score[t];}
      sums[0]=0;mins[0]=INT_MAX;
      for(int mask=1;mask<n;++mask){int b=__builtin_ctz((unsigned)mask);int rest=mask&(mask-1);sums[mask]=sums[rest]+score[b];mins[mask]=std::min(mins[rest],score[b]);}
      for(int own=records;;own=(own-1)&records) {
        int avail=(n-1)^own;
        for(int tar=avail;;tar=(tar-1)&avail) {
          int d=tar?sums[tar]-mins[tar]-sums[own]:0;
          best[id[own][tar]]=std::max(best[id[own][tar]],d);++profiles;
          if(!tar)break;
        }
        if(!own)break;
      }
    } while(std::next_permutation(score.begin(),score.end()));
    for(int own=0;own<n;++own)for(int tar=(n-1)^own;;tar=(tar-1)&((n-1)^own)) {
      int d=0,u=0;bool seen=false;
      for(int t=m-1;t>=0;--t) {
        int k=m-t;
        if(own>>t&1){d-=k;u=std::max(u-1,0);}
        else if(tar>>t&1){if(seen){d+=k;++u;}seen=true;}
        else d+=u;
      }
      if(!seen)d=0;
      if(d!=best[id[own][tar]]){std::cerr<<"FAIL m="<<m<<" own="<<own<<" target="<<tar<<" reverse="<<d<<" actual="<<best[id[own][tar]]<<"\n";return 1;}
      if(!tar)break;
    }
    std::cout<<"m="<<m<<" words="<<three<<" feasible_rankings="<<profiles<<" PASS\n";
    total_words+=three;total_profiles+=profiles;
  }
  std::cout<<"TOTAL words="<<total_words<<" feasible_rankings="<<total_profiles<<" PASS\n";
}
