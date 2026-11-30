// Exhaustive direct rank-three certificate over F_2. No symmetry reduction.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;using U=uint32_t;using L=uint64_t;
const U H[7][4]={{0x1,0x2,0x4,0x8},{0x10,0x20,0x40,0x80},{0x100,0x200,0x159,0x400},{0x74e,0xd6,0x63d,0x230},{0x6d7,0x2c7,0x746,0x674},{0x198,0x213,0x17f,0x44c},{0x16,0x18b,0x2ca,0x422}};
int rank3(unsigned used){int b[3]={},r=0;for(int a=1;a<8;a++)if(used>>a&1){int x=a;while(x){int j=31-__builtin_clz((unsigned)x);if(b[j])x^=b[j];else{b[j]=x;r++;break;}}}return r;}
int active(U z,const array<int,7>&w){unsigned used=0;for(int i=0;i<7;i++)if((z>>(4*i))&15)used|=1u<<w[i];return rank3(used);}
int main(){for(int i=0;i<7;i++){for(int z=1;z<16;z++){U v=0;for(int j=0;j<4;j++)if(z>>j&1)v^=H[i][j];assert(v!=0&&v<2048);}}
 long long total=0,spanning=0,unionspanning=0,solutions=0;int maxnull=0;
 for(int code=0;code<823543;code++){int c=code;array<int,7>w{};unsigned used=0;for(int&i:w){i=1+c%7;c/=7;used|=1u<<i;}total++;if(rank3(used)<3)continue;spanning++;
 L piv[33]={};U repr[33]={};vector<U> ker;U support=0;
 for(int j=0;j<28;j++){int i=j/4;L a=0;for(int t=0;t<3;t++)if(w[i]>>t&1)a|=(L)H[i][j%4]<<(11*t);U r=1u<<j;
  while(a){int p=63-__builtin_clzll(a);if(piv[p]){a^=piv[p];r^=repr[p];}else{piv[p]=a;repr[p]=r;break;}}
  if(!a){ker.push_back(r);support|=r;}}
 if((int)ker.size()>maxnull)maxnull=ker.size();if(active(support,w)<3)continue;unionspanning++;
 vector<U> ss{0};for(U z:ker){int n=ss.size();for(int j=0;j<n;j++){U v=ss[j]^z;assert(active(v,w)<3);ss.push_back(v);solutions++;}}
 }
 assert(total==823543);cout<<"assignments="<<total<<" spanning="<<spanning<<" max_nullity="<<maxnull<<" union_spanning="<<unionspanning<<" explicit_kernel_combinations="<<solutions<<" no rank-three solution\n";
}
