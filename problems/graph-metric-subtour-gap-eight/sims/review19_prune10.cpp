#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
#define main enum_main
#include "review19_enum10.cpp"
#undef main
constexpr int N=9,F=(1<<N)-1;
int a[N],bad[N];
// Endpoint pairs for spanning walks of length 8 or 9.
void endpoints(int u){
 int dp[1<<N]={},extra[1<<N]={};dp[1<<u]=1<<u;
 for(int s=1<<u;s<=F;++s){if(!(s>>u&1))continue;
  int ds=dp[s];while(ds){int v=__builtin_ctz(ds);ds&=ds-1;int w=a[v];extra[s]|=w&s;w&=~s;while(w){int j=__builtin_ctz(w);w&=w-1;dp[s|1<<j]|=1<<j;}}
  ds=extra[s];while(ds){int v=__builtin_ctz(ds);ds&=ds-1;int w=a[v]&~s;while(w){int j=__builtin_ctz(w);w&=w-1;extra[s|1<<j]|=1<<j;}}
 }
 bad[u]=dp[F]|extra[F];
}
bool two_connected(U m){int b[10]={};for(int j=1;j<10;++j)for(int i=0;i<j;++i)if(m>>(j*(j-1)/2+i)&1){b[i]|=1<<j;b[j]|=1<<i;}
 for(int v=0;v<10;++v)if(__builtin_popcount(b[v])<2)return false;
 for(int v=0;v<10;++v){int allowed=1023^(1<<v),seen=allowed&-allowed,front=seen;while(front){int x=__builtin_ctz(front);front&=front-1;int z=b[x]&allowed&~seen;seen|=z;front|=z;}if(seen!=allowed)return false;}return true;}
int main(int argc,char**argv){int lo=atoi(argv[1]),hi=atoi(argv[2]);int id=0,base=0,ham=0,pass=0,bc=0;U m;unordered_set<U> out;Canon<10> canon;while(cin>>m){if(id++<lo)continue;if(id>hi)break;++base;fill(a,a+N,0);for(int j=1;j<N;++j)for(int i=0;i<j;++i)if(m>>(j*(j-1)/2+i)&1){a[i]|=1<<j;a[j]|=1<<i;}
 endpoints(0);if(bad[0]&1){++ham;continue;}
 for(int i=1;i<N;++i)endpoints(i);
 bool good[512]={}; for(int i=0;i<N;++i)for(int j=0;j<N;++j)if(bad[i]>>j&1)good[(1<<i)|(1<<j)]=true;
 for(int s=1;s<=F;++s){for(int w=s;w&&!good[s];w&=w-1)good[s]=good[s^(w&-w)];if(good[s]||__builtin_popcount((unsigned)s)<2)continue;++pass;U g=m|(U(s)<<36);if(!two_connected(g))continue;++bc;out.insert(canon(g));}
 }
 vector<U> v(out.begin(),out.end());sort(v.begin(),v.end());for(U g:v)cout<<g<<'\n';cerr<<lo<<' '<<hi<<" base "<<base<<" Hamiltonian "<<ham<<" augmentations pass "<<pass<<" 2conn "<<bc<<" distinct "<<v.size()<<'\n';}
