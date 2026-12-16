# Both critical-family questions: finite, exact critical classifications

Agent 3, 2026-12-01. Complete candidate answers, contingent on the companion (8,5) theorem and independent review. Source: Hu–Kuffner–Li–Naserasr–Wang–Wang–Yu, *Fractional balanced chromatic number of signed subcubic graphs*, Discrete Math. 349 (2026), 115112, arXiv:2504.12620, the two questions concerning infinite critical families following Conjecture 18.

## Theorems

Among finite simple signed subcubic graphs, up to switching and isomorphism:

1. There is exactly one subgraph-critical graph at fractional balanced chromatic number 5/3: the bad once-subdivided K4, denoted F in [the companion proof](complete-eight-five-agent3.md).
2. There are exactly three subgraph-critical graphs at fractional balanced chromatic number 8/5, each cubic of order eight. Their signed edge sets are specified below.

In particular the answer to both infinite-critical-family questions is **no**. In the admissible class of Conjecture 18, equality at 8/5 holds precisely when a connected component is one of the three signed graphs below (since they are cubic, a subgraph copy is necessarily a component). The conclusions even hold for vertex-critical graphs, where only proper vertex deletions must lower the value.

A graph is balanced if all its cycles have positive sign product. Its fractional balanced chromatic number is the minimum total weight of balanced vertex sets covering every vertex to weight at least one. This is equivalent to the infimum of p/q over balanced (p,q)-colorings by rational LP. Write chi_fb for this number. For disconnected graphs, chi_fb is the maximum of the component values; the same is true of the two pieces separated by a bridge, by aligning indexed balanced colorings (common denominator and padding as necessary). Thus a critical graph with value >1 is connected and bridgeless.

## 5/3

The bad signed K4 has chi_fb=2 (all balanced sets have size at most two and pairs cover uniformly). F has chi_fb=5/3: every four-set is unbalanced, and the known (5,3) theorem supplies the upper bound. Alternatively the (5,3) witness can be checked directly on five vertices. The necessity proof in the companion manuscript shows both obstructions are inherited by supergraphs.

By the companion (8,5) theorem, every graph containing neither bad K4 nor F has chi_fb <= 8/5 < 5/3. Consequently a graph of value 5/3 contains F, and if subgraph-critical it must equal F. All proper subgraphs of F avoid both obstructions, so have value <=8/5; F really is critical. For vertex-criticality as well, any graph with a copy of F and a vertex outside it cannot be critical. A graph on exactly the five vertices of F cannot contain an extra edge: all vertices except its tip are saturated and the graph is simple. This proves uniqueness.

## A slack principle for 8/5

Suppose G is vertex-critical with chi_fb=8/5. Its finite fractional covering LP has a dual optimum w_v>=0 with sum W=8/5 and every balanced set of weight at most one. All w_v are positive: if w_v=0, restricting the dual vector to G-v gives a feasible dual with the same objective, contradicting criticality. Therefore an eight-set balanced cover in which each vertex occurs at least five times and one vertex occurs six times is impossible. Indeed the sum of the eight set weights is at most 8, but the memberships give a sum strictly greater than 5W=8.

We prove no such critical graph has more than nine vertices. Since its value is 8/5, it contains neither bad K4 nor F. The companion theorem colors every smaller reduced graph that avoids these obstructions. All reductions below are exactly those in Section 7 of the companion manuscript, so their admissibility arguments apply without requiring an induction hypothesis stronger than (8,5).

### If there is a diamond

Let a,b be the nonadjacent ports, c,d the cores. At order n>=10 the outside neighbors x,y of the ports exist and are distinct, by connectedness, bridgelessness and saturation. Signed palettes as in the companion proof consist of signed values from +/-[8], with at most one sign per absolute value. Edge uv of sign sigma requires S_u disjoint from -sigma S_v. Every reduced-graph vertex has a palette of exactly five; we seek five at each new vertex and six at at least one core.

* Both triangles positive: switch all internal edges positive. Choose the port palettes A,B with absolute supports of size five intersecting in two and hence union eight. Give both cores the signs used by the ports on **all six** absolute colors used by exactly one port. This extends and gives six occurrences at both cores.
* Mixed triangle signs: use the switching from Section 4c of the companion proof. As there, choose port supports of size five intersecting in two. Give both cores the signs at a on its three a-only colors. Of the two overlap colors, each can be used at exactly one of the cores; let k be the number available to c. Assign both overlap colors to their available cores. The three b-only colors can each be assigned to either core, with the appropriate sign, but not both. Give 3-k of them to c and k to d. The resulting sizes are 6 and 5, with compatible internal edges.
* Both triangles negative: switch all five internal edges negative. If x,y are nonadjacent, the companion reduction adds an edge with sign chosen to ensure F_a intersect (-F_b) is empty for the two port-forbidden palettes. It is admissible at n>=10. Thus all eight absolute colors have at least one common available sign at the ports. If x,y are adjacent, simply color G minus the diamond. Put t=|F_a intersect (-F_b)|. If t>=4, their absolute supports, which equal those of S_x,S_y, overlap in m>=t colors, so at least m-2 absolute colors are unused by both x and y. Replace t-3 entries of S_x responsible for opposing overlaps by signs on distinct such unused colors. At x there are at most two remaining neighbors, one y; y forbids neither sign of those colors and the other neighbor forbids at most one. Thus choose permissible signs, preserving all reduced-graph edge conditions. No new opposing overlap is introduced and the remaining t is at most three. In all cases at least five absolute colors have a common available sign at the two ports. Give both ports the **same** five-element palette P chosen from those common signs. Its complement among the sixteen signed values contains eleven signs, comprising at most five complete opposite-sign pairs. Split every complete pair, one sign to each core, then distribute the remaining singleton signs to reach sizes six and five. Both palettes contain distinct absolute values and are disjoint from each other and P, as required on all negative internal edges.

In each case the cover has slack, contradicting criticality.

### If there is a triangle and no diamond

For a positive triangle, use the admissible contraction from Section 7b. Lift the contracted vertex palette to all three triangle vertices. In any one of the three sets in which that vertex was absent, all triangle vertices are now absent. Add one of them to that set: it has at most one neighbor in the set and hence creates no cycle. The enlarged set is balanced and gives slack.

For a negative triangle, switch all its edges negative. Section 7c gives a reduced admissible graph ensuring the intersection of the three forbidden signed palettes F_i is **empty** (if one external neighbor is absent this is automatic; otherwise the signed alternate-edge construction makes a pair disjoint). The flow argument of Section 3 now gives palettes of sizes 6,5,5, not just 5,5,5: singleton row capacity is eight, each pair has capacity at least eleven, and the triple capacity is sixteen since no signed value is forbidden in all three rows. These dominate all row-subset demands, so integral max-flow supplies the larger palette. Again this contradicts criticality.

### Triangle-free remainder

The [triangle-free equality proof](critical-triangle-free-eight-five-agent3.md) shows that the only critical triangle-free graph at 8/5 is the frustrated cube of order eight. It uses positive dual weights, equality in the switching-based eight-set cover, and the resulting cubic alternating-six-cycle incidence structure; it does not rely on the finite classification below. Thus every vertex-critical graph at 8/5 has order at most nine.

## Exact small classification

Use [the companion integer enumerator](../sims/check-eight-five-small.py), which generates all connected simple subcubic graphs through order nine up to isomorphism, filters bridges, and enumerates every switching class by spanning-tree normalization. For each of the 2624 admissible switching classes, check existence of three balanced sets with every vertex in at least two. This is equivalent to three pairwise disjoint complements of maximal balanced sets, so can be checked by a finite bit-mask search with no numerical optimization. If successful, chi_fb<=3/2. If unsuccessful, check maximum size of a balanced set and (8,5) upper bound.

The [separate critical checker](../sims/check-critical-eight-five-small.py) reports 2621 successes and exactly three failures, all order eight, listed below. Each has maximum balanced-set size five, so the uniform dual bound gives chi_fb>=8/5, with equality from the companion theorem. For each of its twelve single-edge deletions, direct signed propagation verifies a (3,2) witness, so every proper subgraph has chi_fb<=3/2. All three are cubic and their underlying graphs are distinct. These facts identify the exact critical classes (enumeration before automorphism quotient gives just one exceptional switching class per underlying graph).

Vertex labels 0,...,7. Every unlisted sign on the listed edges is positive.

**A (two disjoint triangles):**
Edges: 01 02 04 13 17 24 26 35 36 47 56 57.
Negative edges: 17 24 36.

**B (two diamonds):**
Edges: 01 02 04 13 17 24 26 35 37 46 56 57.
Negative edges: 13 17 24 37.

**C (cube):**
Edges: 01 02 03 14 16 24 27 36 37 45 56 57.
Negative edges: 14 16 27 56.

The exact enumeration outputs (order, passed (3,2), critical exceptions, excluded by Conjecture 18): (3,2,0,0), (4,13,0,1), (5,17,0,1), (6,78,0,0), (7,154,0,0), (8,615,3,0), (9,1742,0,0). All 36 individual edge-deletion checks pass. The original cube extremum is already in the source paper; its novelty is not claimed.

Now take any admissible graph of value 8/5 and a minimal vertex-induced subgraph with that value. It is vertex-critical, so must be one of the three enumerated classes. Each is cubic, so the copy must already be an entire component of the original graph. Conversely any admissible graph with such a component has chi_fb=8/5. This proves the claimed exact classification and both negative answers.

Reproduction: python3 problems/signed-subcubic-balanced-coloring/sims/check-critical-eight-five-small.py. Dependency-free, exact integer search. Local runs gave all counts above and all deletion witnesses. Independent reviews of the companion theorem and of this strengthening, and priority clearance, remain pending. No verified-count increment yet.
