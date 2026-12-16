#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
int main(){
  constexpr int n=3,m=3,N=27;vector<uint32_t>a(N);
  for(int u=0;u<N;u++)for(int v=0;v<u;v++){
    int x[3]={u/9,u/3%3,u%3},y[3]={v/9,v/3%3,v%3},h=0;
    while(x[h]==y[h])h++;bool ok=true;
    for(int t=h+1;t<n;t++)if(x[t]!=y[h]||y[t]!=x[h])ok=false;
    if(ok){a[u]|=1u<<v;a[v]|=1u<<u;}
  }
  int best[3]={N+1,N+1,N+1};uint64_t counts[3]={},empty[3]={};
  uint32_t all=(1u<<N)-1;
  for(uint32_t D=0;D<=all;D++){
    int p=__builtin_popcount(D);if(p>best[1]&&p>best[2])continue;
    bool ok=true;int maxout=0;
    for(int u=0;u<N;u++)if(D&(1u<<u)){
      int t=__builtin_popcount(a[u]&~D);if(t>maxout)maxout=t;
      if(maxout>2){ok=false;break;}
    }else if(!(a[u]&D)){ok=false;break;}
    if(!ok)continue;
    bool e=false;for(int u=0;u<N;u+=m)if(!(D&(7u<<u)))e=true;
    for(int k=1;k<=2;k++)if(maxout<=k&&p<=best[k]){
      if(p<best[k]){best[k]=p;counts[k]=empty[k]=0;}
      counts[k]++;empty[k]+=e;
    }
  }
  for(int k=1;k<=2;k++)cout<<"k="<<k<<" minimum="<<best[k]<<" count="<<counts[k]<<" with_empty="<<empty[k]<<"\n";
  assert(best[1]==18&&counts[1]==10&&empty[1]==2);
  assert(best[2]==9&&counts[2]==8&&empty[2]==0);
}
