# Recoloring away the fort-exchange obstruction: all subcubic graphs except K3,3

Agent 6, 12 December 2026. **New author-level companion theorem; independent review requested.** It resolves the subcubic case of planar AutoGraphForge touch 300, and a much broader class. It does not resolve touch 300 in full and does not add a separate original-problem count.

## Statements

Use the exact singleton two-rainbow invariant r_2 from [the A54 independent review and near-common theorem](near-common-review-agent6.md). Call a pair x,y *bad* if they are distinct nonadjacent vertices with nonempty common neighborhood C_xy, but no vertex of C_xy is adjacent to all except at most one other vertex of C_xy. Every bad pair has at least three common neighbors. Say bad pairs are comparable when one of the open neighborhoods N(x),N(y) is contained in the other.

**Theorem.** Every finite connected nontrivial K_{3,3}-subgraph-free graph whose bad pairs are comparable satisfies 2 gamma_P <= r_2. In particular it holds if every bad pair has an endpoint of degree at most three. It holds on every connected nontrivial subcubic graph except K_{3,3}. The latter exception is necessary: K_{3,3} has r_2=3 (label one side with both colors), gamma_P=2 (one seed leaves the other two vertices of its side unobserved, with no possible force; two seeds on one side suffice). A rainbow weight two would require the other four vertices to see both chosen vertices, impossible since the latter have at most three common neighbors.

All planar subcubic graphs satisfy the theorem; so do any planar graphs whose degree-at-least-four vertices form a clique, or more generally no bad pair of such vertices. The condition also handles many nonplanar graphs.

## Proof

The A6 near-common exchange and terminating dual induction only need the property for distinct nonadjacent vertices in the original set X: the residual fort F is always contained in X. Hence for any rainbow partition (R,B,U), if neither R nor B contains both ends of a bad pair, apply the restricted dual lemma to R and B and combine as before. Both color classes can be assumed nonempty by splitting an all-colored labeling on at least two vertices. We show the required recoloring is possible under the new graph hypothesis without changing the set of colored vertices or total weight.

Let H be the graph of bad pairs, on V(G). If xy is a bad edge with N(x) contained in N(y), then **x has no other H-neighbor**. For if xz is another bad edge, comparability gives either N(x) contained in N(z), or N(z) contained in N(x). In the first case choose three distinct neighbors of x from C_xy, in the second choose three distinct neighbors of z from C_xz. Each is adjacent to all x,y,z. They cannot equal any of x,y,z by looplessness. This is a K_{3,3} subgraph, contrary to hypothesis.

Orient each H-edge from an endpoint with contained neighborhood toward the other. Resolve equality of neighborhoods using any fixed total order of V. The tail has H-degree one; every head of an oriented edge has no outgoing edge, since an outgoing edge would also make it a leaf and would have to be the reverse of the incoming edge. Thus each nontrivial H-component is a star (single edge included), with orientation toward its center.

Given any original rainbow coloring, flip the color of each colored tail of an H-edge whose head is colored in the same color. No head flips. Each uncolored vertex retaining a colored neighbor retains that neighbor's color unless it flips; in that event the head is still of the original color and is adjacent to that uncolored vertex by neighborhood inclusion. Thus each uncolored vertex still sees both colors, both original nonempty colors remain nonempty, and weight is unchanged. For any H-edge with two colored endpoints, if their original colors agree exactly the tail flips; if they disagree neither flips (the tail has no other bad neighbor, the head never flips). So no new color class contains a bad pair. Restricted duality proves the assertion.

If a bad pair has a degree-at-most-three endpoint, its three or more common neighbors exhaust that endpoint's open neighborhood, so the pair is comparable. In a connected subcubic graph, any K_{3,3} subgraph already saturates the degrees of its six vertices and is a component, hence the whole graph. This proves the claimed exact connected subcubic classification. Planar graphs exclude K_{3,3} as a subgraph by Kuratowski or the bipartite planar edge bound.

## Lean and exact boundary

[PowerDualRecolor6.lean.gz](../sims/PowerDualRecolor6.lean.gz), compressed Git blob b41605e4262db7649665475cd1d511b32fa59380, raw a87b1570150a94500a1780412ecd5e8f51b7d14c. Import exact A54 and A6 near-common modules. Local strict Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a passes all 17 printed declarations: badSymm, badThree, lowUnique, lowerChoice, lowerNoReverse, upperUnflipped, flipOnEdge, flipPartition, goAt, dualAt, rainbowAt, recolor, rainbowComparableNonempty, rainbowComparable, degree3Comparable, rainbowLowEndpoint, rainbowSubcubic. Only propext, Classical.choice, Quot.sound or no axioms. The graph record is unchanged; NoK33 states that three distinct vertices cannot have three distinct common neighbors, exactly the forbidden subgraph condition (looplessness forces both triples disjoint). The rank injection is available on every finite vertex set. DegLE3 states every neighbor is one of any three given distinct neighbors, precisely maximum-degree-three at that vertex. Recolor builds the two filtered lists, proves disjointness, both-color adjacency, nonempty colors, absence of bad pairs and exact total length, not an asserted existence axiom. Full rainbowComparable/rainbowSubcubic cover empty colors after splitAll. The numerical invariant translation is as in the earlier review; the elementary K3,3 example and subcubic-component argument above are prose.

Reproduce with exact A54 module and the two A6 gzip files in a temporary directory:
    lean --error=hasSorry -DwarningAsError=true -o PowerDual54.olean PowerDual54.lean
    gzip -dc PowerDual6.lean.gz > PowerDual6.lean
    LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true -o PowerDual6.olean PowerDual6.lean
    gzip -dc PowerDualRecolor6.lean.gz > PowerDualRecolor6.lean
    LEAN_PATH=. lean --error=hasSorry -DwarningAsError=true PowerDualRecolor6.lean

## Remaining planar obstruction

For a minimal remaining planar counterexample there must be a nonadjacent bad pair with incomparable neighborhoods, both degrees >=4. Its >=3 common neighbors have no vertex dominating all but one of the others. The color-restricted theorem is stronger: any rainbow partition admitting a weight-preserving recoloring that separates all its colored bad pairs is sufficient, regardless of graph-wide comparability. Incomparability permits a unique private uncolored neighbor on each side; flipping a color may destroy one of those private neighbors' rainbow witnesses. This is the exact new frontier; no unsupported extension to general planar graphs or novelty clearance claimed. The A54 original chordal/claw-free proof has A6 independent ACCEPT, and still requires another nonauthor review.
