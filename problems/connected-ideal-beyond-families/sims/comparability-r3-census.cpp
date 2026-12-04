// Exact supplementary finite check; the accompanying analytic proof has no order bound.
// g++ -O3 -std=c++17 comparability-r3-census.cpp -o census && ./census 9
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U = unsigned;
int n;
U adj[9], pred[9];
std::uint64_t total, no_reducer, gap_free, survivors;
std::vector<U> triples, sixes;
bool connected(U s) {
    U seen = s & -s, old = 0;
    while (old != seen) {
        old = seen;
        for (U x = seen; x; x &= x-1) seen |= adj[__builtin_ctz(x)] & s;
    }
    return seen == s;
}
U closed_neighborhood(U s) {
    U result = s;
    for (U x = s; x; x &= x-1) result |= adj[__builtin_ctz(x)];
    return result;
}
void check() {
    ++total;
    U full = (1u << n) - 1;
    for (int i = 0; i < n; ++i)
        if (__builtin_popcount(adj[i]) > n-4) return;
    std::vector<U> neighborhoods;
    U avoids = 0;
    for (U s : triples) if (connected(s)) {
        U a = closed_neighborhood(s);
        neighborhoods.push_back(a);
        avoids |= full ^ a;
    }
    if (avoids != full) return;
    ++no_reducer;
    for (U s : triples) if (connected(s))
        for (U a : neighborhoods) if (!(a & s)) return;
    ++gap_free;
    for (U s : sixes) {
        bool all_degree_two = true;
        for (U x = s; x; x &= x-1)
            if (__builtin_popcount(adj[__builtin_ctz(x)] & s) != 2) {
                all_degree_two = false; break;
            }
        if (all_degree_two && connected(s)) return;
    }
    ++survivors;
}
void gen(int k) {
    if (k == n) { check(); return; }
    for (U s = 0; s < (1u << k); ++s) {
        bool ideal = true;
        for (U x = s; x; x &= x-1)
            if (pred[__builtin_ctz(x)] & ~s) { ideal = false; break; }
        if (!ideal) continue;
        pred[k] = adj[k] = s;
        for (U x = s; x; x &= x-1) adj[__builtin_ctz(x)] |= 1u << k;
        gen(k+1);
        for (U x = s; x; x &= x-1) adj[__builtin_ctz(x)] &= ~(1u << k);
        adj[k] = 0;
    }
}
int main(int argc, char **argv) {
    if (argc != 2) return 2;
    n = std::atoi(argv[1]);
    if (n < 1 || n > 9) return 2;
    for (U s = 1; s < (1u << n); ++s) {
        if (__builtin_popcount(s) == 3) triples.push_back(s);
        if (__builtin_popcount(s) == 6) sixes.push_back(s);
    }
    gen(0);
    std::cout << "n=" << n << " posets=" << total << " no_reducer=" << no_reducer
              << " gap_free_no_reducer=" << gap_free << " C6_free_survivors=" << survivors << '\n';
    return survivors != 0;
}
