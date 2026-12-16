#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <vector>

struct FiveSet {
  std::array<int, 10> edge_index{};
};

static int local_edge_bit(int a, int b) {
  return a * 5 - a * (a + 1) / 2 + (b - a - 1);
}

static bool is_p4_plus_isolate(std::uint16_t mask,
                               const std::array<bool, 1 << 10>& patterns) {
  return patterns[mask];
}

int main(int argc, char** argv) {
  const int n = argc > 1 ? std::atoi(argv[1]) : 7;
  if (n < 5 || n > 7) {
    std::cerr << "supported n range is 5..7\n";
    return 2;
  }

  std::array<std::array<int, 7>, 7> edge_index{};
  int edge_count = 0;
  for (int i = 0; i < n; ++i) {
    for (int j = i + 1; j < n; ++j) {
      edge_index[i][j] = edge_index[j][i] = edge_count++;
    }
  }

  // All labeled induced copies of P4 + K1 on five vertices.
  std::array<bool, 1 << 10> patterns{};
  std::array<int, 5> permutation{0, 1, 2, 3, 4};
  do {
    std::uint16_t mask = 0;
    for (int a = 0; a < 5; ++a) {
      for (int b = a + 1; b < 5; ++b) {
        const int x = permutation[a];
        const int y = permutation[b];
        const bool path_edge =
            (x == 0 && y == 1) || (x == 1 && y == 0) ||
            (x == 1 && y == 2) || (x == 2 && y == 1) ||
            (x == 2 && y == 3) || (x == 3 && y == 2);
        if (path_edge) mask |= std::uint16_t{1} << local_edge_bit(a, b);
      }
    }
    patterns[mask] = true;
  } while (std::next_permutation(permutation.begin(), permutation.end()));

  std::vector<FiveSet> five_sets;
  std::vector<std::vector<int>> sets_containing_pair(n * n);
  std::array<int, 5> vertices{};
  std::function<void(int, int)> generate = [&](int start, int depth) {
    if (depth == 5) {
      FiveSet set;
      for (int a = 0; a < 5; ++a) {
        for (int b = a + 1; b < 5; ++b) {
          set.edge_index[local_edge_bit(a, b)] =
              edge_index[vertices[a]][vertices[b]];
        }
      }
      const int set_id = static_cast<int>(five_sets.size());
      five_sets.push_back(set);
      for (int a = 0; a < 5; ++a) {
        for (int b = a + 1; b < 5; ++b) {
          sets_containing_pair[vertices[a] * n + vertices[b]].push_back(set_id);
        }
      }
      return;
    }
    for (int v = start; v <= n - (5 - depth); ++v) {
      vertices[depth] = v;
      generate(v + 1, depth + 1);
    }
  };
  generate(0, 0);

  auto contains_h = [&](std::uint64_t graph, const FiveSet& set) {
    std::uint16_t induced = 0;
    for (int bit = 0; bit < 10; ++bit) {
      if ((graph >> set.edge_index[bit]) & 1U) {
        induced |= std::uint16_t{1} << bit;
      }
    }
    return is_p4_plus_isolate(induced, patterns);
  };

  const std::uint64_t graph_count = std::uint64_t{1} << edge_count;
  std::uint64_t h_free_count = 0;
  std::uint64_t saturated_count = 0;

  for (std::uint64_t graph = 0; graph < graph_count; ++graph) {
    bool h_free = true;
    for (const FiveSet& set : five_sets) {
      if (contains_h(graph, set)) {
        h_free = false;
        break;
      }
    }
    if (!h_free) continue;
    ++h_free_count;

    bool saturated = true;
    for (int u = 0; u < n && saturated; ++u) {
      for (int v = u + 1; v < n && saturated; ++v) {
        const std::uint64_t toggled =
            graph ^ (std::uint64_t{1} << edge_index[u][v]);
        bool creates_h = false;
        // Any newly created H-copy must contain the toggled pair, since
        // the original graph was H-free.
        for (int set_id : sets_containing_pair[u * n + v]) {
          if (contains_h(toggled, five_sets[set_id])) {
            creates_h = true;
            break;
          }
        }
        if (!creates_h) saturated = false;
      }
    }
    if (saturated) ++saturated_count;
  }

  std::cout << "n=" << n << " graphs=" << graph_count
            << " H_free=" << h_free_count
            << " induced_saturated=" << saturated_count << '\n';
  return 0;
}
