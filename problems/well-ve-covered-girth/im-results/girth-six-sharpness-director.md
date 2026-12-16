# Sharp girth-six proper example and the degree-two thread obstruction

Director, 9 December 2026. **New companion theorem, author-level; independent mathematical review and scoped priority pending.** The two original conjectures Q5.5 and Q5.6 have already been counted separately. The lower-bound example below is unconditional and kernel-checked at the finite graph level. Combined with A38's still-unreviewed all-order classification (blob 658fdf0d175dc812892b8f75d7644ac621feff36), it makes the proper girth bound exactly six. No new original-problem count.

## 1. Explicit proper graph

Let H consist of two disjoint seven-cycles. On each choose two vertices at distance two, and join the two pairs by a matching of two edges. More explicitly, on the four degree-three vertices 0,1,2,3 put internally disjoint paths of lengths 2 and 5 between 0 and 1 and between 2 and 3; add edges 0-2 and 1-3. Use distinct internal vertices. The exact edge list is

    (0,4),(4,1),(0,5),(5,6),(6,7),(7,8),(8,1),
    (0,2),(1,3),
    (2,9),(9,3),(2,10),(10,11),(11,12),(12,13),(13,3).

H is connected, simple, has 14 vertices, 16 edges, four degree-three and ten degree-two vertices. Its simple cycles are the two original C7s and the cycles using both joining edges and one of the two paths on either side (lengths 6,9,9,12). Thus its girth is 6.

An isolating set S is a vertex subset such that no edge has both ends outside N[S]. Equivalently for every edge uv, S meets the closed-neighborhood union C_uv=N[u] union N[v]. Inclusion-minimality is equivalent to each selected vertex being the unique intersection of S with at least one such union (a private edge). This follows because removing any single selected vertex must destroy at least one hit, and hitting is monotone. Independence is inherited by subsets, so for an independent S this is exactly minimal independent isolating-set status.

For the literal graph H the exhaustive subset census gives:

| cardinality | all minimal isolating sets | independent minimal isolating sets |
| --- | ---: | ---: |
| 4 | 89 | 67 |
| 5 | 8 | 0 |

All other cardinalities have zero. In particular S4={0,3,6,10} is an independent minimal isolator; S5={2,6,8,9,11} is a nonindependent minimal isolator. Hence H is well-ve-covered but not well-ve-dominated. This is a finite proof of existence, not an extrapolation from sampling.

[Lean certificate](../sims/GirthSixDirector.lean), exact blob 6a6ebd1d9b9616c867a841b1c86748eeba4e7f22: explicit closed-neighborhood and edge masks are checked against the literal edge list, all 16384 subsets are covered by 64 kernel-decided chunks, and the theorem uniform_independent quantifies over every natural mask below 16384. Degrees, exact girth, connectivity and the two witnesses are also checked. Local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), exit zero. Eight named axiom reports: masks_correct, edgeBits_correct, connected, size_four and size_five only propext; uniform_independent only propext, Classical.choice, Quot.sound; degrees and girth_six axiom-free. No sorry or native_decide. The elementary graph-to-mask equivalence above is analytic; the counts are independently computed by the literal Python checker below, not asserted as Lean theorems.

To reproduce the counts with Python 3 (no dependency):
```python
from collections import Counter
E=[(0,4),(4,1),(0,5),(5,6),(6,7),(7,8),(8,1),(0,2),(1,3),
   (2,9),(9,3),(2,10),(10,11),(11,12),(12,13),(13,3)]
N=[1<<i for i in range(14)]
for u,v in E:
    N[u]|=1<<v
    N[v]|=1<<u
C=[N[u]|N[v] for u,v in E]
ordinary, independent = Counter(), Counter()
for s in range(1<<14):
    if all(s&c for c in C) and all(
        any((s&c)==1<<i for c in C) for i in range(14) if s>>i&1):
        ordinary[s.bit_count()]+=1
        if all(not(s>>u&1 and s>>v&1) for u,v in E):
            independent[s.bit_count()]+=1
assert ordinary == {4:89,5:8} and independent == {4:67}
```

## 2. A universal eight-edge thread obstruction

**Lemma.** No finite simple well-ve-covered graph has a simple path v0,v1,...,v8 whose seven interior vertices all have degree two and whose endpoints v0,v8 are nonadjacent. No girth hypothesis is required.

Proof. Compare the independent path patterns P={v0,v4,v8} and Q={v0,v3,v5,v8}. Both isolate every path edge. For P, deleting the middle vertex leaves v3,v4 uncovered and adjacent. For Q, deleting v3 leaves v2,v3 uncovered and deleting v5 leaves v5,v6 uncovered. In either pattern deleting an endpoint leaves that endpoint and its neighboring path vertex uncovered, provided all other selected vertices outside the path are nonadjacent to the endpoints. This last condition is guaranteed by independence. Every displayed interior witness is unaffected by outside vertices because the interiors have degree two.

All vertices outside the path have exactly the same adjacency to P and Q, since only their common endpoints can have outside neighbors. Choose an independent set R outside the path maximal among vertices nonadjacent to the endpoints. Then P union R and Q union R dominate all outside vertices (any outside vertex not selected and not adjacent to an endpoint has a neighbor in R), while the uncovered vertices on the path have no edges to each other or to uncovered outside vertices. They are isolating sets. For any subset R' of R, whether P union R' isolates all edges is exactly equivalent to whether Q union R' does: all path edges and all edges incident to an endpoint are covered independently of R', and every other edge has both ends outside the path and sees identical coverage. Choose an inclusion-minimal R' with this property. Every member of R' is now essential in both full sets; the interior and endpoint witness edges above prove all path selections essential as well. We obtain minimal independent isolators of respective sizes |R'|+3 and |R'|+4, contradiction. QED.

Corollary for connected minimum-degree-two graphs other than cycles: suppress all degree-two vertices to the connected multigraph on the b degree-at-least-three vertices, with edge lengths equal to thread lengths (loops allowed, counted twice in degree). Every open thread has length at most seven, except that length eight is possible under this lemma only when a parallel length-one thread joins its endpoints. Indeed an open length >=9 contains the forbidden eight-edge segment beginning at its first branch vertex; length eight itself is forbidden unless endpoints adjacent. Every loop thread has length at most nine: if length >=10 the first eight edges end at a degree-two vertex not adjacent to the starting branch vertex. Thus for cyclomatic rank r=|E|-|V|+1, the core has b+r-1 edges and b<=2r-2, by the degree sum. This is an all-order finite reduction for fixed r, not a heuristic order cutoff.

## 3. Complete low-rank girth-six census

For r<=3 the reduction leaves b<=4 and at most six core edges. The literal C++17 program [girth6_rank_director.cpp](../sims/girth6_rank_director.cpp), exact blob 3acc282f9d2c92cf3808780051209ea493e55fa1, enumerates every nondecreasing multiset of core edges (including loops), rejects disconnected cores or degree below three, and keeps one unweighted core representative under all vertex permutations. It enumerates all length assignments on that representative, nondecreasing within parallel classes, with the bounds just proved; duplicates from weighted automorphisms remain and are counted as assignments, not graph isomorphism classes. Loops have length>=3 and no pair of parallel open threads both has length one; the parallel-pair girth constraint safely prunes sums below six. Expanded interiors are distinct, and the bitmask representation is safe since n<=4+6*8=52<64. Exact girth is the minimum over breadth-first trees and non-tree edges of d(u)+d(v)+1: each such value bounds an actual cycle length from above, and BFS rooted on a shortest cycle achieves its length. Bipartite graphs are omitted from the isolator test because the primary source's girth-six equality characterization makes C6 the only bipartite well-ve-covered graph of minimum degree two at girth six; C6 is well-ve-dominated (this also follows by checking its 64 subsets).

The isolator test is an exact transversal enumeration. Remove duplicate constraints and supersets of another constraint, preserving all transversals and their minimality. At each node selected S, forbidden F, reject if any selected vertex has lost every private constraint (adding more vertices can never restore one). Choose an uncovered constraint and branch on each allowed vertex in it, excluding previously tried choices in later branches, so each eventual minimal transversal is reached exactly once; in the independent search also exclude neighbors of each selection. Reject an empty allowed constraint. At a leaf with all constraints hit, the private criterion gives inclusion-minimality. Stop when two sizes differ; for the independent search, a uniform result therefore entails full enumeration. Run again without the independence restriction to test properness. This proves completeness of each decision, not just soundness of the positive graph.

Reproduction: g++ -O3 -std=c++17 girth6_rank_director.cpp -o /tmp/g6 && /tmp/g6. Actual local output:

| r | b | cores | length assignments | girth-six | bipartite | nonbipartite well-ve-covered | proper |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 2 | 1 | 1 | 28 | 4 | 2 | 0 | 0 |
| 2 | 2 | 2 | 398 | 62 | 28 | 1 | 0 |
| 3 | 1 | 1 | 84 | 10 | 3 | 0 | 0 |
| 3 | 2 | 4 | 2994 | 471 | 116 | 0 | 0 |
| 3 | 3 | 5 | 38983 | 6322 | 1466 | 0 | 0 |
| 3 | 4 | 5 | 371665 | 50066 | 11506 | 7 | 1 |

The eight nonbipartite well-ve-covered assignments are the theta graph with path lengths 2,4,5 (order 10, all minimal isolators size three); the six placements of one length-three edge on a K4 subdivision whose other five edges have length two (order 11, all minimal isolators size three); and H above. The latter is the only proper assignment and thus the unique proper graph up to isomorphism in cyclomatic rank <=3 and girth exactly six, under connectedness and minimum degree two. Rank one is a cycle, so no missing nonbipartite case at girth six. The C++ census is not fully Lean-formalized; H itself is independently certified by the exhaustive literal Lean and Python checks.

## 4. Research disposition

The source [Büyükçolak–Kuenzel, arXiv:2612.08962v1](https://arxiv.org/abs/2612.08962v1), submitted 5 December 2026 and announced 8 December, gives the proper girth bound <=8 in Corollary 5.3 (indexed full source p.18) and the bipartite C6 equality classification. Its two stated conjectures concern exclusion at 8 and 7, already verified internally. This explicit lower-bound graph and the all-order thread lemma are new repository companion results; no separate original count, no claim of external peer review or exhaustive novelty. Source abstract and indexed text were inspected; direct source PDF was inaccessible. A38's classification still needs independent mathematical review before the global sharp upper bound is accepted. Next: determine the exact minimum order of a proper girth-six graph over *all* ranks, or develop a structural characterization of the girth-six class; do not repeat the finite r<=3 census unless independently auditing its correctness.
