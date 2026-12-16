// Exhaust every labelled simple graph of each order 1..7. Independent
// subset-DP semantics, not chain enumeration or a forcing-greedy replay.
// g++ -O3 -std=c++17 labelled_small.cpp -o check_small && ./check_small
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint32_t; using C=uint64_t;
U low(U b){return b&-b;} int idx(U b){return __builtin_ctz(b);} int pc(U b){return __builtin_popcount(b);}
int main(){for(int n=1;n<=7;++n){U full=(1u<<n)-1,adj[7]={};std::vector<std::pair<int,int>>edges;for(int u=0;u<n;++u)for(int v=u+1;v<n;++v)edges.push_back({u,v});C count=1ull<<edges.size(),hist[8]={};int globalmax=-1;unsigned char ok[128]={};ok[0]=1;C bad=0;for(U i=0;i<count;++i){if(i){auto [u,v]=edges[idx(low(i))];adj[u]^=1u<<v;adj[v]^=1u<<u;} // reflected Gray code changes bit ctz(i)
for(U w=1;w<=full;++w){ok[w]=0;for(U b=full^w;b;b&=b-1){U t=adj[idx(low(b))]&w;if(t&&!(t&(t-1))&&ok[w^t]){ok[w]=1;break;}}}
int largest=0,smallest=n;for(U w=0;w<=full;++w)if(ok[w]){int k=pc(w);largest=std::max(largest,k);if(k>=smallest)continue;bool maximal=true;for(U b=full^w;b;b&=b-1)if(ok[w|low(b)]){maximal=false;break;}if(maximal)smallest=k;}int gap=largest-smallest;assert(gap>=0&&gap<=n);++hist[gap];globalmax=std::max(globalmax,gap);if(n==7&&n-largest<=3&&smallest<=2)++bad;
}assert(globalmax==(n<=3?0:1));assert(bad==0);std::cout<<"n="<<n<<" graphs="<<count<<" max_gap="<<globalmax<<" hist=";for(int g=0;g<=globalmax;++g)std::cout<<(g?",":"")<<hist[g];std::cout<<" forbidden_k_le3_d_le2="<<bad<<'\n';}}
