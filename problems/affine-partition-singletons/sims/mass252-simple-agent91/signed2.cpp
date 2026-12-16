#include <array>
#include <algorithm>
#include <bit>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
constexpr unsigned Q=17,FULL=(1u<<Q)-1;
int m[5],need[17],cap[5][17],shift[5][17];unsigned forbid[17],ys[17];int dx,dy;uint64_t nodes=0,leaves=0;
unsigned rot(unsigned m,int s){return ((m<<s)|(m>>(Q-s)))&FULL;}
int nchoose(int n,int k){if(n<k)return 0;if(k==1)return n;if(k==2)return n*(n-1)/2;return n*(n-1)*(n-2)/6;}
void dfs(unsigned xs,array<unsigned,5> mask);
void pick(unsigned xs,array<unsigned,5> mask,int x,unsigned cand,unsigned chosen,int k){
 if(k==0){
  auto nm=mask;
  for(unsigned u=chosen;u;u&=u-1){int y=countr_zero(u);for(int j=0;j<5;++j){int z=(y-shift[j][x]+17)%17;if(--cap[j][z]==0)nm[j]|=1u<<z;}}
  ys[x]=chosen;dfs(xs|(1u<<x),nm);
  for(unsigned u=chosen;u;u&=u-1){int y=countr_zero(u);for(int j=0;j<5;++j)++cap[j][(y-shift[j][x]+17)%17];}
  return;
 }
 while(popcount(cand)>=k){unsigned v=cand&(-cand);cand^=v;pick(xs,mask,x,cand,chosen|v,k-1);}
}
void dfs(unsigned xs,array<unsigned,5> mask){
 ++nodes;
 if(xs==FULL){++leaves;cout<<dx<<' '<<dy;for(int x=0;x<17;++x)for(unsigned u=ys[x];u;u&=u-1)cout<<' '<<17*x+countr_zero(u);cout<<'\n';return;}
 int best=-1,nb=100000;unsigned avail=0;
 for(unsigned u=FULL^xs;u;u&=u-1){int x=countr_zero(u);unsigned z=FULL&~forbid[x];for(int k=0;k<5;++k)z&=~rot(mask[k],shift[k][x]);int n=nchoose(popcount(z),need[x]);if(n<nb){best=x;nb=n;avail=z;if(n<=1)break;}}
 if(!nb)return;
 pick(xs,mask,best,avail,0,need[best]);
}
int main(int argc,char**argv){assert(argc==4||argc==5);m[0]=0;m[1]=1;for(int j=2;j<5;++j)m[j]=atoi(argv[j-1]);for(int j=0;j<5;++j)for(int x=0;x<17;++x)shift[j][x]=m[j]*x%17;
 for(int d=0;d<=18;++d){if(argc==5&&d!=atoi(argv[4]))continue;dx=d<17?1:0;dy=d<17?d:d==17?1:0;
  fill(need,need+17,1);++need[0];++need[dx];fill(forbid,forbid+17,0);forbid[0]|=1;forbid[dx]|=1u<<dy;
  for(int j=0;j<5;++j){fill(cap[j],cap[j]+17,1);++cap[j][0];++cap[j][(dy-m[j]*dx+17)%17];}
  uint64_t n0=nodes,l0=leaves;dfs(0,{});cerr<<"d="<<d<<" nodes="<<nodes-n0<<" leaves="<<leaves-l0<<"\n";
 }
 cerr<<"total nodes="<<nodes<<" leaves="<<leaves<<"\n";
}
