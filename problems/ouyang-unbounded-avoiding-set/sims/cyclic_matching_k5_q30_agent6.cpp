// Exact finite search for five omitted matching labels in Z/Q.
// C++17; deterministic, no random sampling or floating point.
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>

using Mask = std::uint64_t;
static int q;
static constexpr int k = 5;
static Mask full;

static int popcount(Mask x) { return __builtin_popcountll(x); }

static Mask rotate_mask(Mask x, int shift) {
  shift %= q;
  if (shift == 0) return x & full;
  return ((x << shift) | (x >> (q - shift))) & full;
}

static std::vector<int> elements(Mask x) {
  std::vector<int> out;
  while (x) {
    const int bit = __builtin_ctzll(x);
    out.push_back(bit);
    x &= x - 1;
  }
  return out;
}

// Canonical representative under every translation and every unit multiplier.
// This includes sets whose pairwise differences are all nonunits.
static Mask canonical_affine(const std::vector<int>& s) {
  Mask best = full;
  for (int origin : s) {
    for (int d = 1; d < q; ++d) {
      if (std::gcd(d, q) != 1) continue;
      Mask image = 0;
      for (int x : s)
        image |= Mask{1} << (((x - origin + q) * d) % q);
      best = std::min(best, image);
    }
  }
  return best;
}

static void enumerate_labels(std::vector<int>& s, int next,
                             std::set<Mask>& orbits) {
  if (static_cast<int>(s.size()) == k) {
    Mask differences = 0;
    for (int x : s) {
      for (int y : s) {
        if (x == y) continue;
        const Mask bit = Mask{1} << ((x - y + q) % q);
        if (differences & bit) return;
        differences |= bit;
      }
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

// For fixed S and X=-A, N_s=X+s, U=union_s N_s. A B-point outside U
// is unrestricted. A B-point in exactly one N_s uses its unique X-endpoint;
// each endpoint can be used once. Thus max |A|+|B| is |X|+Q-|U|+|P|,
// where P is the union of the singleton parts shifted back by their labels.
static int exact_score(Mask X, const std::vector<int>& S) {
  Mask N[k] = {};
  Mask U = 0;
  for (int i = 0; i < k; ++i) {
    N[i] = rotate_mask(X, S[i]);
    U |= N[i];
  }
  Mask P = 0;
  for (int i = 0; i < k; ++i) {
    Mask other = 0;
    for (int j = 0; j < k; ++j)
      if (j != i) other |= N[j];
    const Mask singleton = N[i] & ~other & full;
    P |= rotate_mask(singleton, (q - S[i]) % q);
  }
  return popcount(X) + q - popcount(U) + popcount(P);
}

int main(int argc, char** argv) {
  if (argc != 2) {
    std::cerr << "usage: cyclic_matching_k5_q30_agent6 Q (21 <= Q <= 28)\n";
    return 2;
  }
  q = std::atoi(argv[1]);
  if (q < 21 || q > 28) {
    std::cerr << "Q must be in [21,28]\n";
    return 2;
  }
  full = (Mask{1} << q) - 1;

  std::set<Mask> orbits;
  std::vector<int> labels{0};
  enumerate_labels(labels, 1, orbits);

  std::uint64_t masks = 0;
  int maximum = 0;
  const int min_a = k;
  const int max_a = k * q / (2 * k - 1);
  for (Mask S_mask : orbits) {
    const std::vector<int> S = elements(S_mask);
    // Translate A and B oppositely so that 0 belongs to X=-A.
    for (Mask X = 1; X <= full; X += 2) {
      const int a = popcount(X);
      if (a < min_a || a > max_a) continue;
      ++masks;
      maximum = std::max(maximum, exact_score(X, S));
    }
  }

  std::cout << "k=5 Q=" << q << " affine_orbits=" << orbits.size()
            << " X_masks=" << masks << " maximum_score=" << maximum << '\n';
  return 0;
}
