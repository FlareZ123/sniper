#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
int main(){
 constexpr int n=20,L=15,R=17; array<uint32_t,n> adj{};vector<pair<int,int>> edges;
 auto edge=[&](int a,int b){assert(a!=b&&!(adj[a]>>b&1));adj[a]|=1u<<b;adj[b]|=1u<<a;edges.emplace_back(a,b);};
 for(int i=2;i<5;i++){edge(0,i);edge(1,i);edge(i,i+3);edge(i+3,8);edge(i+3,i+7);}
 edge(9,11);edge(9,12);edge(11,12);edge(10,13);edge(10,14);edge(13,14);
 for(int i=17;i<20;i++){edge(15,i);edge(16,i);}edge(13,17);edge(14,18);edge(12,19);
 assert(edges.size()==30);
 // Verify that the original cubic graph is connected after deleting any edge.
 for(auto [a,b]:edges){uint32_t reached=1;bool changed=true;while(changed){uint32_t next=reached;for(int u=0;u<n;++u)if(reached>>u&1){uint32_t N=adj[u];if(u==a)N&=~(1u<<b);if(u==b)N&=~(1u<<a);next|=N;}changed=next!=reached;reached=next;}assert(reached==(1u<<n)-1);}
 adj[L]&=~(1u<<R);adj[R]&=~(1u<<L);
 for(int i=0;i<n;++i)assert(__builtin_popcount(adj[i])==(i==L||i==R?2:3));
 int c[4][4],d[4][4];uint32_t cw[4][4]{},dw[4][4]{};for(int i=0;i<4;i++)for(int j=0;j<4;j++){c[i][j]=-1;d[i][j]=n+1;}
 for(uint32_t s=0;s<(1u<<n);++s){int w=__builtin_popcount(s),sl=s>>L&1,sr=s>>R&1;bool good=true,dom=true;
  for(int i=0;i<n;++i)if(i!=L&&i!=R){int bit=s>>i&1,nn=__builtin_popcount(adj[i]&s);if(bit&&nn!=2)good=false;if(nn<1+bit)dom=false;}
  int nl=__builtin_popcount(adj[L]&s),nr=__builtin_popcount(adj[R]&s);
  for(int el=0;el<2;++el)for(int er=0;er<2;++er){int i=2*el+sl,j=2*sr+er;
   if(good&&(!sl||nl+el==2)&&(!sr||nr+er==2)&&w>c[i][j]){c[i][j]=w;cw[i][j]=s;}
   if(dom&&nl+el>=1+sl&&nr+er>=1+sr&&w<d[i][j]){d[i][j]=w;dw[i][j]=s;}
  }
 }
 for(auto &r:c){for(int x:r)cout<<x<<" ";cout<<"\n";}cout<<"D\n";for(auto &r:d){for(int x:r)cout<<x<<" ";cout<<"\n";}
 for(int i=0;i<4;i++)for(int j=0;j<4;j++)cout<<i<<","<<j<<" c="<<c[i][j]<<" cw="<<cw[i][j]<<" d="<<d[i][j]<<" dw="<<dw[i][j]<<"\n";
 assert(c[0][0]==12);for(int i=0;i<4;i++)for(int j=0;j<4;j++){assert(c[i][j]<=12);assert(d[i][j]==((i==2&&j==3)||(i==3&&(j==0||j==1))?12:13));}
}
