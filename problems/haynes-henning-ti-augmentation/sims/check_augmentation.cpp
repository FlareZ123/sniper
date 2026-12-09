// Compile with c++ -std=c++20 -O3 check_augmentation.cpp -o check_augmentation
// Run ./check_augmentation [maximum order, 3..7; default 7].
#include <algorithm>
#include <bit>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <stdexcept>
#include <vector>

using Mask = unsigned;

bool has_partition(const std::vector<Mask>& neighbors) {
    const Mask all = (1u << neighbors.size()) - 1;
    for (Mask blue = 1; blue < all; ++blue) {
        const Mask red = all ^ blue;
        bool valid = true;
        for (unsigned v = 0; v < neighbors.size() && valid; ++v) {
            const bool is_blue = (blue >> v) & 1u;
            const bool sees_blue = (neighbors[v] & blue) != 0;
            const bool sees_red = (neighbors[v] & red) != 0;
            valid = sees_red && (is_blue != sees_blue);
        }
        if (valid) return true;
    }
    return false;
}

void audit(unsigned n) {
    const unsigned edge_count = n * (n - 1) / 2;
    const Mask total = 1u << edge_count;
    const Mask complete = total - 1;
    std::vector<std::uint8_t> distance(total);
    std::vector<unsigned> tested(4), maximum(4);
    std::vector<Mask> neighbors(n);
    for (Mask descending = total; descending > 0; --descending) {
        const Mask graph = descending - 1;
        std::fill(neighbors.begin(), neighbors.end(), 0);
        unsigned edge = 0;
        for (unsigned v = 0; v < n; ++v)
            for (unsigned w = v + 1; w < n; ++w, ++edge)
                if ((graph >> edge) & 1u) {
                    neighbors[v] |= 1u << w;
                    neighbors[w] |= 1u << v;
                }
        if (!has_partition(neighbors)) {
            unsigned best = edge_count + 1;
            for (Mask missing = complete ^ graph; missing; missing &= missing - 1) {
                const Mask bit = missing & -missing;
                best = std::min(best, 1u + distance[graph | bit]);
            }
            distance[graph] = best;
        }
        unsigned minimum_degree = n;
        for (Mask incident : neighbors)
            minimum_degree = std::min(minimum_degree, (unsigned)std::popcount(incident));
        for (unsigned d = 1; d <= std::min(minimum_degree, 3u); ++d) {
            ++tested[d];
            maximum[d] = std::max(maximum[d], unsigned(distance[graph]));
            if ((d == 1 && distance[graph] > (n + 2) / 4) ||
                (d == 2 && 4 * distance[graph] > n) ||
                (d == 3 && 6 * distance[graph] > n))
                throw std::runtime_error("Bound exceeded at order " + std::to_string(n)
                                         + ", edge mask " + std::to_string(graph));
        }
    }
    std::cout << n;
    for (unsigned d = 1; d <= 3; ++d)
        std::cout << " " << tested[d] << "/" << maximum[d];
    std::cout << '\n';
}

int main(int argc, char** argv) {
    int limit = argc == 2 ? std::atoi(argv[1]) : 7;
    if (limit < 3 || limit > 7 || argc > 2) return 2;
    std::cout << "n  min-degree>=1:graphs/max  >=2:graphs/max  >=3:graphs/max\n";
    for (int n = 3; n <= limit; ++n) audit(n);
}
