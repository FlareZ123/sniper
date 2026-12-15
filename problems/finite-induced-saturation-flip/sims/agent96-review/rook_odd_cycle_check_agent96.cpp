// Independent generalization check for the rook-graph construction.
// R_m = L(K_{m,m}) should be induced-C_{2m-1}-saturated for m >= 3.
// This exhaustive regression checks m=3 and m=4; the all-m proof is in the
// accompanying research note.
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <functional>
#include <vector>
using namespace std;

int main(int argc, char** argv) {
  int m = argc > 1 ? atoi(argv[1]) : 4;
  if (m < 3 || m > 4) return 2;
  const int n = m * m, ell = 2 * m - 1;
  vector<uint32_t> adj(n, 0);
  for (int r = 0; r < m; ++r) for (int c = 0; c < m; ++c)
    for (int s = 0; s < m; ++s) for (int d = 0; d < m; ++d) {
      int u = r * m + c, v = s * m + d;
      if (u != v && (r == s || c == d)) adj[u] |= 1u << v;
    }

  vector<uint64_t> cycles;
  vector<int> p(ell);
  for (int i = 0; i < ell; ++i) p[i] = i;
  do {
    if (p[1] > p[ell - 1]) continue;
    bool edge[7][7] = {};
    for (int i = 0; i < ell; ++i) {
      int a = p[i], b = p[(i + 1) % ell];
      if (a > b) swap(a, b);
      edge[a][b] = true;
    }
    uint64_t mask = 0;
    int bit = 0;
    for (int i = 0; i < ell; ++i)
      for (int j = i + 1; j < ell; ++j, ++bit)
        if (edge[i][j]) mask |= 1ull << bit;
    cycles.push_back(mask);
  } while (next_permutation(p.begin() + 1, p.end()));
  sort(cycles.begin(), cycles.end());
  if (cycles.size() != 1u) {
    unsigned long long expected = 1;
    for (int j = 2; j <= ell - 1; ++j) expected *= j;
    expected /= 2;
    if (cycles.size() != expected) return 3;
  }

  vector<vector<int>> subsets, byPair(n * n);
  vector<int> cur;
  auto generate = [&](auto&& self, int start) -> void {
    if (static_cast<int>(cur.size()) == ell) {
      int index = static_cast<int>(subsets.size());
      subsets.push_back(cur);
      for (int i = 0; i < ell; ++i)
        for (int j = i + 1; j < ell; ++j)
          byPair[cur[i] * n + cur[j]].push_back(index);
      return;
    }
    for (int v = start; v < n; ++v) {
      cur.push_back(v);
      self(self, v + 1);
      cur.pop_back();
    }
  };
  generate(generate, 0);

  auto inducedMask = [&](const vector<int>& s) {
    uint64_t mask = 0;
    int bit = 0;
    for (int i = 0; i < ell; ++i)
      for (int j = i + 1; j < ell; ++j, ++bit)
        if (adj[s[i]] & (1u << s[j])) mask |= 1ull << bit;
    return mask;
  };
  auto isCycle = [&](uint64_t x) {
    return binary_search(cycles.begin(), cycles.end(), x);
  };
  vector<uint64_t> masks;
  masks.reserve(subsets.size());
  for (const auto& s : subsets) {
    uint64_t x = inducedMask(s);
    if (isCycle(x)) {
      puts("FAIL: rook graph contains an induced target cycle");
      return 1;
    }
    masks.push_back(x);
  }

  long long pairs = 0;
  for (int u = 0; u < n; ++u) for (int v = u + 1; v < n; ++v) {
    bool witnessed = false;
    for (int si : byPair[u * n + v]) {
      const auto& s = subsets[si];
      int bit = 0, targetBit = -1;
      for (int i = 0; i < ell; ++i)
        for (int j = i + 1; j < ell; ++j, ++bit)
          if (s[i] == u && s[j] == v) targetBit = bit;
      if (targetBit < 0) return 4;
      if (isCycle(masks[si] ^ (1ull << targetBit))) {
        witnessed = true;
        break;
      }
    }
    if (!witnessed) {
      printf("FAIL: pair (%d,%d) has no induced C_%d toggle witness\\n", u, v, ell);
      return 1;
    }
    ++pairs;
  }
  printf("PASS: R_%d = L(K_%d,%d) is C_%d-free and all %lld pair toggles create C_%d\\n", m, m, m, ell, pairs, ell);
  return 0;
}
