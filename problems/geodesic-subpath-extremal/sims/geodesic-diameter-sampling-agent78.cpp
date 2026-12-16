// Exact upper bounds by induced-subgraph sampling. C++17, no floating point.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using ll=long long;
using Sig=array<int,7>; // E,P2A,P2B,P3,P4A,P4B,P5 (A/B = endpoint side)
struct Hash { size_t operator()(const Sig& v) const {
  uint64_t h=0x9e3779b97f4a7c15ull;
  for(int x:v) h=(h^(x+0x9e3779b97f4a7c15ull))*0xbf58476d1ce4e5b9ull;
  return h^(h>>32);
}};
int a,b=6, row[6]; ll nodes;
unordered_set<Sig,Hash> seen;
ll choose(int x,int y){ if(x<y)return 0; ll z=1; for(int i=1;i<=y;++i)z=z*(x-i+1)/i;return z; }
ll target(int n){int t=n%3, k=(n-(t==0?6:t==1?10:8))/3;ll p=1;for(int i=0;i<k;++i)p*=3;return ((t==0?121:t==1?529:253)*p+66*k+(t==0?-9:t==1?31:11))/4;}
Sig signature(){
  int col[6]={}, c[6][6]={},d[6][6]={},p[6][6]={}; Sig out{};
  for(int i=0;i<a;++i){out[0]+=__builtin_popcount(row[i]);
    for(int x=row[i];x;x&=x-1)col[__builtin_ctz(x)]|=1<<i;
    for(int j=0;j<i;++j)out[1]+=(c[i][j]=c[j][i]=__builtin_popcount(row[i]&row[j]));}
  for(int i=0;i<b;++i)for(int j=0;j<i;++j)out[2]+=(d[i][j]=d[j][i]=__builtin_popcount(col[i]&col[j]));
  for(int i=0;i<a;++i)for(int j=0;j<i;++j)if(!c[i][j]){
    int z=0;for(int k=0;k<a;++k)z+=c[i][k]*c[j][k];out[4]+=p[i][j]=p[j][i]=z;}
  for(int i=0;i<b;++i)for(int j=0;j<i;++j)if(!d[i][j]){
    int z=0;for(int k=0;k<b;++k)z+=d[i][k]*d[j][k];out[5]+=z;}
  for(int i=0;i<a;++i)for(int j=0;j<b;++j)if(!(row[i]>>j&1)){
    int z=0;for(int x=col[j];x;x&=x-1)z+=c[i][__builtin_ctz(x)];
    if(z)out[3]+=z;else for(int x=col[j];x;x&=x-1)out[6]+=p[i][__builtin_ctz(x)];}
  return out;
}
// Independent literal BFS scorer. Check every enumerated matrix through a=4,
// and every 257th matrix thereafter; the proof uses the formulas, not sampling.
Sig bfs(){int n=a+b,adj[12]={};Sig out{};for(int i=0;i<a;++i){adj[i]=row[i]<<a;
    for(int x=row[i];x;x&=x-1)adj[a+__builtin_ctz(x)]|=1<<i;}
  for(int root=0;root<n;++root){int ds[12],p[12]={},q[12],h=0,t=0;fill(ds,ds+n,-1);q[t++]=root;ds[root]=0;p[root]=1;
    while(h<t){int u=q[h++];if(ds[u]>=5)continue;for(int x=adj[u];x;x&=x-1){int v=__builtin_ctz(x);
      if(ds[v]<0){ds[v]=ds[u]+1;q[t++]=v;}if(ds[v]==ds[u]+1)p[v]+=p[u];}}
    for(int v=root+1;v<n;++v)if(ds[v]>0){int k=ds[v];int ix=k==1?0:k==2?(root<a?1:2):k==3?3:k==4?(root<a?4:5):6;out[ix]+=p[v];}}
  return out;
}
// Double-lex enumeration: rows and columns both nondecreasing. cut marks
// boundaries where column prefixes already differ, with MSB the first column.
void rec(int i,int lo,int cut){if(i==a){++nodes;Sig p=signature();if(a<=4||nodes%257==0)assert(p==bfs());seen.insert(p);return;}
  for(int x=lo;x<(1<<b);++x){int bad=(x>>1)&~x&((1<<(b-1))-1);if(bad&~cut)continue;
    row[i]=x;rec(i+1,x,cut|((x^(x>>1))&((1<<(b-1))-1)));}}
int main(){const int X[7]={1,2,1,2,3,2,3},Y[7]={1,1,2,2,2,3,3};ll upper[31][16]={};
  for(a=1;a<=6;++a){nodes=0;seen.clear();rec(0,0,0);cout<<"sample "<<a<<"x"<<b<<" matrices "<<nodes<<" signatures "<<seen.size()<<"\n";
    for(int n=16;n<=30;++n)for(int r=1;r<=n/2;++r)if(min(r,6)==a){int s=n-r;ll den=1,ww[7]={},dd[7];
      for(int i=0;i<7;++i){dd[i]=choose(a,X[i])*choose(b,Y[i]);if(dd[i])den=lcm(den,dd[i]);else assert(choose(r,X[i])*choose(s,Y[i])==0);}
      for(int i=0;i<7;++i)if(dd[i])ww[i]=choose(r,X[i])*choose(s,Y[i])*(den/dd[i]);
      ll best=0;for(const Sig& p:seen){ll z=n*den;for(int i=0;i<7;++i)z+=ww[i]*p[i];best=max(best,z);}
      upper[n][r]=best/den;assert(upper[n][r]<target(n));}}
  for(int n=16;n<=30;++n){ll v=0;int rmax=0;for(int r=1;r<=n/2;++r){assert(upper[n][r]>0);if(upper[n][r]>v){v=upper[n][r];rmax=r;}}
    cout<<n<<" max "<<v<<" split "<<rmax<<"+"<<n-rmax<<" target "<<target(n)<<" margin "<<target(n)-v<<" PASS\n";}
}
