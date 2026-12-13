// Exact residual certificate for the k=13, delta=7 linear-forest exchange case.
// No floating point, external libraries, or randomized choices are used.
#include <bits/stdc++.h>
using namespace std;
using Edge = pair<int,int>;
using Mask = uint64_t;
using Bits = unsigned __int128;

struct DSU {
  int p[64], d[64];
  DSU() { iota(p,p+64,0); fill(d,d+64,0); }
  int root(int x) { while (x != p[x]) x = p[x]; return x; }
  bool add(Edge e) {
    auto [u,v] = e;
    if (d[u] >= 2 || d[v] >= 2 || root(u) == root(v)) return false;
    ++d[u]; ++d[v]; p[root(u)] = root(v); return true;
  }
};

// True iff the component of start contains a k-edge linear forest with
// strictly more target edges than start. This is an improvement witness,
// not a claim that start and target are connected. For a pair chosen maximal
// among disconnected pairs, every such witness is forbidden. Every state
// and exchange is checked exactly.
bool reachable(const vector<Edge>& U, Mask start, Mask target) {
  const int common = __builtin_popcountll(start & target);
  unordered_set<Mask> seen;
  vector<Mask> queue{start};
  seen.insert(start);
  const Mask all = (Mask(1) << U.size()) - 1;
  for (size_t head=0; head<queue.size(); ++head) {
    Mask state = queue[head];
    for (Mask rem=state; rem; rem &= rem-1) {
      Mask bit = rem & -rem;
      Mask base = state ^ bit;
      DSU d;
      for (Mask z=base; z; z &= z-1)
        if (!d.add(U[__builtin_ctzll(z)])) abort();
      for (Mask add=(all ^ state); add; add &= add-1) {
        Mask y = add & -add;
        Mask next = base | y;
        if (seen.count(next)) continue;
        auto [u,v] = U[__builtin_ctzll(y)];
        if (d.d[u] >= 2 || d.d[v] >= 2 || d.root(u) == d.root(v)) continue;
        if (__builtin_popcountll(next & target) > common) return true;
        seen.insert(next);
        queue.push_back(next);
      }
    }
  }
  return false;
}

bool bridge(const vector<Edge>& U, Mask target) {
  const Mask start = (Mask(1) << 13) - 1;
  return reachable(U,start,target) || reachable(U,target,start);
}

int popcount(Bits x) {
  return __builtin_popcountll((uint64_t)x) +
         __builtin_popcountll((uint64_t)(x >> 64));
}
int firstBit(Bits x) {
  uint64_t lo = (uint64_t)x;
  return lo ? __builtin_ctzll(lo) : 64 + __builtin_ctzll((uint64_t)(x >> 64));
}

// Exact maximum clique in the complement of the conflict graph, i.e.
// maximum independent set in the conflict graph.
void colorSort(Bits P, const vector<Bits>& adj,
               vector<int>& order, vector<int>& bounds) {
  int color = 0;
  while (P) {
    ++color;
    Bits Q = P;
    while (Q) {
      int v = firstBit(Q);
      Bits bit = Bits(1) << v;
      order.push_back(v);
      bounds.push_back(color);
      P &= ~bit;
      Q &= ~bit;
      Q &= ~adj[v];
    }
  }
}
void expandClique(Bits P, int size, Bits chosen,
                  const vector<Bits>& adj, int& best, Bits& bestSet) {
  if (!P) {
    if (size > best) { best = size; bestSet = chosen; }
    return;
  }
  vector<int> order, bounds;
  colorSort(P,adj,order,bounds);
  for (int i=(int)order.size()-1; i>=0; --i) {
    if (size + bounds[i] <= best) return;
    int v = order[i];
    Bits bit = Bits(1) << v;
    expandClique(P & adj[v],size+1,chosen|bit,adj,best,bestSet);
    P &= ~bit;
    if (!P) return;
  }
}
int maximumIndependentSet(const vector<Bits>& conflict) {
  const int n = (int)conflict.size();
  const Bits all = (Bits(1) << n) - 1;
  vector<Bits> complement(n);
  for (int i=0;i<n;++i)
    complement[i] = all & ~conflict[i] & ~(Bits(1) << i);
  int best = 0;
  Bits bestSet = 0;
  expandClique(all,0,0,complement,best,bestSet);
  return best;
}

int main() {
  constexpr int k=13, delta=7, nv=15;
  vector<Edge> F{{0,1}};
  for (int u=2;u<14;++u) F.push_back({u,u+1});
  vector<Edge> U=F;
  U.push_back({9,12});
  U.push_back({10,13});
  const Mask common=5887;
  const Mask target=common | (Mask(1)<<13) | (Mask(1)<<14);
  if ((int)U.size()!=k+2 || __builtin_popcountll(target)!=k) return 2;
  if (bridge(U,target)) return 3;

  // Exclude vertices outside the 15-vertex support in a maximal disconnected
  // pair. A fresh outside vertex can attach only to these extCap support
  // vertices; an edge between two outside vertices itself gives an
  // improvement witness, so neither type of edge may occur in that host.
  int extCap=0;
  for (int u=0;u<nv;++u) {
    U.push_back({u,nv});
    if (!bridge(U,target)) ++extCap;
    U.pop_back();
  }
  U.push_back({nv,nv+1});
  const bool outsidePairBridges=bridge(U,target);
  U.pop_back();
  if (extCap!=6 || !outsidePairBridges || extCap>=delta) return 4;

  // Every additional internal edge in a maximal disconnected-pair host must
  // be safe alone (must not create an improvement witness).
  vector<Edge> safe;
  for (int u=0;u<nv;++u) for (int v=u+1;v<nv;++v) {
    Edge e{u,v};
    if (find(U.begin(),U.end(),e)!=U.end()) continue;
    U.push_back(e);
    bool isSafe=!bridge(U,target);
    U.pop_back();
    if (isSafe) safe.push_back(e);
  }
  if (safe.size()!=73) return 5;

  // Two safe edges conflict if their simultaneous addition exposes an
  // improving exchange. A maximal disconnected-pair host's added-edge set
  // must be independent in this conflict graph.
  const int n=(int)safe.size();
  vector<Bits> conflict(n);
  int conflictPairs=0;
  for (int i=0;i<n;++i) for (int j=i+1;j<n;++j) {
    U.push_back(safe[i]);
    U.push_back(safe[j]);
    bool bad=bridge(U,target);
    U.pop_back();
    U.pop_back();
    if (bad) {
      conflict[i] |= Bits(1)<<j;
      conflict[j] |= Bits(1)<<i;
      ++conflictPairs;
    }
  }
  if (conflictPairs!=232) return 6;
  const int alpha=maximumIndependentSet(conflict);
  if (alpha!=31) return 7;

  vector<int> degree(nv);
  for (auto [u,v]:U) { ++degree[u]; ++degree[v]; }
  int deficit=0;
  for (int d:degree) deficit += max(0,delta-d);
  const int required=(deficit+1)/2;
  if (deficit!=75 || required!=38 || alpha>=required) return 8;

  cout << "PASS k=13 delta=7 support=15 outside_cap=6 safe_edges=73 "
       << "conflict_pairs=232 alpha=" << alpha
       << " degree_deficit=" << deficit << " required_edges=" << required << "\n";
}
