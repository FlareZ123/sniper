
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <utility>
#include <algorithm>
using namespace std;
using Edge=pair<int,int>;
int main(){
 for(int m=1;m<=4;++m){
  vector<int> gs(m,2);
  if(m==4) gs={2,4,2,4};
  int n=m;vector<Edge> base, optional;
  if(m==1){n=3;base={{0,1},{1,2},{2,0}};}
  else {
   for(int i=0;i<m;i++){
    int g=gs[i], k=g/2,L=i,R=(i+1)%m;
    vector<int> X,Y;
    for(int j=0;j<k;j++){X.push_back(n+j);Y.push_back(n+k+j);}
    X.push_back(L);Y.push_back(R);
    for(int x:X)for(int y:Y)if(x!=L||y!=R)base.push_back({x,y});
    n+=g;
   }
  }
  for(int x=0;x<m;x++)for(int y=x+1;y<m;y++)optional.push_back({x,y});
  uint64_t host_count=0,row_count=0,closure_count=0;
  for(unsigned h=0;h<(1u<<optional.size());h++){
    vector<unsigned> adj(n);
    auto edge=[&](Edge e){adj[e.first]|=1u<<e.second;adj[e.second]|=1u<<e.first;};
    for(auto e:base)edge(e);
    for(unsigned j=0;j<optional.size();j++)if(h>>j&1)edge(optional[j]);
    vector<vector<int>> F(n,vector<int>(n,n));
    unsigned full=(1u<<n)-1;
    vector<unsigned> reach(1u<<n);
    for(int root=0;root<n;root++){
      fill(reach.begin(),reach.end(),0);
      reach[1u<<root]=1u<<root;
      for(unsigned mask=1u<<root;mask<=full;mask++){
        unsigned ends=reach[mask];
        if(!ends)continue;
        int omissions=n-__builtin_popcount(mask);
        while(ends){
          int v=__builtin_ctz(ends);ends&=ends-1;
          F[root][v]=min(F[root][v],omissions);
          unsigned next=adj[v]&~mask;
          while(next){unsigned b=next&-next;next^=b;reach[mask|b]|=b;}
        }
      }
    }
    unsigned selected=(1u<<m)-1;
    auto forced=[&](int w,unsigned K){
      unsigned seen=0;
      while(K){int t=__builtin_ctz(K);K&=K-1;unsigned b=1u<<F[w][t];if(seen&b)return true;seen|=b;}
      return false;
    };
    for(int w=m;w<n;w++){
      if(forced(w,selected)){cerr<<"not DDD m="<<m<<" mask="<<h<<" row="<<w<<"\n";return 1;}
      row_count++;
      unsigned K=selected|(1u<<w);
      while(K!=full){
        unsigned add=0;
        for(int v=m;v<n;v++)if(!(K>>v&1)&&forced(v,K))add|=1u<<v;
        if(!add){cerr<<"not maximal m="<<m<<" mask="<<h<<" seed="<<w<<" K="<<K<<"\n";return 1;}
        K|=add;
      }
      closure_count++;
    }
    host_count++;
  }
  cout<<"m="<<m<<" n="<<n<<" hosts="<<host_count<<" rows="<<row_count<<" closure_seeds="<<closure_count<<" PASS\n";
 }
}
