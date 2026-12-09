#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <limits>
#include <algorithm>
#include <numeric>
using namespace std;
int main(){int B,K;uint32_t H;if(!(cin>>B>>K>>H))return 1;assert(H<numeric_limits<uint32_t>::max());const uint32_t TOP=H+1;vector<pair<int,uint32_t>>A(K);for(auto&[s,g]:A){cin>>s>>g;assert(s>0&&s<=B&&g<=H);}sort(A.begin(),A.end());vector<uint32_t>dp((size_t)B+1,0);dp[0]=TOP;int G=0,used=0;uint32_t best=0;
 for(auto [s,g]:A){if(s>B/2)break;G=gcd(G,s);if(dp[s]>=TOP-g)continue;used++;
 if(G==1){for(int l=s;l<=B;l+=s){int end=min(B+1,l+s);
  #pragma GCC ivdep
  for(int i=l;i<end;i++){uint32_t v=dp[i-s];if(v>g){v-=g;if(v>dp[i])dp[i]=v;}}}}
 else for(int i=s;i<=B;i+=G){uint32_t v=dp[i-s];if(v>g){v-=g;if(v>dp[i])dp[i]=v;}}
 }
 best=dp[B];for(auto [s,g]:A)if(s>B/2&&dp[B-s]>g)best=max(best,dp[B-s]-g);
 cout<<used<<" ";if(!best)cout<<"excluded\n";else cout<<TOP-best<<'\n';
}
