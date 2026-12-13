#include <algorithm>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
int n,k,goal; uint64_t mask; long long nodes; vector<pair<int,int>> seq,witness;
bool dfs(int g,int cost,const vector<uint64_t>& dp) {
  ++nodes;
  if(cost>=goal){witness=seq;return true;}
  for(int z=g;z<(n-1)*(k-1);++z){int x=z/(k-1)+1,w=z%(k-1)+1;
    if(dp[n-x] & ~(1ULL<<(k-w))) continue;
    vector<uint64_t> nd(n);
    for(int i=0;i<n;++i){uint64_t t=dp[(i+n-x)%n]; nd[i]=dp[i]|(((t<<w)|(t>>(k-w)))&mask);}
    seq.push_back({x,w}); if(dfs(z,cost+k-w,nd)) return true; seq.pop_back();
  }
  return false;
}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):10;
 for(n=2;n<=N;++n)for(k=2;k<=7;++k) if(gcd(n,k)==1){goal=k*(n-1)+1;mask=(1ULL<<k)-1;nodes=0;seq.clear();vector<uint64_t> dp(n);dp[0]=1;bool bad=dfs(0,0,dp);cout<<n<<" "<<k<<" "<<goal<<" "<<nodes<<" "<<bad; if(bad){cout<<" witness:";for(auto [x,w]:witness)cout<<" ("<<x<<","<<w<<")";}cout<<endl;}
}
