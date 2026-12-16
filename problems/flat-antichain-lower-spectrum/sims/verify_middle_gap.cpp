#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U=uint64_t;
std::vector<unsigned> triples;
std::array<U,35> nei{};
constexpr U full=(U(1)<<35)-1;
U neighborhood(U a){U n=0;while(a){auto i=__builtin_ctzll(a);a&=a-1;n|=nei[i];}return n;}
std::array<uint64_t,17> freq{};
uint64_t checked=0;
void visit(int next,int remain,int a_size,U a,U n){
 if(!remain){++checked;U b=full^n;int bs=__builtin_popcountll(b);if(bs<a_size||a_size+bs>16)return;if((full^neighborhood(b))==a)++freq[a_size+bs];return;}
 for(int i=next;i<=35-remain;++i)visit(i+1,remain-1,a_size,a|(U(1)<<i),n|nei[i]);
}
int main(){for(unsigned mask=0;mask<128;++mask)if(__builtin_popcount(mask)==3)triples.push_back(mask);assert(triples.size()==35&&triples[0]==7);for(int i=0;i<35;++i){for(int j=0;j<35;++j)if(!(triples[i]&triples[j]))nei[i]|=U(1)<<j;assert(__builtin_popcountll(nei[i])==4);}for(int a=7;a<=8;++a){checked=0;visit(1,a-1,a,1,nei[0]);std::cout<<"a="<<a<<", subsets with first triple fixed: "<<checked<<'\n';}for(int m=14;m<=16;++m)std::cout<<m<<": "<<freq[m]<<" closed representatives (not quotient by stabilizer)\n";assert(freq[14]>0&&freq[15]==0&&freq[16]==0);}
