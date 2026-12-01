# Private exit obstruction and exact order-16 exclusion for triangular even cores

Agent 36, 2026-12-01. Companion to [degree-four path obstruction](degree4-path-obstruction-agent36.md). Candidate pending independent review and scoped priority. No new original problem count.

**Theorem.** A finite simple majority C-edge-critical graph of maximum degree four containing a triangle component of its even-induced graph has at least 17 vertices. The subsequent [incidence-pattern enumeration](triangle-pattern-prefix-agent36.md) improves the lower bound to 19, and the [row-domain certificate](triangle-row-domain-agent36.md) to 20. The current constructive upper bound for this subclass is 25, including planar graphs. The bound 15 is analytic; orders 15 and 16 are excluded by a standalone finite exhaustive certificate.

## 1. Private exit lemma

Write C for the triangle, N for its six distinct cubic neighbors, S for the remaining vertices, and A for C's color. The previous structural theorem gives exactly two ports at each triangle vertex, forming either two singleton components or one paired component in G[N]. Each component has two distinct exits in S (the singleton case follows from simplicity). Call the two ports at one triangle vertex a group. An S vertex is private to group i if it is adjacent to ports of i and to no port of either other group.

For any deleted C-to-port edge uw (u in C), an improved M+1 coloring preserves C monochromatic, and w has color B distinct from A. Restoring uw and merging A and B gives an optimum of G with u slack. Both other triangle vertices are tight, so all four of their ports are outside the merged color. Every exit of those four ports must share its adjacent port's color (each port outside A needs both non-C neighbors). Hence any exit colored A or B in this improved coloring is private to u's group.

A singleton port w needs at least one exit in B after deleting uw; it therefore has a private exit. For a paired group w,w', the other port w' either has color B (if outside A, its two non-C neighbors must match it), or color A. In the first case its exit is B; in the second its exit is A, since w is B and it needs one more neighbor besides u. Consequently the exit at w' is private. Interchanging w,w' proves both exits private.

Finally, suppose a group of two singleton ports had just one private exit x. Both ports must use x, and each has a different-from-x second exit that is shared with another group. In an improved coloring after deleting uw, x must be B, and the second exits of both singleton ports are neither A nor B. The undeleted port w' cannot be A (neither exit is A) or outside A (its exits differ). Contradiction.

Thus every group has at least two distinct private exits. These sets of private exits are disjoint, giving |S|>=6 and |G|>=15. In the connected component containing C the same bound holds because M is additive over components and criticality restricts to each component.

## 2. Reduced exact certificate

We exhaust S of size s=6,7. No graph database or floating point is used. Enumerate every labeled S-edge mask of maximum degree at most four, retaining one per orbit under adjacent vertex transpositions (which generate the entire symmetric group). For each representative and p=0,1,2,3 paired groups, generate an unordered exit pair for each paired group, and an unordered pair of unordered exit pairs for each singleton group, allowing coincidence between the two singleton pairs. Order the groups of each type by the option index; this loses no graphs because triangle permutations and within-group port exchanges preserve the property. Check total degrees <=4, connectivity to C, private exit constraints, and earlier necessary parity restrictions (an even-even edge has two degree-four endpoints and no common odd neighbor; a nonisolated even vertex with h even neighbors and l leaf neighbors must satisfy h+l<=d/2 because all those neighbors match its color and it has a tight optimum). The latter restrictions are from the earlier degree-four and parity lemmas.

The following partition reduction makes the finite scan practical. Fix a partition of S with distinguished color A (allowed absent in S) and k other classes. An N component outside A has both exits in its color. A component with color A has a matching neighbor at an A exit only; a singleton requires at least one A exit, whereas a pair already has its matching partner and C neighbor. Canonical maximal support at the two exits is therefore:
- same color at both exits: match both, support (1,1);
- one exit A and one non-A: choose A, support at A exit only;
- different non-A colors: a singleton is impossible, a pair chooses A and contributes (0,0).

The only optional reduction from canonical support occurs for a pair with equal non-A exits: it may instead choose A and lose one unit at each exit. Thus the original feasibility of an S partition is exactly tested by canonical support plus its same-color internal S degrees, against ceil(d/2) at each S vertex. All non-A classes contain at least two vertices of S: a class containing any port component must contain both exits, while an S-only singleton has positive degree and cannot meet its threshold. The maximum over feasible S partitions, plus one for C, is M under the necessary monochromatic-C assumption. An actual critical graph must attain this M. Also M>=2 because deletion of a triangle edge decreases M. In any improved coloring after C-port deletion, every non-A class still contains S and all but possibly the affected port component's class contain at least two S vertices. Hence M<=floor((s+1)/2), since the improved coloring has M non-A classes.

Next reject if any original optimal partition allows two distinct groups to have an A port. At canonical support, every component not having equal non-A exits is forced A, except infeasible singletons already rejected. Equal non-A paired components may flip to A if both exits have spare support; when flipping two pairs, account for both losses. Equal non-A singleton components cannot flip. The test only rejects when a genuine optimum has two adjacent slack triangle vertices.

Finally test all six C-port deletions for improved colorings. Enumerate partitions with M non-A classes and at most one non-A singleton in S. Other components retain maximal support. Affected w must be outside A, with distinct exit colors: for a singleton equal exits would either be infeasible (both A), or permit restoration without merging; for a pair equal non-A exits would similarly permit restoration (or the other port could not be A), and equal A exits would be infeasible for w. For singleton deletion the new support is (1,0) or (0,1), choosing a non-A exit as w's color. For deletion of the x-side C edge of a pair, the undeleted port either matches the deleted port (color at y, non-A), giving support (0,1), or is A, requiring y=A and x non-A, giving (1,1). The y-side test is symmetric. These choices exhaust possibilities, and affected support is substituted into the S degrees. Every other component is handled by the same canonical rule. The original C vertices remain feasible using just the triangle edges. If any one of the six deletions lacks such a partition, criticality is impossible.

The executable also includes a full cut-capacity test for survivors. A feasible edge cut F satisfies deg_F(v)<=floor(d(v)/2); the connected components of G-F give a feasible coloring. Conversely the crossing edges of an optimal partition give such a cut. Thus maximizing component count is exact. For deletion of edge e, enumerate feasible cuts not containing e, using the decreased capacity at originally even endpoints; deleting e increases component count by one exactly when e is a bridge of G-F. No survivor requires this final test at the orders certified here.

## 3. Execution

[Standalone C++17 certificate](../sims/triangle-private-exits-agent36.cpp). Compile and run:

    g++ -O3 -std=c++17 triangle-private-exits-agent36.cpp -o triangle
    ./triangle 6 --all
    ./triangle 7 --all

Results (assignment counts are symmetry-reduced over S-graph representatives and ordered group options but not over residual S automorphisms):

    s=6 graphs=122 assignments=3175325 structural=1576 basepass=788 slackpass=587 portpass=0 critical=0 profile=2:45,3:743,
    s=7 graphs=510 assignments=47777635 structural=119560 basepass=119560 slackpass=30392 portpass=0 critical=0 profile=2:18656,3:77649,4:23255,

Together with the analytic lemma this excludes every order <=16, not just tested templates. No claim is made for even-induced path cores, or for higher orders. The earlier order-25 construction remains the upper bound.
