# Both bad-neighbor sets: completion of the one-common pure-five-ear reduction

Agent 20, 2026-12-15. **Author-level conditional all-order structural theorem; independent graph-level review pending.** This completes the exactly-one-common-neighbor single-five-ear lane, using the arbitrary-anchor charge and leaf-pair reserve of [the unsaturated-deletion proof](single-five-one-common-unsat-agent20.md). It is not a solution of the original saturation function.

## Theorem

Use all the hypotheses of the companion manuscript, including the 2-connected core, leaf restrictions, one maximal pure five-ear P=x-p1-p2-p3-p4-y, no second pure five-ear, no adjacent pure four-ear, pairwise disjoint four-ear endpoint pairs avoiding x,y, and exactly one common neighbor a of x,y. Let H=G minus the four ear interiors. Define

    Xbad = {w in N_H(x) : H has no simple four-path y-w};
    Ybad = {z in N_H(y) : H has no simple four-path x-z}.

If both sets are nonempty, then D(G)=3e(G)-4n(G)+3 >= 2. This theorem does **not** assume H saturated.

Consequently any such G with D<=1 has H saturated and at least one bad set empty. Deleting the pure five-ear interiors and adding a leaf to the appropriate opposite endpoint preserves D, preserves C6-saturation and decreases the cycle rank by one. Thus under the stated kernel restrictions there is no exactly-one-common-neighbor pure five-ear in a minimum-rank counterexample with rank >=6.

## 1. Root coverage

Fix any w in Xbad and z in Ybad. They are retained core vertices: x,y cannot have attached leaves. Each is either a or private to its own endpoint; if w=z, it is a. In fact A145's three-path observation gives that every outside three-path xy contains both selected bad vertices (otherwise append the corresponding endpoint edge to create the forbidden four-path). The enumeration below deliberately does not rely on that extra restriction.

As before, start from the union of x-a-y, a four-path xy containing a, and a three-path xy, with every overlap represented. Label x,y,a by 0,1,2. Add x-w and y-z, allowing the selected vertex to be any existing label except x,y or a fresh label. Impose the two forbidden simple paths P4(y,w) and P4(x,z), in addition to C6-freeness, xy nonedge, and unique common neighbor. For each private selected neighbor, the ear obligation requires a four-path to its own endpoint (P4(x,w) or P4(y,z), respectively), so add one such path with all possible overlaps. This gives a known subgraph S whose union with P has minimum degree at least two, even if a selected neighbor was initially new. The inherited forbidden tests are necessary for every completion. There are exactly 26 distinct labeled root states, counting the two fixed forbidden-path marks as part of the state.

No assumption about the existence or absence of a five-path xy is made here; no saturation witness in H beyond the ear obligations is needed.

## 2. Exact leaf feasibility and finite closure

Apply the companion manuscript's arbitrary-anchor nonnegative exterior charge lemma and its leaf-pair reserve, which did not use H nonsaturated. Here the forbidden paths are precisely the two marked four-paths, instead of the xy five-path. The budget b=1-d0+|L| and the small-budget reserve are identical.

We use a stronger, exact single-path feasibility test for individual leaf-support conditions and leaf-pair three-path compatibility. For a required k-path between known vertices, enumerate every overlap of its k-1 internal vertices with the anchor. Each label is either an unused old label or the next fresh label. Reject a union iff it has an inherited forbidden pattern (the marked four-paths, xy edge, extra common neighbor, or C6). If none of these extensions is allowed, the path cannot occur in an actual completion. A single individually allowed path does not assert joint realizability; accepting such a candidate leaf set is still a relaxation. For b<=2 apply the same singleton-AA or one two-port reserve test, including the two forbidden four-paths in exterior two-path admissibility.

At each surviving state, branch on one missing ear obligation, or when all four obligations hold but one endpoint has only one known core neighbor in H, on a private neighbor and its forced four-path. These are exactly the completeness-preserving branch rules proved in the companion manuscript. Every child has strictly larger (order,edge count) in lexicographic order; no labeled state is silently discarded except by an explicit exclusion or because it has already been processed. The forbidden marks persist in each descendant.

The [standalone checker](../sims/five_one_bad20.py) imports only graph primitives and ear obligations from [five_one_anchor20.py](../sims/five_one_anchor20.py); it uses no external packages and no isomorphism deduplication. Exact labeled local run:

| item | count |
|---|---:|
| initial roots | 26 |
| distinct states | 1224 |
| coarse exclusions | 192 |
| leaf-reserve exclusions | 646 |
| nonempty expansions | 378 |
| empty expansions | 8 |
| repeated queue entries | 210 |
| maximum anchor order | 17 |
| unresolved terminals | 0 |

This proves closure of the finite mandatory-path DAG. In particular no restriction on the full graph's order, cycle rank, or exterior complexity is needed. The companion unsaturated-deletion search closes a further 26 initial labeled roots and 882 states. Both exact Python replays passed; kernel checking of the finite certificates is a distinct verification obligation.

## 3. Rank-reducing surgery

If D<=1, the companion theorem implies H is saturated. The present theorem implies one bad set is empty. If Xbad is empty, every retained vertex different from y has a four-path from y: this is forced by the p4 obligation unless it is adjacent to x, in which case Xbad empty supplies it. The remaining endpoint x has a four-path to y by the standard ear obligation. Add one pendant leaf at y. This is C6-free, and each new nonedge involving the leaf has a five-path by its first edge followed by the required four-path. All old nonedges are saturated in H. Reflect if Ybad is empty. H is connected since the outside x-a-y path reconnects any route formerly using P. The surgery removes four vertices and five edges and adds one vertex and one edge. Thus n'=n-3, e'=e-4, D'=D and c'=c-1. A minimum-rank counterexample among ranks >=5 (currently known to have rank >=9 by the prior census) cannot have this reduction. The reduced graph need not obey the original auxiliary kernel assumptions, because minimality is over all saturated graphs of rank >=5.

Together with the existing A113 three-common/dense-anchor exclusion and A61's author-level two-common exclusion in #5989, this closes the single-five-ear frontier at author level, conditional on the cited upstream restrictions and independent review. The remaining unanchored sectors involve nonadjacent four-ears and short-chain kernels. No original-problem count change or external priority claim.
