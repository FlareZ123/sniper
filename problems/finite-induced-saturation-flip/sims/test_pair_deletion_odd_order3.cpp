#include <array>
#include <cstdint>
#include <iostream>
#include <utility>
#include <vector>

int main() {
  constexpr int n = 7;
  std::vector<std::pair<int, int>> edges;
  for (int u = 0; u < n; ++u)
    for (int v = u + 1; v < n; ++v)
      edges.emplace_back(u, v);

  std::uint64_t checked = 0;
  // k=n-2=5 is odd. The handshake lemma already forces lambda even,
  // so lambda=2 is the only interior regular-card degree.
  for (int lambda = 1; lambda < n - 4; ++lambda) {
    if ((n - 2) * lambda % 2 != 0) continue;
    for (std::uint32_t mask = 0; mask < (1u << edges.size()); ++mask) {
      std::array<unsigned, n> adj{}, degree{}, partners{};
      for (unsigned bit = 0; bit < edges.size(); ++bit) {
        if ((mask >> bit) & 1u) {
          const auto [u, v] = edges[bit];
          adj[u] |= 1u << v;
          adj[v] |= 1u << u;
          ++degree[u];
          ++degree[v];
        }
      }
      for (const auto [u, v] : edges) {
        bool admissible = true;
        for (int x = 0; x < n; ++x) {
          if (x == u || x == v) continue;
          const unsigned card_degree =
              degree[x] - ((adj[x] >> u) & 1u) - ((adj[x] >> v) & 1u);
          if (card_degree != static_cast<unsigned>(lambda)) {
            admissible = false;
            break;
          }
        }
        if (admissible) {
          partners[u] |= 1u << v;
          partners[v] |= 1u << u;
        }
      }
      bool covered = true;
      for (unsigned p : partners) covered = covered && (p != 0);
      if (covered) {
        std::cerr << "counterexample: mask=" << mask
                  << " lambda=" << lambda << "\n";
        return 1;
      }
      ++checked;
    }
  }
  std::cout << "odd-order pair-deletion exhaustive PASS: "
            << checked << " labelled graphs, no pair-cover extension\n";
}
