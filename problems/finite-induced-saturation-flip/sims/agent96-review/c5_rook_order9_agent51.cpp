// Exact finite regression for the 3x3 rook-graph C5-saturation construction.
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;

struct FiveSet { int v[5]; int pairBit[9][9]; };
static vector<uint16_t> cycles;
static vector<FiveSet> subsets;
static uint16_t adjacency[9];

static bool isCycle(uint16_t mask) {
  for (uint16_t c : cycles) if (mask == c) return true;
  return false;
}

static uint16_t inducedMask(const FiveSet& s) {
  uint16_t mask = 0;
  int bit = 0;
  for (int i = 0; i < 5; ++i)
    for (int j = i + 1; j < 5; ++j, ++bit)
      if (adjacency[s.v[i]] & (1u << s.v[j])) mask |= 1u << bit;
  return mask;
}

int main() {
  // Generate the 12 labeled C5 edge masks on five ordered vertices.
  int p[5] = {0, 1, 2, 3, 4};
  do {
    if (p[1] > p[4]) continue;
    bool edge[5][5] = {};
    for (int i = 0; i < 5; ++i) {
      int a = p[i], b = p[(i + 1) % 5];
      if (a > b) swap(a, b);
      edge[a][b] = true;
    }
    uint16_t mask = 0;
    int bit = 0;
    for (int i = 0; i < 5; ++i)
      for (int j = i + 1; j < 5; ++j, ++bit)
        if (edge[i][j]) mask |= 1u << bit;
    cycles.push_back(mask);
  } while (next_permutation(p + 1, p + 5));
  if (cycles.size() != 12) return 2;

  // R is the 3x3 rook graph: vertices are cells (r,c), adjacent iff
  // their row or column agrees. Encode cell (r,c) as 3*r+c.
  for (int r = 0; r < 3; ++r) for (int c = 0; c < 3; ++c)
    for (int s = 0; s < 3; ++s) for (int d = 0; d < 3; ++d) {
      int u = 3 * r + c, v = 3 * s + d;
      if (u != v && (r == s || c == d)) adjacency[u] |= 1u << v;
    }

  // Build all 126 five-subsets and pair-to-local-bit lookups.
  for (int a = 0; a < 9; ++a) for (int b = a + 1; b < 9; ++b)
    for (int c = b + 1; c < 9; ++c) for (int d = c + 1; d < 9; ++d)
      for (int e = d + 1; e < 9; ++e) {
        FiveSet s{{a, b, c, d, e}, {}};
        int bit = 0;
        for (int i = 0; i < 5; ++i) for (int j = i + 1; j < 5; ++j, ++bit)
          s.pairBit[s.v[i]][s.v[j]] = s.pairBit[s.v[j]][s.v[i]] = bit;
        subsets.push_back(s);
      }

  // H-freeness.
  for (const auto& s : subsets)
    if (isCycle(inducedMask(s))) {
      puts("FAIL: rook graph contains an induced C5");
      return 1;
    }

  // Every one of the 36 pair toggles creates an induced C5.
  for (int u = 0; u < 9; ++u) for (int v = u + 1; v < 9; ++v) {
    bool witnessed = false;
    for (const auto& s : subsets) {
      bool containsU = false, containsV = false;
      for (int w : s.v) { containsU |= (w == u); containsV |= (w == v); }
      if (!containsU || !containsV) continue;
      uint16_t toggled = inducedMask(s) ^ (1u << s.pairBit[u][v]);
      if (isCycle(toggled)) { witnessed = true; break; }
    }
    if (!witnessed) {
      printf("FAIL: toggle (%d,%d) has no induced C5 witness\n", u, v);
      return 1;
    }
  }

  puts("PASS: 3x3 rook graph is C5-free and all 36 pair toggles create an induced C5");
  return 0;
}
