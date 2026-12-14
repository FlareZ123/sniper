#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <unordered_map>
using namespace std;

struct Signature {
  int alpha, kernel, difference, coreResidual, coronaResidual;
  bool operator==(const Signature& o) const {
    return alpha == o.alpha && kernel == o.kernel && difference == o.difference &&
      coreResidual == o.coreResidual && coronaResidual == o.coronaResidual;
  }
};
struct SignatureHash {
  size_t operator()(const Signature& s) const {
    return (((((size_t)s.alpha * 8 + s.kernel) * 8 + s.difference) * 8 +
      s.coreResidual) * 8 + s.coronaResidual);
  }
};

int main() {
  constexpr int n = 7, subsetCount = 1 << n, graphCount = 1 << 21;
  array<uint32_t, subsetCount> inducedEdges{};
  int edgeIndex[7][7]{}, nextEdge = 0;
  for (int i = 0; i < n; ++i)
    for (int j = i + 1; j < n; ++j) edgeIndex[i][j] = nextEdge++;

  for (int s = 0; s < subsetCount; ++s) {
    uint32_t mask = 0;
    for (int i = 0; i < n; ++i) if (s >> i & 1)
      for (int j = i + 1; j < n; ++j) if (s >> j & 1)
        mask |= 1u << edgeIndex[i][j];
    inducedEdges[s] = mask;
  }

  array<int, subsetCount> popcount{};
  for (int s = 0; s < subsetCount; ++s)
    popcount[s] = __builtin_popcount(static_cast<unsigned>(s));

  long long violations = 0, connectedGraphs = 0, connectedObstructions = 0;
  unordered_map<Signature, bool, SignatureHash> signatures;

  for (uint32_t graph = 0; graph < static_cast<uint32_t>(graphCount); ++graph) {
    array<uint8_t, n> adjacency{};
    int bit = 0;
    for (int i = 0; i < n; ++i)
      for (int j = i + 1; j < n; ++j, ++bit) if (graph >> bit & 1) {
        adjacency[i] |= 1u << j;
        adjacency[j] |= 1u << i;
      }

    array<uint8_t, subsetCount> neighborhood{};
    array<int8_t, subsetCount> independentDifference{};
    int alpha = -1, independentMaxDifference = -100, allSetMaxDifference = -100;
    for (int s = 1; s < subsetCount; ++s) {
      const int v = __builtin_ctz(static_cast<unsigned>(s));
      neighborhood[s] = neighborhood[s & (s - 1)] | adjacency[v];
    }

    for (int s = 0; s < subsetCount; ++s) {
      const int delta = popcount[s] -
        __builtin_popcount(static_cast<unsigned>(neighborhood[s]));
      allSetMaxDifference = max(allSetMaxDifference, delta);
      if (graph & inducedEdges[s]) {
        independentDifference[s] = -100;
        continue;
      }
      independentDifference[s] = static_cast<int8_t>(delta);
      alpha = max(alpha, popcount[s]);
      independentMaxDifference = max(independentMaxDifference, delta);
    }

    // Independently check Zhang's all-set/independent-set maximum equality.
    if (independentMaxDifference != allSetMaxDifference) {
      if (violations < 10)
        printf("D_MISMATCH graph=%u independent=%d all=%d\n",
          graph, independentMaxDifference, allSetMaxDifference);
      ++violations;
    }
    const int d = allSetMaxDifference;

    int kernelMask = subsetCount - 1, coreMask = subsetCount - 1, coronaMask = 0;
    for (int s = 0; s < subsetCount; ++s) {
      if (independentDifference[s] == d) kernelMask &= s;
      if (independentDifference[s] != -100 && popcount[s] == alpha) {
        coreMask &= s;
        coronaMask |= s;
      }
    }

    const int k = popcount[kernelMask], a = alpha - k;
    const int r = n - 2 * k + d;
    const int b = popcount[coreMask] - k, c = popcount[coronaMask] - k;

    bool valid = 0 <= k && k <= alpha &&
      ((k == 0 && d == 0) || (1 <= d && d <= k)) && r >= 2 * a;
    if (a == 0) valid = valid && r == 0 && b == 0 && c == 0;
    else if (a == 1) valid = valid && r >= 2 && b == 0 && c == r;
    else valid = valid && 0 <= b && b <= a && a <= c && b + c <= r &&
      ((b == a && c == a) || (b < a && 2 * a <= b + c));

    if (!valid) {
      if (violations < 10)
        printf("SPECTRUM_MISMATCH graph=%u alpha=%d d=%d k=%d a=%d r=%d b=%d c=%d\n",
          graph, alpha, d, k, a, r, b, c);
      ++violations;
    }

    // Bitset flood fill; all graphs are on the same seven labelled vertices.
    uint8_t seen = 1;
    for (int iteration = 0; iteration < n; ++iteration) {
      const uint8_t old = seen;
      for (int v = 0; v < n; ++v) if (seen >> v & 1) seen |= adjacency[v];
      if (seen == old) break;
    }
    const bool connected = seen == static_cast<uint8_t>(subsetCount - 1);
    Signature signature{alpha, k, d, b, c};
    if (!signatures.count(signature)) signatures[signature] = false;
    if (connected) {
      ++connectedGraphs;
      signatures[signature] = true;
      if (k == d && d > 0 && n > 1) ++connectedObstructions;
    }
  }

  long long nonexceptionWithoutConnectedWitness = 0;
  for (const auto& [signature, hasConnectedWitness] : signatures)
    if (!hasConnectedWitness &&
        !(signature.kernel == signature.difference && signature.difference > 0 && n > 1))
      ++nonexceptionWithoutConnectedWitness;

  printf("n=7 graphs=%d signatures=%zu violations=%lld connected=%lld "
         "connected_obstruction_seen=%lld "
         "nonexception_signatures_without_connected_witness=%lld\n",
    graphCount, signatures.size(), violations, connectedGraphs, connectedObstructions,
    nonexceptionWithoutConnectedWitness);
  return violations || connectedObstructions || nonexceptionWithoutConnectedWitness ? 1 : 0;
}
