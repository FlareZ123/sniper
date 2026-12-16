#include <array>
#include <bit>
#include <cassert>
#include <iostream>
#include <algorithm>
using namespace std;
using U=unsigned;
int main(){
 const int a[20][3]={{2,3,4},{2,3,4},{0,1,5},{0,1,6},{0,1,7},{2,8,9},{3,8,10},{4,8,11},{5,6,7},{5,11,12},{13,14,6},{7,9,12},{9,11,19},{10,14,17},{10,13,18},{17,18,19},{17,18,19},{15,16,13},{15,16,14},{15,16,12}};
 array<U,21> adj{}; for(int i=0;i<20;i++)for(int j:a[i])adj[i]|=1u<<j;
 auto connected=[&](){U seen=1;for(int k=0;k<20;k++)for(int i=0;i<20;i++)if(seen>>i&1)seen|=adj[i];return seen==(1u<<20)-1;};
 for(int i=0;i<20;i++){assert(popcount(adj[i])==3);assert(!(adj[i]>>i&1));for(int j=0;j<20;j++)assert(bool(adj[i]>>j&1)==bool(adj[j]>>i&1));}
 assert(connected());for(int i=0;i<20;i++)for(int j:a[i])if(i<j){adj[i]^=1u<<j;adj[j]^=1u<<i;assert(connected());adj[i]^=1u<<j;adj[j]^=1u<<i;}
 for(auto [u,v]: {pair{6,10},pair{15,17}}){
  adj[u]^=1u<<v;adj[v]^=1u<<u;
  int C[4][4],D[4][4];for(auto& row:C)fill(begin(row),end(row),-1);for(auto& row:D)fill(begin(row),end(row),99);
  for(U s=0;s<(1u<<20);s++){
   bool cy=true,dom=true;for(int i=0;i<20;i++)if(i!=u&&i!=v){int z=s>>i&1,n=popcount(s&adj[i]);if(z&&n!=2)cy=false;if(n<1+z)dom=false;}
   int x=s>>u&1,y=s>>v&1,p=popcount(s&adj[u]),q=popcount(s&adj[v]),w=popcount(s);
   for(int e=0;e<2;e++)for(int f=0;f<2;f++){
    int i=2*e+x,j=2*y+f;
    if(cy&&(!x||p+e==2)&&(!y||q+f==2))C[i][j]=max(C[i][j],w);
    if(dom&&p+e>=1+x&&q+f>=1+y)D[i][j]=min(D[i][j],w);
   }
  }
  cout<<"ports "<<u<<","<<v<<"\n";for(auto& row:C){for(int x:row)cout<<x<<" ";cout<<"\n";}for(auto& row:D){for(int x:row)cout<<x<<" ";cout<<"\n";}
  assert(C[0][0]==12);for(auto& row:C)for(int x:row)assert(x<=12);
  if(u==15){const int C0[4][4]={{12,12,12,-1},{12,12,-1,-1},{12,12,12,-1},{-1,-1,-1,12}},D0[4][4]={{13,13,13,13},{13,13,13,13},{13,13,13,12},{12,12,13,13}};for(int i=0;i<4;i++)for(int j=0;j<4;j++){assert(C[i][j]==C0[i][j]);assert(D[i][j]==D0[i][j]);}}
  else {const int h[]={0,-4,1,-2};for(int i=0;i<4;i++)for(int j=0;j<4;j++)assert(3*D[i][j]>=37+h[j]-h[i]);assert(D[0][1]+D[1][2]+D[2][0]==37);assert(D[0][0]==13);assert(D[0][1]+D[1][0]==25);}
  adj[u]^=1u<<v;adj[v]^=1u<<u;
 }
 constexpr int u=6,v=10;adj[u]^=1u<<v;adj[v]^=1u<<u;adj[u]|=1u<<20;adj[v]|=1u<<20;adj[20]=(1u<<u)|(1u<<v);
 int c=0,d[2][2]={{22,22},{22,22}};long good=0,feas[2][2]={};
 for(U s=0;s<(1u<<21);s++){
  bool cy=true,dom=true;for(int i=0;i<21;i++){int z=s>>i&1,n=popcount(s&adj[i]);if(z&&n!=2)cy=false;if(i!=20&&n<1+z)dom=false;}
  int w=popcount(s),z=s>>20&1,n=popcount(s&adj[20]);if(cy){good++;c=max(c,w);}if(dom)for(int e=0;e<2;e++)if(n+e>=1+z){feas[e][z]++;d[e][z]=min(d[e][z],w);}
 }
 assert(c==13&&good==135&&d[0][0]==13&&d[0][1]==14&&d[1][0]==13&&d[1][1]==13);
 cout<<"one-port c="<<c<<" good="<<good<<"\n";for(int e=0;e<2;e++)for(int z=0;z<2;z++)cout<<e<<z<<" min="<<d[e][z]<<" count="<<feas[e][z]<<"\n";
}
