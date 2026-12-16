#include <array>
#include <algorithm>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <string>
#include <vector>
using namespace std;

constexpr int N = 6;
constexpr int Q = 8;
constexpr int NV = N * Q * Q * Q * Q;
using Clause = vector<int>;

static int varid(int i, int h, int a, int b, int x) {
  return ((((i * Q + h) * Q + a) * Q + b) * Q + x) + 1;
}

static int encode_word(const array<int, N>& w) {
  int n = 0;
  for (int i = N - 1; i >= 0; --i) n = Q * n + w[i];
  return n;
}

int main(int argc, char** argv) {
  const string stem = argc > 1 ? argv[1] : "w6-q8";
  map<Clause, string> clauses;
  long long pair_words = 0;
  long long domain_clauses = 0;
  long long mutex_clauses = 0;

  // Exact pair criterion: every proper C6 word avoiding two distinct hub
  // colours must be hit in at least one of those two hub worlds.
  for (int h = 0; h < Q; ++h) {
    for (int k = h + 1; k < Q; ++k) {
      array<int, N> w{};
      long long this_pair = 0;
      auto rec = [&](auto&& self, int i) -> void {
        if (i < N) {
          for (int c = 0; c < Q; ++c) {
            if (c == h || c == k || (i > 0 && w[i - 1] == c)) continue;
            w[i] = c;
            self(self, i + 1);
          }
          return;
        }
        if (w[N - 1] == w[0]) return;
        ++pair_words;
        ++this_pair;
        Clause c;
        c.reserve(2 * N);
        for (int j = 0; j < N; ++j) {
          const int a = w[(j + N - 1) % N];
          const int b = w[(j + 1) % N];
          c.push_back(varid(j, h, a, b, w[j]));
          c.push_back(varid(j, k, a, b, w[j]));
        }
        sort(c.begin(), c.end());
        clauses.try_emplace(c, "w " + to_string(h) + " " + to_string(k) + " " + to_string(encode_word(w)));
      };
      rec(rec, 0);
      if (this_pair != 15630) {
        cerr << "wrong proper-word count for pair " << h << "," << k << ": " << this_pair << "\n";
        return 2;
      }
    }
  }
  if (pair_words != 437640) {
    cerr << "wrong total pair-word count: " << pair_words << "\n";
    return 3;
  }

  // Exactly one legal output for every local view (hub, site, ordered
  // neighbouring colours). Pairwise negative clauses encode at-most-one.
  for (int i = 0; i < N; ++i) {
    for (int h = 0; h < Q; ++h) {
      for (int a = 0; a < Q; ++a) if (a != h) {
        for (int b = 0; b < Q; ++b) if (b != h) {
          vector<int> legal;
          for (int x = 0; x < Q; ++x) if (x != h && x != a && x != b)
            legal.push_back(varid(i, h, a, b, x));
          Clause at_least_one = legal;
          sort(at_least_one.begin(), at_least_one.end());
          clauses.try_emplace(at_least_one, "d " + to_string(i) + " " + to_string(h) + " " + to_string(a) + " " + to_string(b));
          ++domain_clauses;
          for (size_t u = 0; u < legal.size(); ++u) {
            for (size_t v = u + 1; v < legal.size(); ++v) {
              Clause at_most_one{-legal[u], -legal[v]};
              sort(at_most_one.begin(), at_most_one.end());
              clauses.try_emplace(at_most_one, "m " + to_string(i) + " " + to_string(h) + " " + to_string(a) + " " + to_string(b) + " " + to_string((legal[u] - 1) % Q) + " " + to_string((legal[v] - 1) % Q));
              ++mutex_clauses;
            }
          }
        }
      }
    }
  }

  ofstream cnf(stem + ".cnf");
  ofstream wit(stem + ".wit");
  if (!cnf || !wit) {
    cerr << "cannot open output files for stem " << stem << "\n";
    return 4;
  }
  cnf << "p cnf " << NV << " " << clauses.size() << "\n";
  for (const auto& [clause, witness] : clauses) {
    for (int lit : clause) cnf << lit << " ";
    cnf << "0\n";
    wit << witness << "\n";
  }
  cerr << "W6 q8 exact CNF generated\n"
       << "pair_words=" << pair_words << "\n"
       << "domain_clauses=" << domain_clauses << "\n"
       << "mutex_clauses=" << mutex_clauses << "\n"
       << "unique_clauses=" << clauses.size() << "\n"
       << "variables=" << NV << "\n";
  return 0;
}
