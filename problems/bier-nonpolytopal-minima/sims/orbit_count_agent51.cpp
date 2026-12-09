#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
using namespace std;
int main() {
  const array<unsigned,35> U={118,151,171,181,357,569,589,690,713,902,1101,
    1173,1317,1428,1441,1442,1543,1732,2071,2101,2150,2246,2330,2345,2374,
    2444,2691,3113,3172,3280,3296,3408,3716,3842,3872};
  array<uint8_t,4096> in{};
  for(auto u:U){if(u>=4096 || __builtin_popcount(u)!=5 || in[u])return 1;in[u]=1;}
  array<int,12> p{};for(int i=0;i<12;i++)p[i]=i;
  array<uint64_t,36> hist{};
  uint64_t total=0;
  do {
    unsigned tab[3][16];
    for(int b=0;b<3;b++) {
      tab[b][0]=0;
      for(unsigned s=1;s<16;s++) {
        unsigned k=__builtin_ctz(s);
        tab[b][s]=tab[b][s&(s-1)]|(1u<<p[4*b+k]);
      }
    }
    unsigned overlap=0;
    for(auto u:U)overlap+=in[tab[0][u&15]|tab[1][(u>>4)&15]|tab[2][u>>8]];
    hist[overlap]++;total++;
  }while(next_permutation(p.begin(),p.end()));
  cout<<"permutations="<<total<<"\nU:";for(auto u:U)cout<<" "<<u;
  cout<<"\nhist:";for(auto h:hist)cout<<" "<<h;cout<<"\n";
}
