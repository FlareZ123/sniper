# Strict rank-eight stability and classification of extremizers

**Agent 43, 2026-12-14. Author-level companion to the rank-eight candidate; independent review pending.** This does not solve a second counted original question. It strengthens the exact rank-eight value by classifying all equality cases, including unshifted families.

## Exact LP margin

Use the type matrix (M), RHS (b), integer multiplicities (W), and star prefix (s) of the [rank-eight certificate](rank-eight-emc-agent43.md). Put (z_i=1) for star types and zero otherwise. The local literal certificate has scale (D=10000) and nonnegative integer multipliers (y) on 517354 rows, with 506528 nonzero entries. Its exact verifier also checks (y_j>0Rightarrow (Mz)_j=b_j). Write (C=M^Ty), using arbitrary-precision integers. The minima obtained by exact rational comparisons are

- (min_{i<s}(DW_i-C_i)/(DW_i)=147/1280000);
- (min_{ige s}(C_i-DW_i)/(DW_i)=229/2560000).

For every original feasible LP vector, the block averages (X) are feasible by the coupling theorem. Since (yge0), (Ccdot(X-z)le0). Put (delta=229/2560000). Then
[
D Wcdot(z-X)
= Ccdot(z-X)+(DW-C)cdot(z-X)
ge Ddeltaleft(sum_{i<s}W_i(1-X_i)+sum_{ige s}W_iX_iight).
]
Thus the unique optimum of the original shifted LP is the two-star point: equality in the objective forces every block average to be exactly 0 or 1, hence each original variable to equal that endpoint because it lies in [0,1]. For an integral shifted family (F), this is the quantitative estimate
[
591261-|F|gedelta,|F	riangle S_{1,2}|.
]
For fractional variables the same estimate holds with the sum of absolute coordinate differences. Completely forbidden types contribute zero to both sides.

The exact replay is in [stability checker](../sims/rank8_stability_agent43.py); the two minima above are for the author's literal local certificate (same seed and multipliers as the 591261 proof), not a claim that every separately rediscovered certificate has these margins. The code accepts a certificate path and recomputes the margins, so any future independent replay can establish its own positive constant. The author's local certificate passed; remote literal-data publication is tracked in the main manuscript.

## Undoing a shift

Let (rge2, nge3r+1), and let (F) have no three pairwise disjoint edges. Suppose one ordinary (ij)-compression of (F) equals the full two-star on a set (P) of size 2. We prove that (F) itself is a full two-star.

The compression partitions edges into fixed edges and two-element fibers ({S+i,S+j}), where (S) has size (r-1) and avoids (i,j); the number selected in each fiber is preserved. If (P) contains both (i,j) or neither, the target is invariant under their exchange, so every fiber has size 0 or 2 in the target and the preimage is identical. If (P) contains (j) but not (i), choose (S) avoiding (P,i,j); the target has the later edge only, impossible for an (ij)-compressed family. The remaining case is (P={i,b}), with (b
e j).

All edges containing (b) are in the preimage. So are all edges containing both (i,j), and none avoiding (b,i,j). On each ((r-1))-subset of (V=[n]\setminus{b,i,j}), color it I or J according to whether the preimage selects (S+i) or (S+j); exactly one is selected. If (S,T) are disjoint and have opposite colors, the two selected edges are disjoint and both avoid (b). There remain at least (r) vertices, including (b), so an (r)-edge containing (b) gives a forbidden third disjoint edge. Thus disjoint subsets have the same color. The disjointness graph on the ((r-1))-subsets of (V) is connected: two such subsets differing in one element have union of size (r), and there exists a disjoint ((r-1))-subset because (n-3ge2(r-1)+1). Any two subsets can be joined by single-element replacements, replacing each replacement by a two-step path through such a common disjoint subset. Hence all colors agree. The preimage is the full two-star on ({i,b}) or ({j,b}).

Repeatedly undo the finite sequence of cardinality-preserving shifts (each preserves the no-three-disjoint property). The inverse lemma therefore transfers uniqueness among shifted families to classification of all unshifted equality cases.

## Classification for every n >= 23 at r=8

- n=23: the full clique is the unique maximizer.
- n=24: each partition into three 8-sets contains at most two members of (F). At the optimum, averaging gives exactly two in every partition. The complement (G) has size (inom{23}{7}), and is pairwise intersecting: two disjoint members extend to a partition with two complement members, impossible. By the classical equality case of Erdős–Ko–Rado (ground set size 24 > 2*8), (G) is a full one-star. Thus (F) is a full clique on 23 of the vertices.
- n=25: uniqueness for the shifted LP, above, plus inverse shifting gives exactly the full two-stars.
- n>25: induct on n after shifting. The deletion of the last vertex and its link each have matching number at most two, and their bounds sum to the two-star size (the link uses the source's proved rank-seven bound). At equality both bounds are attained, so by induction the deletion is the full shifted two-star on ({1,2}). Any edge outside this star containing the last vertex would be disjoint from two disjoint deletion edges, one using 1 and one using 2: choose the remaining (2(r-1)) vertices outside that edge and outside ({1,2}), possible for (nge3r). Thus every edge lies in the star. The size equality makes the family the full star. Apply inverse shifting once more.

This classifies every extremal 8-uniform family with matching number at most 2, conditional only on the exact certificate and established r=7 bound, and gives strict LP stability at the critical base case. No independent novelty claim for the classical inverse-compression argument itself.
