// Exact row-word enumeration for small matching-connected planar unit-triangle figures.
// Usage: unit_planar_catalog MASS; stdout: one normalized row-mask word per line.
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using U = std::uint32_t;
using Count = std::uint64_t;
int N, M;
U top;
Count visits = 0, shapes = 0;
std::vector<U> path;

void walk(U a, U b, int rem, U used);
void gen(int i, U r, int count, U must, U ban, U a, U b, int rem, U used) {
    if (i == N) {
        if (!r) return;
        int nr = rem - count;
        U aa = r ^ a, bb = (r ^ b) << 1;
        if (__builtin_popcount(aa | bb) > nr) return;
        path.push_back(r);
        walk(aa, bb, nr, used | r);
        path.pop_back();
        return;
    }
    // Every occupied run is even, so its unique y-domino decomposition
    // is represented by successive adjacent pairs. Mandatory points cannot be skipped.
    if (!(must & (1u << i)))
        gen(i + 1, r, count, must, ban, a, b, rem, used);
    if (i + 1 < N && count + 2 <= rem && !(ban & (3u << i)))
        gen(i + 2, r | (3u << i), count + 2, must, ban, a, b, rem, used);
}
void walk(U a, U b, int rem, U used) {
    ++visits;
    if (!path.empty() && !(a | b)) {
        if (rem == 0 && (used & 1)) {
            ++shapes;
            for (U r : path) std::cout << r << ' ';
            std::cout << '\n';
        }
        return; // a connected matching graph cannot cross a zero-arrival cut
    }
    if (rem <= 0) return;
    U must = a | b, ban = top & ~b;
    if (must & ban) return;
    gen(0, 0, 0, must, ban, a, b, rem, used);
}
int main(int argc, char** argv) {
    if (argc != 2) return 2;
    M = std::atoi(argv[1]);
    if (M < 8 || M > 48 || M % 8) return 2;
    N = M / 2;
    top = 1u << (N - 1);
    walk(0, 0, M, 0);
    std::cerr << M << ' ' << visits << ' ' << shapes << '\n';
}
