#include <algorithm>
#include <cstdint>
#include <iostream>
#include <map>
using namespace std;
constexpr int N=11,F=(1<<N)-1;
int a[N],best;
void dfs(int avail,int neigh,int count){best=max(best,count-__builtin_popcount((unsigned)neigh));while(avail){int v=__builtin_ctz(avail);avail&=avail-1;dfs(avail&~a[v],neigh|a[v],count+1);}}
int main(){uint64_t m;int T;map<pair<int,int>,int> h;int skip=0,pass=0;while(cin>>m>>T){fill(a,a+N,0);for(int j=1;j<N;++j)for(int i=0;i<j;++i)if(m>>(j*(j-1)/2+i)&1){a[i]|=1<<j;a[j]|=1<<i;}best=0;dfs(F,0,0);int L=N+best;++h[{T,L}];if(7*L>6*T)++skip;else {++pass;cout<<m<<' '<<T<<' '<<L<<'\n';}}
 for(auto [p,c]:h)cerr<<p.first<<' '<<p.second<<' '<<c<<'\n';cerr<<"skip "<<skip<<" pass "<<pass<<'\n';}
