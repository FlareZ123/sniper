// Exhaustive classification of one-error targets on six vertices.
// A valid one-error pair must be edge-disjoint: a shared factor edge
// creates two positive diagonal entries, hence at least two errors.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <utility>
#include <vector>
using namespace std;
constexpr int N = 6, M = N * (N - 1) / 2;
using Mask = uint32_t;
array<pair<int,int>, M> edges;

int edge_index(int u, int v) {
  if (u > v) swap(u, v);
  int z = 0;
  for (int i = 0; i < u; ++i) z += N - i - 1;
  return z + v - u - 1;
}

Mask canonical(Mask m) {
  array<int, N> p{0,1,2,3,4,5};
  Mask best = (Mask(1) << M) - 1;
  do {
    Mask z = 0;
    int bit = 0;
    for (int i = 0; i < N; ++i) for (int j = i + 1; j < N; ++j, ++bit)
      if (m & (Mask(1) << edge_index(p[i], p[j]))) z |= Mask(1) << bit;
    best = min(best, z);
  } while (next_permutation(p.begin(), p.end()));
  return best;
}

int main() {
  int e = 0;
  for (int i = 0; i < N; ++i) for (int j = i + 1; j < N; ++j) edges[e++] = {i,j};
  uint64_t assignments = 1;
  for (int i = 0; i < M; ++i) assignments *= 3;

  set<Mask> one_error_targets, exact_targets;
  uint64_t one_error_factor_target_pairs = 0;
  array<uint8_t, N> B{}, C{};

  for (uint64_t code = 0; code < assignments; ++code) {
    uint64_t z = code;
    B.fill(0); C.fill(0);
    // Each unordered pair is absent, red (B), or blue (C).
    for (int k = 0; k < M; ++k) {
      int state = z % 3; z /= 3;
      if (state == 0) continue;
      auto [u,v] = edges[k];
      auto& X = state == 1 ? B : C;
      X[u] |= uint8_t(1u << v); X[v] |= uint8_t(1u << u);
    }
    bool diagonal_error = false;
    for (int u = 0; u < N; ++u) if (B[u] & C[u]) diagonal_error = true;
    if (diagonal_error) continue;

    Mask clean = 0;
    int bad_pairs = 0, bad_u = -1, bad_v = -1, p_uv = 0, p_vu = 0;
    bool invalid = false;
    int bit = 0;
    for (int u = 0; u < N; ++u) {
      for (int v = u + 1; v < N; ++v, ++bit) {
        int x = __builtin_popcount(unsigned(B[u] & C[v]));
        int y = __builtin_popcount(unsigned(B[v] & C[u]));
        if (x == y && x <= 1) {
          if (x == 1) clean |= Mask(1) << bit;
          continue;
        }
        ++bad_pairs;
        if (bad_pairs > 1 || (x > 1 && y > 1)) { invalid = true; break; }
        bad_u = u; bad_v = v; p_uv = x; p_vu = y;
      }
      if (invalid) break;
    }
    if (invalid) continue;

    if (bad_pairs == 0) {
      exact_targets.insert(clean);
      continue;
    }
    if (bad_pairs != 1) continue;

    // At the exceptional unordered pair, the target bit must match at
    // least one orientation; if the product entries are 0 and 1,
    // either target bit gives exactly one ordered error.
    vector<int> target_bits;
    if (p_uv <= 1) target_bits.push_back(p_uv);
    if (p_vu <= 1 && p_vu != p_uv) target_bits.push_back(p_vu);
    for (int a : target_bits) {
      Mask target = clean;
      if (a) target |= Mask(1) << edge_index(bad_u, bad_v);
      array<int, N> degree{};
      for (int k = 0; k < M; ++k) if (target & (Mask(1) << k)) {
        auto [u,v] = edges[k]; ++degree[u]; ++degree[v];
      }
      if (any_of(degree.begin(), degree.end(), [](int d){ return d == 0; })) continue;
      one_error_targets.insert(target);
      ++one_error_factor_target_pairs;
    }
  }

  map<Mask, set<Mask>> isomorphism_classes;
  for (Mask m : one_error_targets) isomorphism_classes[canonical(m)].insert(m);
  size_t exact_overlap = 0;
  for (Mask m : one_error_targets) if (exact_targets.count(m)) ++exact_overlap;

  cout << "edge_colourings=" << assignments << '\n'
       << "distinct_positive_min_degree_one_error_targets=" << one_error_targets.size() << '\n'
       << "one_error_factor_target_pairs=" << one_error_factor_target_pairs << '\n'
       << "isomorphism_classes=" << isomorphism_classes.size() << '\n'
       << "distinct_exact_product_targets=" << exact_targets.size() << '\n'
       << "one_error_targets_also_exactly_factorable=" << exact_overlap << '\n';
  for (const auto& [rep, members] : isomorphism_classes) {
    cout << "representative_mask=" << rep << " labelled_members=" << members.size() << " edges=";
    array<int, N> degree{};
    for (int k = 0; k < M; ++k) if (rep & (Mask(1) << k)) {
      auto [u,v] = edges[k]; cout << u << v << ','; ++degree[u]; ++degree[v];
    }
    cout << " degrees=";
    for (int d : degree) cout << d << ',';
    cout << '\n';
  }
  if (assignments != 14348907 || one_error_targets.size() != 60 ||
      isomorphism_classes.size() != 1 || exact_overlap != 0) return 1;
}
