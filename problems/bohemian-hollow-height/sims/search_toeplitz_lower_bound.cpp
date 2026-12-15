#include <algorithm>
#include <cmath>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <string>
#include <utility>
#include <vector>
using namespace std;
using I = __int128_t;

static string dec(I x) {
  if (x == 0) return "0";
  bool neg = x < 0;
  if (neg) x = -x;
  string s;
  while (x) { s.push_back(char('0' + int(x % 10))); x /= 10; }
  if (neg) s.push_back('-');
  reverse(s.begin(), s.end());
  return s;
}
static I absI(I x) { return x < 0 ? -x : x; }

static vector<I> polynomial(int n, const vector<int>& valueByDistance) {
  vector<vector<I>> p(n + 1);
  p[0] = {1};
  for (int k = 1; k <= n; ++k) {
    p[k].assign(k + 1, 0);
    for (int i = 0; i < k; ++i) p[k][i + 1] += p[k - 1][i];
    for (int j = 1; j < k; ++j) {
      const int a = valueByDistance[k - j];
      if (!a) continue;
      for (int i = 0; i < j; ++i) p[k][i] -= I(a) * p[j - 1][i];
    }
  }
  return p[n];
}

struct Best {
  I height = 0;
  uint64_t code = 0;
  vector<I> poly;
  vector<int> profile;
};

static Best search(int n, int base) {
  uint64_t total = 1;
  for (int i = 1; i < n; ++i) total *= uint64_t(base);
  Best best;
  for (uint64_t code = 0; code < total; ++code) {
    uint64_t z = code;
    vector<int> v(n, 0);
    for (int d = 1; d < n; ++d) {
      if (base == 2) { v[d] = (z & 1) ? 2 : 0; z >>= 1; }
      else { v[d] = int(z % 3); z /= 3; }
    }
    vector<I> p = polynomial(n, v);
    I h = 0;
    for (I c : p) h = max(h, absI(c));
    if (h > best.height) {
      best.height = h;
      best.code = code;
      best.poly = move(p);
      best.profile = move(v);
    }
  }
  return best;
}

static void report(int n, int base, const Best& b, ostream& out) {
  const long double root = powl((long double)b.height, 1.0L / n);
  const long double old = sqrtl(500000.0L / 108937.0L);
  out << "n=" << n << " base=" << base << " patterns=";
  uint64_t total = 1; for (int i = 1; i < n; ++i) total *= uint64_t(base);
  out << total << " height=" << dec(b.height) << " root=" << (double)root
      << " improves_existing_lower_bound=" << (root > old ? "yes" : "no") << "\n";
  out << "profile distance:value";
  for (int d = 1; d < n; ++d) if (b.profile[d]) out << " " << d << ":" << b.profile[d];
  out << "\npolynomial coefficients ascending:";
  for (I c : b.poly) out << " " << dec(c);
  out << "\n";
}

int main() {
  vector<int> known(8, 0);
  known[1] = 2; known[2] = 2; known[6] = 2;
  const vector<I> expected = {-8, -100, -56, 80, 60, -12, -14, 0, 1};
  if (polynomial(8, known) != expected) {
    cerr << "Known order-eight witness recurrence check failed\n";
    return 2;
  }
  ofstream file("search-results.txt");
  if (!file) return 3;
  for (auto [n, base] : vector<pair<int,int>>{{10,3},{12,3},{14,2},{16,2},{18,2}}) {
    Best b = search(n, base);
    report(n, base, b, cout);
    report(n, base, b, file);
  }
  cout << "Restricted search complete: only Toeplitz upper-diagonal profiles were enumerated; any displayed witness is an exact admissible lower bound, not an upper-bound proof.\n";
  file << "Restricted search complete: only Toeplitz upper-diagonal profiles were enumerated; any displayed witness is an exact admissible lower bound, not an upper-bound proof.\n";
  return 0;
}
