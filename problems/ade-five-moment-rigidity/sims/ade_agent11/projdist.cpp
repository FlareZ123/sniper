#include <cstdint>
#include <vector>
#include <numeric>
#include <algorithm>
#include <cassert>
using namespace std;
// Exact distance update on Z/M x Z/q by adding arbitrary signed copies of generator (a,b), cost r.
// A cycle of permutation +g is discovered from every unvisited vertex. Distance on a cycle is
// min old distance + r * circular distance. Two passes in each orientation suffice.
extern "C" void update(uint16_t* d,int M,int q,int a,int b,int r,int INF){
  int n=M*q;vector<uint8_t> vis(n,0);vector<int> cyc;cyc.reserve(n);
  for(int z=0;z<n;z++)if(!vis[z]){
    cyc.clear();int u=z;
    do {vis[u]=1;cyc.push_back(u);int x=u/q,y=u%q;u=((x+a)%M)*q+(y+b)%q;}while(u!=z);
    int l=cyc.size();if(l<2)continue;
    // two full cyclic sweeps to relax all possible clockwise paths from each source;
    // then two in the opposite direction. No edge weights negative.
    for(int t=0;t<2;t++)for(int j=0;j<l;j++){
      int v=cyc[j],w=cyc[j==0?l-1:j-1];int d0=min(INF,int(d[w])+r);if(d[v]>d0)d[v]=d0;
    }
    for(int t=0;t<2;t++)for(int j=l-1;j>=0;j--){
      int v=cyc[j],w=cyc[j==l-1?0:j+1];int d0=min(INF,int(d[w])+r);if(d[v]>d0)d[v]=d0;
    }
  }
}
extern "C" int verify(const uint16_t* d,const uint16_t* old,int M,int q,int a,int b,int r){
  for(int x=0;x<M;x++)for(int y=0;y<q;y++){
    int u=x*q+y,v=((x+a)%M)*q+(y+b)%q;
    if(d[u]>old[u] || abs(int(d[u])-int(d[v]))>r)return 0;
  }
  return 1;
}
