#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>

// Compute the augmented simplicial boundary of the failed-CD complex over F2.
int main() {
  for (int n = 1; n <= 6; ++n) {
    int full = (1 << n) - 1;
    int total = 1 << (n * (n - 1) / 2);
    int zero = 0, witness = 0;
    for (int graph = 0; graph < total; ++graph) {
      std::array<int, 6> adj{};
      int bit = 0;
      for (int a = 0; a < n; ++a) for (int b = a + 1; b < n; ++b, ++bit) {
        if ((graph >> bit) & 1) { adj[a] |= 1 << b; adj[b] |= 1 << a; }
      }
      std::vector<int> faces{0};
      int alternating = -1;
      for (int s = 1; s <= full; ++s) {
        int component = s & -s;
        int neighbors = 0, old;
        do {
          old = component;
          for (int left = component; left; left &= left-1)
            neighbors |= adj[std::countr_zero(unsigned(left))];
          component |= neighbors & s;
        } while (old != component);
        if (component == s && (s | neighbors) == full) continue;
        faces.push_back(s);
        alternating += std::popcount(unsigned(s)) % 2 ? 1 : -1;
      }
      if (alternating) continue;
      ++zero;
      std::array<uint64_t, 64> pivots{};
      int rank = 0;
      for (int s : faces) {
        uint64_t column = 0;
        for (int left = s; left; left &= left-1)
          column |= uint64_t{1} << (s ^ (left & -left));
        while (column) {
          auto &p = pivots[std::bit_width(column) - 1];
          if (!p) { p = column; ++rank; break; }
          column ^= p;
        }
      }
      if (int(faces.size()) != 2 * rank) ++witness;
    }
    std::cout << n << ' ' << total << ' ' << zero << ' ' << witness << '\n';
    assert(witness == 0);
  }
}
