#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <limits>
#include <algorithm>
#include <numeric>
using namespace std;
int main(){int B,K; if(!(cin>>B>>K))return 1;const int64_t INF=numeric_limits<int64_t>::max()/4;vector<pair<int,int64_t>> A(K);for(auto&[s,g]:A){cin>>s>>g;assert(s>0&&s<=B);assert((__int128)(B+1)*g<INF&&(__int128)(B+1)*g>-INF);}sort(A.begin(),A.end());vector<int64_t> dp;int G=0,used=0;int64_t best=INF;
 for(auto [s,g]:A){if(s>B/2)break;int H=gcd(G,s);if(G!=H){vector<int64_t> q(B/H+1,INF);if(G==0)q[0]=0;else for(int i=0;i<(int)dp.size();i++)q[i*(G/H)]=dp[i];dp.swap(q);G=H;}int w=s/G,bb=B/G;if(dp[w]<=g)continue;used++;
 for(int l=w;l<=bb;l+=w){int end=min(bb+1,l+w);
 #pragma GCC ivdep
 for(int i=l;i<end;i++)if(dp[i-w]!=INF){int64_t v=dp[i-w]+g;if(v<dp[i])dp[i]=v;}}
 }
 auto get=[&](int b){if(b==0)return int64_t(0);if(!G||b%G)return INF;return dp[b/G];};best=get(B);
 for(auto [s,g]:A)if(s>B/2){auto z=get(B-s);if(z!=INF)best=min(best,z+g);}
 cout<<used<<" ";if(best==INF)cout<<"unreachable\n";else cout<<best<<'\n';
}
