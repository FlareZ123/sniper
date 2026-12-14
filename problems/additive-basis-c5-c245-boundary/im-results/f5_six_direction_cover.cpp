#include <array>
#include <bit>
#include <cstdint>
#include <iostream>
#include <unordered_map>

// Exact dynamic program for the six one-dimensional subspaces of F_5^2.
// A state is a subset X of F_5^2, encoded as a 25-bit mask. For each state,
// retain the maximum sum of |A_i| over choices of nonempty A_i subset F_5
// whose partial Minkowski sum is X. This dominance is exact because every
// future transition depends only on X and the next direction.
struct Node {
  int score;
  std::uint32_t previous;
  std::uint8_t chosen_subset;
};

constexpr std::uint32_t full = (std::uint32_t{1} << 25) - 1;
constexpr std::array<int, 6> vx{1, 0, 1, 1, 1, 1};
constexpr std::array<int, 6> vy{0, 1, 1, 2, 3, 4};

int index5(int x, int y) { return (x % 5) * 5 + (y % 5); }

int main() {
  std::array<std::unordered_map<std::uint32_t, Node>, 7> layer;
  layer[0].emplace(1, Node{0, 0, 0}); // the singleton {(0,0)}

  for (int i = 0; i < 6; ++i) {
    auto &next = layer[i + 1];
    next.reserve(layer[i].size() * 2);
    for (const auto &[sumset, node] : layer[i]) {
      for (int subset = 1; subset < 32; ++subset) {
        std::uint32_t next_sumset = 0;
        for (int point = 0; point < 25; ++point) {
          if (((sumset >> point) & 1U) == 0) continue;
          const int x = point / 5;
          const int y = point % 5;
          for (int a = 0; a < 5; ++a) {
            if (((subset >> a) & 1) == 0) continue;
            next_sumset |= std::uint32_t{1} <<
                index5(x + a * vx[i], y + a * vy[i]);
          }
        }
        const int score = node.score + std::popcount(
            static_cast<unsigned>(subset));
        auto it = next.find(next_sumset);
        if (it == next.end() || it->second.score < score) {
          next[next_sumset] = Node{score, sumset,
                                   static_cast<std::uint8_t>(subset)};
        }
      }
    }
    std::cout << "layer " << (i + 1) << " states " << next.size() << '\n';
  }

  int maximum_incomplete_score = -1;
  std::uint32_t witness_sumset = 0;
  for (const auto &[sumset, node] : layer[6]) {
    if (sumset != full && node.score > maximum_incomplete_score) {
      maximum_incomplete_score = node.score;
      witness_sumset = sumset;
    }
  }

  std::array<int, 6> witness{};
  std::uint32_t state = witness_sumset;
  for (int i = 6; i >= 1; --i) {
    const Node &node = layer[i].at(state);
    witness[i - 1] = node.chosen_subset;
    state = node.previous;
  }

  std::cout << "maximum incomplete total cardinality: "
            << maximum_incomplete_score << '\n';
  std::cout << "witness subsets (elements of F_5):\n";
  for (int i = 0; i < 6; ++i) {
    std::cout << "A" << i << " = {";
    bool first = true;
    for (int a = 0; a < 5; ++a) {
      if ((witness[i] >> a) & 1) {
        if (!first) std::cout << ",";
        std::cout << a;
        first = false;
      }
    }
    std::cout << "}\n";
  }
  std::cout << "missing point(s):";
  for (int point = 0; point < 25; ++point) {
    if (((witness_sumset >> point) & 1U) == 0)
      std::cout << " (" << point / 5 << "," << point % 5 << ")";
  }
  std::cout << '\n';

  return maximum_incomplete_score == 14 ? 0 : 1;
}
