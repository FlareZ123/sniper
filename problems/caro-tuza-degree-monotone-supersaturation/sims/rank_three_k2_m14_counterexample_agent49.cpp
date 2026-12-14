#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>

// Exact path census for the proposed r=3, k=2, u=1, M=14 graph.
// Parts have sizes 13, 14, 16; all cross-edges are present and the
// only internal edges are two disjoint edges in the 16-vertex part.
// Paths are unoriented and counted modulo reversal, not by support.
int main() {
    constexpr int n = 43;
    constexpr int a1 = 13, a2 = 14, a3 = 16;
    constexpr int p3 = a1 + a2;
    bool edge[n][n] = {};
    int part[n] = {};
    for (int v = 0; v < n; ++v)
        part[v] = v < a1 ? 0 : (v < a1 + a2 ? 1 : 2);
    for (int u = 0; u < n; ++u)
        for (int v = u + 1; v < n; ++v)
            if (part[u] != part[v]) edge[u][v] = edge[v][u] = true;
    edge[p3][p3 + 1] = edge[p3 + 1][p3] = true;
    edge[p3 + 2][p3 + 3] = edge[p3 + 3][p3 + 2] = true;

    int degree[n] = {};
    for (int u = 0; u < n; ++u)
        for (int v = 0; v < n; ++v)
            degree[u] += edge[u][v];

    std::set<std::array<int, 4>> paths;
    for (int a = 0; a < n; ++a)
      for (int b = a + 1; b < n; ++b)
       for (int c = b + 1; c < n; ++c)
        for (int d = c + 1; d < n; ++d) {
            std::array<int, 4> q{a, b, c, d};
            do {
                const bool increasing =
                    degree[q[0]] <= degree[q[1]] &&
                    degree[q[1]] <= degree[q[2]] &&
                    degree[q[2]] <= degree[q[3]];
                const bool decreasing =
                    degree[q[0]] >= degree[q[1]] &&
                    degree[q[1]] >= degree[q[2]] &&
                    degree[q[2]] >= degree[q[3]];
                if (!increasing && !decreasing) continue;
                if (!edge[q[0]][q[1]] || !edge[q[1]][q[2]] ||
                    !edge[q[2]][q[3]]) continue;
                auto reverse = q;
                std::reverse(reverse.begin(), reverse.end());
                paths.insert(std::min(q, reverse));
            } while (std::next_permutation(q.begin(), q.end()));
        }

    std::int64_t by_internal_edge[2] = {};
    for (const auto& q : paths) {
        int doubled = -1;
        for (int j = 0; j < 3; ++j) {
            if (part[q[j]] == part[q[j + 1]]) {
                assert(doubled == -1);
                doubled = j;
            }
        }
        assert(doubled >= 0);
        const int lo = std::min(q[doubled], q[doubled + 1]);
        const int hi = std::max(q[doubled], q[doubled + 1]);
        if (lo == p3 && hi == p3 + 1) ++by_internal_edge[0];
        else if (lo == p3 + 2 && hi == p3 + 3) ++by_internal_edge[1];
        else assert(false);
    }

    const int f = a1 * a2 + a1 * a3 + a2 * a3;
    const int c1 = a2 * a3;
    assert(f == 614 && f + 2 == 616);
    assert(by_internal_edge[0] == 2LL * a1 * a2);
    assert(by_internal_edge[1] == 2LL * a1 * a2);
    assert(paths.size() == 4LL * a1 * a2);
    assert(paths.size() == 728 && 2 * c1 == 448);
    std::cout << "n=" << n << " cross_edges=" << f
              << " total_edges=" << f + 2 << "\n";
    std::cout << "degree_classes: 27x12, 28x4, 29x14, 30x13\n";
    std::cout << "paths_per_added_edge=" << by_internal_edge[0]
              << "," << by_internal_edge[1] << "\n";
    std::cout << "P=" << paths.size() << " versus 2*C1=" << 2 * c1 << "\n";
}
