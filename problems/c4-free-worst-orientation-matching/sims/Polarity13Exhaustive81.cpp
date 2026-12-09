// Independent exhaustive witness for Bousquet et al., Open Problem 37.
// g++ -O3 -std=c++17 Polarity13Exhaustive81.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using U = uint32_t;
int main() {
    constexpr int n=13;
    constexpr U full=(1u<<n)-1;
    std::vector<std::array<int,3>> pts;
    for(int a=0;a<3;++a)for(int b=0;b<3;++b)pts.push_back({1,a,b});
    for(int a=0;a<3;++a)pts.push_back({0,1,a});
    pts.push_back({0,0,1});
    if(pts.size()!=n)return 1;
    std::vector<std::pair<int,int>> E;
    std::array<U,n> adj{},in{};
    for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){
        int s=0;for(int a=0;a<3;++a)s+=pts[i][a]*pts[j][a];
        if(s%3==0){E.emplace_back(i,j);adj[i]|=1u<<j;adj[j]|=1u<<i;in[i]|=1u<<j;}
    }
    if(E.size()!=24)return 2;
    for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)
        if(__builtin_popcount(adj[i]&adj[j])>1)return 3;
    std::vector<U> sets;
    for(U s=0;s<=full;++s)if(__builtin_popcount(s)==6)sets.push_back(s);
    if(sets.size()!=1716)return 4;
    std::mt19937 rng(81);std::shuffle(sets.begin(),sets.end(),rng);
    auto ld=[&](U s){
        std::array<U,7> traces{};
        int cnt=0;
        U out=full^s;
        while(out){
            int v=__builtin_ctz(out);out&=out-1;
            U t=in[v]&s;
            if(!t)return false;
            for(int j=0;j<cnt;++j)if(t==traces[j])return false;
            traces[cnt++]=t;
        }
        return true;
    };
    uint64_t attempts=0;
    // Gray code g(i)=i xor (i>>1): edge ctz(i) changes at step i.
    // Hence each of all 2^24 orientations is visited exactly once.
    for(U i=0;i<(1u<<24);++i){
        if(i){auto [u,v]=E[__builtin_ctz(i)];in[u]^=1u<<v;in[v]^=1u<<u;}
        bool found=false;
        for(size_t j=0;j<sets.size();++j){
            ++attempts;
            if(ld(sets[j])){std::swap(sets[0],sets[j]);found=true;break;}
        }
        if(!found){std::cerr<<"UNCOVERED "<<(i^(i>>1))<<'\n';return 5;}
    }
    std::cout<<"PASS 13 vertices; 24 edges; C4-free; 1716 six-sets; "
             <<(1u<<24)<<" orientations; "<<attempts<<" candidate checks\n";
}
