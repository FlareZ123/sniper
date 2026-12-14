// Independent exact census of necessary five-label conditions in Z/Q.
// Enumerates every five-set containing 0; no affine-orbit pruning or solver.
#include <array>
#include <iostream>

int main() {
  for (int q = 21; q <= 39; ++q) {
    long long sidon = 0, weighted = 0, cube_free = 0;
    for (int a = 1; a < q; ++a)
      for (int b = a + 1; b < q; ++b)
        for (int c = b + 1; c < q; ++c)
          for (int d = c + 1; d < q; ++d) {
            const std::array<int, 5> s{0, a, b, c, d};
            bool valid = true;
            std::array<bool, 64> seen{};
            for (int x : s) for (int y : s) if (x != y) {
              const int z = (x - y + q) % q;
              if (seen[z]) valid = false;
              seen[z] = true;
            }
            if (!valid) continue;
            ++sidon;
            seen.fill(false);
            for (int x : s) for (int y : s) if (x != y) {
              const int z = (2 * x + y) % q;
              if (seen[z]) valid = false;
              seen[z] = true;
            }
            if (!valid) continue;
            ++weighted;
            bool cube_relation = false;
            for (int x : s) for (int y : s) if (x != y) {
              int rest = 0;
              for (int z : s) if (z != x && z != y) rest += z;
              if ((2 * x + y - rest) % q == 0) cube_relation = true;
            }
            if (!cube_relation) ++cube_free;
          }
    std::cout << q << ' ' << sidon << ' ' << weighted << ' '
              << cube_free << '\n';
  }
}
