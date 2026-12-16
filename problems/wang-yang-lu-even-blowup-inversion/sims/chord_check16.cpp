#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint64_t;
using Edge=pair<int,int>;

// Independently use graph traversal and enumeration of all kernel vectors,
// rather than Gaussian elimination or union-find.
int a;
vector<Edge> pairs;
array<U,7> counts{};
void check(){
  int n=2*a;
  if(!a){counts[0]++;return;}
  vector<unsigned> crossing(a,0);
  for(int i=0;i<a;++i) for(int j=0;j<a;++j){
    auto [x,y]=pairs[i]; auto [u,v]=pairs[j];
    if((x<u&&u<y)!=(x<v&&v<y)) crossing[i]|=1u<<j;
  }
  for(unsigned signs=0;signs<(1u<<a);++signs){
    vector<unsigned> adj(n,0);
    auto link=[&](int u,int v){adj[u]|=1u<<v;adj[v]|=1u<<u;};
    for(int i=0;i<a;++i){auto [u,v]=pairs[i];int w=(u+1)%n,z=(v+1)%n;
      if(signs>>i&1u){link(u,v);link(w,z);}else{link(u,z);link(w,v);}}
    unsigned remaining=(1u<<n)-1;
    int components=0;
    while(remaining){unsigned frontier=remaining&-remaining, component=0;
      while(frontier){int v=__builtin_ctz(frontier);frontier&=frontier-1;
        component|=1u<<v;frontier|=adj[v]&~component;}
      remaining&=~component;++components;}
    unsigned kernel=0;
    for(unsigned x=0;x<(1u<<a);++x){bool zero=true;
      for(int i=0;i<a;++i){unsigned row=crossing[i]|((signs&(1u<<i)));
        if(__builtin_parity(row&x)){zero=false;break;}}
      kernel+=zero;
    }
    assert(kernel==(1u<<(components-1)));
    int r=a+1-components;assert(r>=0&&r<=a);++counts[r];
  }
}
void enumerate(unsigned available){
  if(!available){check();return;}
  int u=__builtin_ctz(available);available^=1u<<u;
  for(unsigned t=available;t;t&=t-1){int v=__builtin_ctz(t);
    pairs.emplace_back(u,v);enumerate(available^(1u<<v));pairs.pop_back();}
}
int main(){U total=0;
  for(a=0;a<=6;++a){counts.fill(0);enumerate((1u<<(2*a))-1);
    U count=accumulate(counts.begin(),counts.end(),U(0));U expected=1;
    for(int j=a+1;j<=2*a;++j)expected*=j;
    assert(count==expected);
    U cumulative=0; __uint128_t upper=4*a*(1ull<<(2*a)),factor=2*(2*a+1)*(2*a+1);
    cout<<"a="<<a<<" count="<<count<<" ranks=";
    for(int r=0;r<=a;++r){cumulative+=counts[r];if(a)assert(cumulative<=upper*(r+1));upper*=factor;cout<<counts[r]<<",";}
    cout<<"\n";total+=count;
  }cout<<"PASS "<<total<<"\n";
}
