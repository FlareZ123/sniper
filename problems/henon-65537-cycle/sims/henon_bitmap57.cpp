// Independent complete inverse-orbit enumeration of P2720.
// No fixed-point seeds, reversibility decomposition, row sketches or input witnesses.
// Usage: g++ -O3 -std=c++17 henon_bitmap57.cpp -o henon_bitmap57
//        ./henon_bitmap57 65537 > hist
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <limits>
#include <map>
#include <vector>

int main(int argc, char **argv) {
    const uint32_t p = argc == 2 ? std::strtoul(argv[1], nullptr, 10) : 65537;
    assert(p >= 2 && p <= 65537);
    const uint64_t N = uint64_t(p) * p;
    std::vector<uint64_t> seen((N+63)/64, 0);
    // Mark only padding bits, never actual states.
    if (N%64) seen.back() = ~uint64_t(0) << (N%64);
    std::vector<uint32_t> c(p);
    for (uint32_t x=0; x<p; ++x)
        c[x] = (uint64_t(x)*x+1)%p;
    uint64_t total=0, cycles=0, maximum=0, multiplicity=0;
    uint64_t max_seed=N;
    std::map<uint64_t,uint64_t> hist;
    // At each word take the least unvisited state; thus each seed is
    // lexicographically least in its orbit.
    for (uint64_t word=0; word<seen.size(); ++word) {
        while (~seen[word]) {
            const uint64_t seed=word*64+__builtin_ctzll(~seen[word]);
            assert(seed<N);
            uint32_t x=seed/p, y=seed%p;
            uint64_t j=seed, period=0;
            while (!(seen[j>>6] & (uint64_t(1)<<(j&63)))) {
                seen[j>>6] |= uint64_t(1)<<(j&63);
                ++period;
                // H^{-1}(x,y)=(x^2+1-y,x), in least residues.
                uint32_t a=c[x]+p-y;
                if (a>=p) a-=p;
                assert(a<p);
                y=x;
                x=a;
                j=uint64_t(x)*p+y;
            }
            // A collision with any orbit other than this one's seed
            // is an error; no unverified assumptions about cycle lengths.
            assert(j==seed && period>0);
            total+=period;
            ++cycles;
            ++hist[period];
            if (period>maximum) {
                maximum=period; multiplicity=1; max_seed=seed;
            } else if (period==maximum) {
                ++multiplicity;
            }
        }
        // Progress messages not used as certificate conditions.
        if (word && word%16777216==0)
            std::fprintf(stderr,"words=%llu/%llu states=%llu cycles=%llu\n",
              (unsigned long long)word,(unsigned long long)seen.size(),
              (unsigned long long)total,(unsigned long long)cycles);
    }
    assert(std::all_of(seen.begin(),seen.end(),[](uint64_t a){return a==~uint64_t(0);}));
    assert(total==N);
    uint64_t sum=0,count=0;
    for (auto [k,v]:hist) {
        assert(k>0 && v>0);
        sum+=k*v; count+=v;
        std::printf("%llu:%llu\n",(unsigned long long)k,(unsigned long long)v);
    }
    assert(sum==N && count==cycles && hist.rbegin()->first==maximum
           && hist.rbegin()->second==multiplicity);
    std::fprintf(stderr,"p=%u states=%llu cycles=%llu distinct=%llu maximum=%llu multiplicity=%llu least_rep=(%llu,%llu)\n",
       p,(unsigned long long)total,(unsigned long long)cycles,(unsigned long long)hist.size(),
       (unsigned long long)maximum,(unsigned long long)multiplicity,
       (unsigned long long)(max_seed/p),(unsigned long long)(max_seed%p));
}
