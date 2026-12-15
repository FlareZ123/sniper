// Exhaustive certificate: the connected #BIS augmentation for H=C6
// has no grounded-L order with pL before pR. Grounded-L orders are exactly
// those avoiding P1=(13,24; forbidden 12,23) and
// P2=(12,14,23; forbidden 13), by Jelínek-Töpfer Theorem 1 (2019).
#include <cstdint>
#include <iostream>
#include <vector>

namespace {
constexpr int n = 10;
constexpr int pL = 8;
constexpr int pR = 9;
std::uint16_t adj[n]{};
bool used[n]{};
std::vector<int> order;
long long visited = 0;
long long validOrders = 0;

bool edge(int u, int v) {
  return (adj[u] >> v) & 1U;
}

bool forbidden(int a, int b, int c, int d) {
  const bool p1 = edge(a, c) && edge(b, d) && !edge(a, b) && !edge(b, c);
  const bool p2 = edge(a, b) && edge(b, c) && edge(a, d) && !edge(a, c);
  return p1 || p2;
}

void addEdge(int u, int v) {
  adj[u] |= static_cast<std::uint16_t>(1U << v);
  adj[v] |= static_cast<std::uint16_t>(1U << u);
}

void search() {
  ++visited;
  if (static_cast<int>(order.size()) == n) {
    ++validOrders;
    return;
  }
  for (int v = 0; v < n; ++v) {
    if (used[v] || (v == pR && !used[pL])) continue;
    bool ok = true;
    const int t = static_cast<int>(order.size());
    for (int i = 0; i < t && ok; ++i) {
      for (int j = i + 1; j < t && ok; ++j) {
        for (int k = j + 1; k < t; ++k) {
          if (forbidden(order[i], order[j], order[k], v)) {
            ok = false;
            break;
          }
        }
      }
    }
    if (!ok) continue;
    used[v] = true;
    order.push_back(v);
    search();
    order.pop_back();
    used[v] = false;
  }
}
} // namespace

int main() {
  // H=C6: 0-3-1-4-2-5-0.
  addEdge(0, 3); addEdge(0, 5); addEdge(1, 3);
  addEdge(1, 4); addEdge(2, 4); addEdge(2, 5);

  // Connected bipartite augmentation: x=6, y=7.
  addEdge(6, 7);
  for (int r = 3; r <= 5; ++r) addEdge(6, r);
  for (int l = 0; l <= 2; ++l) addEdge(l, 7);

  // Two full-list P anchors, each adjacent to its B side.
  for (int l = 0; l <= 2; ++l) addEdge(pL, l);
  addEdge(pL, 6);
  for (int r = 3; r <= 5; ++r) addEdge(pR, r);
  addEdge(pR, 7);

  search();

  // An automorphism swapping pL,pR transfers any reverse-anchor order
  // to an order with pL<pR, so the one orientation checked suffices.
  const int sigma[n] = {3, 4, 5, 1, 2, 0, 7, 6, 9, 8};
  bool automorphism = sigma[pL] == pR && sigma[pR] == pL;
  for (int u = 0; u < n; ++u) {
    for (int v = 0; v < n; ++v) {
      automorphism = automorphism && (edge(u, v) == edge(sigma[u], sigma[v]));
    }
  }

  std::cout << "prefix_nodes=" << visited
            << " valid_orders_pL_before_pR=" << validOrders
            << " anchor_swap_automorphism=" << (automorphism ? "yes" : "no")
            << '\n';
  return (validOrders == 0 && automorphism) ? 0 : 1;
}
