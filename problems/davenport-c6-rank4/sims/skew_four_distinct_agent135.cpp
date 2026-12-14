#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <tuple>
#include <utility>
#include <vector>
#include <omp.h>
using namespace std;

struct Profile { int v, d[4], q[2]; };
static const Profile profiles[] = {
#include "profiles.inc"
};
struct Key {
  int st, s, a, b, c;
  auto tie() const { return tuple(st, s, a, b, c); }
  bool operator<(const Key& o) const { return tie() < o.tie(); }
};
struct Alpha { int a0, a1, a2, col; };
struct Tie { int e[4], st, s; vector<Alpha> alphas; };
struct Row { vector<Tie> ties; };
static const int E[4] = {4, 5, 8, 10};

static int hit(int w, int g) {
  return __builtin_popcount(static_cast<unsigned>(w & g)) & 1;
}
static int modpow(int a, int e, int p) {
  a %= p;
  if (a < 0) a += p;
  if (e < 0) return modpow(modpow(a, p - 2, p), -e, p);
  int r = 1;
  while (e) {
    if (e & 1) r = static_cast<long long>(r) * a % p;
    a = static_cast<long long>(a) * a % p;
    e >>= 1;
  }
  return r;
}
static bool is_prime(int p) {
  if (p < 2) return false;
  for (int d = 2; d * d <= p; ++d) if (p % d == 0) return false;
  return true;
}

int main(int argc, char** argv) {
  if (argc != 4) {
    fprintf(stderr, "usage: skew_four_distinct <prime> <x_min> <x_max>\n");
    return 2;
  }
  const int p = atoi(argv[1]), x_min = atoi(argv[2]), x_max = atoi(argv[3]);
  if (!is_prime(p) || x_min < 2 || x_max > p || x_min >= x_max) {
    fprintf(stderr, "invalid prime or x-range\n");
    return 2;
  }

  vector<Row> rows;
  vector<Key> keys;
  for (const auto& pr : profiles) {
    int q[16] = {};
    q[pr.q[0]] = q[pr.q[1]] = 1;
    for (int g = 4; g < 16; ++g)
      if (g != 4 && g != 5 && g != 8 && g != 10 && hit(pr.v, g)) q[g] ^= 1;
    Row row;
    for (int w = 0; w < 16; ++w) {
      int G = 0;
      for (int g = 4; g < 16; ++g)
        if (g != 4 && g != 5 && g != 8 && g != 10 && hit(w, g)) G += 1 - 2 * q[g];
      for (int i = 0; i < 4; ++i)
        if (hit(w, E[i])) G += 1 - 2 * pr.d[i];
      if (G < 0) return 2;
      if (G != 0) continue;
      Tie t;
      t.st = pr.v ^ w;
      for (int i = 0; i < 4; ++i) t.e[i] = hit(w, E[i]) ? 1 - pr.d[i] : pr.d[i];
      t.s = t.e[0] + t.e[1] + t.e[2] + t.e[3];
      if (t.s < -1) continue;
      if (t.s > 1) return 2;
      for (int a = 0; a < t.s + 2; ++a)
        for (int b = 0; b < t.s + 2 - a; ++b)
          for (int c = 0; c < t.s + 2 - a - b; ++c) {
            t.alphas.push_back({a, b, c, -1});
            keys.push_back({t.st, t.s, a, b, c});
          }
      row.ties.push_back(std::move(t));
    }
    rows.push_back(std::move(row));
  }
  sort(keys.begin(), keys.end());
  keys.erase(unique(keys.begin(), keys.end(), [](const Key& a, const Key& b) {
    return a.tie() == b.tie();
  }), keys.end());
  if (rows.size() != 86 || keys.size() != 60) return 2;
  for (auto& row : rows) for (auto& t : row.ties) for (auto& a : t.alphas) {
    Key k{t.st, t.s, a.a0, a.a1, a.a2};
    a.col = static_cast<int>(lower_bound(keys.begin(), keys.end(), k) - keys.begin());
    if (a.col >= 60 || !(keys[a.col].tie() == k.tie())) return 2;
  }

  long long total = 0, soluble = 0;
  const double start = omp_get_wtime();
  #pragma omp parallel for reduction(+:total,soluble) schedule(dynamic,1)
  for (int x = x_min; x < x_max; ++x) {
    for (int y = 2; y < p; ++y) {
      if (x == y) continue;
      for (int z = 2; z < p; ++z) {
        if (x == z || y == z) continue;
        uint32_t M[86][61] = {};
        int xp[9], yp[9], zp[9];
        for (int k = -4; k <= 4; ++k) {
          xp[k + 4] = modpow(x, k, p);
          yp[k + 4] = modpow(y, k, p);
          zp[k + 4] = modpow(z, k, p);
        }
        int smallpow[6][3] = {}; // e_i ranges from -2 through 3 after complementing a marked coordinate
        for (int b = -2; b <= 3; ++b)
          for (int k = 0; k <= 2; ++k) smallpow[b + 2][k] = modpow(b, k, p);

        for (int i = 0; i < 86; ++i) {
          for (const auto& t : rows[i].ties) {
            const int e0 = t.e[0], e1 = t.e[1], e2 = t.e[2], e3 = t.e[3];
            uint32_t f = static_cast<long long>(xp[e1 + 4]) * yp[e2 + 4] % p * zp[e3 + 4] % p;
            for (const auto& a : t.alphas) {
              uint32_t c = f;
              c = static_cast<long long>(c) * smallpow[e0 + 2][a.a0] % p;
              c = static_cast<long long>(c) * smallpow[e1 + 2][a.a1] % p;
              c = static_cast<long long>(c) * smallpow[e2 + 2][a.a2] % p;
              M[i][a.col] = (M[i][a.col] + c) % p;
            }
          }
          M[i][60] = 1;
        }

        int rank = 0;
        for (int c = 0; c < 60; ++c) {
          int pivot = rank;
          while (pivot < 86 && M[pivot][c] == 0) ++pivot;
          if (pivot == 86) continue;
          if (pivot != rank)
            for (int j = c; j <= 60; ++j) swap(M[pivot][j], M[rank][j]);
          const uint32_t inv = modpow(M[rank][c], p - 2, p);
          for (int j = c; j <= 60; ++j)
            M[rank][j] = static_cast<long long>(M[rank][j]) * inv % p;
          for (int i = rank + 1; i < 86; ++i) {
            const uint32_t factor = M[i][c];
            if (!factor) continue;
            for (int j = c; j <= 60; ++j) {
              const uint32_t v = static_cast<long long>(factor) * M[rank][j] % p;
              M[i][j] = (M[i][j] + p - v) % p;
            }
          }
          ++rank;
        }
        bool inconsistent = false;
        for (int i = rank; i < 86 && !inconsistent; ++i) {
          bool zero = true;
          for (int j = 0; j < 60; ++j) if (M[i][j]) { zero = false; break; }
          if (zero && M[i][60]) inconsistent = true;
        }
        ++total;
        if (!inconsistent) ++soluble;
      }
    }
  }

  const long long expected = 1LL * (x_max - x_min) * (p - 3) * (p - 4);
  printf("p=%d x=[%d,%d) tuples=%lld expected=%lld soluble=%lld seconds=%.2f\n",
         p, x_min, x_max, total, expected, soluble, omp_get_wtime() - start);
  return (total == expected && soluble == 0) ? 0 : 1;
}
