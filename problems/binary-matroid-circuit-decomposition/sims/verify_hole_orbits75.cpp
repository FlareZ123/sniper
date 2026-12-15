// Independent coverage verifier: use full masks, not cycle-space compression.
// Input lines are index, representative mask, asserted orbit size.
#include <array>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint32_t;
U lut[2][4][256];
U transform(U a,int g){return lut[g][0][a&255]|lut[g][1][a>>8&255]|lut[g][2][a>>16&255]|lut[g][3][a>>24];}
int main(){
 for(int g=0;g<2;g++)for(int j=0;j<4;j++)for(U s=0;s<256;s++){
  U z=0;for(int l=0;l<8;l++)if(s>>l&1){int x=8*j+l;
   // inverse cyclic rotation and the reverse elementary transvection.
   int y=g==0?(x>>1)|((x&1)<<4):x^((x&1)<<1);z|=1u<<y;
  }lut[g][j][s]=z;
 }
 std::vector<uint64_t> seen(size_t(1)<<25);std::vector<U> queue;queue.reserve(10000000);
 auto mark=[&](U x){U i=x>>7;uint64_t bit=uint64_t(1)<<((x>>1)&63);if(seen[i]&bit)return false;seen[i]|=bit;return true;};
 U index,h;uint64_t expected,total=0;int count=0;
 while(std::cin>>index>>h>>expected){int z=0;for(int t=1;t<32;t++)if(h>>t&1)z^=t;
  if((h&1)||z||!mark(h)){std::cerr<<"invalid or repeated representative\n";return 1;}
  queue.clear();queue.push_back(h);for(size_t i=0;i<queue.size();i++)for(int g=0;g<2;g++){U y=transform(queue[i],g);if(mark(y))queue.push_back(y);}
  if(queue.size()!=expected){std::cerr<<"incorrect orbit size\n";return 1;}total+=queue.size();count++;
 }
 if(!std::cin.eof()||total!=(uint64_t(1)<<26)){std::cerr<<"coverage failure\n";return 1;}
 std::cout<<"PASS "<<count<<" disjoint full-mask GL(5,2) orbits cover "<<total<<" Eulerian subsets\n";
}
