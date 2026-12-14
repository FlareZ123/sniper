// Exact k=5 score search in Z/33 using binary necklaces.
// The Critic doubled-difference theorem is used only as a necessary filter
// on S: directed differences and (s,t)->2s+t must both be injective.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>

using Mask = std::uint64_t;
static constexpr int q = 33;
static constexpr int k = 5;
static constexpr Mask full = (Mask{1} << q) - 1;
static int word[q + 2];

static int pc(Mask x) { return __builtin_popcountll(x); }
static Mask rot(Mask x, int s) {
  s %= q;
  return s ? ((x << s) | (x >> (q - s))) & full : x & full;
}
static std::vector<int> elems(Mask x) {
  std::vector<int> v;
  while (x) { int b = __builtin_ctzll(x); v.push_back(b); x &= x - 1; }
  return v;
}
static Mask canonical_affine(const std::vector<int>& s) {
  Mask best = full;
  for (int a : s) for (int d = 1; d < q; ++d) {
    if (std::gcd(d, q) != 1) continue;
    Mask z = 0;
    for (int x : s) z |= Mask{1} << (((x - a + q) * d) % q);
    best = std::min(best, z);
  }
  return best;
}
static void enumerate_labels(std::vector<int>& s, int next,
                             std::set<Mask>& orbits) {
  if (static_cast<int>(s.size()) == k) {
    Mask differences = 0, weighted = 0;
    for (int x : s) for (int y : s) if (x != y) {
      Mask d = Mask{1} << ((x - y + q) % q);
      if (differences & d) return;
      differences |= d;
      Mask w = Mask{1} << ((2 * x + y) % q);
      if (weighted & w) return;
      weighted |= w;
    }
    orbits.insert(canonical_affine(s));
    return;
  }
  for (int x = next; x <= q - (k - static_cast<int>(s.size())); ++x) {
    s.push_back(x);
    enumerate_labels(s, x + 1, orbits);
    s.pop_back();
  }
}
static int exact_score(Mask X, const std::vector<int>& S) {
  Mask N[k] = {}, U = 0;
  for (int i = 0; i < k; ++i) { N[i] = rot(X, S[i]); U |= N[i]; }
  Mask P = 0;
  for (int i = 0; i < k; ++i) {
    Mask other = 0;
    for (int j = 0; j < k; ++j) if (j != i) other |= N[j];
    P |= rot(N[i] & ~other & full, (q - S[i]) % q);
  }
  return pc(X) + q - pc(U) + pc(P);
}

static std::vector<std::vector<int>> label_orbits;
static std::vector<int> maxima;
static std::uint64_t necklaces = 0;

static void emit_necklace() {
  Mask X = 0;
  int first = -1;
  for (int i = 1; i <= q; ++i) if (word[i]) {
    X |= Mask{1} << (i - 1);
    if (first < 0) first = i - 1;
  }
  const int a = pc(X);
  if (a < k || a > k * q / (2 * k - 1)) return;
  X = rot(X, (q - first) % q); // choose a translate containing 0
  ++necklaces;
  for (std::size_t z = 0; z < label_orbits.size(); ++z)
    maxima[z] = std::max(maxima[z], exact_score(X, label_orbits[z]));
}

// Fredricksen-Kessler-Maiorana generation: exactly one least binary necklace
// per translation orbit. Score is translation invariant in X.
static void gen_necklaces(int t, int p) {
  if (t > q) { if (q % p == 0) emit_necklace(); return; }
  word[t] = word[t - p];
  gen_necklaces(t + 1, p);
  for (int j = word[t - p] + 1; j <= 1; ++j) {
    word[t] = j;
    gen_necklaces(t + 1, t);
  }
}

int main() {
  std::set<Mask> orbits;
  std::vector<int> s{0};
  enumerate_labels(s, 1, orbits);
  for (Mask m : orbits) label_orbits.push_back(elems(m));
  maxima.assign(label_orbits.size(), 0);
  gen_necklaces(1, 1);
  std::cout << "weighted_affine_orbits=" << label_orbits.size()
            << " binary_necklaces_weight_5_to_18=" << necklaces << '\n';
  for (std::size_t z = 0; z < label_orbits.size(); ++z) {
    std::cout << "S=";
    for (int x : label_orbits[z]) std::cout << x << ',';
    std::cout << " maximum_score=" << maxima[z] << '\n';
  }
}
