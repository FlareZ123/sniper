// Exact, independent B-budget-two prefix enumeration for actual lucky counts.
// g++ -O3 -std=c++17 top_ulc_replay68.cpp -lgmpxx -lgmp -o top_ulc_replay68
// ./top_ulc_replay68 61
// No A100 closed formula or precomputed coefficient data is used.
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_map>
#include <vector>
#include <gmpxx.h>

// GMP is installed in the reproduction environment; Boost headers are not.
// Both arithmetic and the final signed margins are exact arbitrary precision.
using ExactInt = mpz_class;
using State = std::uint32_t;
using Table = std::unordered_map<State, ExactInt>;

static State encode(const int *h, int size) {
    State result = 0;
    for (int i=0;i<size;++i) result |= State(h[i]) << (8*i);
    return result;
}
static std::array<int,3> decode(State state, int size) {
    std::array<int,3> h{};
    for (int i=0;i<size;++i) h[i] = (state >> (8*i)) & 255U;
    return h;
}

int main(int argc, char **argv) {
    const int maximum = argc>1 ? std::atoi(argv[1]) : 61;
    if (maximum<1 || maximum>126) {
        std::cerr << "Require 1<=N<=126 (one-byte physical high positions).\n";
        return 2;
    }
    std::array<Table,3> current;
    current[0][0]=1;
    auto started=std::chrono::steady_clock::now();
    for (int m=0;m<maximum;++m) {
        std::array<Table,3> next;
        for (int used=0;used<=2;++used) {
            const int remaining=2-used;
            const int size=std::min(m,remaining+1);
            const int sizeA=std::min(m+1,remaining+1);
            next[used].reserve(current[used].size()*2+32);
            for (const auto &entry:current[used]) {
                const auto h=decode(entry.first,size);
                const ExactInt &count=entry.second;
                const int first=size ? h[0] : 1;
                // A: the new first high is g+2; every old high shifts by two.
                for (int gap=0;gap<first;++gap) {
                    int child[3];child[0]=gap+2;
                    for(int i=1;i<sizeA;++i)child[i]=h[i-1]+2;
                    next[used][encode(child,sizeA)]+=count;
                }
                if (!remaining || !size) continue;
                const int sizeB=std::min(m+1,remaining);
                // Once the gap is after the last retained high, its effect on
                // the required prefix is constant. Aggregate only this exact
                // tail interval; all earlier indexed gaps remain separate.
                const bool tail=size==remaining+1;
                const int tail_start=tail ? h[size-1] : 2*m+1;
                for (int gap=first;gap<tail_start;++gap) {
                    int child[4];int length=0;
                    for(int i=1;i<size;++i)child[length++]=h[i]+(h[i]>gap?2:0);
                    child[length++]=gap+1;child[length++]=gap+2;
                    std::sort(child,child+length);
                    next[used+1][encode(child,sizeB)]+=count;
                }
                if(tail && tail_start<=2*m) {
                    int child[3];for(int i=0;i<sizeB;++i)child[i]=h[i+1];
                    next[used+1][encode(child,sizeB)]+=count*(2*m-tail_start+1);
                }
            }
        }
        current=std::move(next);
        const int n=m+1;
        std::array<ExactInt,3> b{};
        for(int used=0;used<=2;++used)
            for(const auto &entry:current[used])b[used]+=entry.second;
        if(n<=8 || n==60 || n==61 || n==maximum) {
            std::cout << "n="<<n<<" b0="<<b[0]<<" b1="<<b[1]<<" b2="<<b[2]<<"\n";
            if(n>=2) {
                std::cout << "degree_n_ULC_margin=" << (n-1)*b[1]*b[1]-2*n*b[0]*b[2]<<"\n";
                std::cout << "degree_n_minus_one_ULC_margin=" << (n-2)*b[1]*b[1]-2*(n-1)*b[0]*b[2]<<"\n";
            }
        }
        if(n%10==0 || n==maximum) {
            double elapsed=std::chrono::duration<double>(std::chrono::steady_clock::now()-started).count();
            std::cerr<<"order="<<n<<" states="<<current[0].size()<<","<<current[1].size()<<","<<current[2].size()<<" elapsed_seconds="<<elapsed<<"\n";
        }
    }
}
