#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t;
#define main enum_main
#include "../../graph-metric-subtour-gap-eight/sims/review19_enum10.cpp"
#undef main
constexpr int N=9,F=(1<<N)-1;
int a[N];
int main(int argc,char**argv){int lo=atoi(argv[1]),hi=atoi(argv[2]);int id=0,base=0,pass=0;U m;unordered_set<U> out;Canon<10> canon;
 while(cin>>m){if(id++<lo)continue;if(id>hi)break;++base;fill(a,a+N,0);for(int j=1;j<N;++j)for(int i=0;i<j;++i)if(m>>(j*(j-1)/2+i)&1){a[i]|=1<<j;a[j]|=1<<i;}
 int far=0;for(int v=0;v<N;++v){int reach=a[v]|(1<<v);for(int w=a[v];w;w&=w-1)reach|=a[__builtin_ctz(w)];if(reach!=F)far|=1<<v;}
 int reach[1<<N]={};for(int S=1;S<=F;++S){int v=__builtin_ctz(S);reach[S]=reach[S^(1<<v)]|a[v]|(1<<v);if(!(far&~S)&&reach[S]==F)continue;++pass;out.insert(canon(m|(U(S)<<36)));}
 }
 vector<U> v(out.begin(),out.end());sort(v.begin(),v.end());for(U g:v)cout<<g<<'\n';cerr<<lo<<' '<<hi<<" bases "<<base<<" pass "<<pass<<" distinct "<<v.size()<<'\n';}
