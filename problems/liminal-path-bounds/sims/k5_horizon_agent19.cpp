#include <bits/stdc++.h>
using namespace std;

// Exact decision procedure: can the player force all vertices burned within
// t rounds? The adversary chooses every legal fresh menu; the player may
// choose any revealed unburned source. A false result is a finite exhaustive
// lower-bound certificate relative to this recurrence. Path reversal and
// source/menu ordering affect performance only.

struct Solver {
  int n, k;
  uint64_t full;
  unordered_map<uint64_t, uint8_t> memo;
  long long calls = 0, menus = 0;

  uint64_t reverse_bits(uint64_t x) const {
    uint64_t y = 0;
    for (int i = 0; i < n; ++i)
      if ((x >> i) & 1) y |= 1ULL << (n - 1 - i);
    return y;
  }

  uint64_t key(uint64_t B, uint64_t R, int t) const {
    uint64_t direct = B | (R << n);
    uint64_t reflected = reverse_bits(B) | (reverse_bits(R) << n);
    return (min(direct, reflected) << 6) | static_cast<uint64_t>(t);
  }

  bool win(uint64_t B, uint64_t R, int t) {
    if (B == full) return true;
    if (t == 0) return false;
    B |= ((B << 1) | (B >> 1)) & full;
    if (B == full) return true;
    R &= ~B;

    const uint64_t state_key = key(B, R, t);
    auto found = memo.find(state_key);
    if (found != memo.end()) return found->second != 0;
    ++calls;

    const uint64_t U = full & ~(B | R);
    const int q = min(k, __builtin_popcountll(U));
    vector<int> fresh;
    for (int i = 0; i < n; ++i)
      if ((U >> i) & 1) fresh.push_back(i);

    vector<uint64_t> batches;
    function<void(int, int, uint64_t)> generate =
        [&](int at, int left, uint64_t batch) {
          if (left == 0) {
            batches.push_back(batch);
            return;
          }
          if (static_cast<int>(fresh.size()) - at < left) return;
          for (int j = at; j <= static_cast<int>(fresh.size()) - left; ++j)
            generate(j + 1, left - 1, batch | (1ULL << fresh[j]));
        };
    generate(0, q, 0);

    auto immediate_gain = [&](uint64_t batch, int source) {
      int gain = 0;
      if (source > 0 && ((U >> (source - 1)) & 1)
          && !((batch >> (source - 1)) & 1)) ++gain;
      if (source + 1 < n && ((U >> (source + 1)) & 1)
          && !((batch >> (source + 1)) & 1)) ++gain;
      return gain;
    };
    auto menu_score = [&](uint64_t batch) {
      uint64_t available = (R | batch) & ~B;
      int best_gain = 0;
      while (available) {
        const int source = __builtin_ctzll(available);
        available &= available - 1;
        best_gain = max(best_gain, immediate_gain(batch, source));
      }
      return best_gain;
    };
    stable_sort(batches.begin(), batches.end(),
                [&](uint64_t a, uint64_t b) {
                  return menu_score(a) < menu_score(b);
                });

    for (uint64_t batch : batches) {
      ++menus;
      const uint64_t revealed = R | batch;
      uint64_t available = revealed & ~B;
      vector<pair<int, int>> sources;
      while (available) {
        const int source = __builtin_ctzll(available);
        available &= available - 1;
        sources.push_back({-immediate_gain(batch, source), source});
      }
      sort(sources.begin(), sources.end());

      bool has_winning_reply = false;
      for (const auto& [negative_gain, source] : sources) {
        (void)negative_gain;
        if (win(B | (1ULL << source), revealed, t - 1)) {
          has_winning_reply = true;
          break;
        }
      }
      // The adversary needs only one menu with no winning source response.
      if (!has_winning_reply) {
        memo[state_key] = 0;
        return false;
      }
    }

    memo[state_key] = 1;
    return true;
  }
};

int main(int argc, char** argv) {
  if (argc != 5) {
    cerr << "usage: k5_horizon_agent19 N K T EXPECTED(0|1)\n";
    return 2;
  }
  const int n = atoi(argv[1]);
  const int k = atoi(argv[2]);
  const int t = atoi(argv[3]);
  const bool expected = atoi(argv[4]) != 0;
  if (n < 1 || n > 28 || k < 1 || k > n || t < 0 || t > 15) {
    cerr << "require 1 <= K <= N <= 28 and 0 <= T <= 15\n";
    return 2;
  }

  Solver solver;
  solver.n = n;
  solver.k = k;
  solver.full = (1ULL << n) - 1;
  solver.memo.reserve(1 << 20);
  const auto start = chrono::steady_clock::now();
  const bool actual = solver.win(0, 0, t);
  const double seconds =
      chrono::duration<double>(chrono::steady_clock::now() - start).count();

  cout << "n=" << n << " k=" << k << " horizon=" << t
       << " win=" << actual << " states=" << solver.memo.size()
       << " menus=" << solver.menus << " seconds=" << seconds << "\n";
  return actual == expected ? 0 : 1;
}
