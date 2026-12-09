#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <map>
using namespace std;
constexpr int N=9,F=(1<<N)-1;
int a[N];
int tour(){
 int dp[1<<N]={};dp[1]=1;
 for(int s=1;s<=F;s+=2){int ends=dp[s];while(ends){int v=__builtin_ctz(ends);ends&=ends-1;int w=a[v]&~s;while(w){int j=__builtin_ctz(w);w&=w-1;dp[s|1<<j]|=1<<j;}}}
 if(dp[F]&a[0])return N;
 unsigned char dist[N*(1<<N)]={};int q[N*(1<<N)],lo=0,hi=0;q[hi++]=1;dist[1]=1;
 while(lo<hi){int t=q[lo++],v=t>>N,s=t&F;if(v==0&&s==F)return dist[t]-1;int w=a[v];while(w){int j=__builtin_ctz(w);w&=w-1;int k=(j<<N)|(s|1<<j);if(!dist[k]){dist[k]=dist[t]+1;q[hi++]=k;}}}
 return -1;
}
bool two_connected(){for(int v=0;v<N;++v){int allowed=F^(1<<v),seen=allowed&-allowed,front=seen;while(front){int x=__builtin_ctz(front);front&=front-1;int newv=a[x]&allowed&~seen;seen|=newv;front|=newv;}if(seen!=allowed)return false;}return true;}
int main(){uint64_t m;map<int,int> hist;int bc=0,n=0;while(cin>>m){++n;fill(a,a+N,0);for(int j=1;j<N;++j)for(int i=0;i<j;++i)if(m>>(j*(j-1)/2+i)&1){a[i]|=1<<j;a[j]|=1<<i;}if(!two_connected())continue;++bc;int T=tour();++hist[T];if(T>9)cout<<m<<' '<<T<<'\n';}cerr<<n<<" graphs, "<<bc<<" 2-connected\n";for(auto [t,c]:hist)cerr<<t<<": "<<c<<'\n';}
