// Exact degree-3 endpoint polynomial DP with a compact open-addressing memo table.
// This is the Agent55 recurrence with degree truncated to 3; the custom table
// makes k=9 feasible without unordered_map node overhead.
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <memory>
#include <stdexcept>
#include <vector>

using U64 = uint64_t;
constexpr int DEGREE = 3;
struct Val { U64 a[DEGREE + 1]{}; };
struct Entry { U64 key = 0; Val val{}; };

struct Memo {
  std::vector<Entry> table;
  size_t mask;
  size_t used = 0;

  explicit Memo(unsigned bits)
      : table(size_t(1) << bits), mask((size_t(1) << bits) - 1) {}

  static U64 hash(U64 x) {
    x ^= x >> 30; x *= 0xbf58476d1ce4e5b9ULL;
    x ^= x >> 27; x *= 0x94d049bb133111ebULL;
    x ^= x >> 31;
    return x;
  }

  Entry* find(U64 key) {
    size_t i = hash(key) & mask;
    while (table[i].key && table[i].key != key) i = (i + 1) & mask;
    return table[i].key ? &table[i] : nullptr;
  }

  void put(U64 key, const Val& value) {
    if (used + 1 >= table.size() * 85 / 100)
      throw std::runtime_error("memo table capacity exceeded");
    size_t i = hash(key) & mask;
    while (table[i].key && table[i].key != key) i = (i + 1) & mask;
    if (!table[i].key) { table[i].key = key; ++used; }
    table[i].val = value;
  }
};

int k, q;
std::vector<std::vector<U64>> pairmask, rows;
std::vector<U64> clearMask;
std::unique_ptr<Memo> memo;

inline U64 keyOf(U64 S, U64 U, U64 O, int M) {
  return ((((S << k) | U) << k) | O) << 4 | static_cast<U64>(M);
}

Val dp(U64 U, U64 O, int M, U64 S) {
  if (!O) {
    Val v;
    if (!U && M == k - 1) v.a[0] = 1;
    return v;
  }
  const U64 key = keyOf(S, U, O, M);
  if (Entry* entry = memo->find(key)) return entry->val;

  Val value;
  auto add = [&](const Val& child, int shift) {
    for (int i = 0; i + shift <= DEGREE; ++i)
      value.a[i + shift] += child.a[i];
  };

  const U64 xb = O & -O;
  const int x = __builtin_ctzll(xb);

  if ((O ^ xb) || !U)
    add(dp(U, O ^ xb, M, S & ~clearMask[x]), 0);

  for (int y = 0; y < x; ++y) {
    const U64 bit = 1ULL << y;
    if (U & bit) add(dp(U ^ bit, O | bit, M, S), 0);
  }

  for (int y = x + 1; y < k; ++y) {
    const U64 bit = 1ULL << y;
    if (!((U | O) & bit)) continue;
    const U64 row = rows[O][y];
    if (S & row) continue;
    const U64 nextS = S | row;

    if (U & bit) {
      add(dp(U ^ bit, O | bit, M, nextS), 1);
    } else {
      add(dp(U, O ^ bit, M, nextS & ~clearMask[y]), 1);
      if (M < k - 1) add(dp(U, O, M + 1, nextS), 0);
    }
  }

  memo->put(key, value);
  return value;
}

int main(int argc, char** argv) {
  k = argc > 1 ? std::atoi(argv[1]) : 8;
  if (k < 1 || k > 9) {
    std::cerr << "supported range: 1 <= k <= 9\n";
    return 2;
  }
  q = 1 << k;
  pairmask.assign(k, std::vector<U64>(k));
  clearMask.assign(k, 0);

  int id = 0;
  for (int y = 0; y < k; ++y) {
    for (int a = 0; a < y; ++a) {
      const U64 bit = 1ULL << id++;
      pairmask[a][y] = bit;
      clearMask[a] |= bit;
      clearMask[y] |= bit;
    }
  }

  rows.assign(q, std::vector<U64>(k));
  for (int O = 0; O < q; ++O) {
    for (int y = 0; y < k; ++y) {
      U64 row = 0;
      for (int a = 0; a < k; ++a)
        if ((O >> a) & 1) row |= pairmask[a][y];
      rows[O][y] = row;
    }
  }

  // k=8 uses 2^23 slots (~320 MiB); k=9 uses 2^26 slots (~2.5 GiB).
  memo = std::make_unique<Memo>(k == 9 ? 26 : 23);
  const U64 top = 1ULL << (k - 1);
  const Val answer = dp((q - 1) ^ top, top, 0, 0);

  std::cout << "k=" << k << " states=" << memo->used << "\n";
  for (int j = 0; j <= DEGREE; ++j)
    std::cout << j << " " << answer.a[j] << "\n";
}
