#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <utility>
#include <vector>

int main() {
  constexpr int n = 9;
  constexpr unsigned full = (1u << n) - 1u;
  std::vector<std::pair<int, int>> edges;
  for (int u = 0; u < n; ++u)
    for (int v = u + 1; v < n; ++v) edges.emplace_back(u, v);

  std::uint64_t fixed = 0;
  std::vector<int> free_bits;
  for (int bit = 0; bit < static_cast<int>(edges.size()); ++bit) {
    const auto [u, v] = edges[bit];
    const bool in_a = u >= 3 && u <= 5 && v >= 3 && v <= 5;
    const bool in_b = u >= 6 && u <= 8 && v >= 6 && v <= 8;
    const bool cross = u >= 3 && u <= 5 && v >= 6 && v <= 8;
    if (in_a || in_b) fixed |= std::uint64_t{1} << bit;
    else if (!cross) free_bits.push_back(bit);
  }
  if (free_bits.size() != 21) return 2;

  std::vector<std::array<int, 3>> triples;
  for (int a = 0; a < n; ++a)
    for (int b = a + 1; b < n; ++b)
      for (int c = b + 1; c < n; ++c) triples.push_back({a, b, c});

  std::uint64_t three_triangles = 0;
  std::uint64_t k5_plus_k4 = 0;
  for (std::uint32_t mask = 0; mask < (1u << free_bits.size()); ++mask) {
    std::uint64_t edge_mask = fixed;
    for (int bit = 0; bit < static_cast<int>(free_bits.size()); ++bit)
      if ((mask >> bit) & 1u)
        edge_mask |= std::uint64_t{1} << free_bits[bit];

    std::array<unsigned, n> adj{};
    std::array<int, n> degree{};
    for (int bit = 0; bit < static_cast<int>(edges.size()); ++bit) {
      if ((edge_mask >> bit) & 1u) {
        const auto [u, v] = edges[bit];
        adj[u] |= 1u << v;
        adj[v] |= 1u << u;
        ++degree[u];
        ++degree[v];
      }
    }

    unsigned covered = 0;
    for (const auto triple : triples) {
      const unsigned t = (1u << triple[0]) | (1u << triple[1]) |
                         (1u << triple[2]);
      const unsigned remaining = full ^ t;
      bool card_degrees_ok = true;
      for (int x = 0; x < n; ++x) {
        if ((remaining >> x) & 1u) {
          const int card_degree =
              degree[x] - __builtin_popcount(adj[x] & t);
          if (card_degree != 2) {
            card_degrees_ok = false;
            break;
          }
        }
      }
      if (!card_degrees_ok) continue;

      // A 2-regular graph on six vertices is 2K3 iff it contains a triangle.
      bool has_triangle = false;
      for (int i = 0; i < n && !has_triangle; ++i) {
        if (!((remaining >> i) & 1u)) continue;
        for (int j = i + 1; j < n && !has_triangle; ++j) {
          if (!((remaining >> j) & 1u) || !((adj[i] >> j) & 1u)) continue;
          for (int k = j + 1; k < n; ++k) {
            if (((remaining >> k) & 1u) && ((adj[i] >> k) & 1u) &&
                ((adj[j] >> k) & 1u)) {
              has_triangle = true;
              break;
            }
          }
        }
      }
      if (has_triangle) covered |= t;
      if (covered == full) break;
    }

    if (covered == full) {
      std::array<int, n> component{};
      std::vector<int> sizes;
      int component_id = 0;
      for (int root = 0; root < n; ++root) {
        if (component[root]) continue;
        ++component_id;
        std::vector<int> stack{root};
        component[root] = component_id;
        int size = 0;
        while (!stack.empty()) {
          const int u = stack.back();
          stack.pop_back();
          ++size;
          for (int v = 0; v < n; ++v) {
            if (((adj[u] >> v) & 1u) && !component[v]) {
              component[v] = component_id;
              stack.push_back(v);
            }
          }
        }
        sizes.push_back(size);
      }
      std::sort(sizes.begin(), sizes.end());
      for (int u = 0; u < n; ++u)
        for (int v = u + 1; v < n; ++v)
          if (component[u] == component[v] && !((adj[u] >> v) & 1u))
            return 1;
      if (sizes == std::vector<int>{3, 3, 3}) {
        ++three_triangles;
      } else if (sizes == std::vector<int>{4, 5}) {
        ++k5_plus_k4;
      } else {
        return 1;
      }
    }
  }

  std::cout << "degree-9 rook local classification PASS: 2097152 candidates, "
            << three_triangles << " 3K3 and " << k5_plus_k4
            << " K5+K4 survivors\n";
  return (three_triangles == 1 && k5_plus_k4 == 6) ? 0 : 1;
}
