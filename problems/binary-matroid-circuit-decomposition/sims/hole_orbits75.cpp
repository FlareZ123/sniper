// Enumerate GL(5,2)-orbits of all zero-sum subsets of F_2^5 minus zero.
#include <array>
#include <cstdint>
#include <cstdio>
#include <vector>
using U=uint32_t;
constexpr int k=5,d=32,n=26;constexpr U N=1u<<n;
std::vector<int> nonbasis;
U full(U s){U x=0,z=0;for(int i=0;i<n;i++)if(s>>i&1){x|=1u<<nonbasis[i];z^=nonbasis[i];}for(int i=0;i<k;i++)if(z>>i&1)x|=1u<<(1<<i);return x;}
U compress(U x){U z=0;for(int i=0;i<n;i++)if(x>>nonbasis[i]&1)z|=1u<<i;return z;}
U image(U x,int g){U z=0;for(int v=1;v<d;v++)if(x>>v&1){int w=g==0?((v<<1)&31)|(v>>4):v^((v>>1)&1);z|=1u<<w;}return z;}
U table[2][4][256];
U move(U s,int g){return table[g][0][s&255]^table[g][1][s>>8&255]^table[g][2][s>>16&255]^table[g][3][s>>24];}
int main(){for(int t=1;t<d;t++)if(t&(t-1))nonbasis.push_back(t);if((int)nonbasis.size()!=n)return 1;
for(int g=0;g<2;g++)for(int j=0;j<4;j++)for(U s=0;s<256;s++)table[g][j][s]=compress(image(full((s<<(8*j))&(N-1)),g));
std::vector<uint64_t> seen(N/64);std::vector<U> queue;queue.reserve(10000000);
auto visit=[&](U x){U i=x>>6;uint64_t bit=uint64_t(1)<<(x&63);if(seen[i]&bit)return false;seen[i]|=bit;return true;};
uint64_t total=0;int orbits=0;
for(U x=0;x<N;x++){if(!visit(x))continue;queue.clear();queue.push_back(x);for(size_t i=0;i<queue.size();i++)for(int g=0;g<2;g++){U y=move(queue[i],g);if(visit(y))queue.push_back(y);}total+=queue.size();orbits++;printf("%u %u %zu\n",x,full(x),queue.size());}
fprintf(stderr,"orbits=%d total=%llu\n",orbits,(unsigned long long)total);return total!=N;}
