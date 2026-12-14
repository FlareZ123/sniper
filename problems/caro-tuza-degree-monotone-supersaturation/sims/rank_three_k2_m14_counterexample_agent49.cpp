#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>

// Exact replay of the k=2, u=1, M=14 sharpness witness.
// Parts have sizes 13, 14, 16. All cross-edges are present; the only
// internal edges are two disjoint edges in the 16-vertex part.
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

    std::int64_t paths = 0;
    std::int64_t by_internal_edge[2] = {};
    for (int a = 0; a < n; ++a)
      for (int b = a + 1; b < n; ++b)
       for (int c = b + 1; c < n; ++c)
        for (int d = c + 1; d < n; ++d) {
            std::array<int, 4> q{a, b, c, d};
            bool found = false;
            do {
                if (degree[q[0]] <= degree[q[1]] &&
                    degree[q[1]] <= degree[q[2]] &&
                    degree[q[2]] <= degree[q[3]] &&
                    edge[q[0]][q[1]] && edge[q[1]][q[2]] &&
                    edge[q[2]][q[3]]) {
                    found = true;
                    assert(part[q[0]] == 2 && part[q[1]] == 2 &&
                           part[q[2]] == 1 && part[q[3]] == 0);
                    assert((q[0] == p3 && q[1] == p3 + 1) ||
                           (q[0] == p3 + 1 && q[1] == p3) ||
                           (q[0] == p3 + 2 && q[1] == p3 + 3) ||
                           (q[0] == p3 + 3 && q[1] == p3 + 2));
                    int e = (q[0] == p3 || q[0] == p3 + 1) ? 0 : 1;
                    ++by_internal_edge[e];
                    break;
                }
            } while (std::next_permutation(q.begin(), q.end()));
            paths += found;
        }

    const int f = a1 * a2 + a1 * a3 + a2 * a3;
    const int c1 = a2 * a3;
    assert(f == 614 && f + 2 == 616);
    assert(by_internal_edge[0] == a1 * a2);
    assert(by_internal_edge[1] == a1 * a2);
    assert(paths == 2LL * a1 * a2);
    assert(paths == 364 && 2 * c1 == 448);
    std::cout << "n=" << n << " cross_edges=" << f
              << " total_edges=" << f + 2 << "\n";
    std::cout << "degree_classes: 27x12, 28x4, 29x14, 30x13\n";
    std::cout << "paths_per_added_edge=" << by_internal_edge[0]
              << "," << by_internal_edge[1] << "\n";
    std::cout << "P=" << paths << " versus 2*C1=" << 2 * c1 << "\n";
}
