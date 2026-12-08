#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>

using Mask = std::uint16_t;

struct Graph {
  static constexpr int N = 13;
  std::array<Mask, N> adj{};

  void add_edge(int u, int v) {
    if (u == v || u < 0 || v < 0 || u >= N || v >= N) std::abort();
    adj[u] |= Mask(1u << v);
    adj[v] |= Mask(1u << u);
  }

  int degree(int v) const {
    return __builtin_popcount(static_cast<unsigned>(adj[v]));
  }

  bool adjacent(int u, int v) const {
    return (adj[u] >> v) & 1u;
  }
};

/*
  Exact elimination DP for the recursive bag-rank parameter.

  A state (U,R) means that U is the vertex set of the graph currently
  being decomposed and R is the set of vertices not yet eliminated.
  The filled bag of v in this state is v together with the vertices of R
  reachable from v through vertices in U\\R.

  Can_0(U,U) means G[U] is complete. For k>0,
    Can_k(U,R) iff R is empty, or there is v in R such that
      Can_{k-1}(B,B) and Can_k(U,R\\{v}),
  where B is the filled bag of v.

  This is the elimination-order characterization of r(G) <= k.
  The ternary state code records, for each vertex, whether it is outside U,
  already eliminated (in U\\R), or still remaining (in R).
*/
struct RankChecker {
  const Graph& g;
  static constexpr int N = Graph::N;
  static constexpr Mask ALL = Mask((1u << N) - 1);
  int state_count = 1;
  std::array<std::vector<std::int8_t>, 5> memo;
  std::array<std::vector<std::int8_t>, 5> choice;
  std::array<std::uint64_t, 5> calls{};
  std::array<std::uint64_t, 5> computed{};

  explicit RankChecker(const Graph& graph) : g(graph) {
    for (int i = 0; i < N; ++i) state_count *= 3;
    for (int k = 1; k <= 4; ++k) {
      memo[k].assign(state_count, -1);
      choice[k].assign(state_count, -1);
    }
  }

  int encode(Mask universe, Mask remaining) const {
    int code = 0;
    int multiplier = 1;
    for (int i = 0; i < N; ++i) {
      const Mask bit = Mask(1u << i);
      const int digit = (remaining & bit) ? 2 : ((universe & bit) ? 1 : 0);
      code += digit * multiplier;
      multiplier *= 3;
    }
    return code;
  }

  bool complete(Mask universe) const {
    for (Mask todo = universe; todo; todo &= Mask(todo - 1)) {
      const int v = __builtin_ctz(static_cast<unsigned>(todo));
      const Mask bit = Mask(1u << v);
      const Mask others = Mask(universe & Mask(~bit));
      if (others & Mask(~g.adj[v])) return false;
    }
    return true;
  }

  Mask filled_bag(Mask universe, Mask remaining, int v) const {
    const Mask eliminated = Mask(universe & Mask(~remaining));
    Mask seen = 0;
    Mask reached = Mask(g.adj[v] & universe);
    Mask todo = Mask(reached & eliminated);

    while (todo) {
      const int x = __builtin_ctz(static_cast<unsigned>(todo));
      const Mask bit = Mask(1u << x);
      todo = Mask(todo & Mask(~bit));
      if (seen & bit) continue;
      seen |= bit;
      reached |= Mask(g.adj[x] & universe);
      todo |= Mask((reached & eliminated) & Mask(~seen));
    }

    return Mask((reached & remaining) | Mask(1u << v));
  }

  bool can(int k, Mask universe, Mask remaining) {
    if (k == 0) return complete(universe);
    if (remaining == 0) return true;
    if (k < 1 || k > 4 || (remaining & Mask(~universe))) std::abort();

    ++calls[k];
    const int id = encode(universe, remaining);
    if (memo[k][id] != -1) return memo[k][id] == 1;
    ++computed[k];

    for (Mask todo = remaining; todo; todo &= Mask(todo - 1)) {
      const int v = __builtin_ctz(static_cast<unsigned>(todo));
      const Mask bag = filled_bag(universe, remaining, v);
      const Mask next = Mask(remaining & Mask(~Mask(1u << v)));
      if (can(k - 1, bag, bag) && can(k, universe, next)) {
        memo[k][id] = 1;
        choice[k][id] = static_cast<std::int8_t>(v);
        return true;
      }
    }

    memo[k][id] = 0;
    return false;
  }

  void print_outer_witness(int k, Mask universe, Mask remaining) {
    while (remaining) {
      const int id = encode(universe, remaining);
      const int v = choice[k][id];
      if (v < 0) std::abort();
      const Mask bag = filled_bag(universe, remaining, v);
      if (!can(k - 1, bag, bag)) std::abort();
      std::cout << "  eliminate " << v << ", bag={";
      bool first = true;
      for (Mask todo = bag; todo; todo &= Mask(todo - 1)) {
        const int x = __builtin_ctz(static_cast<unsigned>(todo));
        if (!first) std::cout << ",";
        first = false;
        std::cout << x;
      }
      std::cout << "}, bag-rank<=" << (k - 1) << "\n";
      remaining = Mask(remaining & Mask(~Mask(1u << v)));
    }
  }
};

int main() {
  Graph g;
  const int edges[][2] = {
      {0,1},{0,2},{0,4},{0,10},{0,11},
      {1,3},{1,5},{1,8},{1,9},{1,12},
      {2,5},{2,6},{2,7},{2,10},
      {3,6},{3,7},{3,9},{3,10},
      {4,8},{4,9},{4,10},{4,11},
      {5,8},{5,9},{5,10},{5,12},
      {6,7},{6,9},{6,11},{6,12},
      {7,8},{7,11},{7,12},
      {8,11},{8,12},
      {10,12}
  };
  for (const auto& e : edges) g.add_edge(e[0], e[1]);

  constexpr int apex = 12;
  int apex_degree = g.degree(apex);
  int apex_nonneighbors = 0;
  bool base_is_5_regular = true;
  int max_degree = 0;
  for (int v = 0; v < Graph::N; ++v) {
    max_degree = std::max(max_degree, g.degree(v));
    if (v != apex && !g.adjacent(apex, v)) ++apex_nonneighbors;
    if (v != apex) {
      int base_degree = g.degree(v) - (g.adjacent(apex, v) ? 1 : 0);
      if (base_degree != 5) base_is_5_regular = false;
    }
  }

  std::cout << "vertices=" << Graph::N << " edges=" << (sizeof(edges) / sizeof(edges[0])) << "\n";
  std::cout << "apex=" << apex << " degree=" << apex_degree
            << " nonneighbors=" << apex_nonneighbors
            << " base_5_regular=" << (base_is_5_regular ? "true" : "false")
            << " max_degree=" << max_degree << "\n";
  std::cout << "edges:";
  for (int u = 0; u < Graph::N; ++u) {
    for (int v = u + 1; v < Graph::N; ++v) {
      if (g.adjacent(u, v)) std::cout << " " << u << "-" << v;
    }
  }
  std::cout << "\n";

  if (apex_degree != 6 || apex_nonneighbors != 6 || !base_is_5_regular || max_degree != 6)
    return 2;

  RankChecker checker(g);
  const bool rank_le_3 = checker.can(3, RankChecker::ALL, RankChecker::ALL);
  const bool rank_le_4 = checker.can(4, RankChecker::ALL, RankChecker::ALL);

  std::cout << "rank_le_3=" << (rank_le_3 ? "true" : "false") << "\n";
  std::cout << "rank_le_4=" << (rank_le_4 ? "true" : "false") << "\n";
  for (int k = 1; k <= 4; ++k) {
    std::cout << "k=" << k << " calls=" << checker.calls[k]
              << " computed_states=" << checker.computed[k] << "\n";
  }

  if (!rank_le_4) return 3;
  if (rank_le_3) return 1;
  std::cout << "rank-4 outer decomposition witness:\n";
  checker.print_outer_witness(4, RankChecker::ALL, RankChecker::ALL);
  return 0;
}
