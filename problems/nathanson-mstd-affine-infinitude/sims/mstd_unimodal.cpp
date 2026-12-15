#include <cstdint>
#include <cstdio>
#include <numeric>
#include <cstdlib>
#include <array>
#include <algorithm>
using U=uint64_t;
U rev(U x){x=((x&0x5555555555555555ULL)<<1)|((x>>1)&0x5555555555555555ULL);x=((x&0x3333333333333333ULL)<<2)|((x>>2)&0x3333333333333333ULL);x=((x&0x0f0f0f0f0f0f0f0fULL)<<4)|((x>>4)&0x0f0f0f0f0f0f0f0fULL);return __builtin_bswap64(x);}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):29;std::array<U,64>C{};for(int n=1;n<=maxn;++n){std::array<U,64> cur{};U hi=1ULL<<n;for(U inner=0;inner<(hi>>1);++inner){U a=hi|(inner<<1)|1;int k=__builtin_popcountll(a);if(k<8)continue;U b=rev(a)>>(63-n);if(a>=b)continue;U s=0,d=0;for(U x=a;x;x&=x-1){int i=__builtin_ctzll(x);s|=a<<i;d|=a>>i;}if(__builtin_popcountll(s)<=2*__builtin_popcountll(d)-1)continue;int g=n;for(U x=a&(a-1);x&&g>1;x&=x-1)g=std::gcd(g,__builtin_ctzll(x));if(g>1)continue;cur[k]++;}for(int i=0;i<64;i++)C[i]+=cur[i];bool drop=false,bad=false;for(int k=1;k<=n+1;k++){if(C[k]<C[k-1])drop=true;else if(C[k]>C[k-1]&&drop)bad=true;}printf("n=%d %s exact:",n,bad?"NONUNIMODAL":"ok");for(int k=8;k<=n+1;k++)printf(" %d:%llu",k,(unsigned long long)C[k]);printf("\n");fflush(stdout);if(bad)break;}}
