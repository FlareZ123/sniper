#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
using namespace std;
using U=uint64_t;
int r=5, Q=32, m=2, mod=37;
array<int,32> v{};
array<U,12> counts{};
int mul(int a,int b){int z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&Q)a^=mod;}return z;}
int powr(int a,int n){int z=1;while(n){if(n&1)z=mul(z,a);a=mul(a,a);n>>=1;}return z;}
int insert(array<int,11>&b,int a){while(a){int k=31-__builtin_clz(a);if(!b[k]){b[k]=a;return k;}a^=b[k];}return -1;}
void dfs(int i,int d,array<int,11>&b){counts[d]++;if(d==1+2*r)return;for(int t=i;t<Q;t++){int k=insert(b,v[t]);if(k<0)continue;dfs(t+1,d+1,b);b[k]=0;}}
int main(){for(int t=0;t<Q;t++)v[t]=1|(t<<1)|(powr(t,(1<<m)+1)<<(r+1));array<int,11>b{};assert(insert(b,v[0])>=0);assert(insert(b,v[1])>=0);dfs(2,2,b);for(int d=2;d<=1+2*r;d++)cout<<d<<" "<<counts[d]<<"\n";}
