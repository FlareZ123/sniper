#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
using namespace std;
int main() {
    constexpr int n=21, port=20;
    array<uint32_t,n> adj{};
    auto edge=[&](int a,int b){assert(a!=b && !(adj[a]>>b&1));adj[a]|=1u<<b;adj[b]|=1u<<a;};
    for(int i=2;i<=4;++i){edge(0,i);edge(1,i);edge(i,i+3);edge(i+3,8);}
    edge(5,9);edge(7,11);edge(6,port);edge(port,10);
    edge(9,11);edge(9,12);edge(11,12);edge(10,13);edge(10,14);edge(13,14);
    for(int i=17;i<=19;++i){edge(15,i);edge(16,i);}
    edge(13,17);edge(14,18);edge(12,19);
    for(int i=0;i<n;++i)assert(__builtin_popcount(adj[i])==(i==port?2:3));
    int c=0, d[2][2]={{n+1,n+1},{n+1,n+1}};
    uint32_t cw=0,dw[2][2]{};
    for(uint32_t s=0;s<(1u<<n);++s){
        int w=__builtin_popcount(s), z=s>>port&1;
        bool good=true,dom=true;
        for(int i=0;i<n;++i){int own=s>>i&1, neighbors=__builtin_popcount(adj[i]&s);
            if(own && neighbors!=2)good=false;
            if(i!=port && neighbors<1+own)dom=false;
        }
        if(good&&w>c){c=w;cw=s;}
        if(dom){for(int e=0;e<2;++e)if(__builtin_popcount(adj[port]&s)+e>=1+z&&w<d[e][z]){d[e][z]=w;dw[e][z]=s;}}
    }
    cout<<"c="<<c<<" mask="<<cw<<"\n";
    for(int e=0;e<2;++e)for(int z=0;z<2;++z)cout<<"d["<<e<<"]["<<z<<"]="<<d[e][z]<<" mask="<<dw[e][z]<<"\n";
    assert(c==13 && d[0][0]==13 && d[0][1]==14 && d[1][0]==13 && d[1][1]==13);
}
