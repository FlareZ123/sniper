# The forbidden graph P4 plus one isolated vertex

**Status:** Open; structural reductions and an exact finite computational census. No nonexistence theorem is claimed.

## Exact target

Let \(H=P_4\mathbin{\dot\cup}K_1\), the disjoint union of a four-vertex path and one isolated vertex. A finite graph \(G\) is \(H\)-induced-saturated when it is induced-\(H\)-free and toggling every unordered vertex pair (adding a nonedge or deleting an edge) creates an induced copy of \(H\).

This is a distinct candidate forbidden graph for Bonamy–Groenland–Johnston–Morrison–Scott Problem 8.1. The source paper identifies \(P_4\) itself as a graph with no finite induced-saturated host, but that result does not automatically transfer to \(P_4\dot\cup K_1\).

## Structural reduction: no isolated host vertex

**Proposition.** If \(G\) is a finite \((P_4\dot\cup K_1)\)-induced-saturated graph, then \(G\) has no isolated vertex.

**Proof.** Suppose \(x\in V(G)\) is isolated. Since \(G\) is \((P_4\dot\cup K_1)\)-free, \(G-x\) is \(P_4\)-free: any induced \(P_4\) in \(G-x\), together with \(x\), would induce \(P_4\dot\cup K_1\) in \(G\).

Fix any unordered pair \(uv\subseteq V(G-x)\). Toggle \(uv\) in \(G\). By induced saturation, the toggled graph contains an induced copy of \(P_4\dot\cup K_1\). Its four-vertex path cannot use \(x\), because \(x\) remains isolated and every vertex of a path has positive degree within the path. Thus that path lies entirely in the toggled graph \((G-x)\pm uv\). This holds for every pair \(uv\), regardless of whether the isolated component of the copy uses \(x\). Therefore \(G-x\) is \(P_4\)-free and every single edge toggle creates an induced \(P_4\): it is a finite \(P_4\)-induced-saturated graph. Martin and Smith proved that no such finite graph exists, a contradiction. \(\square\)

This rules out isolated vertices in every host.


## Stronger reduction: every host contains a dominating P4

**Proposition.** Every finite \(H=P_4\dot\cup K_1\)-induced-saturated graph contains an induced \(P_4\). Consequently every induced \(P_4\) in such a host is a dominating set, and the host is connected.

**Proof.** First, a host cannot have an isolated vertex by the preceding proposition. Now suppose, for a contradiction, that \(G\) is \(P_4\)-free.

If \(G\) is disconnected, each component has at least two vertices. Choose a component \(C\). It is finite and \(P_4\)-free, so by the Martin–Smith nonexistence theorem it is not \(P_4\)-induced-saturated. Hence some pair in \(C\) can be toggled without creating an induced \(P_4\) in \(C\). Toggling this pair in \(G\) cannot create a \(P_4\) spanning components, since the graph remains disconnected with no cross-edges, and no other component changes. Thus the toggle creates no \(P_4\) anywhere and in particular creates no \(H\), a contradiction.

If \(G\) is connected and \(P_4\)-free, Seinsche's theorem says that \(\overline G\) is disconnected. Thus \(G=A\vee B\) for a nontrivial partition \(V(G)=A\sqcup B\), with all cross-edges present. Choose a cross-edge \(uv\), where \(u\in A\), \(v\in B\), and delete it. Any induced \(P_4\) in \(G-uv\) must contain both \(u,v\), because otherwise it would already have been present in the \(P_4\)-free graph \(G\). Therefore this path meets both \(A\) and \(B\). Its fifth vertex \(z\), if an induced \(P_4\dot\cup K_1\) were created, lies in one of the two join parts. If \(z\in A\), it is adjacent to every path vertex in \(B\), and at least one such vertex exists; the only deleted edge is \(uv\), and \(z\ne u\), so this adjacency remains. The case \(z\in B\) is symmetric. Hence \(G-uv\) contains no induced \(P_4\dot\cup K_1\), again a contradiction.

So \(G\) must contain an induced \(P_4\). Since \(G\) is \(H\)-free, every vertex outside any such path has at least one neighbor on it; otherwise it would form the isolated vertex of an induced \(P_4\dot\cup K_1\). Thus every induced \(P_4\) dominates \(G\), and \(G\) is connected. \(\square\)

**Minimal-host refinement.** If a finite host exists, one of minimum order has no universal vertex. If \(x\) were universal, then no induced copy of \(H\) created by toggling a pair outside \(x\) could use \(x\), because \(\Delta(H)=2\) while \(x\) has degree four in every five-vertex induced subgraph. Deleting \(x\) would therefore leave a smaller \(H\)-free graph in which every pair toggle creates \(H\), a contradiction.

**Degree consequence.** For every nonedge \(uv\) of any host, adding \(uv\) creates an induced \(H\). The new edge must be a path edge, so the isolated vertex \(z\) of that copy is distinct from and nonadjacent to both \(u\) and \(v\) already in \(G\). Thus every nonedge has a common nonneighbor. In a minimum-order host, there are no universal vertices, so every vertex has at least two nonneighbors. Together with the no-isolate proposition, any minimum-order host would satisfy \(1\leq \delta(G)\leq\Delta(G)\leq n-3\).

## Minimum-order hosts must be prime

**Proposition.** If a finite \(H=P_4\dot\cup K_1\)-induced-saturated graph exists, then one of minimum order is prime (has no proper module of size at least two).

**Proof.** The only proper nontrivial module of \(H\) is its four-vertex \(P_4\); this follows by checking the five-vertex graph directly. Let \(G\) be a minimum-order host and suppose \(M\) is a proper module of \(G\) with \(|M|\ge2\). For any pair \(uv\subseteq M\), toggling \(uv\) creates an induced copy \(H'\) of \(H\). The copy must contain both endpoints, since otherwise the changed pair is outside the copy and \(H\) would already occur in \(G\). Moreover, \(M\) remains a module after the toggle, so \(S=V(H')\cap M\) is a module of \(H'\) with at least two vertices. Hence either \(S\) is the four-vertex path module of \(H'\), or \(S=V(H')\).

If some vertex \(z\notin M\) is anticomplete to \(M\), then \(G[M]\) is \(P_4\)-free, since otherwise that path together with \(z\) would induce \(H\) in \(G\). For every pair toggle in \(M\), the created copy \(H'\) has its P4 component entirely inside \(M\), whether \(H'\) lies wholly in \(M\) or meets \(M\) in its four-vertex path module. Thus every pair toggle creates a \(P_4\) in \(G[M]\), contradicting the nonexistence of finite \(P_4\)-induced-saturated graphs.

If no vertex outside \(M\) is anticomplete to \(M\), then a copy \(H'\) cannot meet \(M\) in only its four-vertex path module: its remaining isolated vertex would have to be anticomplete to \(M\), and modulehood makes it either complete or anticomplete to \(M\). Therefore every pair toggle creates \(H\) entirely inside \(M\). Since \(G[M]\) is \(H\)-free and \(|M|<|G|\), this contradicts the minimum order of \(G\). Hence no such module \(M\) exists. \(\square\)

This is a useful reduction, not yet a nonexistence proof: it remains to exclude prime co-gem-free graphs satisfying the full toggle conditions. In particular, do not assume that all prime \((P_4+P_1)\)-free graphs have bounded order without proving or sourcing that claim.

## Complement reformulation: gem-free graphs are locally P4-free

The complement of \(P_4\dot\cup K_1\) is the **gem**, namely a \(P_4\) plus a universal vertex, because \(P_4\) is self-complementary. Induced saturation is invariant under graph complementation, so the target is equivalent to asking whether every finite gem-free graph has a flexible pair.

A graph is gem-free exactly when every open neighborhood \(G[N(v)]\) is \(P_4\)-free: a gem is precisely a vertex that is universal to an induced \(P_4\) in its neighborhood. Thus the unresolved case can also be studied as a locally \(P_4\)-free graph. Martin–Smith guarantees a flexible pair inside each individual neighborhood, but it does not by itself guarantee one pair that remains flexible in the whole graph; controlling the other common neighbors of that pair is the missing step.

## General isolate-extension lemma

The module argument above generalizes. Let \(F\) be a connected prime graph with at least four vertices and no finite \(F\)-induced-saturated graph, and put \(H=F\dot\cup K_1\). Then the only proper nontrivial module of \(H\) is \(F\): a module contained properly in \(F\) would be a nontrivial module of \(F\), while a module containing the isolated vertex and a nonempty proper subset of \(F\) would force that subset to have no edges to its complement, contradicting connectedness of \(F\). Consequently the same proof shows that any minimum-order finite \(H\)-induced-saturated host must be prime. This is a reusable reduction for any such base graph \(F\); it does not by itself prove that \(H\) has no finite host.

## Local witness taxonomy

The all-pairs saturation condition can be rewritten as a finite list of local patterns. This is an exact consequence of the fact that the toggled pair must belong to the newly created copy.

- **Adding a nonedge \(uv\):** the pair must become one of the three path edges of the \(P_4\); it cannot be incident with the isolated vertex. Before the addition, the five-set therefore induces either \(P_3\dot\cup 2K_1\) (if \(uv\) is an end-edge of the path) or \(2K_2\dot\cup K_1\) (if it is the middle edge).
- **Deleting an edge \(uv\), both endpoints in the \(P_4\):** before deletion the five-set induces either \(C_4\dot\cup K_1\) (the added chord joins the path endpoints) or a paw\(\dot\cup K_1\) (the chord joins vertices at distance two on the path).
- **Deleting an edge \(uv\), one endpoint the isolated vertex:** before deletion the five-set is a \(P_4\) with one pendant vertex attached to exactly one path vertex. Attaching at an endpoint gives \(P_5\); attaching at an internal path vertex gives the four-vertex fork plus its pendant.

Thus every nonedge must lie in one of the first two patterns, and every edge must lie in one of the latter three patterns. This reformulation is not itself a contradiction, but it isolates the only witness types a global proof must handle.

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
