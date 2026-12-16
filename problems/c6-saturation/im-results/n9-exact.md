# Exact order-nine C6-saturation: finite lower-bound certificate

**Claim.** sat(9,C6)=12.

## Upper bound

Lan–Shi–Wang–Zhang, Theorem 1.5(a), use a nine-vertex graph H with twelve edges as the base of their construction. At t=3 and ε=0 their graph G_t^ε is exactly H, and the proof explicitly states that H is C6-saturated. Hence sat(9,C6)≤12.

## Lower bound

Suppose G is C6-saturated on nine vertices and has at most eleven edges.

First, G is connected. If G had two components, choose u and v in distinct components. Adding uv cannot create a cycle, contradicting saturation.

Choose a spanning tree T of G. It has eight edges, so G is T plus c additional edges, where 0≤c≤3. Up to isomorphism, there are exactly 47 trees on nine vertices. The self-contained generator obtains these 47 types from rooted-tree shapes:
- a rooted tree is represented by the sorted multiset of the rooted shapes hanging from its root;
- the rooted shapes are generated recursively by multisets of smaller rooted shapes whose orders sum to n−1;
- every unrooted tree has either one central vertex (diameter 2r), or one central edge (diameter 2r−1);
- the center decomposition reconstructs every unrooted tree exactly once after sorting the two central rooted halves.

For each of the 47 spanning-tree representatives, there are 36−8=28 non-tree pairs. Add every subset of zero, one, two or three of these pairs. The presentation counts are
47 × (1 + 28 + C(28,2) + C(28,3))
= 47 × (1 + 28 + 378 + 3276)
= 173,101.

Every connected graph with nine vertices and at most eleven edges is isomorphic to at least one of these presentations: map any chosen spanning tree to its isomorphism-class representative; the remaining edges are a subset of at most three non-tree pairs. Duplicated presentations do not affect completeness.

A graph is C6-saturated exactly when:
1. it has no simple 6-cycle; and
2. every missing pair uv is joined by a simple path of length five in the original graph.

The equivalence in (2) follows because any new 6-cycle created by adding uv must use uv once, and its other five edges form a simple u-v path; conversely such a path closes to a 6-cycle when uv is added.

The self-contained checker tests both conditions for every presentation. Its chord-stratified output is:

| Extra edges | Presentations | C6-free | Saturated |
|---:|---:|---:|---:|
| 0 | 47 | 47 | 0 |
| 1 | 1,316 | 1,220 | 0 |
| 2 | 17,766 | 12,858 | 0 |
| 3 | 153,972 | 63,712 | 0 |
| **Total** | **173,101** | **77,837** | **0** |

A second implementation uses NetworkX's independent nonisomorphic-tree generator and graph routines. It reproduces all four rows exactly and also finds zero saturated presentations. The self-contained failure-ledger SHA-256 is bc42f09d4de648fd5b3d00bae59a89493c2ef837780c03cf8d1288213daf6557.

Thus no C6-saturated graph on nine vertices has at most eleven edges, so sat(9,C6)≥12. Together with the source construction, sat(9,C6)=12.

## Verification boundary

The enumeration and its two independent implementations are reproducible finite evidence. The Lean companion checks the arithmetic counts only; it does not certify the graph enumeration or the mathematical completeness of the tree-type generator. Independent mathematical reviews are still required before treating this as internally verified.
