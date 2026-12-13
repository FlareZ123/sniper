#include <algorithm>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
int n,k,goal; uint64_t mask; long long nodes; vector<int> seq, witness;
bool dfs(int g,int depth,const vector<uint64_t>& dp) {
  ++nodes;
  if(depth>=goal){witness=seq;return true;}
  for(int x=g;x<n;++x){
    if(dp[n-x] & ~(1ULL<<(k-1))) continue;
    vector<uint64_t> nd(n);
    for(int i=0;i<n;++i){uint64_t t=dp[(i+n-x)%n]; nd[i]=dp[i]|(((t<<1)|(t>>(k-1)))&mask);}
    seq.push_back(x); if(dfs(x,depth+1,nd)) return true; seq.pop_back();
  }
  return false;
}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):18;
 for(n=3;n<=N;++n)for(k=3;k<=n;++k) if(n%k&&gcd(n,k)>1){goal=n+(n-1)/(k-1);mask=(1ULL<<k)-1;nodes=0;seq.clear();vector<uint64_t> dp(n);dp[0]=1;bool bad=dfs(1,0,dp);cout<<n<<" "<<k<<" "<<goal<<" "<<nodes<<" "<<bad; if(bad){cout<<" witness:";for(int x:witness)cout<<" "<<x;}cout<<endl;}
}
