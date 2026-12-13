// Exact upward-rounded finite tandem queue reproduction calculation.
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using I=__int128_t;
using L=int64_t;
const L A=1181500,B=999999,C=1000000,G=1000000000000LL;
const L S=2*A+C,H=2*A+2*C,Q=3*A+2*C;
const int K=20,M=K+2;
struct V {L x=0,y=0;};
vector<V> tab;
size_t idx(int u,int k,int w,int x,int y){return ((((size_t)u*M+k)*M+w)*M+x)*M+y;}
V get(int u,int k,int w,int x,int y){return tab[idx(u,k,w,x,y)];}
L ceildiv(I x,L y){assert(x>=0&&y>0);I z=(x+y-1)/y;assert(z<=I(100)*G);return L(z);}
V calc(int d,int j){
 for(int k=K;k>=0;k--)for(int u=K+1;u>=0;u--){
  if(j+u<k)continue;
  for(int w=0;w<=k;w++)for(int x=0;x<=k-w;x++)for(int y=0;y<=k-w-x;y++){
   L up=(k<K&&u<K+1)?(d-1+u)*C+A:0;
   L ar=(k<K&&j+u>k)?A:0, ss=w?S:0, hs=x?H:0, gs=y?Q:0;
   I nx=0,ny=0;
   auto add=[&](L rate,V v,L bx=0,L by=0){nx+=I(rate)*(v.x+bx);ny+=I(rate)*(v.y+by);};
   if(up)add(up,get(u+1,k,w,x,y));
   if(ar)add(ar,get(u,k+1,w+1,x,y));
   if(ss){add(A+C,get(u,k,w-1,x+1,y));add(A,get(u,k,w-1,x,y+1));}
   if(hs)add(hs,get(u,k,w,x-1,y),G,0);
   if(gs)add(gs,get(u,k,w,x,y-1),0,G);
   L den=B+up+ar+ss+hs+gs;
   tab[idx(u,k,w,x,y)]={ceildiv(nx,den),ceildiv(ny,den)};
  }
 }
 return get(0,0,0,0,0);
}
int main(){tab.resize((size_t)M*M*M*M*M);for(auto t:vector<pair<int,int>>{{4,3},{3,1},{2,1},{2,0},{3,2}}){auto v=calc(t.first,t.second);cout<<v.x<<" "<<v.y<<"\n";}}
