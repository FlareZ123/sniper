// Independent complete ternary sign enumeration for the binary reduction.
#include <array>
#include <iostream>
#include <algorithm>
#include <cassert>
using namespace std;
int best[1<<15], w[16], code[16][16];
long long leaves=0;
void go(int g,int s){
 if(g==16){ ++leaves; best[s]=min(best[s],*max_element(w,w+16)); return; }
 go(g+1,s);
 for(int a=0;a<16;a++)w[a]+=code[g][a];
 go(g+1,s|(1<<(g-1)));
 for(int a=0;a<16;a++)w[a]-=2*code[g][a];
 go(g+1,s|(1<<(g-1)));
 for(int a=0;a<16;a++)w[a]+=code[g][a];
}
int main(){
 fill(best,best+(1<<15),16);
 for(int g=1;g<16;g++)for(int a=0;a<16;a++)code[g][a]=__builtin_parity(g&a)?-1:1;
 go(1,0); assert(leaves==14348907);
 int hist[16]={};int A=0,B=0;
 for(int s=0;s<(1<<15);s++){
  ++hist[best[s]]; bool aa=false,bb=false;int n=__builtin_popcount(s);
  if(n==7)for(int a=1;a<16;a++){
   bool ok=true;for(int g=1;g<16;g++)if((s>>(g-1)&1)&&code[g][a]!=-1)ok=false;
   aa|=ok;
  }
  if(n==11)for(int u=1;u<16;u++)for(int v=u+1;v<16;v++)
   if(!(s>>(u-1)&1)&&!(s>>(v-1)&1)&&!(s>>((u^v)-1)&1))bb=true;
  if(aa||bb){assert(best[s]==5);A+=aa;B+=bb;} else assert(best[s]<=4);
 }
 for(int k=0;k<16;k++)if(hist[k])cout<<k<<' '<<hist[k]<<'\n';
 cout<<"A "<<A<<" B "<<B<<" leaves "<<leaves<<'\n';
}
