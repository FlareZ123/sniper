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
int m[4],ys[Q],zcount[4],y2; uint64_t nodes=0,leaves=0;
unsigned rot(unsigned m,int s){return ((m<<s)|(m>>(Q-s)))&FULL;}
void dfs(unsigned xs,array<unsigned,4> mask){
 ++nodes;
 if(xs==FULL){++leaves;cout<<y2;for(int x=1;x<17;++x)cout<<' '<<ys[x];cout<<'\n';return;}
 int best=-1,nb=18;unsigned avail=0;
 for(unsigned u=FULL^xs;u;u&=u-1){int x=countr_zero(u);unsigned z=FULL;for(int k=0;k<4;++k)z&=~rot(mask[k],(m[k]*x)%17);int n=popcount(z);if(n<nb){best=x;nb=n;avail=z;if(n<=1)break;}}
 if(!nb)return;
 while(avail){int y=countr_zero(avail);avail&=avail-1;ys[best]=y;array<unsigned,4> nm=mask;bool isz[4];for(int k=0;k<4;k++){int v=(y-m[k]*best%17+17)%17;isz[k]=v==0;if(v||++zcount[k]==2)nm[k]|=1u<<v;}dfs(xs|(1u<<best),nm);for(int k=0;k<4;++k)if(isz[k])--zcount[k];}
}
int main(int argc,char**argv){assert(argc==3);m[0]=0;m[1]=1;m[2]=atoi(argv[1]);m[3]=atoi(argv[2]);for(y2=2;y2<17;y2++){array<unsigned,4> mask;mask.fill((1u<<1)|(1u<<y2));dfs(1,mask);cerr<<"pair="<<y2<<" nodes="<<nodes<<" leaves="<<leaves<<"\n";}cerr<<"total nodes="<<nodes<<" leaves="<<leaves<<"\n";}
