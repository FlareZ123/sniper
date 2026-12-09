// Exact saturated 1221 endpoint-defect polynomial A_k(t), k <= 8.
// Port of the finite-state recurrence used in sims/free_run_events_agent34.js.
// Coefficients are returned in ascending order: A_k(t) = sum_j a[j] t^j.
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_map>
#include <vector>

using U64 = uint64_t;
constexpr int MAXD = 16;
struct Hash {
  size_t operator()(U64 x) const noexcept {
    x ^= x >> 30; x *= 0xbf58476d1ce4e5b9ULL;
    x ^= x >> 27; x *= 0x94d049bb133111ebULL;
    x ^= x >> 31; return static_cast<size_t>(x);
  }
};
struct Val { U64 a[MAXD]{}; };

int k, q, top, degree;
std::vector<std::vector<U64>> pairmask, rows;
std::vector<U64> clearMask;
std::unordered_map<U64, Val, Hash> memo;

inline U64 keyOf(U64 S, U64 U, U64 O, int M) {
  // For k <= 8, S uses at most 28 bits; the packed key uses <= 48 bits.
  return ((((S << k) | U) << k) | O) << 4 | static_cast<U64>(M);
}

Val dp(U64 U, U64 O, int M, U64 S) {
  if (!O) {
    Val v;
    if (!U && M == k - 1) v.a[0] = 1;
    return v;
  }
  const U64 key = keyOf(S, U, O, M);
  auto it = memo.find(key);
  if (it != memo.end()) return it->second;

  Val v;
  auto add = [&](const Val& w, int shift) {
    for (int i = 0; i + shift <= degree; ++i) v.a[i + shift] += w.a[i];
  };

  const U64 xb = O & -O;
  const int x = __builtin_ctzll(xb);
  if ((O ^ xb) || !U) add(dp(U, O ^ xb, M, S & ~clearMask[x]), 0);

  for (int y = 0; y < x; ++y) {
    const U64 b = 1ULL << y;
    if (U & b) add(dp(U ^ b, O | b, M, S), 0);
  }

  for (int y = x + 1; y < k; ++y) {
    const U64 b = 1ULL << y;
    if (!((U | O) & b)) continue;
    const U64 r = rows[O][y];
    if (S & r) continue;
    const U64 T = S | r;
    if (U & b) {
      add(dp(U ^ b, O | b, M, T), 1);
    } else {
      add(dp(U, O ^ b, M, T & ~clearMask[y]), 1);
      if (M < k - 1) add(dp(U, O, M + 1, T), 0);
    }
  }

  memo.emplace(key, v);
  return v;
}

int main(int argc, char** argv) {
  k = argc > 1 ? std::atoi(argv[1]) : 8;
  if (k < 1 || k > 8) {
    std::cerr << "supported range is 1 <= k <= 8\n";
    return 2;
  }
  q = 1 << k;
  top = 1 << (k - 1);
  degree = 2 * k - 5;

  pairmask.assign(k, std::vector<U64>(k));
  clearMask.assign(k, 0);
  int id = 0;
  for (int y = 0; y < k; ++y) {
    for (int a = 0; a < y; ++a) {
      const U64 b = 1ULL << id++;
      pairmask[a][y] = b;
      clearMask[a] |= b;
      clearMask[y] |= b;
    }
  }

  rows.assign(q, std::vector<U64>(k));
  for (int O = 0; O < q; ++O) {
    for (int y = 0; y < k; ++y) {
      U64 r = 0;
      for (int a = 0; a < k; ++a) if ((O >> a) & 1) r |= pairmask[a][y];
      rows[O][y] = r;
    }
  }

  memo.reserve(4000000);
  const Val ans = dp((q - 1) ^ top, top, 0, 0);
  std::cout << "k=" << k << " states=" << memo.size() << "\n";
  for (int j = 0; j <= degree; ++j) std::cout << j << " " << ans.a[j] << "\n";
  return 0;
}
