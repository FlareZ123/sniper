#include <bits/stdc++.h>
using namespace std;
using U = uint64_t;

int n, adj[64][3], edgeId[64][3], mate[64], prv[64], nxt[64], start[64], cycSize[64];
U commonEdges;
bool stopCycle;
vector<int> factor;

struct Sig {
  vector<int> counts;
  bool operator<(Sig const& other) const { return counts < other.counts; }
};
struct Witness {
  int n, u, v;
  vector<int> factor, mate;
};
map<Sig, Witness> poles;

inline bool isPowerCycleLength(int x) {
  return x >= 4 && (x & (x - 1)) == 0;
}

void cycles(int root, int v, U visited, U used, int len, int first) {
  if (stopCycle) return;
  for (int j = 0; j < 3; ++j) {
    int w = adj[v][j];
    U e = 1ULL << edgeId[v][j];
    if (w == root) {
      if (isPowerCycleLength(len) && first < v) {
        commonEdges &= (used | e);
        if (commonEdges == 0) {
          stopCycle = true;
          return;
        }
      }
      continue;
    }
    if (w < root || (visited >> w & 1) || len >= n) continue;
    cycles(root, w, visited | (1ULL << w), used | e, len + 1,
           len == 1 ? w : first);
    if (stopCycle) return;
  }
}

void terminalPaths(int v, int target, int deleted, U visited, int len,
                   vector<int>& counts) {
  if (v == target) {
    if (len < (int)counts.size()) counts[len]++;
    return;
  }
  for (int j = 0; j < 3; ++j) {
    int w = adj[v][j];
    if (edgeId[v][j] == deleted || (visited >> w & 1)) continue;
    terminalPaths(w, target, deleted, visited | (1ULL << w), len + 1, counts);
  }
}

int tin[64], low[64], timerDfs, visitedCount;
bool bridgeFound;

void bridgeDfs(int v, int parentEdge) {
  tin[v] = low[v] = ++timerDfs;
  ++visitedCount;
  for (int j = 0; j < 3; ++j) {
    int w = adj[v][j], e = edgeId[v][j];
    if (e == parentEdge) continue;
    if (!tin[w]) {
      bridgeDfs(w, e);
      low[v] = min(low[v], low[w]);
      if (low[w] > tin[v]) bridgeFound = true;
    } else {
      low[v] = min(low[v], tin[w]);
    }
  }
}

bool bridgelessGraph() {
  fill(tin, tin + n, 0);
  timerDfs = visitedCount = 0;
  bridgeFound = false;
  bridgeDfs(0, -1);
  return visitedCount == n && !bridgeFound;
}

void testGraph() {
  int m = n;
  for (int i = 0; i < n; ++i) {
    adj[i][0] = prv[i];
    edgeId[i][0] = prv[i];
    adj[i][1] = nxt[i];
    edgeId[i][1] = i;
    adj[i][2] = mate[i];
    if (i < mate[i]) edgeId[i][2] = edgeId[mate[i]][2] = m++;
  }

  U seen = 1, todo = 1;
  while (todo) {
    int v = __builtin_ctzll(todo);
    todo ^= 1ULL << v;
    for (int j = 0; j < 3; ++j) {
      int w = adj[v][j];
      if (!(seen >> w & 1)) {
        seen |= 1ULL << w;
        todo |= 1ULL << w;
      }
    }
  }
  if (seen != ((1ULL << n) - 1) || !bridgelessGraph()) return;

  commonEdges = (1ULL << m) - 1;
  stopCycle = false;
  for (int i = 0; i < n && !stopCycle; ++i)
    cycles(i, i, 1ULL << i, 0, 1, -1);

  // If there are no power cycles, commonEdges remains the full edge set;
  // this correctly records a closure that would itself disprove EG.
  if (commonEdges == 0) return;

  for (int u = 0; u < n; ++u) {
    for (int j = 0; j < 3; ++j) {
      int v = adj[u][j], e = edgeId[u][j];
      if (v < u || !(commonEdges >> e & 1)) continue;
      vector<int> counts(n + 1);
      terminalPaths(u, v, e, 1ULL << u, 1, counts);
      while (counts.size() > 1 && counts.back() == 0) counts.pop_back();
      Sig sig{counts};
      if (!poles.count(sig)) {
        poles.emplace(sig, Witness{n, u, v, factor, vector<int>(mate, mate + n)});
      }
    }
  }
}

void generateMatchings(U remaining) {
  if (!remaining) {
    testGraph();
    return;
  }
  int i = __builtin_ctzll(remaining);
  remaining ^= 1ULL << i;
  U choices = remaining & ~(1ULL << nxt[i]) & ~(1ULL << prv[i]);
  U fixed = ((1ULL << n) - 1) ^ remaining;
  unsigned long long unusedSizes = 0;

  while (choices) {
    int j = __builtin_ctzll(choices);
    choices ^= 1ULL << j;
    int offset = start[j], m = cycSize[j];
    U mask = ((1ULL << m) - 1) << offset;
    U fixedOnCycle = fixed & mask;
    if (!fixedOnCycle) {
      if (unusedSizes >> m & 1) continue;
      unusedSizes |= 1ULL << m;
    } else {
      int a = __builtin_ctzll(fixedOnCycle) - offset;
      U g = fixedOnCycle;
      bool reflectionFixesAll = true;
      while (g) {
        int b = __builtin_ctzll(g) - offset;
        g ^= 1ULL << (offset + b);
        if ((2 * a - b + 2 * m) % m != b) {
          reflectionFixesAll = false;
          break;
        }
      }
      if (reflectionFixesAll) {
        int reflected = offset + (2 * a - (j - offset) + 2 * m) % m;
        if (reflected < j) continue;
      }
    }
    mate[i] = j;
    mate[j] = i;
    generateMatchings(remaining ^ (1ULL << j));
  }
}

int main(int argc, char** argv) {
  for (int i = 1; i < argc; ++i) factor.push_back(atoi(argv[i]));
  if (factor.empty() || *min_element(factor.begin(), factor.end()) < 3 ||
      accumulate(factor.begin(), factor.end(), 0) > 20 ||
      accumulate(factor.begin(), factor.end(), 0) % 2) return 2;

  n = accumulate(factor.begin(), factor.end(), 0);
  int offset = 0;
  for (int m : factor) {
    for (int i = 0; i < m; ++i) {
      prv[offset + i] = offset + (i + m - 1) % m;
      nxt[offset + i] = offset + (i + 1) % m;
      start[offset + i] = offset;
      cycSize[offset + i] = m;
    }
    offset += m;
  }

  generateMatchings((1ULL << n) - 1);
  cerr << "factor=";
  for (int x : factor) cerr << x << ",";
  cerr << " pfree_bridgeless_signatures=" << poles.size() << "\n";

  for (auto const& [sig, witness] : poles) {
    cout << witness.n << " " << witness.u << " " << witness.v << " ";
    for (int x : witness.factor) cout << x << ",";
    cout << " ";
    for (int x : witness.mate) cout << x << ",";
    cout << " ";
    for (int x : sig.counts) cout << x << ",";
    cout << "\n";
  }
}
