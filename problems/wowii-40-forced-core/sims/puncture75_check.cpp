// Independent exhaustive diagnostic of the arbitrary-forest two-label theorem.
// All labelled simple forests on 3..7 vertices, d0=0, d1=1, l=2.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using E=pair<int,int>;
struct DSU {
  array<int,12> p{};
  DSU(){for(int i=0;i<12;i++) p[i]=i;}
  int root(int i){while(i!=p[i]) i=p[i]; return i;}
  bool join(int i,int j){i=root(i);j=root(j);if(i==j)return false;p[i]=j;return true;}
};
bool forest(const vector<E>& e, int del=-1) {
  DSU d; for(auto [u,v]:e) if(u!=del&&v!=del&&!d.join(u,v))return false;
  return true;
}
bool connected(const vector<E>& e,int x,int y,int del=-1){
  DSU d; for(auto [u,v]:e)if(u!=del&&v!=del)d.join(u,v);
  return x!=del&&y!=del&&d.root(x)==d.root(y);
}
int main(){
  for(int n=3;n<=7;n++){
    vector<E> pairs;for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)pairs.emplace_back(u,v);
    uint64_t count=0, equality=0;
    for(uint64_t m=0;m<(1ull<<pairs.size());m++){
      if(__builtin_popcountll(m)>=n)continue;
      vector<E> h; for(size_t j=0;j<pairs.size();j++)if(m>>j&1)h.push_back(pairs[j]);
      if(!forest(h))continue;
      ++count;
      bool criterion=connected(h,0,1)&&connected(h,1,2,0)&&connected(h,0,2,1);
      // Generic graph, stronger than bipartite scope: add label a=n with 3
      // target neighbours and b=n+1 with 2. Compare ALL singleton deletions.
      auto g=h; for(int j:{0,1,2})g.emplace_back(n,j);for(int j:{0,1})g.emplace_back(n+1,j);
      assert(!forest(g)); bool tau2=true;
      for(int v=0;v<n+2;v++)if(forest(g,v)){tau2=false;break;}
      assert(tau2==criterion); equality+=tau2;
    }
    cout<<"n="<<n<<" forests="<<count<<" tau2="<<equality<<" PASS\n";
  }
}
