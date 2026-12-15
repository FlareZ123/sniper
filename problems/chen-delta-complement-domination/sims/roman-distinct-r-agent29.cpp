#include <algorithm>
#include <array>
#include <cassert>
#include <cmath>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using M=uint32_t;
int pc(M x){return __builtin_popcount(x);}
int bit(M x){return __builtin_ctz(x);}
using A=array<unsigned char,18>;
A exact(const vector<M>& g){
 int n=g.size(); M all=(M(1)<<n)-1; A res{}; fill(res.begin(),res.end(),n);
 for(M s=0;s<=all;s++){
  int count[18]={}; int sz=pc(s);
  for(M z=all^s;z;z&=z-1)count[pc(g[bit(z)]&s)]++;
  int cover=0;
  for(int r=n;r>=1;r--){cover+=count[r];res[r]=min<int>(res[r],n+sz-cover);}
 }
 return res;
}
vector<M> graph(int n,M e){vector<M>g(n);int b=0;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++,b++)if((e>>b)&1){g[i]|=M(1)<<j;g[j]|=M(1)<<i;}return g;}
struct Partition{M flip; vector<int> sizes;};
void parts(int n,int i,vector<int>& a,int k,vector<Partition>& out){
 if(i==n){Partition p{0,vector<int>(k)};for(int v:a)p.sizes[v]++;int b=0;for(int x=0;x<n;x++)for(int y=x+1;y<n;y++,b++)if(a[x]==a[y])p.flip|=M(1)<<b;out.push_back(p);return;}
 for(int j=0;j<=k;j++){a[i]=j;parts(n,i+1,a,max(k,j+1),out);}
}
int main(){
 for(int n=1;n<=7;n++){
  M total=M(1)<<(n*(n-1)/2);
  vector<A> table(total);
  for(M e=0;e<total;e++)table[e]=exact(graph(n,e));
  long long ordinary=0,partition=0; vector<int> best(n+1,-100),reg(n+1,-100);
  vector<Partition> ps; vector<int>a(n);if(n<=6)parts(n,0,a,0,ps);
  vector<vector<int>> caps(ps.size(),vector<int>(n+1));
  for(size_t j=0;j<ps.size();j++)for(int r=1;r<=n;r++)for(int m:ps[j].sizes)caps[j][r]+=min(m,6*r-3);
  for(M e=0;e<total;e++){
   auto g=graph(n,e); bool regular=true;for(M u:g)if(pc(u)!=pc(g[0]))regular=false;
   for(int r=1;r<=n;r++){int v=int(table[e][r])+table[e^(total-1)][r]-n;assert(v<=min(n,6*r-3));best[r]=max(best[r],v);if(regular)reg[r]=max(reg[r],v);ordinary++;}
   for(size_t j=0;j<ps.size();j++){for(int r=1;r<=n;r++){assert(int(table[e][r])+table[e^ps[j].flip][r]<=n+caps[j][r]);partition++;}}
  }
  cout<<"n="<<n<<" ordinary="<<ordinary<<" partition="<<partition<<" maxima:";
  for(int r=1;r<=n;r++)cout<<" r"<<r<<"="<<best[r]<<"/reg"<<reg[r];cout<<endl;
 }
 for(int r=1;r<=4;r++){
  int n=4*r;vector<M> g(n),h(n);
  for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j){if(i/(2*r)==j/(2*r))g[i]|=M(1)<<j;else h[i]|=M(1)<<j;}
  assert(exact(g)[r]==n && exact(h)[r]==3*r);
 }
 // Check the signs of the explicit two-lift, its degree and the exact
 // orthogonality certificate. Pair blocks are either I or the exchange matrix.
 for(int m=2;m<=256;m*=2){
  auto sign=[](int i,int j){return pc(i&j)%2?-1:1;};
  for(int i=0;i<m;i++)for(int j=0;j<m;j++){int dot=0;for(int k=0;k<m;k++)dot+=sign(i,k)*sign(j,k);assert(dot==(i==j?m:0));}
  vector<vector<int>> adj(2*m,vector<int>(2*m));
  for(int i=0;i<m;i++)for(int j=i+1;j<m;j++)for(int b=0;b<2;b++){int v=2*i+b,w=2*j+(b^(sign(i,j)<0));adj[v][w]=adj[w][v]=1;}
  for(int i=0;i<2*m;i++){int d=0;for(int x:adj[i])d+=x;assert(d==m-1);}
  for(int i=0;i<m;i++)for(int j=0;j<m;j++){assert(adj[2*i][2*j]+adj[2*i][2*j+1]==(i==j?0:1));assert(adj[2*i][2*j]-adj[2*i][2*j+1]==(i==j?0:sign(i,j)));}
 }
 for(int r=128;r<=100000;r++){
  int L=ceil(4*sqrt((long double)r*log((long double)r)));
  assert(L<=r && 2/powl((long double)r,4)<1.0L/(4*r+1));
  long long n=2*(long long)floor((4*r-20*sqrt((long double)r))/2);
  assert(n>2*r && log(2.0L)+n*log(3.0L)-81.0L*r/16<0);
 }
 cout<<"PASS distinct Roman r-domination exact partition bounds and regular construction certificates"<<endl;
}
