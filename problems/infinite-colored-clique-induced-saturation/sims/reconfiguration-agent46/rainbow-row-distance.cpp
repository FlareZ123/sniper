#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <string>
#include <vector>
using namespace std;

int main(int argc, char **argv) {
  const auto started = chrono::steady_clock::now();
  int n = argc > 1 ? stoi(argv[1]) : 6;
  if (n < 2 || n > 6) return 2;
  int m = n * (n - 1) / 2;
  vector<pair<int, int>> edges;
  int eid[6][6] = {};
  for (int i = 0; i < n; ++i) for (int j = i + 1; j < n; ++j) {
    eid[i][j] = eid[j][i] = edges.size(); edges.push_back({i, j});
  }
  vector<uint32_t> power(m + 1, 1);
  for (int i = 1; i <= m; ++i) power[i] = 3 * power[i - 1];
  const uint32_t total = power[m];
  vector<array<int, 2>> triangles[15];
  for (int e = 0; e < m; ++e) {
    auto [u, v] = edges[e];
    for (int w = 0; w < n; ++w) if (w != u && w != v)
      triangles[e].push_back({eid[u][w], eid[v][w]});
  }
  auto decode = [&](uint32_t x, uint8_t c[15]) {
    for (int e = 0; e < m; ++e) { c[e] = x % 3; x /= 3; }
  };
  vector<uint8_t> valid(total, 255);
  if (argc > 2) {
    ifstream input(argv[2], ios::binary);
    input.read(reinterpret_cast<char *>(valid.data()), total);
    if (input.gcount() != total) { cerr << "bad cached validity size\n"; return 3; }
  } else {
    for (uint32_t x = 0; x < total; ++x) {
      uint8_t c[15]; decode(x, c); bool good = true;
      for (int i = 0; i < n; ++i) for (int j = i + 1; j < n; ++j)
        for (int k = j + 1; k < n; ++k)
          if (c[eid[i][j]] != c[eid[i][k]] && c[eid[i][j]] != c[eid[j][k]]
              && c[eid[i][k]] != c[eid[j][k]]) good = false;
      if (good) valid[x] = 0;
    }
  }
  auto editing = [&](const uint8_t c[15], int *order, uint8_t *target) {
    int dp[64] = {}, chosen[64] = {}, color[64] = {};
    for (int S = 1; S < (1 << n); ++S) {
      dp[S] = m + 1;
      for (int v = 0; v < n; ++v) if (S >> v & 1) {
        int T = S ^ (1 << v), freq[3] = {};
        for (int w = 0; w < n; ++w) if (T >> w & 1) ++freq[c[eid[v][w]]];
        int best = max_element(freq, freq + 3) - freq;
        int cost = dp[T] + __builtin_popcount(unsigned(T)) - freq[best];
        if (cost < dp[S]) { dp[S] = cost; chosen[S] = v; color[S] = best; }
      }
    }
    if (order && target) {
      int S = (1 << n) - 1, pos = 0;
      while (S) {
        int v = chosen[S]; order[pos++] = v;
        int T = S ^ (1 << v);
        for (int w = 0; w < n; ++w) if (T >> w & 1) target[eid[v][w]] = color[S];
        S = T;
      }
    }
    return dp[(1 << n) - 1];
  };
  vector<uint8_t> tau(total, 255), distance(total, 255);
  vector<uint32_t> parent(total, total), queue, states;
  for (uint32_t x = 0; x < total; ++x) if (valid[x] != 255) {
    uint8_t c[15]; decode(x, c); states.push_back(x);
    tau[x] = editing(c, nullptr, nullptr);
    if (tau[x] == 0) { distance[x] = 0; queue.push_back(x); }
  }
  const size_t sources = queue.size();
  uint64_t checked_moves = 0;
  for (size_t head = 0; head < queue.size(); ++head) {
    uint32_t x = queue[head]; uint8_t c[15]; decode(x, c);
    for (int e = 0; e < m; ++e) for (int b = 0; b < 3; ++b) if (b != c[e]) {
      bool good = true;
      for (auto t : triangles[e])
        if (c[t[0]] != c[t[1]] && b != c[t[0]] && b != c[t[1]]) { good = false; break; }
      if (!good) continue;
      ++checked_moves;
      uint32_t y = int(x) + (b - int(c[e])) * int(power[e]);
      if (valid[y] == 255) { cerr << "cache misses valid successor\n"; return 4; }
      if (distance[y] == 255) {
        distance[y] = distance[x] + 1; parent[y] = x; queue.push_back(y);
      }
    }
  }
  if (queue.size() != states.size()) { cerr << "incomplete coverage\n"; return 5; }
  map<pair<int, int>, uint64_t> joint;
  uint64_t unequal = 0; uint32_t first = total; int max_gap = 0;
  for (auto x : states) {
    joint[{tau[x], distance[x]}]++;
    if (distance[x] < tau[x]) { cerr << "impossible distance below Hamming edit\n"; return 6; }
    if (distance[x] != tau[x]) {
      ++unequal; if (first == total) first = x;
      max_gap = max(max_gap, int(distance[x]) - int(tau[x]));
    }
  }
  cout << "n " << n << " states " << states.size() << " row_sources " << sources
       << " checked_directed_moves " << checked_moves << " unequal " << unequal
       << " maximum_gap " << max_gap << '\n';
  for (auto [key, count] : joint)
    cout << "tau_delta_count " << key.first << ' ' << key.second << ' ' << count << '\n';
  if (first != total) {
    uint8_t c[15], target[15] = {}; int order[6]; decode(first, c);
    editing(c, order, target);
    cout << "first_counterexample " << first << " colors ";
    for (int e = 0; e < m; ++e) cout << int(c[e]);
    cout << " tau " << int(tau[first]) << " delta " << int(distance[first]) << " nearest_order ";
    for (int i = 0; i < n; ++i) cout << order[i];
    cout << " nearest_target "; for (int e = 0; e < m; ++e) cout << int(target[e]);
    cout << "\nshortest_path_to_row_class\n";
    for (uint32_t x = first; x != total; x = parent[x]) {
      decode(x, c); cout << x << ' ';
      for (int e = 0; e < m; ++e) cout << int(c[e]);
      cout << '\n';
    }
  }
  cout << "seconds " << chrono::duration<double>(chrono::steady_clock::now() - started).count() << '\n';
}
