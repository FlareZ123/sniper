#include <array>
#include <algorithm>
#include <bit>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
constexpr unsigned Q=17, FULL=(1u<<Q)-1;
uint64_t nodes=0, leaves=0; int a,ys[Q];
unsigned rot(unsigned m,int s){return ((m<<s)|(m>>(Q-s)))&FULL;}
void dfs(unsigned xs,unsigned Y,unsigned B,unsigned C){
 ++nodes;
 if(xs==FULL){++leaves; for(int x=0;x<17;++x)cout<<ys[x]<<(x==16?'\n':' ');return;}
 int best=-1,nb=18;unsigned avail=0;
 for(unsigned u=FULL^xs;u;u&=u-1){int x=countr_zero(u);unsigned z=FULL&~(Y|rot(B,x)|rot(C,(a*x)%17));int n=popcount(z);if(n<nb){best=x;nb=n;avail=z;if(n<=1)break;}}
 if(!nb)return;
 while(avail){int y=countr_zero(avail);avail&=avail-1;ys[best]=y;dfs(xs|(1u<<best),Y|(1u<<y),B|(1u<<((y-best+17)%17)),C|(1u<<((y-a*best%17+17)%17)));}
}
int main(int argc,char**argv){a=argc>1?atoi(argv[1]):2;assert(a>=2&&a<=16);ys[0]=0;dfs(1,1,1,1);cerr<<"a="<<a<<" nodes="<<nodes<<" leaves="<<leaves<<"\n";}
