// Independent small-n check: enumerate rotations of GP(n,3), then exact face cover.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
int main(){for(int n=7;n<=10;n++){
 int N=2*n, best=-1000000,bestF=0;uint32_t full=(1u<<N)-1;
 vector<array<int,3>> a(N),rev(N);
 for(int i=0;i<n;i++){a[i]={(i+n-1)%n,(i+1)%n,n+i};a[n+i]={n+(i+n-3)%n,n+(i+3)%n,i};}
 for(int v=0;v<N;v++)for(int j=0;j<3;j++){auto w=a[v][j];auto k=find(a[w].begin(),a[w].end(),v)-a[w].begin();assert(k<3);rev[v][j]=k;}
 for(uint32_t rot=0;rot<=full;rot++){
  uint64_t seen=0;vector<uint32_t> faces;
  for(int d=0;d<3*N;d++)if(!(seen>>d&1)){
    int x=d;uint32_t mask=0;do{
      assert(!(seen>>x&1));seen|=1ull<<x;int u=x/3,j=x%3,v=a[u][j];mask|=1u<<u;
      x=3*v+(rev[u][j]+1+(rot>>v&1))%3;
    }while(x!=d);faces.push_back(mask);
  }
  int F=faces.size();bestF=max(bestF,F);if(F-2<=best)continue;
  int T=F;vector<uint32_t> uni(1<<F);for(int m=1;m<(1<<F);m++){
    int b=__builtin_ctz(m);uni[m]=uni[m&(m-1)]|faces[b];if(uni[m]==full)T=min(T,__builtin_popcount((unsigned)m));
  }
  best=max(best,F-2*T);
 }
 int g=(n-best)/2;assert(g==(n%2?2:3));assert(1+(n-bestF)/2==(n==10?2:1));cout<<n<<" rotations "<<(1u<<N)<<" score "<<best<<" genus "<<g<<" ordinary "<<1+(n-bestF)/2<<"\n";
}}
