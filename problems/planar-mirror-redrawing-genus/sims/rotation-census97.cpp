// Exact independent rotation census for the explicit dodecahedral graph.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
int main() {
  constexpr int n=20;
  const array<array<int,3>,n> a={{{1,10,19},{0,2,8},{1,3,6},{2,19,4},{3,17,5},
    {4,15,6},{5,7,2},{6,14,8},{7,9,1},{8,13,10},{9,11,0},{10,12,18},{11,13,16},
    {12,9,14},{13,7,15},{14,5,16},{15,17,12},{16,4,18},{17,19,11},{18,3,0}}};
  array<int,60> next0{},next1{}; vector<unsigned> moves;
  for(int u=0;u<n;u++) {
    moves.push_back(1u<<u);
    for(int i=0;i<3;i++) {
      int v=a[u][i],j=find(a[v].begin(),a[v].end(),u)-a[v].begin();
      assert(j<3);next0[3*u+i]=3*v+(j+2)%3;next1[3*u+i]=3*v+(j+1)%3;
      if(u<v)moves.push_back((1u<<u)|(1u<<v));
    }
  }
  constexpr unsigned N=1u<<n; vector<unsigned char> genus(N); array<int,6> counts{};
  for(unsigned m=0;m<N;m++) {
    uint64_t used=0; int f=0;
    for(int d=0;d<60;d++)if(!(used>>d&1)) {
      f++;int p=d;
      do {used|=1ull<<p;int v=a[p/3][p%3];p=(m>>v&1)?next1[p]:next0[p];}while(p!=d);
    }
    assert(f<=12 && (12-f)%2==0 && (12-f)/2<6);
    genus[m]=(12-f)/2;counts[genus[m]]++;
  }
  assert((counts==array<int,6>{2,100,2494,47540,411400,587040}));
  for(int g=1;g<=2;g++) {
    vector<unsigned char> seen(N);vector<unsigned> q{0};seen[0]=1;int mx=0;
    for(size_t i=0;i<q.size();i++) {
      auto m=q[i];mx=max(mx,__builtin_popcount(m));
      for(auto x:moves) {auto k=m^x;if(!seen[k]&&genus[k]<=g){seen[k]=1;q.push_back(k);}}
    }
    cout<<"genus "<<g<<" relaxed reach "<<q.size()<<" max weight "<<mx<<" mirror "<<int(seen[N-1])<<"\n";
    if(g==1)assert(q.size()==51&&mx==2&&!seen[N-1]);
    else assert(q.size()==2596&&seen[N-1]);
  }
}
