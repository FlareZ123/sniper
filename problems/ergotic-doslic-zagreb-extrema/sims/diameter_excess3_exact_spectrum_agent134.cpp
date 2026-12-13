#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <vector>

using namespace std;

struct Pattern { uint32_t mask; };
struct Witness { int off_edges, a, b, c; };

static int popcount32(uint32_t x) { return __builtin_popcount(x); }

static vector<Pattern> path_patterns(int D) {
  vector<Pattern> result;
  result.push_back({0});
  for (int i = 0; i <= D; ++i) result.push_back({1u << i});
  for (int i = 0; i < D; ++i)
    result.push_back({(1u << i) | (1u << (i + 1))});
  for (int i = 0; i < D - 1; ++i) {
    result.push_back({(1u << i) | (1u << (i + 2))});
    result.push_back({(1u << i) | (1u << (i + 1)) | (1u << (i + 2))});
  }
  return result;
}

// Every vertex in a bitset BFS frontier has the same distance.
static bool bfs(const array<uint32_t, 24>& adj, int n, int src, int D,
                bool require_diametral_endpoint, int endpoint) {
  uint32_t seen = 1u << src, frontier = seen;
  int distance[24];
  fill(distance, distance + 24, -1);
  distance[src] = 0;
  while (frontier) {
    uint32_t next = 0, scan = frontier;
    while (scan) {
      int u = __builtin_ctz(scan);
      scan &= scan - 1;
      next |= adj[u];
    }
    next &= ~seen;
    if (!next) break;
    int next_distance = distance[__builtin_ctz(frontier)] + 1;
    if (next_distance > D) return false;
    uint32_t fresh = next;
    while (fresh) {
      int v = __builtin_ctz(fresh);
      fresh &= fresh - 1;
      distance[v] = next_distance;
    }
    seen |= next;
    frontier = next;
  }
  if (seen != ((1u << n) - 1)) return false;
  if (require_diametral_endpoint && distance[endpoint] != D) return false;
  return true;
}

static uint32_t encode(const array<int, 4>& v) {
  return (uint32_t)v[0] | ((uint32_t)v[1] << 8) |
         ((uint32_t)v[2] << 16) | ((uint32_t)v[3] << 24);
}
static array<int, 4> decode(uint32_t x) {
  return {(int)(x & 255), (int)((x >> 8) & 255),
          (int)((x >> 16) & 255), (int)((x >> 24) & 255)};
}
static vector<uint32_t> pareto_front(const vector<uint32_t>& vectors, bool maximize) {
  vector<array<int, 4>> values;
  for (uint32_t x : vectors) values.push_back(decode(x));
  vector<uint32_t> result;
  for (size_t i = 0; i < values.size(); ++i) {
    bool dominated = false;
    for (size_t j = 0; j < values.size() && !dominated; ++j) {
      if (i == j) continue;
      bool all = true, strict = false;
      for (int k = 0; k < 4; ++k) {
        if (maximize) {
          if (values[j][k] < values[i][k]) { all = false; break; }
          if (values[j][k] > values[i][k]) strict = true;
        } else {
          if (values[j][k] > values[i][k]) { all = false; break; }
          if (values[j][k] < values[i][k]) strict = true;
        }
      }
      if (all && strict) dominated = true;
    }
    if (!dominated) result.push_back(encode(values[i]));
  }
  sort(result.begin(), result.end());
  return result;
}
static void print_vector(uint32_t x) {
  auto v = decode(x);
  cout << '(' << v[0] << ',' << v[1] << ',' << v[2] << ',' << v[3] << ')';
}

int main() {
  vector<uint32_t> spectra[20];
  const int expected_vector_counts[20] = {
    0, 0, 45, 101, 174, 192, 206, 212, 221, 223,
    227, 228, 229, 229, 229, 229, 229, 229, 229, 229
  };
  for (int D = 2; D <= 19; ++D) {
    const vector<Pattern> patterns = path_patterns(D);
    if ((int)patterns.size() != 4 * D) return 2;
    const int n = D + 4, x = D + 1, y = D + 2, z = D + 3;
    unordered_map<uint32_t, Witness> witnesses;
    long long admissible_presentations = 0;

    // Three off-path vertices have three possible mutual edges (8 choices);
    // each has exactly 4D allowed path-neighborhoods.
    for (int off = 0; off < 8; ++off)
      for (int ix = 0; ix < (int)patterns.size(); ++ix)
        for (int iy = 0; iy < (int)patterns.size(); ++iy)
          for (int iz = 0; iz < (int)patterns.size(); ++iz) {
            array<uint32_t, 24> adj{};
            for (int i = 0; i < D; ++i) {
              adj[i] |= 1u << (i + 1);
              adj[i + 1] |= 1u << i;
            }
            if (off & 1) { adj[x] |= 1u << y; adj[y] |= 1u << x; }
            if (off & 2) { adj[x] |= 1u << z; adj[z] |= 1u << x; }
            if (off & 4) { adj[y] |= 1u << z; adj[z] |= 1u << y; }
            const int outside[3] = {x, y, z};
            const int indices[3] = {ix, iy, iz};
            for (int q = 0; q < 3; ++q) {
              uint32_t mask = patterns[indices[q]].mask;
              while (mask) {
                int p = __builtin_ctz(mask);
                mask &= mask - 1;
                adj[outside[q]] |= 1u << p;
                adj[p] |= 1u << outside[q];
              }
            }
            int degree[24];
            bool degree_cap_ok = true;
            for (int v = 0; v < n; ++v) {
              degree[v] = popcount32(adj[v]);
              if (degree[v] > 5) degree_cap_ok = false;
            }
            if (!degree_cap_ok) continue;

            // p_0 BFS proves connectedness and d(p_0,p_D)=D.
            if (!bfs(adj, n, 0, D, true, D)) continue;
            // Pairs of path vertices are already at distance <=D; each
            // remaining pair is checked from its off-path endpoint.
            if (!bfs(adj, n, x, D, false, -1) ||
                !bfs(adj, n, y, D, false, -1) ||
                !bfs(adj, n, z, D, false, -1)) continue;

            ++admissible_presentations;
            array<int, 4> v{};
            for (int a = 0; a < n; ++a)
              for (int b = a + 1; b < n; ++b)
                if ((adj[a] >> b) & 1u) {
                  int lo = min(degree[a], degree[b]);
                  int hi = max(degree[a], degree[b]);
                  for (int threshold = lo + 1; threshold <= hi; ++threshold)
                    ++v[threshold - 2];
                }
            witnesses.emplace(encode(v), Witness{off, ix, iy, iz});
          }

    vector<uint32_t> all;
    for (const auto& entry : witnesses) all.push_back(entry.first);
    sort(all.begin(), all.end());
    spectra[D] = all;
    const auto maxima = pareto_front(all, true);
    const auto minima = pareto_front(all, false);
    if ((int)all.size() != expected_vector_counts[D]) return 3;

    cout << "D=" << D << " presentations=" << (8LL * (4 * D) * (4 * D) * (4 * D))
         << " admissible=" << admissible_presentations
         << " vectors=" << all.size()
         << " max=" << maxima.size() << " min=" << minima.size() << '\n';
    cout << "MAX ";
    for (uint32_t v : maxima) { print_vector(v); cout << ' '; }
    cout << '\n' << "MIN ";
    for (uint32_t v : minima) { print_vector(v); cout << ' '; }
    cout << '\n';
    for (uint32_t v : maxima) {
      const Witness w = witnesses.at(v);
      cout << "WIT "; print_vector(v);
      cout << " off=" << w.off_edges << " masks="
           << patterns[w.a].mask << ',' << patterns[w.b].mask << ',' << patterns[w.c].mask << '\n';
    }
    for (uint32_t v : minima) {
      const Witness w = witnesses.at(v);
      cout << "MINWIT "; print_vector(v);
      cout << " off=" << w.off_edges << " masks="
           << patterns[w.a].mask << ',' << patterns[w.b].mask << ',' << patterns[w.c].mask << '\n';
    }
  }

  // The full 229-vector spectrum, not merely its Pareto front, stabilizes at D=12.
  for (int D = 13; D <= 19; ++D) {
    if (spectra[D] != spectra[12]) return 4;
    cout << "SAME12_" << D << "=true\n";
  }
  cout << "ALLD12 ";
  for (uint32_t v : spectra[12]) { print_vector(v); cout << ' '; }
  cout << '\n';
  return 0;
}
