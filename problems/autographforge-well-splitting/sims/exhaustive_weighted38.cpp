// Independent exhaustive finite check for PSD reversal and weighted nesting.
// g++ -O3 -std=c++17 exhaustive_weighted38.cpp -o check && ./check
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <array>
using namespace std;
using Mask=unsigned;
using Count=uint64_t;
int main(){
 Count graphs=0, forcing=0, slides=0, weighted=0, heavy=0;
 for(int n=0;n<=5;++n){
  Mask V=(1u<<n)-1;
  vector<pair<int,int>> es;
  for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)es.emplace_back(i,j);
  for(Mask g=0;g<(1u<<es.size());++g){
   ++graphs; array<Mask,5> adj{};
   for(unsigned e=0;e<es.size();++e)if(g>>e&1){auto [i,j]=es[e];adj[i]|=1u<<j;adj[j]|=1u<<i;}
   vector<vector<Mask>> cc(V+1);
   for(Mask w=1;w<=V;++w){Mask todo=w;while(todo){Mask c=todo&-todo,fr=c;
    while(fr){unsigned i=__builtin_ctz(fr);fr&=fr-1;Mask a=adj[i]&w&~c;c|=a;fr|=a;}
    cc[w].push_back(c);todo&=~c;}}
   vector<bool> psd(V+1);psd[V]=true;
   // Every force increases the blue bitmask, so this is exact DP over all legal chronologies.
   for(int b=int(V)-1;b>=0;--b)for(Mask c:cc[V^b])for(int i=0;i<n;++i)if(b>>i&1){
    Mask t=adj[i]&c;if(t&&!(t&(t-1))&&psd[b|t])psd[b]=true;
   }
   for(Mask b=0;b<=V;++b)if(psd[b]){
    ++forcing;Mask W=V^b;int T=(__builtin_popcount(W)+1)/2;
    int M=0;for(Mask c:cc[W])M=max(M,__builtin_popcount(c));
    bool descent=M<=T;
    for(Mask c:cc[W])for(int i=0;i<n;++i)if(b>>i&1){Mask v=adj[i]&c;
     if(!v||(v&(v-1)))continue;
     ++slides;Mask bp=(b^(1u<<i))|v,Wp=V^bp;
     assert(psd[bp]);
     for(Mask d:cc[Wp])assert(!(d&c)||!(d&~c));
     if(__builtin_popcount(c)>T){
      descent=true;for(Mask d:cc[Wp])assert(__builtin_popcount(d)<__builtin_popcount(c));
     }
     int maxcode=1;for(int z=0;z<n;++z)maxcode*=3;
     for(int code=0;code<maxcode;++code){
      ++weighted;array<int,5>w{};int q=code;for(int z=0;z<n;++z){w[z]=q%3;q/=3;}
      auto wt=[&](Mask a){int r=0;for(int z=0;z<n;++z)if(a>>z&1)r+=w[z];return r;};
      auto mx=[&](Mask a){int r=0;for(int z=0;z<n;++z)if(a>>z&1)r=max(r,w[z]);return r;};
      if(2*wt(c)<=wt(W)+mx(b))continue;
      ++heavy;for(Mask d:cc[Wp])if(2*wt(d)>wt(Wp)+mx(bp))assert(!(d&~(c^v)));
     }
    }
    assert(descent);
   }
  }
 }
 cout<<"graphs="<<graphs<<" forcing_sets="<<forcing<<" legal_slides="<<slides<<" weighted_slide_cases="<<weighted<<" heavy_slide_cases="<<heavy<<"\nPASS\n";
}
