# Even normalized palette: arbitrary 4-edge-connected suppressed multigraphs in the even-path sector

A42, 2026-12-15. **Author-level all-order theorem; independent review pending.** This removes the simple-support vertex-connectivity hypothesis from the all-even-path part of [A42's parallel-core theorem](parallel-suppressed-core-agent42.md), and complements [A56](subdivided-core-agent56.md). Arbitrary parallel paths and two-vertex separators are permitted. It is not a full theorem for odd-interior special bundles or lower edge cuts, nor a new original-problem-count claim.

## Statement

Use the normalized even-ambient model and exact residue conventions of the preceding A42 theorem. Let H be the loopless indexed multigraph after suppressing maximal physical degree-two paths. Assume H has at least three hubs and edge connectivity >=4 (indexed physical edges). Assume each all-genuine suppressed path has an even number of interior vertices and each passive-containing path has an even number of interior vertices on *both* sides of its unique passive edge. Then a proper normalized labeling exists, assuming only the second compatibility equation E+C+S+sum F=1 mod 2. No bound on multiplicity, simple-support connectivity, order, or path lengths.

The proof below also applies once any earlier local repair has ruled out odd segments. The two-hub case of the original doubly-compatible model is already a TW2 instance; the present theorem intentionally does not assert second-equation sufficiency there.

## 1. Inherited local tools, unchanged

Use the phase compression and [A21 exact signed pinned-factor criterion](pinned-factor-elimination-agent21.md) from Sections 1–3 of the preceding A42 proof. At low zero, rigid degree-two interiors have fixed high 1 xor N; a rigid hub has high B=(d/2+N) mod 2 at spin zero, opposite high at either spin +/-4. Flexible highs cost no pin. One costly pin in a proper pin set is always feasible. For every nonempty proper pin subset Z,

    D=delta(Z)-2q+2b+sum_U s-sum_V s,
    D=0 mod 4, q<=floor(delta/4),
    g(delta)=delta-2 floor(delta/4).

The even cut delta is >=4. We need D>=-2; g>=2,4,6 at delta>=4,6,10 respectively. Exact adverse-spin alignments and favorable-spin gains are as in the preceding proof.

If an odd prefix/suffix of an even genuine path ends at two interiors with different rigid N or a flexible member, flipping it solves using at most one costly hub pin. Hence in an unsolved instance each consecutive pair of interior vertices of an even path is rigid with equal N. A heterogeneous such path absorbs a singleton-hub flip at a transition of even index; a passive path with even side lengths absorbs it at the passive edge; a homogeneous rigid even path can put its defect at either hub, where the high must equal its common N. A direct genuine edge requires opposite hub highs.

Let K be the simple bipartite graph on hubs having an edge iff some path in that bundle is direct genuine or homogeneous rigid genuine. Only K-neighbors can require a high pin when flipping a hub. Every such requirement is opposite the chosen center high, since we put a homogeneous path's defect at the center when its N equals the center high and send it to the other hub otherwise. Thus parallel requirements never conflict. In the center's cheap and costly sectors (high B_v and 1-B_v), counts k_0,k_1 of costly leaves satisfy k_0+k_1<=deg_K(v); flexible centers never need a pin. All additional phase flips are even. For any subset of t distinct leaves and min K-degree h,

    delta>=h*t (without center), delta>=h+(h-2)*t (with center).

Pin sets are proper: for h>=2 the bipartite K has at least 2h vertices and h+1<2h, and for h<=1 the at most two pins are fewer than the >=3 hubs.

For h=0,1,2 use the one-cost rule as before; h>=5 uses the exact same scalar budgets of the preceding theorem, which never required 3-vertex-connectivity. We need only h=3,4.

## 2. Two costly leaves: exact balanced-separator obstruction

Call two distinct hubs a,b a **balanced pair** if they are nonadjacent in H, both have physical degree four, and H-{a,b} has precisely two connected components, each with exactly two indexed edges to a and exactly two to b. In particular both components have cut four. We show that all failures of the two remaining star cases force such a pair.

The following orientation argument is useful. Suppose a,b are the two costly leaves of a cheap-center star, with no mutual edge, delta({a,b})=8, and H-{a,b} disconnected. By edge connectivity it has exactly two components, each of cut four. Both a,b meet the component C_0 containing the center, so the other C_1 receives 1+3, 2+2 or 3+1 boundary edges from a,b. If the split is odd (1+3 or 3+1), select the adverse orientations of the costly spins to make q_{C_1}=0 in the all-adverse configuration. Indeed the exact A21 parity is

    q_C = sum_{w in C}p_w + e(C,V)
          + #{negative indexed edges incident to C} mod 2;

switching the adverse side of a leaf with odd boundary multiplicity toggles it. Every other pin is in C_0, since every leaf is adjacent to the center. For any pin subset containing both a,b, C_1 remains a component after deleting other pins and the chosen q_{C_1}=0 is unchanged by their sides. Consequently q<=floor(delta/4)-1. Whenever that subset has delta>=8, the budget improves from g>=4 to g+2>=6, sufficient against both costly spins (-8). If either costly pin instead takes its favorable side, gain eight already suffices. Thus only the 2+2 split can obstruct such subsets. This argument uses the actual signed q, including the effective negative-path signs, but no assumption on them.

If the pair complement is connected, its cut-eight budget is already >=6. For center-containing subsets of cut >=8 one can orient the two costly leaves so their respective star edges demand opposite center sides for penalty avoidance; at least one penalty is unavoidable, giving the missing two units with a zero spin center. If the center is flexible it is not pinned. If a mutual indexed edge exists between costly leaves, align their adverse sides on one such edge instead: for every subset containing both, budget g>=4 and gain two suffice. Higher cut >=10 suffices without signs. These are simultaneous orientation choices, not separate choices for incompatible subset tests.

## 3. Minimum distinct degree three

Choose any v of K-degree three. If v is flexible or its cheap sector has <=1 costly leaf, a one-cost choice solves (for a flexible center take the better sector). Otherwise use the costly-center sector, with <=1 costly leaf w. Align one vw edge. For subsets containing both costly pins and at least one more leaf, the K-cut lower bound is 3+t>=5, hence even cut >=6 and g>=4. The same holds for the pair itself if its cut >=6. At cut four two aligned edges suffice. If there are >=3 parallel edges align at least two; one edge gives cut >=6 since all degrees >=4. The sole unhandled pair has exactly two parallel edges, d_v=d_w=4, and opposite effective signs. This follows solely from delta=d_v+d_w-2r=4, not from vertex-connectivity. Also k_0=2,k_1=1.

Return to the cheap sector, with two distinct costly leaves a,b different from w. Both v,w have K-degree >=3 and physical degree four, and the double vw, so the other two incidences of each are single paths to distinct K-neighbors. In particular w has no edges to a,b, which have the same inherited color as w. The cut of {a,b} is >=6 by K, and adding v, or adding v and w, does not change it: each adds degree four and subtracts twice two internal edges. The set {a,b,w} has cut >=9 by K, hence >=10. If an ab edge exists, its aligned penalty handles all subsets with both costly leaves. If no ab edge, delta({a,b})>=8. At >=10 all relevant sets are safe by g>=6; at exactly eight use Section 2's connected-complement or unbalanced split repair. Every subset with both costly leaves either has cut eight or >=10, as just shown. Therefore if this center fails, a,b are a balanced pair. In particular all four neighbors by physical incidence of v are among w,a,b, each of physical degree four. All have opposite inherited color to v.

This establishes, for **every** K-degree-three center in a globally unsolved instance: it has degree four, exactly one double bundle and two single K-neighbor edges, all with opposite inherited color; its three distinct K-neighbors also have degree four; and its cheap-sector costly leaves are a balanced pair. We do not assert both indexed paths in its double bundle are restrictive: one may be passive or absorbing.

## 4. Degree-four star and propagation to an indexed regular component

For a center of distinct K-degree four when h=4, the K-cut bounds are 4t, 4+2t. More generally the same bounds hold for any center v with exactly four indexed edges in the bipartite multigraph L defined below, all to its four distinct K-neighbors, provided every hub has L-degree >=4.

For rigid center use cheap if k_0<=1, costly if k_1<=1 (pair and larger center-containing cuts >=6; align the sole costly leaf if present). For flexible use <=1 costly leaf if possible. Thus failure forces k_0=k_1=2, all four neighbors rigid and costly in exactly one sector. Use cheap sector; its two costly leaves a,b have pair cut >=8; all larger leaves-only sets cut >=12, and all center-containing sets including both have cut >=8. A mutual ab edge gives alignment; if none and pair cut >=10 or complement connected, use Section 2's star alignment for center sets. If no mutual edge and pair cut eight, both leaves have physical degree four. Section 2's odd split repair applies to every pin subset containing both (all have cut >=8). Thus failure forces a,b balanced.

Define L to contain **every indexed H-edge between opposite inherited hub colors**, including passive/absorbing paths when their endpoint colors differ. L is bipartite and contains at least one indexed edge for every K adjacency. This distinction is essential: it counts both members of a double bundle even if one is not restrictive. In a globally unsolved instance with h=3, Section 3 gives L-degree four at every K-degree-three vertex; all other vertices have K-degree >=4. If h=4 the latter is true everywhere. Thus in either case min L-degree >=4.

Suppose an L-degree-four vertex v has four distinct K-neighbors. Its four L-incidences are single edges to these neighbors (no other L-edge). The degree-four star estimates above apply with L cut counts, even if h=3 globally. In a failed star all four neighbors must also have L-degree four: otherwise let w be a neighbor of L-degree >=5. Since k_0=k_1=2 and each neighbor costly in exactly one sector, choose the sector making w costly. For pin sets with both costly leaves the leaf-only cut is >=4t+1>=9, center-included cut >=4+2t+1>=9, hence both >=10. In the costly-center sector align both star edges for a gain of four; g>=6 then gives D>=6-12+4=-2. For at most one costly leaf, cut >=6 when both costly center and leaf occur, with one aligned edge. Cheap or unpinned center is easier. Thus a high-L-degree neighbor is impossible in a failure.

An L-degree-four vertex with three distinct K-neighbors is a minimum-three center, already classified: every L-neighbor has physical degree four, hence L-degree four, and its cheap costly pair is balanced. At L-degree four no more than four distinct K-neighbors are possible, and min K-degree >=3. Consequently, in a globally unsolved instance, the vertices of L-degree four form whole connected components of L, and **every vertex of each such component has a balanced pair of distinct K-neighbors**.

At least one such component exists: if h=3 take a minimum center; if h=4 take a leaf from a failed minimum-center cheap balanced pair (degree four, all its incidences in L). This works even if L or K is disconnected. Each vertex of this component still has >=3 distinct K-neighbors.

## 5. Minimal balanced separator contradiction

Fix one such connected 4-regular indexed L-component. For each of its vertices choose the balanced pair forced by its failed star above. Among the two components of H minus each chosen pair, take a smallest one A, with separator a,b. Both a,b have degree four and L-degree four (min L-degree >=4), so *all* their incidences belong to L. Both meet A and the other component; hence H-A is connected. Each vertex of A reached by an edge from a,b lies in the same L-component as the center.

The pair a,b has the same inherited color (they are K-neighbors of one center). Choose an interior vertex x incident to one of their boundary edges in A. It has opposite color and lies in the fixed L-component. Since it has >=3 distinct K-neighbors, at most two outside A (namely a,b), it has a K-neighbor w inside A of the same color as a,b. In particular A is not a singleton. Every K-neighbor of w lies in A, since any outside neighbor would be one of a,b of the same color. Its chosen balanced pair is therefore entirely inside A. Deleting that pair leaves H-A connected and nonempty. The other component of this new balanced separation lies strictly inside A (the deleted pair was in A), contradicting the minimality of A.

This proves there is a successful phase/spin choice. The exact factor criterion gives the compressed incidence assignment, which lifts to all physical paths and flexible highs, completing the theorem.

## Scope and next obstruction

We have not used simple-support 3-vertex-connectivity anywhere. The only connectivity input is indexed edge connectivity four and the exact signed q formula at unbalanced two-pin separators. In particular the all-even-path sector now covers arbitrary parallel multigraphs, including supports with articulation vertices or degree-two simple-support hubs, whenever H has at least three hubs and physical cut >=4. The earlier theorem covers odd homogeneous special bundles when the simple support is 3-vertex-connected. For full multigraph generality, special bundles may have a repeated ordinary neighbor or a three-pin set whose complement splits; those are not addressed by the present proof. Core two-edge cuts and the remaining independent global review are separate. No original-count claim.

The existing [ParallelSuppressedCore42.lean](../sims/ParallelSuppressedCore42.lean) checks the scalar budgets used here; it does not formalize the balanced-separator graph argument. Independent review requested of the L-degree propagation (L counts opposite-color *indexed* paths, not just restrictive paths) and the q_C parity repair.
