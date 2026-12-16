// Independent direct RREF census, no dependency enumeration.
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
const int H[8][4]={{0x1,0x2,0x4,0x8},{0x10,0x20,0x40,0x80},{0x100,0x200,0x9f,0x1ea},{0x2a4,0x110,0x3d7,0x3f6},{0x33d,0x301,0x36a,0x258},{0x198,0x213,0xb9,0x1a6},{0x1bc,0x21b,0x98,0x142},{0x2c,0x5b,0x182,0x295}};
int main(){unsigned mask[1024]={};for(int c=0;c<8;c++){bool seen[1024]={};for(int z=1;z<16;z++){int a=0;for(int j=0;j<4;j++)if(z>>j&1)a^=H[c][j];assert(a>0&&a<1024&&!seen[a]);seen[a]=1;mask[a]|=1u<<c;}}
 uint64_t count=0,bad=0;for(int piv=0;piv<1024;piv++)if(__builtin_popcount((unsigned)piv)==4){vector<int> ps;for(int i=0;i<10;i++)if(piv>>i&1)ps.push_back(i);array<int,4> a;vector<pair<int,int>> free;for(int i=0;i<4;i++){a[i]=1<<ps[i];for(int j=ps[i]+1;j<10;j++)if(!(piv>>j&1))free.push_back({i,j});}for(unsigned m=0;m<(1u<<free.size());m++){if(m){auto [i,j]=free[__builtin_ctz(m)];a[i]^=1<<j;} // enumerate free bits in Gray-code order
 unsigned hit=0;int b[16]={};for(int z=1;z<16;z++){b[z]=b[z&(z-1)]^a[__builtin_ctz((unsigned)z)];hit|=mask[b[z]];}count++;if(hit==255)bad++;}}
 assert(count==53743987&&bad==0);cout<<"RREF spaces="<<count<<" common_transversals="<<bad<<" PASS\n";}
