// Exhaustive projective-point checker for rank-three twofold trades of size 10+10 over F_3.
// g++ -O3 -std=c++17 rank_three_trade_agent47.cpp -o trade && ./trade
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <cstdint>
#include <cassert>
using namespace std;
using Mask=array<uint64_t,6>;
struct Vec{int a,b;};
Vec vv(int x){return{x%3,x/3};}
int mod(int x){return (x%3+3)%3;}
int projective[729],num=0;
int enc(int x0,int x1,int x2,int x3,int x4,int x5){return mod(x0)+3*mod(x1)+9*mod(x2)+27*mod(x3)+81*mod(x4)+243*mod(x5);}
int count(Mask const &m){int c=0;for(auto w:m)c+=__builtin_popcountll(w);return c;}
int meet(Mask const &a,Mask const &b){int c=0;for(int i=0;i<6;i++)c+=__builtin_popcountll(a[i]&b[i]);return c;}
bool disj(Mask const&a,Mask const&b){for(int i=0;i<6;i++)if(a[i]&b[i])return false;return true;}
Mask space[2][9][9][81];
void init(){
 for(int x=1;x<729;x++){
  if(projective[x])continue; int a[6],y=x;for(int k=0;k<6;k++){a[k]=y%3;y/=3;}int nx=enc(-a[0],-a[1],-a[2],-a[3],-a[4],-a[5]);
  projective[x]=projective[nx]=++num;
 }assert(num==364);
 for(int side=0;side<2;side++)for(int u=0;u<9;u++)for(int f=0;f<9;f++)for(int F=0;F<81;F++){
  auto U=vv(u),f0=vv(f);int a=F%3,b=F/3%3,c=F/9%3,d=F/27;
  Mask &m=space[side][u][f][F];
  for(int t=0;t<3;t++)for(int x=0;x<3;x++)for(int y=0;y<3;y++)if(t||x||y){
   int l=f0.a*x+f0.b*y;int p0=U.a*t+a*x+b*y,p1=U.b*t+c*x+d*y;
   int z=side==0?enc(p0,p1,l,t,x,y):enc(p0,p1,t,l,x,y);
   int i=projective[z]-1;assert(i>=0);m[i/64]|=1ull<<(i%64);
  }assert(count(m)==13);
 }
}
struct P{int u,v,f,g,F,G;Mask const *A,*B;};
vector<P> ps[9];
using Bits=vector<uint64_t>;
vector<array<Bits,9>> adj[9];
uint64_t nodes[10]={},solutions=0;
bool comp(P const&a,P const&b){return disj(*a.A,*b.A)&&disj(*a.B,*b.B)&&meet(*a.A,*b.B)==1&&meet(*a.B,*b.A)==1;}
void dfs(array<Bits,9>const&avail,int used,int depth){++nodes[depth];if(depth==8){++solutions;return;}int best=-1,nmin=1<<30;for(int u=1;u<9;u++)if(!(used>>u&1)){int n=0;for(auto w:avail[u])n+=__builtin_popcountll(w);if(!n)return;if(n<nmin){nmin=n;best=u;}}
 for(int k=0;k<(int)avail[best].size();k++){auto w=avail[best][k];while(w){int i=k*64+__builtin_ctzll(w);w&=w-1;array<Bits,9>next;for(int u=1;u<9;u++)if(!(used>>u&1)&&u!=best){auto &a=avail[u];auto &b=adj[best][i][u];next[u].resize(a.size());for(int j=0;j<(int)a.size();j++)next[u][j]=a[j]&b[j];}dfs(next,used|(1<<best),depth+1);}}
}
int main(){init();auto &A0=space[0][0][0][0];auto &B0=space[1][0][0][0];
 for(int u=1;u<9;u++)for(int v=1;v<9;v++)for(int f=1;f<9;f++)for(int g=1;g<9;g++)for(int F=0;F<81;F++){
  auto &A=space[0][u][f][F];if(!disj(A,A0)||meet(A,B0)!=1)continue;
  for(int G=0;G<81;G++){
   auto &B=space[1][v][g][G];if(!disj(B,B0)||meet(B,A0)!=1||meet(A,B)!=4)continue;
   ps[u].push_back({u,v,f,g,F,G,&A,&B});
  }
 }
 for(int u=1;u<9;u++){cout<<"group "<<u<<" size "<<ps[u].size()<<"\n";adj[u].resize(ps[u].size());for(int i=0;i<(int)ps[u].size();i++)for(int w=1;w<9;w++)if(w!=u)adj[u][i][w].resize((ps[w].size()+63)/64);}
 for(int u=1;u<9;u++)for(int w=u+1;w<9;w++){uint64_t e=0;for(int i=0;i<(int)ps[u].size();i++)for(int j=0;j<(int)ps[w].size();j++)if(comp(ps[u][i],ps[w][j])){adj[u][i][w][j/64]|=1ull<<(j%64);adj[w][j][u][i/64]|=1ull<<(i%64);++e;}cout<<"edge "<<u<<","<<w<<" "<<e<<"\n";}cout<<flush;
 array<Bits,9>a;for(int u=1;u<9;u++){a[u].resize((ps[u].size()+63)/64,~0ull);if(ps[u].size()%64)a[u].back()=(1ull<<(ps[u].size()%64))-1;}
 dfs(a,0,0);cout<<"solutions "<<solutions<<"\nnodes";for(auto n:nodes)cout<<" "<<n;cout<<"\n";
}
