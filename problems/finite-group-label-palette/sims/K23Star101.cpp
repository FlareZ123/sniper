#include <array>
#include <vector>
#include <set>
#include <iostream>
#include <cassert>
using namespace std;
using A=array<int,7>;
int main(){
 vector<array<int,2>> ed={{0,3},{0,4},{1,3},{1,4},{2,3},{2,4},{0,5},{1,5},{2,6}};
 vector<A> count[4];
 for(int m=0;m<512;m++) {A r={};for(int j=0;j<9;j++)if(m>>j&1)for(int v:ed[j])r[v]++;count[(r[5]&1)|((r[6]&1)<<1)].push_back(r);}
 vector<int> E;for(int z=0;z<16;z++)if(((z&1)^((z>>2)&1))==0)E.push_back(z);
 int trans[8][8];for(int i=0;i<8;i++)for(int j=0;j<8;j++){int z=((E[i]+E[j])&3)|(((((E[i]>>2)+(E[j]>>2))&3))<<2);for(int k=0;k<8;k++)if(E[k]==z)trans[i][j]=k;}
 vector<int> masks={0xbf,0x1f,0x2f,0xf7,0xfd,0xfb,0x7f,0x3d,0x3f,255};
 set<int> allMasks;for(int m:masks)for(int j=0;j<8;j++){int n=0;for(int i=0;i<8;i++)if(m>>i&1)n|=1<<trans[i][j];allMasks.insert(n);}
 int failures=0, profiles=0;set<int> gs;int minimum=8;
 for(int ty=0;ty<(1<<15);ty++){
  A b={},c={};int par=0;for(int i=0;i<5;i++){int t=(ty>>(3*i))&7;b[i]=t&3;c[i]=t>>2;par^=(b[i]&1)^c[i];}
  for(int cv=0;cv<4;cv++) {c[5]=cv&1;c[6]=cv>>1;b[5]=1^par^c[5]^c[6];b[6]=0;int g=0;
   for(int j=0;j<8;j++){
    int a=(b[5]+(E[j]&3))&3,d=(b[6]+(E[j]>>2))&3;
    int p=((a&1)^c[5])|(((d&1)^c[6])<<1);
    for(auto &r:count[p]){int f=0,q=0;for(int i=0;i<7;i++){int z=((i==5?a:i==6?d:b[i])+r[i])&3;f|=((z&1)^c[i])<<i;q|=((z>>1)^c[i])<<i;}
     assert(!(f&96));bool ok=true;for(auto e:ed)if(((f>>e[0])^(f>>e[1]))&1)if(((q>>e[0])^(q>>e[1]))&1){ok=false;break;}
     if(ok){g|=1<<j;break;}
    }
   }
   profiles++;gs.insert(g);minimum=min(minimum,__builtin_popcount((unsigned)g));for(int m:allMasks)if(!(m&g)){failures++;break;}
  }
 }
 cout<<"profiles "<<profiles<<" distinct-good "<<gs.size()<<" min "<<minimum<<" shifted masks "<<allMasks.size()<<" failures "<<failures<<"\n";
 assert(!failures);
}
