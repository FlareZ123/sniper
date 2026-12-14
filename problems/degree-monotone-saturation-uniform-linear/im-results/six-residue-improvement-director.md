# Six-path saturation: seven improved residue bounds and sharper triangle compression

Director, 2026-12-14. New author-level partial theorem, not a complete solution of CLZ Problems 4 or 8. The constructive part is independent of the earlier analytic cutoff. The improved cutoff uses the stated A130 rigidity and locality lemmas; independent review of those lemmas and this improvement is pending.

## 1. Constructive theorem

Let h(n,6) be the minimum edge count of a graph with no weakly degree-monotone simple path on six vertices, in which adding ANY missing edge creates such a path, with degrees recomputed after insertion. Put p(n)=4h(n,6)-5n. For every n>=15,

    p(n) <= V[n mod 12],
    V = (0,15,10,13,4,15,14,17,8,7,10,9).

In particular h(n,6)<=(5n+17)/4. This improves the previous vector (0,27,22,17,4,15,22,17,12,15,10,21) in residues 1,2,3,6,8,9,11. No optimality is claimed beyond the separately established residues 0 and sufficiently large residue 4.

Here is the complete list of seed sizes and counts. The literal edge lists are in [six_residue_director.py](../sims/six_residue_director.py).

| Residue | Seed vertices | Edges | Defect | Source |
|---:|---:|---:|---:|---|
|0|12|15|0|A130 two-triangle base|
|1|13|20|15|new|
|2|14|20|10|new|
|3|15|22|13|new|
|4|4|6|4|A130 K4|
|5|5|10|15|A130 K5|
|6|18|26|14|two disjoint copies of new 9-vertex seed|
|7|7|13|17|A130|
|8|8|12|8|new|
|9|9|13|7|new|
|10|10|15|10|A130|
|11|11|16|9|new|

The six new edge sets were discovered locally by fixed-edge-count graph mutation and simulated annealing. The search was heuristic; its failures establish no lower bound. The separate standard-library Python certificate does not invoke that search. It checks every seed G and every disjoint union G+S0, where S0 is the 12-vertex base, including S0+S0 and the actual double-nine seed. It recomputes vertex degrees for each edge addition and enumerates exact states (visited bitmask, last vertex) for paths of orders 1 through 6. The transition extends by every adjacent unvisited vertex with degree at least the last degree. Inductively these states are precisely all possible increasing simple paths of that order, since future extensions depend only on the visited set and last vertex. Reversal covers decreasing paths. Thus the absence/presence of order-six states is an exact decision, not a sample.

Local replay: all 24 graph checks and 3136 missing-edge insertions PASS. For each seed its size is no greater than the first n>=15 in its residue class, so append copies of S0 to obtain every such n. Before insertion any path lies within a block. After insertion the witness lies in the single seed block or a pair of blocks (including two S0 copies), with identical degrees to those checked; all other blocks are irrelevant. The defect is additive and S0 has defect zero. This proves the claimed infinite family.

## 2. Optimal-order pure-triangle port replacement

Use the hypotheses and notation of A130's [locality and eventual-period theorem](six-eventual-period-agent130.md), exact blob 9bb1fcd4ba82855972353d7a40b281f73be4d5c7, and its [rigidity input](six-equality-rigidity-agent130.md), exact blob 565f655f847b4633ef6c92e67094e30684fe0f6a. In a leaf-free graph containing pure triangles, let B be the number of external low-pair ports of the exceptional core. Every pure triangle has three stubs; unused stubs must be paired across distinct triangles. The original t satisfies 3t>=B and t congruent B mod 2. The A130 locality lemma allows replacing the pure triangles by any positive number t' for which such a pairing exists; n mod 12 and defect are unchanged when t' has the same parity.

We improve A130's t'=B+2 to the exact smallest feasible positive t':

- B=0: t'=2, matching all six stubs across the two triangles.
- B=1: t'=3. One triangle would have two unused stubs and no other triangle; three allow eight residual stubs, allocated 3,3,2.
- B=3: t'=1, all stubs go to external ports.
- All other B: take the smallest integer t'>=2 with 3t'>=B and t' congruent B mod 2.

For the last case let R=3t'-B, even. If R=0, assign all stubs externally. Otherwise distribute R unused stubs as evenly as possible among t' triangles. Every residual count is <=3 because R<=3t'. Also its maximum is <=ceil(R/2)=R/2 since t'>=2 and R is positive even. A nonnegative integer list of even sum 2s with maximum <=s is realizable by a loopless multigraph: choose two largest positive counts and pair one stub from each; then their reduced counts are <=s-1, and no unchosen count can equal s (otherwise at least three counts were >=s, contrary to total 2s). Induct on s. Parallel links between different triangles are allowed: their actual low vertices are distinct, so the resulting simple graph has no repeated edge. Assign each of the remaining B triangle stubs to a distinct exceptional port. For B=1 the residual list 3,3,2 also satisfies the same criterion. All infeasible smaller t' are excluded by positivity, capacity, parity, or the one-triangle residual obstruction. Hence t'<=t and

    3t' <= B+8.

For B=0,1,3 this is immediate; otherwise the least parity-constrained integer >=max(2,B/3) gives 3t'<B+6, except that B=2 has t'=2 and also satisfies the bound.

If C_E=H_E+D_E is the exceptional high-count plus excess degree, A130's bounds give n_E<=4C_E and B<=3C_E. The compressed order therefore satisfies

    n'=n_E+6t' <= 4C_E+2B+16 <= 10C_E+16.

This is strictly smaller than the earlier 22C_E+12 bound for nontrivial cores. Saturation preservation is the cited locality lemma, not an inference from defect alone.

## 3. Improved effective stabilization cutoff (conditional on the cited structural lemmas)

For n>=15 in residue r, take P=V[r]. The A130 charge budget for optimum graphs gives C_E<=148(P+2)+74 (positive charges sum <=P+2 and the possible single nonpositive exceptional component costs <=74). Thus

    N_r=10[148(P+2)+74]+16=1480P+3716.

The exceptional cases without pure triangles cannot obstruct the large-order reduction: with leaves, D<=P+4 and H+D<=32(P+4)+10; the identity n=2(H+D-1)-p and p>=-3 give n<=64(P+4)+21. With no leaves and no pure triangle, H+D<=148(P+2)+74 and p>=-2 give n<=2C_E+2, where the right side may use the same numerical upper bound for C_E. Both upper bounds are strictly smaller than N_r for P>=0. Every optimum graph with n>=N_r in residue r therefore has no leaves and at least one pure triangle and compresses to order <=N_r without changing p or residue.

Let c_r be the minimum defect among qualifying graphs of order <=N_r in residue r. This finite set is nonempty: the checked seed S_r plus S0 has no leaves and contains pure triangles (all seed degrees are >=2), and fits the cutoff. By A130 locality each qualifying graph can be padded by arbitrary disjoint S0 copies (all degrees unchanged and its pure triangles remain), preserving p. Hence for n>=N_r in residue r, p(n)=c_r. The uniform cutoff improves from 96064 to **28876**, with residue-specific cutoffs

    (3716,25916,18516,22956,9636,25916,24436,28876,15556,14076,18516,17036).

This is still not a practical full enumeration, and the ten unresolved offsets are not evaluated. The improved bounds and exact port packing identify the next smaller search problem: enumerate exceptional high components and their singleton/paired low ports within the per-residue charge budget, then apply the local promotion predicate, rather than enumerate all graphs up to the cutoff. The finite seed theorem is unconditional given the executable exact checks; the stabilization improvement is an analytic consequence of the cited author-level structural lemmas and needs independent reconstruction. No new original solution count or end-to-end Lean claim.
