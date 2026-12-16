#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
int main() {
  long long graphs=0,pairs=0,comparisons=0,ulc_fail=0;
  for(int A=1;A<=4;A++) for(int B=1;B<=4;B++) {
    int n=A+B;
    for(uint32_t mask=1;mask<(1u<<(A*B));++mask) {
      vector<vector<int>> adj(n);vector<pair<int,int>> E;
      for(int i=0;i<A;i++)for(int j=0;j<B;j++)if(mask>>(i*B+j)&1u){
        adj[i].push_back(A+j);adj[A+j].push_back(i);E.emplace_back(i,A+j);
      }
      vector<int>d(n,-1),par(n,-1),order{0};d[0]=0;
      for(int i=0;i<(int)order.size();i++)for(int w:adj[order[i]])if(d[w]<0){
        par[w]=order[i];d[w]=d[order[i]]+1;order.push_back(w);
      }
      if((int)order.size()!=n)continue;
      ++graphs;long long cnt[8][17]{};
      for(int x=0;x<(1<<(n-1));x++){
        int h[8]={0};
        for(int i=1;i<n;i++)h[order[i]]=h[par[order[i]]]+((x>>(i-1)&1)?1:-1);
        bool ok=true;for(auto [u,v]:E)if(abs(h[u]-h[v])!=1){ok=false;break;}
        if(!ok)continue;for(int i=0;i<n;i++)++cnt[i][h[i]+8];
      }
      auto choose=[](int n,int k){long long z=1;for(int i=1;i<=k;i++)z=z*(n-i+1)/i;return z;};
      for(int v=1;v<n;v++){
        ++pairs;
        for(int j=d[v]%2;j+2<=d[v];j+=2){
          ++comparisons;assert((d[v]+j+2)*cnt[v][j+2+8]<=(d[v]-j)*cnt[v][j+8]);
        }
        for(int k=1;k<d[v];k++){
          int j=2*k-d[v];long long a=cnt[v][j+8],b=cnt[v][j-2+8],c=cnt[v][j+2+8];
          if(a*a*choose(d[v],k-1)*choose(d[v],k+1)<b*c*choose(d[v],k)*choose(d[v],k))++ulc_fail;
        }
      }
    }
  }
  cout<<"PASS LR graphs "<<graphs<<", rooted target pairs "<<pairs<<", comparisons "<<comparisons<<". Stronger ULC failures "<<ulc_fail<<"\n";
}
