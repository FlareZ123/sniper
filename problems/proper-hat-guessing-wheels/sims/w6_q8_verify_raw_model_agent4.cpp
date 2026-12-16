// Independent raw-ID model verifier for the unrestricted W6, q=8 CNF.
// A successful model gives legal rim rules. The hub chooses the unique absent
// colour whose rim world is all-miss; if there is none, any absent colour wins.
#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <sstream>
#include <string>
#include <vector>
#include <cstdlib>
using namespace std;
constexpr int Q = 8, M = 6, NV = Q * M * Q * Q * Q;
static int varid(int i, int h, int a, int b, int x) {
  return ((((i * Q + h) * Q + a) * Q + b) * Q + x) + 1;
}
static int rule[Q][M][Q][Q];
int main(int argc, char** argv) {
  if (argc < 2) { cerr << "usage: verify solver.log [strategy.txt]\n"; return 2; }
  ifstream in(argv[1]);
  if (!in) { cerr << "cannot open solver log\n"; return 2; }
  vector<int8_t> val(NV + 1, 0);
  bool sat = false;
  string line;
  while (getline(in, line)) {
    if (line.rfind("s SATISFIABLE", 0) == 0) sat = true;
    if (line.size() >= 2 && line[0] == 'v' && line[1] == ' ') {
      istringstream ss(line.substr(2));
      int lit;
      while (ss >> lit) {
        if (lit == 0) break;
        const int v = abs(lit);
        if (v <= NV) val[v] = static_cast<int8_t>(lit > 0);
      }
    }
  }
  if (!sat) { cerr << "solver log does not report SATISFIABLE\n"; return 3; }

  long long groups = 0;
  for (int h = 0; h < Q; ++h) for (int i = 0; i < M; ++i)
    for (int a = 0; a < Q; ++a) if (a != h)
      for (int b = 0; b < Q; ++b) if (b != h) {
        int chosen = -1, count = 0;
        for (int x = 0; x < Q; ++x) if (x != h && x != a && x != b && val[varid(i,h,a,b,x)]) {
          chosen = x; ++count;
        }
        if (count != 1) {
          cerr << "invalid one-hot group h=" << h << " i=" << i << " a=" << a << " b=" << b << " count=" << count << "\n";
          return 4;
        }
        if (chosen == h || chosen == a || chosen == b) { cerr << "illegal local guess\n"; return 5; }
        rule[h][i][a][b] = chosen;
        ++groups;
      }
  if (groups != 2352) { cerr << "local-view count mismatch " << groups << "\n"; return 6; }

  ofstream out;
  if (argc > 2) {
    out.open(argv[2]);
    if (!out) { cerr << "cannot open strategy output\n"; return 2; }
    out << "W6 q=8 rim rule table (hub,position,left,right -> guess)\n";
    for (int h = 0; h < Q; ++h) for (int i = 0; i < M; ++i)
      for (int a = 0; a < Q; ++a) if (a != h)
        for (int b = 0; b < Q; ++b) if (b != h)
          out << h << ' ' << i << ' ' << a << ' ' << b << ' ' << rule[h][i][a][b] << '\n';
    out << "Hub rule: choose the unique absent colour not hit by any rim rule; if every absent colour is hit, choose the least absent colour.\n";
  }

  array<int, M> w{};
  long long total = 0;
  array<long long, Q + 1> byMissing{};
  int maxUncovered = 0;
  bool failed = false;
  auto rec = [&](auto&& self, int i) -> void {
    if (failed) return;
    if (i == M) {
      if (w[0] == w[M - 1]) return;
      ++total;
      bool seen[Q] = {};
      for (int x : w) seen[x] = true;
      int missing = 0, uncovered = 0;
      for (int h = 0; h < Q; ++h) if (!seen[h]) {
        ++missing;
        bool hit = false;
        for (int j = 0; j < M; ++j) {
          const int a = w[(j + M - 1) % M], b = w[(j + 1) % M];
          if (rule[h][j][a][b] == w[j]) { hit = true; break; }
        }
        if (!hit) ++uncovered;
      }
      if (missing < 2) { cerr << "impossible missing-colour count " << missing << "\n"; failed = true; return; }
      ++byMissing[missing];
      if (uncovered > maxUncovered) maxUncovered = uncovered;
      if (uncovered > 1) {
        cerr << "HUB FAILURE word=";
        for (int x : w) cerr << x;
        cerr << " missing=" << missing << " uncovered=" << uncovered << "\n";
        failed = true;
      }
      return;
    }
    for (int x = 0; x < Q; ++x) if (i == 0 || x != w[i - 1]) {
      w[i] = x; self(self, i + 1); if (failed) return;
    }
  };
  rec(rec, 0);
  if (failed) return 7;
  const long long expected = 117656; // 7^6 + 7 proper colourings of C6 with 8 colours.
  if (total != expected) { cerr << "proper-rim count mismatch " << total << " expected " << expected << "\n"; return 8; }
  if (maxUncovered > 1) { cerr << "hub rule is not total\n"; return 9; }
  cerr << "verified " << groups << " legal local views and " << total
       << " proper rim words; max uncovered missing colours=" << maxUncovered << "\n";
  for (int k = 1; k <= Q; ++k) if (byMissing[k]) cerr << "missing=" << k << " words=" << byMissing[k] << "\n";
  cout << "SAT model independently verified: W6 has a winning q=8 strategy.\n";
  return 0;
}
