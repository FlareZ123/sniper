#include <algorithm>
#include <cstdint>
#include <iostream>
#include <map>
using namespace std;
constexpr int N=10,F=(1<<N)-1;
int a[N];
int tour(){unsigned char dist[N*(1<<N)]={};int q[N*(1<<N)],lo=0,hi=0;q[hi++]=1;dist[1]=1;while(lo<hi){int t=q[lo++],v=t>>N,s=t&F;if(v==0&&s==F)return dist[t]-1;int w=a[v];while(w){int j=__builtin_ctz(w);w&=w-1;int k=(j<<N)|(s|1<<j);if(!dist[k]){dist[k]=dist[t]+1;q[hi++]=k;}}}return -1;}
int main(){uint64_t m;map<int,int> h;while(cin>>m){fill(a,a+N,0);for(int j=1;j<N;++j)for(int i=0;i<j;++i)if(m>>(j*(j-1)/2+i)&1){a[i]|=1<<j;a[j]|=1<<i;}int T=tour();++h[T];if(T>=12)cout<<m<<' '<<T<<'\n';}for(auto [t,c]:h)cerr<<t<<": "<<c<<'\n';}
