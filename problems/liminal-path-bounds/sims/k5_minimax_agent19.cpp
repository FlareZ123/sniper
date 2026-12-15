#include <bits/stdc++.h>
using namespace std;

// Exact minimax for cumulative unburned-only k-reveal burning on P_n.
// A state (B,R) is immediately after a source ignition and before the next
// propagation. Each call propagates B, lets the adversary reveal exactly
// min(k,|F|) fresh vertices, and lets the player choose any unburned revealed
// source. The recurrence is max over menus of min over legal sources.
// Path reversal is a state symmetry. The source/menu ordering is heuristic
// only; alpha-beta cutoffs are logically exact.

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

  uint64_t key(uint64_t B, uint64_t R) const {
    uint64_t direct = B | (R << n);
    uint64_t reflected = reverse_bits(B) | (reverse_bits(R) << n);
    return min(direct, reflected);
  }

  int solve(uint64_t B, uint64_t R) {
    if (B == full) return 0;
    B |= ((B << 1) | (B >> 1)) & full;
    if (B == full) return 1;
    R &= ~B;

    const uint64_t state_key = key(B, R);
    auto found = memo.find(state_key);
    if (found != memo.end()) return found->second;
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

    // Try difficult-looking menus first; this changes only search order.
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

    int worst = 0;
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

      int best = numeric_limits<int>::max();
      for (const auto& [negative_gain, source] : sources) {
        (void)negative_gain;
        const int response = solve(B | (1ULL << source), revealed);
        best = min(best, response);
        // This menu cannot increase max_menu(min_source(response)).
        if (best <= worst) break;
      }
      worst = max(worst, best);
    }

    memo[state_key] = static_cast<uint8_t>(worst + 1);
    return worst + 1;
  }
};

int main(int argc, char** argv) {
  if (argc < 2 || argc > 3) {
    cerr << "usage: k5_minimax_agent19 N [K]\n";
    return 2;
  }
  const int n = atoi(argv[1]);
  const int k = argc == 3 ? atoi(argv[2]) : 5;
  if (n < 1 || n > 30 || k < 1 || k > n) {
    cerr << "require 1 <= K <= N <= 30\n";
    return 2;
  }

  Solver solver;
  solver.n = n;
  solver.k = k;
  solver.full = (1ULL << n) - 1;
  solver.memo.reserve(1 << 20);
  const auto start = chrono::steady_clock::now();
  const int value = solver.solve(0, 0);
  const double seconds =
      chrono::duration<double>(chrono::steady_clock::now() - start).count();

  static const int k5_expected[21] = {
      0, 0, 0, 0, 0, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5
  };
  if (k == 5 && n >= 5 && n <= 20 && value != k5_expected[n]) {
    cerr << "unexpected exact k=5 value at n=" << n
         << ": got " << value << ", expected " << k5_expected[n] << "\n";
    return 1;
  }

  cout << "n=" << n << " k=" << k << " b_k(P_n)=" << value
       << " states=" << solver.memo.size() << " calls=" << solver.calls
       << " menus=" << solver.menus << " seconds=" << seconds << "\n";
}
