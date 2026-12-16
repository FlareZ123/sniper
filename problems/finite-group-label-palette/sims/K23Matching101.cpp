#include <array>
#include <vector>
#include <set>
#include <iostream>
#include <cassert>
using namespace std;
using A=array<int,8>;
int main(){
 vector<array<int,2>> ed={{0,3},{0,4},{1,3},{1,4},{2,3},{2,4},{0,5},{1,6},{2,7}};
 vector<A> count[8];
 for(int m=0;m<512;m++){A r={};for(int j=0;j<9;j++)if(m>>j&1)for(int v:ed[j])r[v]++;count[(r[5]&1)|((r[6]&1)<<1)|((r[7]&1)<<2)].push_back(r);}
 vector<int>E;for(int z=0;z<64;z++)if(__builtin_popcount(z&21)%2==0)E.push_back(z);
 int trans[32][32];for(int i=0;i<32;i++)for(int j=0;j<32;j++){int z=0;for(int k=0;k<3;k++)z|=((((E[i]>>(2*k))&3)+((E[j]>>(2*k))&3))&3)<<(2*k);for(int k=0;k<32;k++)if(E[k]==z)trans[i][j]=k;}
 vector<unsigned> masks={0x161d25,0x1d161d,0x1a2e29,0x1c370d,0x153719,0x1d3f1d,0x47cd4701,0x1d371d,0x1d771d};
 vector<set<unsigned>> shifted(masks.size());for(int mi=0;mi<(int)masks.size();mi++)for(int j=0;j<32;j++){unsigned n=0;for(int i=0;i<32;i++)if(masks[mi]>>i&1)n|=1u<<trans[i][j];shifted[mi].insert(n);}
 // B masks from difference response used complemented B bits, not actual. Negate them and translate; group complement is affine.
 for(int mi=0;mi<(int)masks.size();mi++){set<unsigned> s;for(unsigned m:shifted[mi]){unsigned n=0;for(int i=0;i<32;i++)if(m>>i&1){int z=0;for(int k=0;k<3;k++)z|=((-((E[i]>>(2*k))&3))&3)<<(2*k);for(int j=0;j<32;j++)if(E[j]==z)n|=1u<<j;}s.insert(n);}shifted[mi]=s;}
 vector<int> failures(masks.size());int profiles=0,minsz=32;set<unsigned> gs;
 for(int ty=0;ty<(1<<15);ty++){
  A b={},c={};int par=0;for(int i=0;i<5;i++){int t=(ty>>(3*i))&7;b[i]=t&3;c[i]=t>>2;par^=(b[i]&1)^c[i];}
  for(int cv=0;cv<8;cv++){c[5]=cv&1;c[6]=(cv>>1)&1;c[7]=cv>>2;b[5]=1^par^c[5]^c[6]^c[7];b[6]=b[7]=0;unsigned g=0;
   for(int j=0;j<32;j++){
    int a=(b[5]+(E[j]&3))&3,d=(b[6]+((E[j]>>2)&3))&3,e=(b[7]+(E[j]>>4))&3;
    int p=((a&1)^c[5])|(((d&1)^c[6])<<1)|(((e&1)^c[7])<<2);
    for(auto &r:count[p]){int f=0,q=0;for(int i=0;i<8;i++){int z=((i==5?a:i==6?d:i==7?e:b[i])+r[i])&3;f|=((z&1)^c[i])<<i;q|=((z>>1)^c[i])<<i;}
     assert(!(f&224));bool ok=true;for(auto e:ed)if(((f>>e[0])^(f>>e[1]))&1)if(((q>>e[0])^(q>>e[1]))&1){ok=false;break;}
     if(ok){g|=1u<<j;break;}
    }
   }
   profiles++;gs.insert(g);minsz=min(minsz,__builtin_popcount(g));for(int mi=0;mi<(int)masks.size();mi++)for(unsigned m:shifted[mi])if(!(m&g)){failures[mi]++;break;}
  }
 }
 cout<<"profiles "<<profiles<<" distinct-good "<<gs.size()<<" min "<<minsz<<"\n";
 for(int i=0;i<(int)masks.size();i++){cout<<hex<<masks[i]<<dec<<" fail "<<failures[i]<<"\n";assert(!failures[i]);}
}
