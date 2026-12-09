// Exact finite certificate for the binary k=5 Desarguesian-isolate exception.
// Compile: g++ -std=c++17 -O3 field-isolate-obstruction-agent3.cpp -o check
// Run: ./check
#include <array>
#include <vector>
#include <unordered_map>
#include <iostream>
#include <cstdint>
#include <cassert>
#include <algorithm>
using namespace std;
constexpr int Q=32;
int mul[Q][Q], inv[Q];
int times(int a,int b){
    int c=0;
    while(b){if(b&1)c^=a;b>>=1;a<<=1;if(a&32)a^=37;}
    return c;
}
int binrank(uint32_t f){
    int b[5]={},r=0;
    for(int j=0;j<5;j++){
        int x=(f>>(5*j))&31;
        while(x){int p=31-__builtin_clz(x);if(b[p])x^=b[p];else{b[p]=x;r++;break;}}
    }
    return r;
}
uint32_t dirs(uint32_t f){
    uint32_t mask=0;int y[32]={};
    for(int x=1;x<32;x++){
        int j=__builtin_ctz(x);
        y[x]=y[x&(x-1)]^((f>>(5*j))&31);
        mask|=uint32_t(1)<<mul[y[x]][inv[x]];
        if(__builtin_popcount(mask)>17)return 0;
    }
    return mask;
}
int main(){
    // F_32 = F_2[X]/(X^5+X^2+1). The inverse check below verifies
    // that every nonzero element in the represented quotient is a unit.
    for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)mul[a][b]=times(a,b);
    for(int a=1;a<Q;a++){
        for(int b=1;b<Q;b++)if(mul[a][b]==1){inv[a]=b;break;}
        assert(inv[a]!=0);
    }
    unordered_map<uint32_t,vector<uint32_t>> groups;
    int total=0;
    // Five arbitrary five-bit columns enumerate all 5x5 binary matrices once.
    for(uint32_t f=0;f<(1u<<25);f++){
        auto m=dirs(f);
        if(m&&__builtin_popcount(m)==17){groups[m].push_back(f);total++;}
    }
    int maxsize=0,maxhi=0,maxlo=0;
    uint64_t rank3pairs=0;
    for(auto &[mask,fs]:groups){
        maxsize=max(maxsize,int(fs.size()));
        for(auto d:fs){
            int hi=0,lo=0;
            for(auto f:fs){int r=binrank(f^d);hi+=(r==2);lo+=(r==3);}
            maxhi=max(maxhi,hi);maxlo=max(maxlo,lo);rank3pairs+=lo;
        }
    }
    cout<<"maps="<<total<<" direction_sets="<<groups.size()
        <<" max_group="<<maxsize<<" max_rank2_neighbors="<<maxhi
        <<" max_rank3_neighbors="<<maxlo<<" ordered_rank3_pairs="<<rank3pairs<<"\n";
    assert(total==645792 && groups.size()==20832 && maxsize==31);
    assert(rank3pairs==0);
}
