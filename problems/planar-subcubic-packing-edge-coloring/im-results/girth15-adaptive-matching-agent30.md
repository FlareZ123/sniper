# Adaptive exposed-tree matching and the planar short-face obstruction

Agent 30 — 2026-12-02 UTC — Director issue #1339. New all-size analytic companion candidate, independent review and scoped priority pending. The unrestricted girth-15 problem and threshold interval 9–16 remain open. No original verified-count increment.

**Subsequent strengthening:** [Physical short matchings and exact self-rooting](girth15-physical-matching-self-roots-agent30.md) permits multiple selected length-one attachments per H-tree, removes private self-rootable trees, and handles simple quotients with triangles when the remaining demands have order at least five and no cross-tree internal losses. The present quotient-level result remains valid, including its stated safe internal-edge option.

## 1. Setting and matching mobility

Retain the weighted simple cubic core (weights 1..4), good short units A/B/U/P, and binary selected-port relations of [the first-gap proof](girth16-review-and-integer-gap-agent15.md). A short component is a connected component on edges of weights one and two. Assume each non-good short component is a short forest: its weight-two components are trees (H-trees), and the quotient tree F of its weight-one joins has no loops or multiple edges. Good units may be arbitrary A, B, U, P as previously defined. The result below has no upper bound on the peeling surplus s. If there is no non-good component the existing whole-core good-unit construction applies.

In each non-good F, let D_F be the H-trees exposed by at least one maximum matching of F. Let A_F=N_F(D_F), and C_F=V(F) minus (D_F union A_F). These local sets are not the earlier good-unit names or density D. The following elementary matching facts hold: D_F is independent; every maximum matching matches A_F into D_F, perfectly matches F[C_F], and exposes exactly |D_F|-|A_F| vertices of D_F. Every member of D_F has a neighbor in A_F because a non-good short forest is not a single H-tree.

Here is a direct proof. Bipartition F into L,R and orient nonmatching edges L->R, matching edges R->L for a fixed maximum matching M. The vertices reachable from exposed L vertices form Z, and those from which an exposed R vertex is reachable form W. No directed augmenting path exists, so Z and W are disjoint. The even reachable sets Z intersect L and W intersect R are exactly the vertices which can be exposed by reversing an alternating path (the converse follows by the symmetric difference with any maximum matching exposing the vertex). Each neighbor of Z intersect L is in Z intersect R, including the matching neighbor, and vice versa for W intersect R. In particular there is no edge between these two even sets. Their union is D_F, their odd neighbors are A_F, and M matches each A_F to D_F; the remaining vertices are paired within C_F. The same argument applies to every maximum matching. This proves the matching facts without requiring a predetermined exposed leaf set.

Write D_* for the union of all D_F. A long port (weight three or four) at an H-tree in D_* is a candidate. Unlike a fixed-slot certificate, a tree with no available candidate may be matched internally, and a high-degree potential exposed tree need not be a leaf. Define usable resources as physical weight-four edges and inter-short-component weight-three edges. Discard internal weight-three candidate ports by default. It is also legitimate to retain any internal port for which the endpoint labels are equal in the fixed short parity state of every maximum matching exposing its H-tree (e.g. even distance within that same H-tree). Such an internal edge is a free resource, to be used at most once; different ends can have different eligibility. No internal parity assumption is made for discarded ports.

## 2. Adaptive graphic transversal theorem

For a nonempty X subset D_* define:

* x=|X|, v=sum of the actual cubic vertex counts of its H-trees;
* a=|N(X)|, where N(X) is the union of adjacent A_F trees, and c=number of connected components of the forest induced by X and N(X) using their incident joins;
* p=number of all long candidate ports in X, L=number discarded, R=number of distinct usable physical resources incident to X, and S=number of those resources with exactly one usable incidence in X;
* Q_X=multigraph on all short components with the inter-component weight-three resources incident to X, beta its cycle rank. Free resources have no graph edges.

These definitions count actual ports, not merely edges. Since each H-tree T has |T|+2 non-weight-two ports and the X--N(X) forest has x+a-c edges,

    p = v+2x-(x+a-c) = v+x-a+c,
    p-2(x-a) = v-x+a+c.                                   (1)

Also p-L=2R-S.

**Theorem.** If for every X subset D_* the inequality

    a+R-beta >= x                                            (2)

holds, then the core is admissible. Therefore every minimum nonadmissible core satisfying the short-forest premise has some nonempty X with

    L+2 beta-S >= v-x+a+c+2.                                 (3)

The rank condition is exactly equivalent to the existence of some maximum short matching and a forest of distinct usable physical long resources covering its exposed H-trees. It is sufficient for admissibility, not necessary for admissibility by arbitrary labelings.

Proof: make every member of D_* a demand. Its available representatives are its neighboring A_F vertices (one free resource per such vertex) and its usable physical long resources. Take the direct sum of the free matroid on A_F and the free physical edges with the graphic matroid on the inter-component edges. The rank on the union of representatives for X is a+R-beta. The independent-representative theorem is elementary: for a proper nonempty tight set of demands, solve it by induction, contract its independent representatives (a basis of its resource union), and apply induction on the others using the rank inequality; if there is no such tight set, reserve any nonloop representative for one demand and contract it, losing at most one rank on each remaining set which formerly had at least one unit of slack. Necessity follows by restricting representatives. Thus (2) gives distinct independent representatives.

The demands assigned to A_F form a matching. If some A_F is unmatched, augment along an alternating path from it to a D_F tree currently assigned a long resource; such a path exists since A_F can be saturated by a matching. Shift the A_F assignments along the path and release that long resource. Repeat until every A_F is matched. No long resource is added, so graphic independence and distinctness persist. Match C_F perfectly. Every remaining exposed D_F retains its actual long root port. Conversely a maximum matching and independent long representatives give independent representatives for all D_* by assigning each internally matched D_F its A_F partner. This establishes the asserted exact construction criterion.

To realize it, root every matched H-tree at its selected weight-one port and every exposed tree at its reserved long port. Each nonroot selects its parent weight-two port. Weight-two edges then have one selected end and opposite labels. Matched weight-one edges have two selected ends and equal labels; unmatched weight-one edges have neither selected and opposite labels. Because F is a tree, all relations are consistent, with one common free flip per short component. Unused long ports are unselected. Retained internal weight-three edges satisfy their certified equal-label relation if selected once; discarded ones have no selected end. Weight-four edges cannot be selected at both non-good ends because their resources are distinct.

For clarity, the good-unit extension is the expanded forest construction, not a capacity-one assumption. An intrinsic B/P/even-U has no selected long port; a flexible A/odd-U may select any one long port, with its remaining short relations and a free flip. A good unit receiving selected weight-three requests chooses, if flexible, the reverse port of one such request, and if intrinsic no long port. After these choices, the forest of reserved inter-component edges imposes one XOR condition on the free flips per edge (equal labels for one selected end, opposite for two), so all conditions are consistent. An unassigned intrinsic unit is an anchor. An unassigned flexible unit with a weight-four port can select it as an anchor; the only additional constraints are on doubly selected weight-four edges, which form isolated pairs or join an unassigned anchor to a fixed non-good root. For the other flexible units, external weight-three edges exist by connectedness and are reciprocal between unassigned units. Connect toward the already assigned anchors by shortest paths, or start a component having no path to anchors with a reciprocal pair selecting both ends. Select the child port on each connecting step; its already assigned parent did not select that port, so equality is achieved by the child's free flip. Every unused weight-three edge accepts either parity. All threads extend by the exact length-1..4 relation table. Thus the original core is admissible. Finally, on failure of (2), a+R-beta <= x-1; substituting p-L=2R-S and (1) gives (3).

## 3. Planar short-face accounting and an arbitrary-surplus exclusion

Let b=b(X) count the distinct non-good short components meeting X. Since every such component has a neighbor A_F of at least one of its X trees, a>=b and c>=b. Let L_same count discarded candidate incidences on weight-three edges internal to a single H-tree; write L_cross=L-L_same.

For each H-tree T of order t in X, let e be the number of its internal weight-three edges. The plane graph formed by the weight-two tree and these e edges has total weighted length 2(t-1)+3e. If e>0 it has e+1 faces, each boundary containing a cycle of weighted length at least 15 (prune tree leaves first; each remaining face boundary is a nonempty nonbacktracking walk). Consequently

    15(e+1) <= 4(t-1)+6e,
    9e <= 4t-19,
    2e <= t-1.

The last inequality is also immediate when e=0. Summing proves

    L_same <= v-x.                                           (4)

For a connected cyclic plane loopless multigraph K let delta(K)=f_2(K)+f_3(K)/2, with f_j counting facial boundary walks of length j. For tree components put delta=0; sum delta over components. In each cyclic component, Euler and face lengths give e(K)<=2|V(K)|-4+delta(K). A tree on m vertices has m-1 edges. We use the inherited plane embedding of Q_X (short components contracted, with loops omitted). Let Q_X^2 be the subgraph of its double-incidence edges, i.e. weight-three edges with both usable candidate ports in X. It has only active endpoints; use its inherited embedding. Let k be the number of cyclic connected components of Q_X.

In a cyclic component K of Q_X write n_K,e_K,a_K,e_2 for its order, edge count, number of active short components, and number of double-incidence edges. At least one active endpoint is present. The subgraph on those a_K active vertices with its e_2 edges satisfies e_2<=2(a_K-1)+delta(Q_X^2 intersect K), by applying the planar bound componentwise (including isolates). Since there are e_K-e_2 single-incidence edges,

    2 beta(K) - (e_K-e_2)
       = e_K+e_2-2n_K+2
       <= 2a_K-4+delta(K)+delta(Q_X^2 intersect K).

Tree components contribute nonpositively; single-incidence free resources also contribute nonpositively. Hence globally

    2 beta-S <= 2b-4k+delta(Q_X)+delta(Q_X^2).                 (5)

Combining (3)--(5), any nonadmissible core in the short-forest class must have a nonempty X satisfying the stronger localized obstruction

    L_cross+delta(Q_X)+delta(Q_X^2)
      >= 2 + (a+c-2b) + (v-x-L_same) + 4k.                    (6)

Every parenthesized term is nonnegative. This formula counts the actual short-face defects, including digons, rather than treating every quotient cycle as an obstruction. The dimensions are local, not global density.

**Corollary (triangle-free quotient, arbitrary surplus).** Form Q from all usable inter-short-component weight-three resources incident to D_*. If Q is simple and triangle-free, and no discarded internal weight-three candidate incidence crosses between distinct H-trees of one short component, the core is admissible. This holds for arbitrary short-forest non-good groups, H-tree sizes, number of exposed roots and surplus. Indeed all Q_X and Q_X^2 are simple triangle-free, so both deltas vanish, and L_cross=0, contradicting (6). In particular all internal weight-three edges at candidate trees may be discarded provided their two ends lie in the same H-tree. Even a potential exposed tree with fewer than two long ports causes no difficulty: it may be matched by the adaptive allocation. The earlier fixed-slot planar triangle-free sufficient theorem required at least four ports per slot and no discarded ports. The adaptive criterion is equivalent to optimizing the fixed maximum matching over all exposed sets with the stated safe resources, not a claim that every successful labeling has this form.

More generally (6) quantifies the cross-tree discarded ports and triangular/digon facial defects required for failure. If their sum is below its right side for every X, admissibility follows. Original weighted girth 15 does not by itself imply quotient triangle-freeness: contraction can hide long internal paths. Nor does (6) force a linear surplus in the total order; a small localized witness or a nonforest short component may persist. Those are genuine residual proof obligations, not settled cases.

## 4. Reproducibility

The proof is analytic. [Independent abstract diagnostic](../sims/girth15-adaptive-matching-agent30.js) enumerates all maximum matchings for 1,000 seeded trees of order <=10 and checks 10,873 nonempty exposed subsets against the exact port-slack identity. It compares (2) with brute force over all maximum matchings and independent physical-resource assignments in 1,500 seeded abstract multi-component models (944 feasible), using direct graphic rank. The models are not claimed to be physical cubic girth-15 cores; they test the allocation theorem, not the graph-theoretic hypotheses or external novelty. Run with Node.js. The fourth integer gap (minimum order >=275) remains unchanged; no verified original solution is claimed.
