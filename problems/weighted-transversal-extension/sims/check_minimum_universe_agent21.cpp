// Exact enumeration of every 3-uniform hypergraph on 6 colors, D={0,1,2}.
// D itself is excluded because if present the extension ratio is exactly 1.
// Every family on <=6 colors embeds here by adding unused colors.
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
int main() {
    constexpr int n=6, D=7;
    vector<int> edges;
    for (int e=0;e<64;++e) if (popcount((unsigned)e)==3 && e!=D) edges.push_back(e);
    assert(edges.size()==19);
    array<uint32_t,64> disjoint{};
    array<int,64> weights{};
    for (int t=0;t<64;++t) {
        for (int e=0;e<(int)edges.size();++e)
            if (!(t&edges[e])) disjoint[t] |= 1U<<e;
        int w=1;for(int i=popcount((unsigned)t);i<n;++i)w*=3;
        weights[t]=w;
    }
    uint32_t bestH=0; int bestW=1,bestWp=1;
    for (uint32_t h=0;h<(1U<<edges.size());++h) {
        array<bool,64> hit{},hitp{};
        for(int t=0;t<64;++t){hit[t]=!(h&disjoint[t]);hitp[t]=hit[t]&&(t&D);}
        int w=0,wp=0;
        for(int t=0;t<64;++t){
            bool a=hit[t],b=hitp[t];
            for(int z=t;z;z&=z-1){int r=t^(z&-z);a &= !hit[r];b &= !hitp[r];}
            if(a)w+=weights[t];if(b)wp+=weights[t];
        }
        assert(w>0);
        assert(3*wp>=2*w);
        if(wp*bestW<bestWp*w){bestW=w;bestWp=wp;bestH=h;}
    }
    assert(3*bestWp==2*bestW);
    cout << "PASS: " << (1U<<edges.size()) << " families; minimum 2/3; witness W="<<bestW<<" Wplus="<<bestWp<<" scaled by 3^6; edges=";
    for(int e=0;e<(int)edges.size();++e)if(bestH>>e&1)cout<<edges[e]<<",";
    cout<<"\n";
}
