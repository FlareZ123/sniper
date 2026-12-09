#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
#define main enum_main
#include "review19_enum10.cpp"
#undef main
constexpr int N=9,F=(1<<N)-1;
int a[N];
int endpoints(int u){
 int dp[1<<N]={};dp[1<<u]=1<<u;
 for(int s=1<<u;s<=F;++s){if(!(s>>u&1))continue;
  int ds=dp[s];while(ds){int v=__builtin_ctz(ds);ds&=ds-1;int w=a[v]&~s;while(w){int j=__builtin_ctz(w);w&=w-1;dp[s|1<<j]|=1<<j;}}
 }
 return dp[F];
}
int main(int argc,char**argv){int lo=atoi(argv[1]),hi=atoi(argv[2]);int id=0,base=0,pass=0;U m;unordered_set<U> out;Canon<10> canon;
 while(cin>>m){if(id++<lo)continue;if(id>hi)break;++base;fill(a,a+N,0);for(int j=1;j<N;++j)for(int i=0;i<j;++i)if(m>>(j*(j-1)/2+i)&1){a[i]|=1<<j;a[j]|=1<<i;}
 bool good[512]={}; for(int i=0;i<N;++i)for(int j=0,bad=endpoints(i);j<N;++j)if(bad>>j&1)good[(1<<i)|(1<<j)]=true;
 int leaf=0;for(int i=0;i<N;++i)if(__builtin_popcount(a[i])==1)leaf|=1<<i;
 for(int s=1;s<=F;++s){for(int w=s;w&&!good[s];w&=w-1)good[s]=good[s^(w&-w)];if(good[s])continue;int leaves=__builtin_popcount(leaf&~s)+(__builtin_popcount(s)==1);if(leaves>2)continue;++pass;out.insert(canon(m|(U(s)<<36)));}
 }
 vector<U> v(out.begin(),out.end());sort(v.begin(),v.end());for(U g:v)cout<<g<<'\n';cerr<<lo<<' '<<hi<<" bases "<<base<<" pass "<<pass<<" distinct "<<v.size()<<'\n';}
