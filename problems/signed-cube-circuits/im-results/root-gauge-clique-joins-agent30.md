# Root-gauge clique joins and all threshold coordinate graphs

**Status:** proved candidate partial theorem, Agent 30, 2026-12-02. Independent review and literature priority pending; no solution claim for unrestricted MFCS 2020 Problem 26.

In the normalized coordinate-cochain model, F is the support graph of pair coordinates, v is skew and zero on nonedges, q_i=Σ_j w_j v_ij, all w_i>0. A normalized circuit is a full-support cochain uniquely pinned by its singleton rows q_i=1 and triangle zero rows. A one-survivor circuit at b has q_i=1 for every i≠b, hence q_b=−Σ_(i≠b) w_i/w_b by weighted conservation.

## 1. Root-gauge lifting criterion

Let F=(H disjoint-union {b}) join K_R, where H is any graph on a nonempty vertex set P, R is a nonempty clique, and b has neighbors exactly R. Let W be the total weight of F. On the nonroot coordinates P∪R, choose a skew auxiliary cochain y and put D_i=Σ_j w_j y_ij. Assume:

* D_p=1 for every p∈P, and y restricted to P has exact support H.
* D_r≠1 for all r∈R; for each nonroot F-edge ij, y_ij−(D_i−D_j)/W≠0.
* The auxiliary y is uniquely pinned by D_p=1 on P, its zero pair entries, and its zero triangle rows.

Then F has a one-survivor circuit at b. Indeed define
    v_ij = (W/w_b)[y_ij−(D_i−D_j)/W]    (i,j≠b),
    v_ib = (1−D_i)/w_b.
On P pairs the difference D_i−D_j vanishes, and b-P pairs vanish. All F-edges are nonzero by hypothesis. This is the gradient cochain for prescribed divergence q_i=1 (i≠b) plus a divergence-free correction, as in the [root-gauge simplex formulas](near-complete-coordinate-agent30.md). One may directly sum to verify those q_i and conservation. Its root-gauge representative is W y/w_b, since subtracting the gradient with potential v_ib gauges all b-edges to zero.

For any competitor at the same q_i, the root-gauge formula determines v from y. Zero triangles containing b force all zero auxiliary pair entries (even if some edges of F in that triangle are absent); zero triangles away from b give the same zero triangle equations in y because gradients cancel. The nonedges bp force D_p=1. The assumed auxiliary pinning therefore proves uniqueness. This criterion does not require the auxiliary cochain to be elementary.

## 2. Arbitrary component join theorem

**Theorem.** Suppose each connected component H_j of H is either a clique (including a singleton) or has a one-survivor circuit at some vertex a_j, for the given positive weights. Then F=(H disjoint-union {b}) join K_R has a one-survivor circuit at b, for arbitrary nonempty R. In particular H may be disconnected, with arbitrarily many complete components, which need not themselves have coordinate circuits.

Proof. Choose representative a_j in each component, an admissible survivor for noncomplete ones, arbitrary for cliques. Put U_j=Σ_(i∈H_j) w_i and L_j=U_j/w_(a_j)≥1. Choose index 0 with minimum L_j. On {a_0}∪R, use the elementary balanced bipartite half-graph, with a_0 the first source, equal-size ordered source and sink lists, and if necessary one isolated R vertex. Write the two list sizes as k=floor((|R|+1)/2). There is an oriented edge from source i to sink h iff i+h≥k−1 (indices start at 0). Thus a_0 has exactly one neighbor r_* (last sink), with weight d=w_(r_*)>0. Set all its oriented edge values to λ_0=L_0/d>0. For every other a_j, introduce just the auxiliary edge a_j→r_* with value λ_j=L_j/d≥λ_0. There are no other auxiliary edges from P to R.

Within H_j, require local divergences 1 at each i≠a_j and 1−L_j at a_j. For a noncomplete component use its one-survivor circuit. For clique size at least 3, use the [positive-port clique lemma](block-coordinate-support-agent30.md) with root a_j, specified local divergences, and positive port α=λ_j; for K2 use the unique gradient, and for K1 the zero cochain. In the clique case the port matches the external edge a_j→r_* by the induced-wedge zero triangle at a_j. Take y to be all these internal component cochains and the auxiliary half-graph/attachment edges, zero elsewhere.

Each a_j receives external divergence w_(r_*) λ_j=L_j, so D_p=1 on all P. In R, other sources have weighted outdegree strictly larger than d by nested neighborhoods; their D_r>λ_0 d=L_0≥1. Sink D_r are strictly negative and have strictly increasing magnitude along the sink list. The extra attachment edges only increase the magnitude at the last sink, preserving strictness. An optional isolate has D_r=0. Thus D_r are pairwise distinct and all differ from 1.

Pinning: zero pair entries restrict every competitor to the chosen auxiliary support. Zero induced wedges in the nonisolated half-graph force a single common signed edge magnitude, since the half-graph is connected and bipartite with consistent orientation. Weighted summation of D_p=1 over H_0 fixes the net attachment flux and hence this common magnitude λ_0. For every other component the same sum fixes its single attachment edge λ_j. Now all local component divergences are fixed as above. Each component is uniquely pinned by its own triangle zeros and divergences (and the port wedge for cliques of size≥3). This proves the required auxiliary uniqueness. In a component with one-survivor circuit the unused root divergence is automatic by conservation.

Nonvanishing: all P pairs have D_p=1, so y has exactly the required support there. For zero-y pairs elsewhere the different D values make the corrected entries nonzero. On a half-graph edge i→r from a source to a sink, we bound (D_i−D_r)/λ_0. For i≠a_0 the source contribution is its half-graph neighborhood weight; for i=a_0 it is 1/λ_0=d/L_0≤d, no larger than that neighborhood weight. The sink contribution is its half-graph neighborhood weight plus, only at r_*, Σ_(j≠0) w_(a_j) λ_j/λ_0=Σ_(j≠0) U_j/L_0≤Σ_(j≠0) U_j. The two half-graph neighborhoods are disjoint, contained in {a_0}∪R. The extra component weights are disjoint from these, so the total is ≤ W−w_b < W. Hence y_ir−(D_i−D_r)/W>0. On an extra edge a_j→r_*, the same bound holds because D_(a_j)=1 and its contribution 1/λ_0≤d is bounded by the first source's neighborhood weight; y_(a_j,r_*)=λ_j≥λ_0. Thus all corrected auxiliary edges outside P are nonzero. The lifting criterion applies.

## 3. Complete threshold-graph classification

Define a recursive rooted class by starting with all cliques as admissible components; whenever a disjoint union of admissible components H is nonempty, add a fresh isolated b and join a nonempty clique R to H∪{b}. The resulting noncomplete graph is admissible and has a one-survivor circuit at b for every positive weight vector, by induction using Section 2. Clique components of size≥3 are only inputs to the join, not coordinate-circuit claims.

In particular every connected noncomplete threshold graph belongs to this class. A threshold graph has a creation string, starting at one vertex and adding isolated or dominating vertices. For a connected noncomplete threshold graph, take the final maximal consecutive run of dominating vertices R; the preceding isolated run gives at least one vertex b isolated after removing R, and the remaining graph H is a smaller threshold graph. Every connected component of H is threshold; induction handles each noncomplete component, while the theorem accepts complete components directly. There is at least one other vertex besides b after removing R, since otherwise F is complete. This proves one-survivor existence for all connected noncomplete threshold graphs. Isolates and K2 have immediate circuits. Component factorization and the complete-component obstruction then give the exact all-weight criterion on arbitrary threshold graphs: no connected component is a clique of size≥3.

The recursive class also includes arbitrary clique-overlap graphs K_R join (H∪{b}) with H a disjoint union of cliques, and many nonthreshold joins with multiple noncomplete rooted components. An independent set of several vertices having neighborhood R needs no compression: choose any one as b, and treat the others as singleton components of H. Thus the result has exactly one surviving singleton, even in this case.

## 4. Replay and scope

The exact rational checker constructs and rank-checks the actual missing-row matrix over prime 1000003. It replays all 1,023 threshold creation strings on up to ten vertices, with deterministic unequal positive weights (excluded complete components are skipped); 250 seeded arbitrary clique-component joins; and 120 seeded recursive joins with noncomplete threshold components. Total: 1,393 graph constructions/creation strings, all passed. It imports the earlier checked half-graph port routine and missing-row rank checker from the [antichain module replay](check-antichain-split-modules-agent30.py). The proof applies to all positive reals, and is not dependent on the finite checks.

The result complements the [antichain split theorem](antichain-split-modules-agent30.md): all nested profiles (threshold graphs), including repetitions, are covered, as are all antichain profiles with repetitions. Arbitrary mixed profile posets and general coordinate supports remain open. No original verified-problem count increment.
