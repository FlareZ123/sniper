# The forbidden graph P4 plus one isolated vertex

**Status:** Open; one structural necessary condition and an exact finite computational census. No nonexistence theorem is claimed.

## Exact target

Let \(H=P_4\mathbin{\dot\cup}K_1\), the disjoint union of a four-vertex path and one isolated vertex. A finite graph \(G\) is \(H\)-induced-saturated when it is induced-\(H\)-free and toggling every unordered vertex pair (adding a nonedge or deleting an edge) creates an induced copy of \(H\).

This is a distinct candidate forbidden graph for Bonamy–Groenland–Johnston–Morrison–Scott Problem 8.1. The source paper identifies \(P_4\) itself as a graph with no finite induced-saturated host, but that result does not automatically transfer to \(P_4\dot\cup K_1\).

## Structural reduction: no isolated host vertex

**Proposition.** If \(G\) is a finite \((P_4\dot\cup K_1)\)-induced-saturated graph, then \(G\) has no isolated vertex.

**Proof.** Suppose \(x\in V(G)\) is isolated. Since \(G\) is \((P_4\dot\cup K_1)\)-free, \(G-x\) is \(P_4\)-free: any induced \(P_4\) in \(G-x\), together with \(x\), would induce \(P_4\dot\cup K_1\) in \(G\).

Fix any unordered pair \(uv\subseteq V(G-x)\). Toggle \(uv\) in \(G\). By induced saturation, the toggled graph contains an induced copy of \(P_4\dot\cup K_1\). Its four-vertex path cannot use \(x\), because \(x\) remains isolated and every vertex of a path has positive degree within the path. Thus that path lies entirely in the toggled graph \((G-x)\pm uv\). This holds for every pair \(uv\), regardless of whether the isolated component of the copy uses \(x\). Therefore \(G-x\) is \(P_4\)-free and every single edge toggle creates an induced \(P_4\): it is a finite \(P_4\)-induced-saturated graph. Martin and Smith proved that no such finite graph exists, a contradiction. \(\square\)

This rules out isolated vertices in every host.


## Additional minimal-host restriction: no universal vertex

If any finite \(H\)-induced-saturated host exists, choose one of minimum order. Such a host has no universal vertex. Indeed, if \(x\) were universal, then after toggling any pair \(uv\) outside \(x\), the required induced copy of \(H=P_4\dot\cup K_1\) cannot use \(x\): within a five-vertex copy, \(x\) would have degree four, whereas \(\Delta(H)=2\). Hence every toggle of a pair in \(G-x\) creates \(H\) inside \(G-x\), while \(G-x\) is itself \(H\)-free. This contradicts the minimum order of \(G\). Thus a minimum-order host, if one exists, has all degrees in \([1,n-2]\). This does not exclude such a host.

## Exact finite census

The accompanying C++ program enumerates every labeled graph on \(n\in\{5,6,7\}\) vertices. It tests all five-vertex subsets for an induced \(P_4\dot\cup K_1\), then, for each \(H\)-free graph and each unordered pair, checks all five-sets containing the toggled pair. This restriction is exact: any newly created copy must contain the toggled pair, since the starting graph is \(H\)-free.

| n | Labeled graphs | H-free graphs | H-induced-saturated graphs |
|---:|---:|---:|---:|
| 5 | 1,024 | 964 | 0 |
| 6 | 32,768 | 25,376 | 0 |
| 7 | 2,097,152 | 1,112,480 | 0 |

These are exhaustive finite computations, not a proof for arbitrary order. The Python regression recompiles the C++ source with warnings as errors and checks all three exact totals. A second, deliberately naive Python implementation that checks every five-set after every toggle independently reproduces the n=5 and n=6 totals.

## Next proof obligations

1. Determine whether any finite \((P_4\dot\cup K_1)\)-induced-saturated host exists for \(n\ge8\); do not extrapolate from the census.
2. If seeking nonexistence, derive a structural obstruction beyond the no-isolate lemma, with all edge-deletion and nonedge-addition witness types covered.
3. Search current induced-saturation literature for this exact graph and close relatives before asserting novelty.
4. If a host is found, provide a complete all-pairs witness certificate and verify it independently.

## Classification

This note records a candidate direction and exact finite evidence only. It is not a complete solution or an internally verified complete solution, and it does not change the original Problem 8.1 solution count.
