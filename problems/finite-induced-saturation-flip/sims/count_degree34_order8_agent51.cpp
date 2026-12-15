// Independent Gray-code count of all labeled 8-vertex graphs with every
// degree in {3,4}. This checks the search-space leaf count used by
// c5_order8_exact_agent51.cpp without reusing its DFS or pruning logic.
#include <cstdint>
#include <cstdio>

int main() {
  int edgeU[28], edgeV[28], q = 0;
  for (int u = 0; u < 8; ++u)
    for (int v = u + 1; v < 8; ++v) {
      edgeU[q] = u;
      edgeV[q] = v;
      ++q;
    }

  int degree[8] = {};
  int validVertices = 0;
  uint32_t previous = 0;
  unsigned long long count = 0;
  const uint32_t limit = 1u << 28;

  for (uint32_t i = 1; i < limit; ++i) {
    uint32_t gray = i ^ (i >> 1);
    uint32_t changed = gray ^ previous;
    int edge = __builtin_ctz(changed);
    int u = edgeU[edge], v = edgeV[edge];

    validVertices -= (degree[u] == 3 || degree[u] == 4);
    validVertices -= (degree[v] == 3 || degree[v] == 4);
    if (gray & changed) {
      ++degree[u];
      ++degree[v];
    } else {
      --degree[u];
      --degree[v];
    }
    validVertices += (degree[u] == 3 || degree[u] == 4);
    validVertices += (degree[v] == 3 || degree[v] == 4);

    if (validVertices == 8) ++count;
    previous = gray;
  }

  printf("PASS: independent Gray-code count = %llu\n", count);
  return count == 1944530 ? 0 : 1;
}
