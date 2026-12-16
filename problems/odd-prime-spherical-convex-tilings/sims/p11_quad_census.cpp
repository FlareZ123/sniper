#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using i64 = long long;

struct Rat {
  i64 n, d;
  Rat(i64 a = 0, i64 b = 1) {
    if (b < 0) { a = -a; b = -b; }
    i64 g = std::gcd(a < 0 ? -a : a, b);
    n = a / g; d = b / g;
  }
};
bool operator<(const Rat& a, const Rat& b) {
  return (__int128)a.n * b.d < (__int128)b.n * a.d;
}
bool operator==(const Rat& a, const Rat& b) { return a.n == b.n && a.d == b.d; }
struct ArrLess {
  bool operator()(const array<Rat, 4>& a, const array<Rat, 4>& b) const {
    for (int i = 0; i < 4; ++i) {
      if (a[i] == b[i]) continue;
      return a[i] < b[i];
    }
    return false;
  }
};
struct Pat { array<int, 4> c; int q; };
void compRec(int i, int rem, array<int, 4>& a, int q, vector<Pat>& out) {
  if (i == 3) { a[i] = rem; out.push_back({a, q}); return; }
  for (int x = 0; x <= rem; ++x) {
    a[i] = x;
    compRec(i + 1, rem - x, a, q, out);
  }
}
vector<Pat> patterns() {
  vector<Pat> p;
  array<int, 4> a{};
  for (int q : {1, 2})
    for (int n = q + 1; n <= (q * 11 - 1) / 2; ++n)
      compRec(0, n, a, q, p);
  return p;
}

// Eliminate a4 using a1+a2+a3+a4=26/11. Each row c.a=q becomes
// v.(a1,a2,a3)=b, where v_i=11(c_i-c_4), b=11q-26c_4.
struct Row { array<i64, 4> x; };
Row rowOf(const Pat& p) {
  return {{{11LL * (p.c[0] - p.c[3]),
            11LL * (p.c[1] - p.c[3]),
            11LL * (p.c[2] - p.c[3]),
            11LL * p.q - 26LL * p.c[3]}}};
}
array<i64, 3> cross3(const Row& a, const Row& b) {
  return {a.x[1] * b.x[2] - a.x[2] * b.x[1],
          a.x[2] * b.x[0] - a.x[0] * b.x[2],
          a.x[0] * b.x[1] - a.x[1] * b.x[0]};
}
i64 dot3(const Row& a, const array<i64, 3>& b) {
  return a.x[0] * b[0] + a.x[1] * b[1] + a.x[2] * b[2];
}
array<i64, 4> solveRows(const Row& t, const Row& r, const Row& s, i64 det) {
  auto crs = cross3(r, s), cst = cross3(s, t), ctr = cross3(t, r);
  i64 n1 = t.x[3] * crs[0] + r.x[3] * cst[0] + s.x[3] * ctr[0];
  i64 n2 = t.x[3] * crs[1] + r.x[3] * cst[1] + s.x[3] * ctr[1];
  i64 n3 = t.x[3] * crs[2] + r.x[3] * cst[2] + s.x[3] * ctr[2];
  i64 n4 = 26 * det - 11 * (n1 + n2 + n3);
  return {n1, n2, n3, n4};
}

bool coeffProportional(const Row& a, const Row& b) {
  for (int i = 0; i < 3; ++i)
    for (int j = i + 1; j < 3; ++j)
      if (a.x[i] * b.x[j] != a.x[j] * b.x[i]) return false;
  return true;
}
bool augmentedProportional(const Row& a, const Row& b) {
  for (int i = 0; i < 4; ++i)
    for (int j = i + 1; j < 4; ++j)
      if (a.x[i] * b.x[j] != a.x[j] * b.x[i]) return false;
  return true;
}
i64 det3(i64 a, i64 b, i64 c, i64 d, i64 e, i64 f, i64 g, i64 h, i64 i) {
  return a * (e * i - f * h) - b * (d * i - f * g) + c * (d * h - e * g);
}
bool augmentedInSpan2(const Row& a, const Row& b, const Row& c) {
  for (int i = 0; i < 4; ++i)
    for (int j = i + 1; j < 4; ++j)
      for (int k = j + 1; k < 4; ++k)
        if (det3(a.x[i], a.x[j], a.x[k],
                 b.x[i], b.x[j], b.x[k],
                 c.x[i], c.x[j], c.x[k]) != 0) return false;
  return true;
}

using State = tuple<int, int, int, int, int, int, int, int>;
bool hasMultiset(const vector<Pat>& allow, array<int, 4> rem,
                 int qsum, int T, int V, int start,
                 vector<int>& path, set<State>& dead) {
  if (rem == array<int, 4>{0, 0, 0, 0})
    return qsum == 26 && T > 0 && V <= 18;
  if (qsum >= 26 || V >= 18 || rem[0] + rem[1] + rem[2] + rem[3] < 2)
    return false;
  State state = {rem[0], rem[1], rem[2], rem[3], qsum, T, V, start};
  if (dead.count(state)) return false;
  for (int j = start; j < (int)allow.size(); ++j) {
    const Pat& p = allow[j];
    array<int, 4> next = rem;
    bool fits = true;
    for (int i = 0; i < 4; ++i) {
      if (p.c[i] > next[i]) { fits = false; break; }
      next[i] -= p.c[i];
    }
    if (!fits) continue;
    path.push_back(j);
    if (hasMultiset(allow, next, qsum + p.q, T + (p.q == 1), V + 1,
                    j, path, dead)) return true;
    path.pop_back();
  }
  dead.insert(state);
  return false;
}

bool fits(const Pat& p, const array<i64, 4>& A, i64 L) {
  __int128 sum = 0;
  for (int i = 0; i < 4; ++i) sum += (__int128)p.c[i] * A[i];
  return sum == (__int128)p.q * L;
}

int main() {
  const vector<Pat> ps = patterns();
  vector<Row> rows;
  for (const Pat& p : ps) rows.push_back(rowOf(p));
  vector<int> tinds;
  for (int i = 0; i < (int)ps.size(); ++i) if (ps[i].q == 1) tinds.push_back(i);
  if (ps.size() != 1107 || tinds.size() != 121) return 2;

  // Rank-deficient systems: sum+T has rank 2, or sum+T+one extra row
  // has rank 3. A pattern is retained only when its augmented equation
  // belongs to the corresponding exact row space. Neither case admits a
  // multiplicity vector with 11 occurrences of each angle label.
  long long rank2Bases = 0, rank2Survivors = 0;
  long long rank3Bases = 0, rank3Survivors = 0;
  for (int ti : tinds) {
    vector<Pat> allow;
    for (int si = 0; si < (int)ps.size(); ++si)
      if (augmentedProportional(rows[ti], rows[si])) allow.push_back(ps[si]);
    ++rank2Bases;
    vector<int> path; set<State> dead;
    if (hasMultiset(allow, {11, 11, 11, 11}, 0, 0, 0, 0, path, dead))
      ++rank2Survivors;
  }
  for (int ti : tinds) {
    for (int ri = 0; ri < (int)ps.size(); ++ri) {
      if (ri == ti || coeffProportional(rows[ti], rows[ri])) continue;
      ++rank3Bases;
      vector<Pat> allow;
      for (int si = 0; si < (int)ps.size(); ++si)
        if (augmentedInSpan2(rows[ti], rows[ri], rows[si])) allow.push_back(ps[si]);
      vector<int> path; set<State> dead;
      if (hasMultiset(allow, {11, 11, 11, 11}, 0, 0, 0, 0, path, dead))
        ++rank3Survivors;
    }
  }

  // Full-rank systems: choose one T row and two further independent vertex
  // equations. All arithmetic is integral until the final reduced rationals.
  set<array<Rat, 4>, ArrLess> candidates;
  long long fullRankBases = 0, angleAdmissibleBases = 0;
  for (int ti : tinds) {
    const Row& t = rows[ti];
    for (int ri = 0; ri < (int)ps.size(); ++ri) {
      if (ri == ti) continue;
      const Row& r = rows[ri];
      auto tr = cross3(t, r);
      for (int si = ri + 1; si < (int)ps.size(); ++si) {
        if (si == ti) continue;
        const Row& s = rows[si];
        i64 det = dot3(s, tr);
        if (det == 0) continue;
        ++fullRankBases;
        auto n = solveRows(t, r, s, det);
        i64 den = 11 * det;
        array<Rat, 4> a = {Rat(11 * n[0], den), Rat(11 * n[1], den),
                           Rat(11 * n[2], den), Rat(n[3], den)};
        bool admissible = true;
        for (int j = 0; j < 4; ++j) {
          if (!((__int128)11 * a[j].n > (__int128)2 * a[j].d && a[j].n < a[j].d))
            admissible = false;
          if (j && a[j] < a[j - 1]) admissible = false;
        }
        if (admissible) {
          ++angleAdmissibleBases;
          candidates.insert(a);
        }
      }
    }
  }

  int feasibleCandidates = 0;
  cout << "patterns=" << ps.size() << " T-patterns=" << tinds.size() << "\n";
  cout << "rank2 bases=" << rank2Bases << " survivors=" << rank2Survivors << "\n";
  cout << "rank3 bases=" << rank3Bases << " survivors=" << rank3Survivors << "\n";
  cout << "full-rank bases=" << fullRankBases
       << " angle-admissible bases=" << angleAdmissibleBases
       << " unique angle candidates=" << candidates.size() << "\n";
  for (const auto& a : candidates) {
    i64 L = 1;
    for (const Rat& x : a) L = std::lcm(L, x.d);
    array<i64, 4> A{};
    for (int i = 0; i < 4; ++i) A[i] = a[i].n * (L / a[i].d);
    vector<Pat> allow;
    for (const Pat& p : ps) if (fits(p, A, L)) allow.push_back(p);
    vector<int> path; set<State> dead;
    if (hasMultiset(allow, {11, 11, 11, 11}, 0, 0, 0, 0, path, dead)) {
      ++feasibleCandidates;
      cout << "candidate=";
      for (int i = 0; i < 4; ++i) cout << a[i].n << "/" << a[i].d << (i == 3 ? "" : ",");
      cout << " witness=";
      for (int j : path) {
        const Pat& p = allow[j];
        cout << "(" << p.c[0] << "," << p.c[1] << "," << p.c[2] << "," << p.c[3]
             << ";q=" << p.q << ")";
      }
      cout << "\n";
    }
  }
  cout << "feasible angle candidates=" << feasibleCandidates << "\n";
  if (rank2Survivors || rank3Survivors || feasibleCandidates != 4) return 1;
}
