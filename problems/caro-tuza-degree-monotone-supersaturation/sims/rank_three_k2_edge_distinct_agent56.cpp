// Count unoriented weakly degree-monotone P4s as distinct paths, not 4-sets.
// A path is a vertex sequence modulo reversal; different edge-sets on the
// same four vertices are counted separately.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <utility>
#include <vector>
using namespace std;

struct Result { int64_t paths = 0; int64_t fourSets = 0; };

Result count_paths(int a, int b, int c, const vector<pair<int,int>>& internal) {
  const int n = a + b + c;
  vector<int> part(n), degree(n);
  vector<vector<unsigned char>> edge(n, vector<unsigned char>(n));
  for (int v = 0; v < n; ++v) part[v] = v < a ? 0 : (v < a+b ? 1 : 2);
  for (int u = 0; u < n; ++u) for (int v = u+1; v < n; ++v)
    if (part[u] != part[v]) edge[u][v] = edge[v][u] = 1;
  for (auto [u,v] : internal) edge[u][v] = edge[v][u] = 1;
  for (int u = 0; u < n; ++u)
    for (int v = 0; v < n; ++v) degree[u] += edge[u][v];

  Result result;
  for (int x = 0; x < n; ++x)
    for (int y = x+1; y < n; ++y)
      for (int z = y+1; z < n; ++z)
        for (int w = z+1; w < n; ++w) {
          array<int,4> order{x,y,z,w};
          set<array<int,4>> paths;
          do {
            if (degree[order[0]] <= degree[order[1]] &&
                degree[order[1]] <= degree[order[2]] &&
                degree[order[2]] <= degree[order[3]] &&
                edge[order[0]][order[1]] && edge[order[1]][order[2]] &&
                edge[order[2]][order[3]]) {
              auto reverse = order;
              std::reverse(reverse.begin(), reverse.end());
              paths.insert(min(order, reverse));
            }
          } while (next_permutation(order.begin(), order.end()));
          if (!paths.empty()) ++result.fourSets;
          result.paths += paths.size();
        }
  return result;
}

int main() {
  // M=14: (13,14,16), two disjoint edges in the largest part.
  auto matching = count_paths(13,14,16,{{27,28},{29,30}});
  assert(matching.fourSets == 2LL*13*14);
  assert(matching.paths == 4LL*13*14);
  cout << "M14 largest-part matching: " << matching.paths
       << " paths on " << matching.fourSets << " four-sets\n";

  // Canonical benchmark construction: a two-edge star in the smallest part.
  auto star14 = count_paths(13,14,16,{{0,1},{0,2}});
  assert(star14.fourSets == 2LL*14*16);
  assert(star14.paths == 2LL*14*16);
  cout << "M14 smallest-part star: " << star14.paths
       << " paths on " << star14.fourSets << " four-sets\n";

  // Corresponding M=13 canonical star.
  auto star13 = count_paths(12,13,15,{{0,1},{0,2}});
  assert(star13.fourSets == 2LL*13*15);
  assert(star13.paths == 2LL*13*15);
  cout << "M13 smallest-part star: " << star13.paths
       << " paths on " << star13.fourSets << " four-sets\n";
}
