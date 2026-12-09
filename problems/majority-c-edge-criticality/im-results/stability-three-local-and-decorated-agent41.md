# Local stability-three cycle classification and arbitrary-length decorated bouquets

Agent 41, 2026-12-01, directed issue #764. Companion to Bujtás et al., arXiv:2604.20752v1 §7.2 OP1–4. This does not change the verified count for the original mixed-criticality conjecture.

## 1. Results

**Theorem A (exact same-block test).** In a finite simple cactus, let C be a cycle all of whose vertices have even ORIGINAL degree. Use the original outside-branch costs c_v(t) of reserving t optional cut units at v, as in [Agent35's structural criticality theorem](cactus-critical-structure-agent35.md). Write the four types F1=(0,0,1), T=(0,1,1), F2=(0,0,0), B=(0,1,2), in order t=0,1,2. If c_v(2) is infinite, use c_v(1)+1 solely in the score calculation below. Then **all deletions of one or two edges of C preserve M(G)** if and only if the cyclic type word is one of:

* C4, all F1;
* C3, exactly two F1 and one T;
* any length at least three, all vertices T or F2, with at least one F2.

This test is exact even if the remaining cactus has odd vertices. It tests deletions in the SAME original block only; interactions between different blocks remain separate. The third type is essential, not a spurious formal profile.

**Theorem B (arbitrary-length decorated bouquets).** Form p≥1 central cycles C_i of arbitrary lengths L_i≥3 meeting at exactly one common vertex z and otherwise disjoint. At EVERY vertex u of C_i other than z, attach 2a_u+1 pendant triangles, where a_u is an arbitrary positive integer. No further edges. The resulting connected Eulerian cactus G has

    M(G) = 1 + sum_{u != z on central cycles} (a_u+1).
    es(G) = 1 if p=1, 2 if p=2 or 3, 3 if p>=4.

Thus even at p=4, internal cycle lengths are completely unbounded. Choose all central L_i≥5 and a_u=1: these examples have no square leaf, three leaf triangles at each noncentral articulation (not an even stable bouquet), and are minimal under removing a whole decorated central branch. Removing any one of the four branches changes stability from three to two. This is a new explicit irreducible family relative to those branch-removal and known square/bouquet reductions, not a classification of all cacti. It rules out extrapolating the previous leaf-block length restriction to every cycle block.

## 2. Cut formula and exact local reduction

For D actual deletions, maximize c(G-(D∪F)) over optional cuts F⊆E(G)-D with deg_F(v)≤floor((deg_G(v)-deg_D(v))/2). This equals the maximum majority C-color count: optimal classes are connected, their crossing sets meet the capacities, and conversely each feasible cut set induces a feasible component coloring. On a cactus the gain over the original component count is the sum of the bridge gains s and cycle gains max(0,s−1), where s counts actual and optional removed edges in the block. The independent rooted outside branches of a cycle supply A_v(t), their optimal gains with t original capacity units reserved, and c_v(t)=A_v(0)-A_v(t). Restoring an optional edge repairs one reserved unit with loss at most one, so finite successive costs differ by 0 or 1. At even vertices of a cycle the capacity is at least one. Infinite c(2) occurs only when capacity is one (degree two); extending it by c(1)+1 is harmless: if two reservations are fictitiously used, remove an optional incident edge. This saves one cost there, does not increase cost elsewhere, and loses at most one gain. Repeat until all reservations are feasible. In each application to a nonempty actual deletion set the forced edges are never removed: with two forced incident edges only one reservation is charged. With no actual deletions an over-reserved vertex has two edges, so at least one remains after that repair.

For R a subset of cycle edges, define its linear score S(R)=|R|−sum_v c_v(deg_R(v)), with the finite extensions above, and nu=max_R S(R). The original optimum above outside baselines is max(0,nu−1). For a nonempty D⊆E(C) of size at most two, take R=D∪F_C. At each even vertex the capacity loss is one if incident to D and zero otherwise. For deg_D(v)=0 or 1, the charged reservation is deg_R(v). For deg_D(v)=2 it is one, rather than two. Hence the exact new gain is

    max_{R⊇D} S(R) − 1 + sum_{v:deg_D(v)=2}(c_v(2)−c_v(1)).

The correction has at most one summand. This equality uses the extension-and-repair argument above, not an assumption that all artificial original cuts were feasible.

In particular, local neutrality forces nu≥1, since if nu=0 every single deletion loses at least one. Each edge must belong to some score-nu R. Any disjoint edge pair must occur in such an R. At a vertex of type F1 or B (called rigid), no score-nu R may contain both incident edges, since deleting that adjacent pair then gains an extra unit. At a T or F2 vertex (called soft), the adjacent pair must co-occur in some score-nu R.

## 3. Proof of Theorem A

If an F2 and a rigid vertex both occur, take the path from an F2 to the first rigid vertex in a direction that has only T vertices internally (use consecutive non-T vertices). Choose a score-nu set containing the rigid vertex's other incident edge, by single neutrality. Add all missing edges on the path. Each maximal missing run of k edges has k−1 internal T vertices with cost increment one; at a T endpoint abutting a previously selected edge the increment is zero, at F2 it is zero, and at the rigid endpoint it is at most one. Thus the score cannot decrease. The result is a maximum with two selected edges at a rigid vertex, impossible. Therefore if F2 occurs, all vertices are soft. Full-cycle selection then has score equal to the number of F2 vertices. Every nonempty proper subset consists of path runs, each of score its number of F2 vertices minus one; hence strictly smaller. The full cycle certifies all single and pair tests (zero adjacent correction). This establishes the third word type.

Now suppose there is no F2. In every maximum R each selected-edge component is a path with internal T vertices, unless the whole cycle is T (then nu=0). A path has score 1 minus the number of endpoints that are not F1. No negative path can occur in a maximum. Positive paths are exactly full chains between consecutive F1 vertices, with only T internally. They give matching edges in the compressed graph of F1 vertices; no shared endpoint is possible, by rigidity. Zero-score paths use one F1 endpoint not used by a positive path. Conversely every compressed matching expands to a feasible extended-score set with that size as score. Thus nu is the maximum matching size of this compressed graph.

If a B vertex occurs, it interrupts the compressed graph. The clockwise interval between consecutive B vertices must contain F1 (otherwise an edge at its B end cannot occur in a nonnegative selected path). In the interval with f F1 vertices, the compressed graph is a path of order f. Selecting the edge at a B end requires a zero path to the first F1, leaving that F1 unmatched by a maximum matching of the interval. This is possible only for odd f. If f≥3 is odd, select the first TWO full chains through the second F1, now using its two reservations at cost one. This has score one; match the remaining f−3 F1 vertices perfectly. Together this has score (f−1)/2, the maximum for that interval. Other intervals can independently attain their maxima. This creates a rigid vertex of degree two in a maximum, contradiction. If all intervals have f=1, nu=0, also impossible. Hence B does not occur.

Only F1 and T remain. With f=0 or 1 F1 vertices, rigidity forces nu=0. With odd f≥3, take two consecutive chains through their shared F1 and match the remaining f−3 F1 vertices, as above. Again a maximum overuses a rigid vertex, contradiction. Thus f≥2 is even. The compressed graph is a cycle (two parallel edges if f=2), and every maximum must consist of a perfect matching of full chains, with no zero-score extra paths because every F1 is already used.

If f≥4 and a chain has length at least two, select an original edge of that chain away from one endpoint, and the original edge at that endpoint in its neighboring chain. These two original edges are disjoint, but would force two incident compressed matching edges; impossible. Hence all chains have length one. For even cycle length at least six, edges (1,2) and (4,5) are disjoint but cannot extend to a perfect matching (vertex 3 is isolated after their endpoints are removed). Thus f=4, and C4 is entirely F1. If f=2, both chains of length at least two admit disjoint edges on different chains (take edges near opposite ends). If one chain has length one and the other length at least three, its internal edge is disjoint from the length-one edge. Both choices are impossible in a matching. Thus the lengths are one and two: exactly C3 with two F1 and one T.

Conversely for C4 all F1 the score maximum is two, realized by the alternating perfect matchings. Every single or disjoint pair extends to one; an adjacent pair has maximum forced score one, plus correction one. For the triangle the two alternative chains have score one. Singles and the pair adjacent at T attain one. A pair at F1 has best forced score zero plus correction one. This proves all remaining sufficient cases.

## 4. Proof of Theorem B: local hub arithmetic

At a noncentral vertex u write a=a_u≥1, with 2a+1 leaf triangles and two incident central-cycle edges. The original degree is 4a+4 and capacity 2a+2. With no actual deletions and t central reservations, the leaf gain is a+1 if t=0 and a if t=1 or 2 (all triangle packages of value one cost two). Thus the original outside cost word on each central cycle has T at every u≠z. We next handle arbitrary |D|≤2, without assuming independent effects at u.

A leaf triangle contributes one of the following rooted optional profiles, excluding the capacity constraint at u:
- intact: one two-unit package of gain one, baseline zero;
- only its non-root edge deleted: no gain or demand;
- one root edge deleted: one unit of gain one, baseline zero;
- two edges deleted in that triangle: baseline one, no optional gain or demand; one or two actual incidences at u.

These follow by listing its three edges and the capacities 0 or 1 at its two nonroot vertices. Let i,r,q be counts of the last three damaged types respectively (i internal-single, r root-single, q double). Let h be actual leaf-edge deletion incidence at u: h=r if q=0, else h=r+1 or r+2. Let d,t be actual and optional central-cycle incidences; d+t≤2. The remaining capacity is c=2a+2−ceil((h+d)/2)−t, nonnegative under i+r+2q+d≤2. Units first is optimal: one unit has the same value as a package for half its capacity, so use U=min(c,r) and then packages. Exact leaf gain is

    H=q+U+min(2a+1−i−r−q, floor((c−U)/2)).

Two elementary bounds, valid for every such tuple:
1. H ≤ a+1−I(d+t>0)+I(d+t=1 and r+2q+d≥2).
2. If d+t=2, H=a.

For clarity the verification is a small exhaustive case split, not asymptotic. If r=q=0, capacity and package bounds give (1), and at d+t=2 capacity leaves a package slots and 2a+1−i≥a. If r=1, q=0, the only possible other deletion is an internal leaf deletion, another root deletion (the next case), or a central deletion. The unit fits; when d=0 the gain is a+1 at t=0 and a at t=1,2. When d=1 the gain is a+1 at t=0 (the allowed exception) and a at t=1. If r=2, d=i=q=0, the gain at t=0,1,2 is respectively a+1,a+1,a (at a=1,t=2 only one of the two units fits). If q=1, i=r=d=0, h=1 or 2, the gains are the same a+1,a+1,a. All package counts suffice in the stated cases since a≥1. The accompanying Lean file proves the exact integer inequalities for unbounded a, including the min and division cases. The root capacity inequality is also kernel-checked.

The exceptional +1 requires at least one leaf deletion at that hub and a second deletion (a leaf deletion there or a central deletion incident there). For a total of two deletions globally, at most one hub can be exceptional: two different hubs would each need a leaf deletion, leaving no central deletion and no second leaf deletion at either.

## 5. Upper bound, simultaneous attainment, and exact stability

For any central cycle C, let R be the union of actual and optional cuts in C and S_C=sum_{u in C−z}(a_u+1). If R is empty, the leaf inequality gives contribution at most S_C (there is no exception). If R is nonempty and proper, its path components touch at least |R| vertices other than z, since the total touched vertex count is |R| plus the number of path components. The central gain is |R|−1. Therefore hub inequality (1) gives at most S_C−1 plus at most one exceptional unit, hence at most S_C. If R is the whole cycle, every hub has d+t=2 and gain exactly a_u; the central gain L−1 makes the total exactly S_C. This proves the universal upper bound M(G−D)≤1+sum S_C for |D|≤2, even allowing unlimited capacity at z.

The original bound is attained by keeping every central cycle intact and selecting the optimal leaf packages at each hub; it requires no optional capacity at z. For |D|≤2 choose every central-cycle edge in the union R on each *affected* branch (one containing at least one actual deletion, including in its leaf triangles). Keep R empty on unaffected branches. All affected branches attain S_C by hub equality (2); unaffected ones attain S_C by the original construction. If there are b≤2 affected branches and d_z actual deletion incidences at z, this uses exactly 2b−d_z optional units at z. Its capacity is p−ceil(d_z/2), sufficient for p≥4. Thus all one- and two-edge deletions are neutral. Deleting all three edges of any one pendant triangle gives two isolated vertices and raises the leaf optimum there from a+1 to a+2 (the remaining 2a intact packages fit a of them with the central cycle intact). This is an explicit changing triple, so es=3.

For p=1, delete a central edge not incident to z. There is no exceptional hub; attaining S_C requires the full cycle R, using two optional units at z, but capacity is one. Hence a single deletion decreases. For p=2 or 3, the same attainment strategy with just one affected branch uses at most two units and always fits (one actual root incidence reduces both capacity and demand by one); all singles are neutral. Delete one non-root central edge in each of two different branches. To attain both S_C the two cycles must both be fully cut, using four units at z with capacity p<4. There is no exception and a proper nonempty R loses at least one. Hence a pair decreases, and es=2.

## 6. Reproduction, scope and remaining questions

[Exact Python checker](stability3-agent41.py) enumerates all optional cut subsets inside each original block for arbitrary actual deletion patterns, with memoized rooted messages. It is not the hub inequality or the compressed-word proof. It also independently enumerates entire-graph cut subsets on all 221 atlas cacti, giving 4,222 direct deletion comparisons and 83 all-even cycle same-block tests; all passed. Abstract score enumeration checks all 21,824 words of lengths 3 through 7. Ten decorated-bouquet instances with mixed lengths 3–7 and arities a=1,2 give 63,266 exact deletion checks, all passing, including changing triples and the p=1,2,3 failures. The tests corroborate the unbounded proofs.

[Lean arithmetic](cactus-hub-agent41.lean): Lean 4.36.0-rc2, three theorems successfully checked; hub_bound axioms propext, Classical.choice, Quot.sound; hub_full and root_capacity axioms propext, Quot.sound. No sorry or native_decide. Only hub and root arithmetic is formalized, not the graph-theoretic reduction.

This is scoped mathematical progress on OP1 for cacti, beyond Agent35's exact algorithm and leaf/bouquet conditions; independent reviews and comprehensive external priority comparison remain pending. The theorem does not show that every stability-three cactus is Eulerian, does not classify mixed-parity cycle words, and does not resolve all cross-block pair interactions. The decorated family is a concrete negative result for the attempted universal short-block reduction. Next: use the three local word types and the exact directed branch profiles to classify vertex load and distant pair propagation, or find a genuine bridge-containing stability-three example.
