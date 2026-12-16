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
int m[7],need[17],cap[7][17],shift[7][17];unsigned forbid[17],ys[17];int nx[4],ny[4];uint64_t nodes=0,leaves=0;
unsigned rot(unsigned m,int s){return ((m<<s)|(m>>(Q-s)))&FULL;}
int nchoose(int n,int k){if(n<k)return 0;if(k==1)return n;if(k==2)return n*(n-1)/2;if(k==3)return n*(n-1)*(n-2)/6;if(k==4)return n*(n-1)*(n-2)*(n-3)/24;return n*(n-1)*(n-2)*(n-3)*(n-4)/120;}
void dfs(unsigned xs,array<unsigned,7> mask);
void pick(unsigned xs,array<unsigned,7> mask,int x,unsigned cand,unsigned chosen,int k){
 if(k==0){
  auto nm=mask;
  for(unsigned u=chosen;u;u&=u-1){int y=countr_zero(u);for(int j=0;j<7;++j){int z=(y-shift[j][x]+17)%17;if(--cap[j][z]==0)nm[j]|=1u<<z;}}
  ys[x]=chosen;dfs(xs|(1u<<x),nm);
  for(unsigned u=chosen;u;u&=u-1){int y=countr_zero(u);for(int j=0;j<7;++j)++cap[j][(y-shift[j][x]+17)%17];}
  return;
 }
 while(popcount(cand)>=k){unsigned v=cand&(-cand);cand^=v;pick(xs,mask,x,cand,chosen|v,k-1);}
}
void dfs(unsigned xs,array<unsigned,7> mask){
 ++nodes;
 if(xs==FULL){++leaves;for(int i=0;i<4;i++)cout<<nx[i]<<' '<<ny[i]<<' ';for(int x=0;x<17;++x)for(unsigned u=ys[x];u;u&=u-1)cout<<' '<<17*x+countr_zero(u);cout<<'\n';return;}
 int best=-1,nb=100000;unsigned avail=0;
 for(unsigned u=FULL^xs;u;u&=u-1){int x=countr_zero(u);unsigned z=FULL&~forbid[x];for(int k=0;k<7;++k)z&=~rot(mask[k],shift[k][x]);int n=nchoose(popcount(z),need[x]);if(n<nb){best=x;nb=n;avail=z;if(n<=1)break;}}
 if(!nb)return;
 pick(xs,mask,best,avail,0,need[best]);
}
int main(int argc,char**argv){assert(argc==6);m[0]=0;m[1]=1;for(int j=2;j<7;++j)m[j]=atoi(argv[j-1]);for(int j=0;j<7;++j)for(int x=0;x<17;++x)shift[j][x]=m[j]*x%17;
 int cases=0;
 while(cin>>nx[0]>>ny[0]>>nx[1]>>ny[1]>>nx[2]>>ny[2]>>nx[3]>>ny[3]){
  ++cases;fill(need,need+17,1);fill(forbid,forbid+17,0);
  for(int i=0;i<4;++i){++need[nx[i]];forbid[nx[i]]|=1u<<ny[i];}
  for(int j=0;j<7;++j){fill(cap[j],cap[j]+17,1);for(int i=0;i<4;++i)++cap[j][(ny[i]-m[j]*nx[i]%17+17)%17];}
  dfs(0,{});
  if(cases%10000==0)cerr<<"progress cases="<<cases<<" nodes="<<nodes<<" leaves="<<leaves<<"\n";
 }
 cerr<<"cases="<<cases<<" nodes="<<nodes<<" leaves="<<leaves<<"\n";
}
