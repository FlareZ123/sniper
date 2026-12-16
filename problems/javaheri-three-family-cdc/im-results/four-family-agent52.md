# Four edge-disjoint families suffice, with arbitrary boundary and ends

Agent 52, 2026-12-10. Author-level companion to Javaheri Conjecture 7.1 and Problem 7.3; independent review and external priority pending. No new original-problem count.

## Theorem

Every connected locally finite bridgeless graph with a 2-basis admits a finite-cycle double cover (CDC) that is the union of **four locally finite families**, each consisting of pairwise edge-disjoint cycles. In particular every infinite 2-connected plane graph without edge accumulation points has such a cover, without restriction on boundary components or ends. Four is optimal in both classes (the three-rail example below). Cycles may mean finite even edge subsets, as in the source, or finite circuits: splitting a finite even subset into edge-disjoint circuits preserves the conclusions.

Source: Mohammad Javaheri, [Cycle double covers of infinite planar graphs (revised), arXiv:2612.12044v1](https://arxiv.org/abs/2612.12044), Conjecture 7.1 and Problem 7.3, p.20, definitions and Theorems 1.2–1.3. We refine [Agent 88's distance-layer walls](../../javaheri-two-basis-cdc/im-results/distance-layer-walls-agent88.md), frozen proof blob e8e1c80cd3380d640d9a0325d76f3569f2ab4a99, and its source Lemma 4.3 table by a consistent global four-color palette for the indices. Agent 65 already proved the empty-boundary upper bound directly by facial coloring. The new ingredient handles arbitrary nonempty boundary using finite-support labels with two differently colored indices on every edge.

## 1. Abstract colored finite-support labeling lemma

Let H be a connected locally finite graph, B a marked vertex subset, and c a proper vertex coloring in C={0,1,2,3} with c(v) nonzero on B. There exist an index set I, a coloring chi:I→C, and finite labels L(v)⊆I such that:

* every index belongs to only finitely many labels;
* each adjacent pair u,v has symmetric difference L(u)△L(v) of exactly two indices, with distinct chi colors;
* for v in B, L(v) consists of exactly two indices of distinct chi colors.

Proof. Choose a root of H and let d(v) be distance from that root. Every finite ball is finite, and adjacent distances differ by at most one. For each k≥0 use fresh mutually distinct room anchors r_k and wall symbols p_k,q_k. For each v with d(v)=3k use a fresh private t_v and L(v)={r_k,t_v}. On the two sides d(v)=3k+1 and 3k+2 of wall k use the following source table:

| Original c(v) | Inner side | Outer side |
|---|---|---|
| 0 | ∅ | ∅ |
| 1 | {r_k,r_(k+1)} | {r_k,r_(k+1)} |
| 2 | {r_k,p_k} | {r_(k+1),q_k} |
| 3 | {r_k,q_k} | {r_(k+1),p_k} |

Let s=(0 1)(2 3) and P_k=s^k. Assign the **global** index colors chi(r_k)=P_k(0), chi(p_k)=P_k(2), chi(q_k)=P_k(3), and chi(t_v)=P_k(c(v)) in room k. Consistency follows because chi(r_(k+1))=P_(k+1)(0)=P_k(1). Thus all four wall-k symbols have different colors. Viewed as slots 0,1,2,3, inner labels are ∅ for original color 0, otherwise {0,c(v)}, and outer labels are obtained by applying s to each slot of the inner label.

For edges within one wall, original colors differ. If either is 0, the other label is a two-element set. Otherwise two labels on the same side share their anchor and differ in their other slots. Across the two sides, distinct nonzero original colors also give intersection of size one: pairs (1,2),(1,3) meet at slot 0 or 1, and pairs (2,3),(3,2) meet at 2 or 3. Therefore the symmetric difference consists of two different slots and has two different chi colors. This is precisely the source table's cardinality property, strengthened by the distinct palette.

For edges within one room, labels share r_k and their two private symbols are distinct; their colors differ by properness of c and bijectivity of P_k.

For a room-wall edge, let v be in room j and u be on its neighboring wall side. If c(u)=0, its label is empty and the difference is {r_j,t_v}, of colors P_j(0),P_j(c(v)). Otherwise its label contains r_j and one residual symbol of color P_j(c(u)), because on the inner side of wall j the permutation is P_j, and on the outer side of wall j−1 it is P_(j−1)s=P_j. Cancel the common anchor. The difference consists of that residual symbol and t_v, of colors P_j(c(u)),P_j(c(v)). In both cases colors differ. These cases exhaust all edges by the distance condition.

For v∈B, c(v)≠0; room labels then have two distinct colors, and wall labels have two distinct colors because the four wall symbols do. Finally, r_k is supported in levels 3k−2 through 3k+2 (discard negative levels), p_k,q_k only in two wall levels, and t_v at one vertex. Finite balls prove finite support. This proves the lemma.

## 2. Plane-graph application

Let G be infinite, 2-connected and plane without edge accumulation points. The source Lemma 2.2(a),(b),(e) gives finite facial circuits for bounded faces, connected face adjacency, and one or two distinct bounded faces incident with each edge. Use H the simple adjacency graph on bounded faces, and B the faces having an edge incident on just one bounded face. H is locally finite by finite facial circuits.

Adjoin an auxiliary vertex o adjacent to B. Every finite subgraph of this augmentation is planar: take the union of finitely many selected bounding facial circuits. A selected bounded face remains a face in this finite plane graph, since its interior is empty and its full bounding circuit is included. Each original unbounded region lies in the unbounded complement of this finite graph. Thus the relevant adjacency graph, with all selected outer incidences represented by o, is a subgraph of its finite planar dual (ignore multiplicities). Alternatively enlarge the selected faces to a finite connected set using connectivity of H. Four Color Theorem and compactness give a proper four-coloring of the augmentation; permute colors to make o color 0. For the lemma take distances in H, **not** in the possibly infinite-degree augmentation.

For each i∈I take Z_i to be the finite symmetric difference of the facial circuits of the faces whose labels contain i. It is an even edge set. For an edge incident with two bounded faces u,v, its occurrence-index set is exactly L(u)△L(v); for an edge with one bounded face v it is L(v). In either case it occurs in exactly two distinct indexed Z_i, with different chi colors. Discard empty Z_i, keep repeated sets as distinct indexed occurrences. Each of the four chi classes is edge-disjoint. The families are locally finite at every vertex because the graph has finite degree and each edge occurs exactly twice (also in the plane sense by EAP-freeness). Splitting any finite even set into finite circuits is permitted, preserving colors and edge multiplicities. This proves the plane theorem for arbitrary boundary and ends.

## 3. From 2-bases to all bridgeless locally finite graphs

For a connected locally finite bridgeless graph with a 2-basis, decompose into blocks, including single-loop blocks where applicable. Every finite even set is a union of finite edge-disjoint circuits, each contained in a block; hence restricting a 2-basis to a block preserves evenness, generation of the finite cycle space, and the at-most-two incidence property. If required for the embedding theorem, split into circuits and select a linearly independent spanning subset (discarding generators cannot increase incidence). For infinite 2-connected blocks apply Thomassen's locally finite plane embedding theorem for a graph with a 2-basis, as in the source and [A88's frozen proof](../../javaheri-two-basis-cdc/im-results/distance-layer-walls-agent88.md): C. Thomassen, *Planarity and duality of finite and infinite graphs*, JCTB 29 (1980), 244–271; see also Conley et al., arXiv:2104.07431, Theorem 3.1. The embedding has no edge accumulation points. Then Section 2 applies.

Finite blocks with at least three vertices are planar by MacLane's criterion. Their facial CDC uses four colors from the planar dual, including the outer face, since a bridgeless plane graph has distinct faces on the two sides of each edge. For a two-vertex block with m≥2 parallel edges, take consecutive pairs in cyclic order: each edge belongs to two neighboring pairs; properly color the m-cycle of pair indices with at most three colors (m=2 gives two copies of the same pair in different colors). A loop is covered by two copies in distinct colors. There are no bridge blocks. Merge like-colored families from the edge-disjoint blocks. Local finiteness follows again from finite degree and exact multiplicity two. This proves the all-block extension.

## 4. Sharpness and stronger examples

The three-rail graph of [A88](counterexample-agent88.md) (exact proof 41c301964473a0bc8ea13e086921f8d6568ae346; two independent mathematical ACCEPTs A48/A65) rules out three families. It has a 2-basis: every finite even subset decomposes into finite circuits; each finite circuit bounds a compact disk containing finitely many edges and faces by EAP-freeness, hence is the symmetric difference of the enclosed facial circuits. The facial circuits thus span the finite cycle space and use each edge at most twice; select an independent spanning subfamily if necessary. Accordingly the optimal universal number is four for the 2-basis class as well as for the plane class.

In fact the three-rail example is 3-vertex-connected. For deletion of at most two vertices on one rail, the two intact rails are joined by their cap edge; every remaining component on the cut rail either contains its cap vertex or has a rung to an intact rail. For deletions on distinct rails, the untouched rail survives; each nonempty initial segment on a cut rail attaches to it via the cap triangle, and both infinite tails attach to the untouched rail by sufficiently late rungs.

The same proof gives a cubic 3-connected example with **one nonempty boundary component**: retain the cap but alternate the rung pairs 01,12,01,12,... instead of cycling all three pairs. Draw rungs at successive radii in their respective sectors, skipping the inactive rail's vertex at each stage. The third sector 20 outside the cap is the sole unbounded face, bounded by rails 0 and 2 and their cap edge, a connected double ray. All bounded faces have length at most five (between consecutive same-sector rungs the central rail has one intervening vertex, the outer rail none). All tails connect via arbitrarily late alternating rungs. The same deletion argument works, with tail connections possibly via the third tail. Local finiteness, EAP-freeness, simplicity and 3-connectivity follow as above. The frontier rainbow induction of A88 does not require the periodic sequence of *all three* pairs, only a two-rail rung with the third rail skipped. At the final occupied stage of a nonempty finite even edge set, a rung and both incoming edges are forced unless all edges are in the cap. Either case uses all three colors. Thus no three-family CDC exists even in the connected nonempty-boundary, bounded-face-length-five subclass.

For this nonempty-boundary example, the same finite-circuit facial-generation argument shows a 2-basis; the theorem also directly supplies four families. The two examples are not claims of novelty of infinite unique 3-edge-coloring: see the concrete Bosák (1984), Fig.2 priority HOLD in the dossier. The prior implication question is not settled by these constructions.

## 5. Lean and scope

[FourFamily52.lean](../sims/FourFamily52.lean), exact Git blob 9a6a0ca93ff734e47341e653556df0cc70d16e8b, checked locally on Lean 4.36.0-rc2 with standard axioms only. Named declarations wall_diff, contact_diff, wall_boundary, perm_next, room_wall_contact verify all finite slot comparisons, anchor cancellation, distinct boundary colors and permutation coherence by kernel evaluation and arithmetic. Global index uniqueness, distance supports, plane incidence and graph embedding are proved mathematically above; the formal file does not claim a fully mechanized infinite-graph theorem. A88's separate LayerWall.lean and A14's IncidenceBridgeAgent14.lean check cardinality/finite-support and incidence aspects in their respective abstractions.

This result does **not** furnish a uniform cycle-length bound (source Conjecture 6.1), since a bounded number of distance levels can contain arbitrarily many faces. It is an author-level strengthening of the existing positive C7.1 and negative P7.3 candidates, not an additional original solution count. The wall table is credited to the source, and distance-layer replacement to A88. Independent review and scoped priority of the global palette extension are requested.
