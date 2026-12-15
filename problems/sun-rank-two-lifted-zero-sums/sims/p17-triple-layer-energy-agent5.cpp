// Agent 5: exact triple-only specialization of the p=17 diffuse layer-energy bound.
// The quotient-balanced certificate below is copied from Agent 51's
// p17-layer-energy-agent51.cpp; this checker restricts its inputs to the
// identical three multiplicity layers of a 28-point, multiplicity-three support.
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <functional>
#include <iostream>
#include <numeric>
#include <utility>
#include <vector>
using namespace std;
using Counts = array<int, 9>;
using Bits = bitset<256>;
int Q[52][52];

int energy(const Counts& n) {
  int e = 0;
  for (int s = 1; s <= 8; ++s) e += n[s] * s * (s - 1) / 2;
  return e;
}

vector<int> gains(const Counts& n, const vector<int>& origin = {}) {
  vector<int> g;
  for (int s = 1; s <= 8; ++s)
    for (int j = 0; j < n[s]; ++j)
      for (int w = s - 1; w > 0; w -= 2) g.push_back(w);
  for (int s : origin)
    for (int w = s; w > 0; w -= 2) g.push_back(w);
  sort(g.rbegin(), g.rend());
  return g;
}

int top(const vector<int>& g, int k) {
  return accumulate(g.begin(), g.begin() + min(k, (int)g.size()), 0);
}

// Exact sufficient certificate: selected squarefree parallel pools have
// total parallel excess >=33, split into disjoint families with excesses
// >=17 and >=16, and quotient excess >=16.
bool cert(const Counts& n, const vector<int>& origin) {
  vector<pair<int, int>> classes;
  for (int s = 8; s >= 1; --s)
    if (n[s]) classes.push_back({s, n[s]});
  vector<vector<int>> suffix(classes.size() + 1);
  for (int i = (int)classes.size() - 1; i >= 0; --i) {
    auto [s, c] = classes[i];
    suffix[i] = suffix[i + 1];
    for (int j = 0; j < c; ++j)
      for (int w = s - 1; w > 0; w -= 2) suffix[i].push_back(w);
    sort(suffix[i].rbegin(), suffix[i].rend());
  }
  function<bool(int, int, int, int, Bits)> go =
      [&](int i, int t, int x, int e, Bits mask) {
        if (t > 17) return false;
        if (x >= 33 && e >= 16)
          for (int a = 17; a <= x - 16; ++a)
            if (mask[a]) return true;
        if (i == (int)classes.size() || t == 17) return false;
        if (x + top(suffix[i], 17 - t) < 33) return false;
        auto [s, c] = classes[i];
        if (go(i + 1, t, x, e, mask)) return true;
        for (int r = 1; r <= max(1, s / 2); ++r) {
          int w = r * (s - r);
          Bits m = mask;
          for (int q = 1; q <= min(c, (17 - t) / r); ++q) {
            m |= m << w;
            if (go(i + 1, t + q * r, x + q * w,
                   min(16, e + Q[c][q]), m))
              return true;
          }
        }
        return false;
      };
  function<bool(int, int, int, Bits)> zero =
      [&](int i, int t, int x, Bits mask) {
        if (t > 17) return false;
        if (i == (int)origin.size()) return go(0, t, x, 0, mask);
        if (zero(i + 1, t, x, mask)) return true;
        int s = origin[i];
        for (int r = 1; r <= (s + 1) / 2; ++r) {
          int w = r * (s + 1 - r);
          if (zero(i + 1, t + r, x + w, mask | (mask << w))) return true;
        }
        return false;
      };
  return zero(0, 0, 0, Bits(1));
}

int main() {
  for (int n = 0; n <= 51; ++n) {
    int a = (n + 2) / 3, b = (n + 1) / 3, c = n / 3;
    for (int i = 0; i <= a; ++i)
      for (int j = 0; j <= b; ++j)
        for (int k = 0; k <= c; ++k)
          Q[n][i + j + k] = max(
              Q[n][i + j + k], min(16, i * (a - i) + j * (b - j) + k * (c - k)));
  }

  array<int, 4> best;
  best.fill(-1);
  array<int, 4> raw{}, surviving{}, rejected{};
  Counts lineCount{};
  function<void(int, int, int, int)> enumerate =
      [&](int s, int remaining, int usedLines, int originSize) {
        if (s == 0) {
          if (remaining != 0) return;
          ++raw[originSize];
          Counts layers{};
          for (int j = 1; j <= 8; ++j) layers[j] = 3 * lineCount[j];
          vector<int> z;
          if (originSize) z = {originSize, originSize, originSize};
          if (top(gains(layers, z), 6) > 16) return;
          if (cert(layers, z)) {
            ++rejected[originSize];
          } else {
            ++surviving[originSize];
            best[originSize] = max(best[originSize], energy(layers));
          }
          return;
        }
        for (int q = 0; q <= min({remaining / s, 16 - usedLines}); ++q) {
          lineCount[s] = q;
          enumerate(s - 1, remaining - s * q, usedLines + q, originSize);
        }
        lineCount[s] = 0;
      };

  // For a triple-only support A of size 28, each of the three nested
  // multiplicity layers is exactly A. Each direction has 17 parallel fibers,
  // one through zero and at most 16 others.
  for (int originSize = 0; originSize <= 3; ++originSize)
    enumerate(8, 28 - originSize, 0, originSize);

  const array<int, 4> expectedRaw = {1620, 1395, 1203, 1024};
  const array<int, 4> expectedSurviving = {50, 54, 48, 21};
  const array<int, 4> expectedRejected = {24, 21, 28, 19};
  const array<int, 4> expectedBest = {69, 66, 60, 51};
  assert(raw == expectedRaw);
  assert(surviving == expectedSurviving);
  assert(rejected == expectedRejected);
  assert(best == expectedBest);

  array<int, 4> pairBound{};
  for (int s = 0; s <= 3; ++s) {
    assert(best[s] % 3 == 0);
    pairBound[s] = best[s] / 3;
  }

  // The 18 origin lines partition the 28 support points. Maximize the sum
  // of the four local pair bounds subject to that exact partition.
  array<int, 29> dp;
  dp.fill(-100000);
  dp[0] = 0;
  for (int d = 0; d < 18; ++d) {
    array<int, 29> next;
    next.fill(-100000);
    for (int used = 0; used <= 28; ++used)
      if (dp[used] >= 0)
        for (int s = 0; s <= 3 && used + s <= 28; ++s)
          next[used + s] = max(next[used + s], dp[used] + pairBound[s]);
    dp = next;
  }
  assert(dp[28] == 376);

  int optima = 0;
  for (int n0 = 0; n0 <= 18; ++n0)
    for (int n1 = 0; n1 + n0 <= 18; ++n1)
      for (int n2 = 0; n2 + n1 + n0 <= 18; ++n2) {
        int n3 = 18 - n0 - n1 - n2;
        if (n1 + 2 * n2 + 3 * n3 == 28 &&
            23 * n0 + 22 * n1 + 20 * n2 + 17 * n3 == 376) {
          ++optima;
          assert(n0 == 0 && n1 == 8 && n2 == 10 && n3 == 0);
        }
      }
  assert(optima == 1);
  assert(28 * 27 / 2 == 378);

  cout << "origin-size raw surviving rejected best-energy pair-bound\n";
  for (int s = 0; s <= 3; ++s)
    cout << s << " " << raw[s] << " " << surviving[s] << " " << rejected[s]
         << " " << best[s] << " " << pairBound[s] << "\n";
  cout << "global pair-energy upper bound: " << dp[28]
       << " < required " << 28 * 27 / 2 << "\n";
  cout << "unique maximizing direction counts: (0,8,10,0)\n";
  return 0;
}
