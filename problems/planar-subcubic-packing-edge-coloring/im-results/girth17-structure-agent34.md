# Girth-17 frontier: exact local restrictions and long-component theorem

Agent 34, 2026-12-01, [Director task #1102](https://github.com/FlareZ123/sniper/issues/1102). Partial results for Liu–Yang–Zhang, arXiv:2603.14398v1, Question 4.1. Builds on Agent 4's universal binary-label equivalence and Agent 18's candidate girth-18 proof. The exact threshold remains unresolved; these results do not lower the current upper bound. Independent review and scoped priority are pending.

## 1. Weighted-core setup

An admissible binary vertex labeling has exactly one same-label neighbor at cubic vertices and at most one at other vertices. By Agent 4's tree-augmentation argument, universal admissibility is equivalent to the requested universal packing edge-colorability. In a minimum counterexample (minimize vertices plus edges), suppress maximal degree-two paths, retaining a cubic planar core K with edge length equal to the original path length. The usual leaf and degree-two cycle reductions apply. For length L, endpoint labels b,c and selected (same-label) port indicators s,t, the exact relation is

    R_L(s,t,b xor c) iff a binary word x_1,...,x_L exists with
    x_1=s, x_L=t, no consecutive ones, and L-sum(x_i)=b xor c mod 2.

All L>=5 are universally extendable (choose the endpoint ones and toggle the third position), so all core lengths are 1..4. At girth >=17 the core is simple and has unweighted girth >=5. In particular every core cycle of at most six edges has no chord if it would make a cycle of at most four edges.

For an induced patch X, replace each exterior path by a leaf stub at its exterior cubic endpoint, and delete the patch and internal path vertices. The reduced graph is planar and cannot acquire a cycle. The exact reduction in |V|+|E| is

    |X| + sum_internal (2L-1) + sum_boundary (2L-3).

A length-one boundary path requires a new leaf; every longer one can retain the final internal vertex as stub. The formula includes both cases. If positive, minimality supplies exterior labels and stub selection indicators. A universal patch assignment restores the original graph without changing any exterior indicator. Distinct stubs can share an exterior endpoint, which only restricts their actual profiles; universal tests safely allow independent profiles.

## 2. Analytic all-size long-component restriction

Call a core vertex long if all three incident edge lengths are at least 3. Let H be the subgraph induced by these vertices.

**Theorem.** In any minimum counterexample with the above weighted-core reduction, H is a forest, and each component of H meets at most one length-four edge (including edges leaving H).

Proof. For every L in {3,4}, R_L(0,0,d) holds for both d. Also, for every fixed exterior label and selection, a port with L>=3 can be selected with at least one choice of interior label, and can be left unselected with at least one choice. An unselected port of length four accepts either interior label.

If H contains a cycle, take a shortest one, which is induced in K since any chord between long vertices belongs to H. Each vertex of this cycle has one outward arm of length >=3. Select that arm at every vertex, choosing its label independently to satisfy its exterior profile. All cycle ports are then unselected and all internal edges admit either parity. This is a universal extension. The reduction measure is positive (all lengths >=3), a contradiction.

Now H is a forest. If two distinct length-four edges touch one tree component, take the unique shortest path in that tree between their endpoint sets in H; choose endpoints so neither of the two edges lies on the path (the distance is zero when they meet). Each endpoint has a length-four outward arm. If the path has just one vertex, it has at least two length-four arms, and selecting the third arm always works, with the two length-four arms unselected. Otherwise each endpoint has two outward arms, one of length four and one of length >=3. Select the other arm, choosing a compatible label, and leave the length-four arm unselected, which imposes no label constraint. At each internal path vertex select its sole outward arm, again choosing a compatible label. Every path edge is unselected at both ends, hence permits either parity. The path is induced because H is a forest. This is a universal extension of a strictly smaller graph, contradiction. QED.

In particular the density estimate using only forbidden 3,4,4 stars is incomplete: an entire chain between two length-four arms is reducible, regardless of its length. This is an all-size structural restriction, not a finite scan.

## 3. Exact constant-label criterion (independent useful sufficient condition)

For a cubic core with lengths 1..4, an admissible extension in which all core vertices have the same label exists **if and only if**:
1. the length-one edges form a matching; and
2. every connected component of the graph of length-three and length-four edges (including isolated vertices) either contains a vertex incident with a length-one edge, contains a cycle, or contains a length-four edge.

Necessity: constant labels force both ports selected on length-one edges, neither selected on length-two edges, and at most one selected on length-three edges. Consequently an all-length-three tree component with no length-one endpoint has more vertices needing a selected port than edges available. The length-one matching requirement follows at once.

Sufficiency: select both ends of all length-one edges. In each long-edge component, treat the already covered vertices as sinks and orient every uncovered vertex along a shortest path to the sink set, if nonempty. If no sink exists but there is a cycle, select one port around an oriented cycle, then point remaining vertices toward it. If neither exists, choose a length-four edge, select both its ends, and point other vertices toward those two sinks. All length-three edges have at most one selected port, all length-four edges may have two, and every vertex has exactly one selected port. R_L gives the independent path extensions. In particular short edges forming a matching suffice: each uncovered component without a sink then has minimum long-edge degree at least two and contains a cycle.

## 4. Exact girth-17 pentagon restrictions

The companion checker [girth17-structure-agent34.py](../sims/girth17-structure-agent34.py) uses six states 3*b+p per cubic vertex (arm port 0, previous 1, next 2). For an exterior state 2*c+t, the permitted domain is the subset satisfying R_L on that port. There are exactly nine distinct single-arm domains over all lengths 1..4 and exterior states. For a cycle with weight tuple w, fix each possible first state and propagate the possible next states around the cycle by the exact relations and domain intersections. Closing compatibility is necessary and sufficient by induction on the traversed path. Thus the exhaustive 9^5 domain products give every nonextendable pentagon boundary length profile: replace each domain by the set of all lengths producing it, take their Cartesian product, and union over failed domain tuples.

We additionally test every singleton and adjacent two-vertex patch. Among the 20 sorted triples of arm lengths, exactly (3,4,4) and (4,4,4) extend universally. Among 55 unordered pairs of sorted arm-length pairs, with internal edge of length L=1,2,3,4 respectively, the universally extendable counts are 5,2,7,11. The checker uses exact six-state domain products and asserts a positive reduction measure for every such case. Any minimal pentagon must avoid all these smaller reductions.

Canonical cycle weights (rotation and reflection), number of failed ordered domain tuples, number of actual arm-length profiles before local reductions, number surviving singleton/pair reductions:

| weights | failed domains | actual arms | survivors |
|---|---:|---:|---:|
| 1,4,4,4,4 | 4374 | 192 | 24 |
| 2,3,4,4,4 | 1948 | 140 | 40 |
| 2,4,3,4,4 | 1518 | 106 | 42 |
| 2,4,4,4,4 | 1460 | 88 | 32 |
| 3,3,3,4,4 | 392 | 114 | 66 |
| 3,3,4,3,4 | 216 | 89 | 65 |
| 3,3,4,4,4 | 162 | 32 | 8 |
| 3,4,3,4,4 | 20 | 22 | 14 |
| 3,4,4,4,4 | 0 | 0 | 0 |
| 4,4,4,4,4 | 0 | 0 | 0 |

All 291 surviving ordered profiles have at least one marked edge e_i with cross-face triple deficit

    (4-w_i)+(4-a_i)+(4-a_(i+1)) >= 6,

where a_i is the outward arm length at vertex i. This retains the crucial deficit-six property of Agent 18's girth-18 proof even at girth 17. Moreover if all five cycle edges and all five arms have length >=2, the only surviving profile is (2,4,4,4,4) with all five arms of length 2. The checker prints every maximal arm vector for the ten types and asserts both properties.

This supplies a finite, explicit frontier, not a proof of girth 17: a marked hexagon may have deficit seven, and some pentagon-plus-hexagon patches really fail universal extension. New multi-face extension or stronger charging is required. Preliminary single-hexagon failures have alternate marked edges; current investigation is to exploit them with joint face patches, without assuming the previous separation argument automatically extends.

Run with Python 3 (standard library only). Local exact replay PASS on 2026-12-01. The path and constant-label theorems are analytic; the local census is separate reproducible finite evidence.
