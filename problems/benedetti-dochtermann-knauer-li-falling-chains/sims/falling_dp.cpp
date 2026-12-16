// Exact falling-chain counts via good-pair deletion DP. C++17.
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <unordered_map>
using U64=uint64_t;
int n;
std::unordered_map<U64,U64> memo;
U64 rec(unsigned U,unsigned L,unsigned pu,unsigned pl){
    if(!U)return 1;
    U64 key=U64(U)|(U64(L)<<n)|(U64(pu)<<(2*n))|(U64(pl)<<(2*n+4));
    auto f=memo.find(key);if(f!=memo.end())return f->second;
    U64 ans=0;
    unsigned uleft=U;
    int j=0;
    while(uleft){
        unsigned b=uleft&-uleft;uleft^=b;int u=__builtin_ctz(b)+1;++j;
        unsigned lleft=L;int i=0;
        while(lleft){
            unsigned a=lleft&-lleft;lleft^=a;int l=__builtin_ctz(a)+1;++i;
            if(u<pu&&l<pl)continue;
            if(i<=j&&u-j<=l-i){auto v=rec(U^b,L^a,u,l);if(UINT64_MAX-ans<v)abort();ans+=v;}
        }
    }
    memo.emplace(key,ans);return ans;
}
int main(int argc,char** argv){
    int lo=argc>1?atoi(argv[1]):1,hi=argc>2?atoi(argv[2]):lo;
    if(lo<1||hi>13||lo>hi)return 2;
    for(n=lo;n<=hi;++n){memo.clear();auto ans=rec((1u<<n)-1,(1u<<n)-1,0,0);printf("n=%d falling=%llu states=%zu\n",n,(unsigned long long)ans,memo.size());fflush(stdout);}
}
