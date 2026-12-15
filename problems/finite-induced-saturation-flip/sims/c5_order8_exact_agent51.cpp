// Exhaustive exact search for a C5-induced-saturated graph on 8 vertices.
// The analytic regular-target bound forces every vertex degree to be 3 or 4;
// the handshake lemma forces an even number of degree-4 vertices. This DFS
// enumerates every labeled graph with those degree constraints exactly once.
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;

struct Edge { int u, v; };
struct FiveSet { int v[5]; int pairBit[8][8]; };
static Edge edges[28];
static int remaining[8], degreeNow[8], target[8];
static uint8_t adjacency[8];
static vector<FiveSet> fiveSets;
static vector<int> containingPair[8][8];
static vector<uint16_t> cycleMasks;
static unsigned long long leaves = 0;
static bool found = false;

static uint16_t inducedMask(const FiveSet& s) {
  uint16_t mask = 0;
  int bit = 0;
  for (int i = 0; i < 5; ++i)
    for (int j = i + 1; j < 5; ++j, ++bit)
      if (adjacency[s.v[i]] & (1u << s.v[j])) mask |= (1u << bit);
  return mask;
}

static bool isCycle(uint16_t mask) {
  for (uint16_t cycle : cycleMasks) if (mask == cycle) return true;
  return false;
}

static bool isSaturated() {
  // H-freeness: no induced five-cycle in the original graph.
  for (const auto& s : fiveSets)
    if (isCycle(inducedMask(s))) return false;

  // Every pair toggle must create an induced five-cycle containing that pair.
  for (int u = 0; u < 8; ++u) for (int v = u + 1; v < 8; ++v) {
    bool witnessed = false;
    for (int si : containingPair[u][v]) {
      uint16_t mask = inducedMask(fiveSets[si]);
      int bit = fiveSets[si].pairBit[u][v];
      if (isCycle(mask ^ (1u << bit))) { witnessed = true; break; }
    }
    if (!witnessed) return false;
  }
  return true;
}

static bool degreeFeasible() {
  for (int v = 0; v < 8; ++v)
    if (degreeNow[v] > target[v] || degreeNow[v] + remaining[v] < target[v])
      return false;
  return true;
}

static void dfs(int index) {
  if (found) return;
  if (index == 28) {
    ++leaves;
    if (isSaturated()) found = true;
    return;
  }

  int u = edges[index].u, v = edges[index].v;
  --remaining[u];
  --remaining[v];

  // Branch 1: omit this edge.
  if (degreeFeasible()) dfs(index + 1);
  if (found) { ++remaining[u]; ++remaining[v]; return; }

  // Branch 2: include this edge.
  if (degreeNow[u] < target[u] && degreeNow[v] < target[v]) {
    ++degreeNow[u];
    ++degreeNow[v];
    adjacency[u] |= 1u << v;
    adjacency[v] |= 1u << u;
    if (degreeFeasible()) dfs(index + 1);
    adjacency[u] &= ~(1u << v);
    adjacency[v] &= ~(1u << u);
    --degreeNow[u];
    --degreeNow[v];
  }

  ++remaining[u];
  ++remaining[v];
}

int main() {
  int edgeIndex = 0;
  for (int u = 0; u < 8; ++u)
    for (int v = u + 1; v < 8; ++v) edges[edgeIndex++] = {u, v};

  // The 12 labeled five-cycles on a fixed five-set, modulo reversal.
  int p[5] = {0, 1, 2, 3, 4};
  do {
    if (p[1] > p[4]) continue;
    bool hasEdge[5][5] = {};
    for (int i = 0; i < 5; ++i) {
      int a = p[i], b = p[(i + 1) % 5];
      if (a > b) swap(a, b);
      hasEdge[a][b] = true;
    }
    uint16_t mask = 0;
    int bit = 0;
    for (int i = 0; i < 5; ++i)
      for (int j = i + 1; j < 5; ++j, ++bit)
        if (hasEdge[i][j]) mask |= 1u << bit;
    cycleMasks.push_back(mask);
  } while (next_permutation(p + 1, p + 5));
  if (cycleMasks.size() != 12) return 2;

  // Build all 56 five-subsets and the local bit corresponding to each pair.
  for (int a = 0; a < 8; ++a) for (int b = a + 1; b < 8; ++b)
    for (int c = b + 1; c < 8; ++c) for (int d = c + 1; d < 8; ++d)
      for (int e = d + 1; e < 8; ++e) {
        FiveSet s{{a, b, c, d, e}, {}};
        int bit = 0;
        for (int i = 0; i < 5; ++i) for (int j = i + 1; j < 5; ++j, ++bit) {
          s.pairBit[s.v[i]][s.v[j]] = bit;
          s.pairBit[s.v[j]][s.v[i]] = bit;
        }
        int si = static_cast<int>(fiveSets.size());
        fiveSets.push_back(s);
        for (int i = 0; i < 5; ++i) for (int j = i + 1; j < 5; ++j) {
          containingPair[s.v[i]][s.v[j]].push_back(si);
          containingPair[s.v[j]][s.v[i]].push_back(si);
        }
      }

  // Each graph has a unique degree-4 vertex set. Its size must be even.
  for (int highMask = 0; highMask < 256; ++highMask) {
    if (__builtin_popcount(static_cast<unsigned>(highMask)) % 2) continue;
    for (int v = 0; v < 8; ++v) {
      target[v] = 3 + ((highMask >> v) & 1);
      degreeNow[v] = 0;
      remaining[v] = 7;
      adjacency[v] = 0;
    }
    dfs(0);
    if (found) {
      printf("FOUND: degree mask %d after %llu leaves\n", highMask, leaves);
      return 1;
    }
  }

  printf("PASS: no C5-induced-saturated graph on 8 vertices; exhaustively checked %llu labeled degree-3/4 graphs\n", leaves);
  return 0;
}
