// Standalone exact counterexample to the universal Cartesian Euler parity conjecture.
// Build: g++ -O3 -std=c++17 parity_counterexample_agent72.cpp -o parity
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using U = uint64_t;

bool cds(const std::vector<U>& a, U s) {
    if (!s) return false;
    U front=s&-s,seen=0,dom=0;
    while(front) {
        int i=__builtin_ctzll(front);
        front &= front-1;
        seen |= U(1)<<i;
        dom |= a[i]|(U(1)<<i);
        front |= a[i]&s&~seen;
    }
    return seen==s && dom==(U(1)<<a.size())-1;
}
int main() {
    constexpr int n=7;
    const std::array<std::pair<int,int>,11> e={{{0,1},{0,4},{0,5},{0,6},{1,2},{2,3},{2,6},{3,4},{3,5},{3,6},{5,6}}};
    std::vector<U> g(n),a(n*n),orbits;
    for(auto [i,j]:e){g[i]|=U(1)<<j;g[j]|=U(1)<<i;}
    int chi=0;
    for(U s=1;s<(U(1)<<n);++s) if(cds(g,s)) chi += __builtin_popcountll(s)%2?-1:1;
    for(int i=0;i<n;++i)for(int j=0;j<n;++j){
        a[i*n+j]=g[j]<<(i*n);
        for(int k=0;k<n;++k) if((g[i]>>k)&1) a[i*n+j]|=U(1)<<(k*n+j);
        if(i<=j) orbits.push_back((U(1)<<(i*n+j))|(U(1)<<(j*n+i)));
    }
    assert(orbits.size()==28);
    U s=0,count=0;
    for(U i=1;i<(U(1)<<orbits.size());++i){
        s ^= orbits[__builtin_ctzll(i)];
        if(cds(a,s)) ++count;
    }
    std::cout<<"factor Euler: "<<chi<<"\ninvariant CDS: "<<count<<"\n";
    assert(chi==-1 && count==84955774);
    assert((count&1)==0);
    std::cout<<"Cartesian Euler parity: even (predicted odd)\nPASS\n";
}
