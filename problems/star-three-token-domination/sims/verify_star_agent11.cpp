#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <utility>
#include <algorithm>
using namespace std;
int main(){for(int n=1;n<=7;++n){vector<pair<int,int>> pairs;for(int u=0;u<n;++u)for(int v=u+1;v<n;++v)pairs.emplace_back(u,v);int best=0;uint64_t total=1ull<<pairs.size();for(uint64_t mask=0;mask<total;++mask){unsigned adj[7]={};for(size_t i=0;i<pairs.size();++i)if(mask>>i&1){auto [u,v]=pairs[i];adj[u]|=1u<<v;adj[v]|=1u<<u;}int d=0,m=__builtin_popcountll(mask),q=0,t3=0;for(int u=0;u<n;++u){d=max(d,__builtin_popcount(adj[u]));for(int v=u+1;v<n;++v)if(adj[u]>>v&1){int c=__builtin_popcount(adj[u]&adj[v]);q+=c>0;t3+=c;}}assert(t3%3==0);int F=m+q-2*(t3/3);assert(F<=d*(n+1-d));assert(F<=(n+1)*(n+1)/4);best=max(best,F);}cout<<n<<" "<<total<<" "<<best<<"\n";}
for(int n=3;n<=1000;++n){int best=-1;for(int s=1;2*s<n;++s)best=max(best,s*(n-2*s+1));assert(best==(n+1)*(n+1)/8);}cout<<"book maximization 3..1000 PASS\n";}
