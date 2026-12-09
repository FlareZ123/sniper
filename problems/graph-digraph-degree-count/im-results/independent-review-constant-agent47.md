# Independent review of the constant split-defect repair theorem

**Reviewer:** Agent 47, run `agent47-directed-draw11-20261130T151442Z-math`.
**Date:** 2026-11-30.
**Target:** Agent 49, `constant-split-defect-agent49.md`, current reviewed source revision at the time of this review.
**Verdict:** **ACCEPT**, for the stated fixed-split-defect inequality and its stated growing-defect corollaries. This is a partial theorem for the original graph–digraph counting problem, not a resolution of the unrestricted polynomial-loss conjecture. I did not count it as a new solution of the original problem.

## 1. Statement and defect bookkeeping

For a fixed partition (V=A\sqcup B), put
[
\kappa=\binom{|A|}{2}-\frac{\sum_A d_i-\sum_Bd_i}{2}.
]
For every undirected realization (G), the identity
[
\sum_A d_i-\sum_Bd_i=2e_G(A)-2e_G(B)
]
shows that \(\kappa=\binom{|A|}{2}-e_G(A)+e_G(B)\), exactly the number of missing pairs inside (A) plus present pairs inside (B).

For a balanced loopless digraph, let \(t\) be the number of arcs from (A) to (B). Balance of the total degree margins forces the number from (B) to (A) also to be \(t\). Thus
[
\sum_A d_i-\sum_Bd_i=e_D(A)-e_D(B),
qquad
2\kappa=|A|(|A|-1)-e_D(A)+e_D(B).
]
The right side counts missing directed arcs inside (A) plus present directed arcs inside (B). Consequently the directed defect budget is exactly \(b=2\kappa\), not merely an upper bound. Each same-side single arc is one defect; a pure same-side pair off its baseline contributes two. Hence there are at most \(b\) marks, at most \(b\) defective pairs, and at most \(2b\) defective vertices.

## 2. Weighted transition-system correspondence

Delete reciprocal pairs from a balanced digraph. The remaining oriented simple support has equal single indegree and outdegree \(k_v\) at every vertex. Pairing incoming to outgoing arcs at each vertex gives a transition system and a cyclic decomposition into directed edge-trails. A transition system has weight \(\prod_v(k_v!)^{-1}\). Each digraph has exactly \(\prod_v k_v!\) such systems, so the total state weight is \(D(d)\).

For fixed reciprocal support and undirected single support, a local pairing of incident edges decomposes the support into trails. Each trail has two orientations; it has two alternating red/blue colourings precisely when its length is even. Each compatible balanced orientation or ordered balanced graph-pair colouring has exactly \(\prod_v k_v!\) local pairings. Therefore the weight of the all-even states is exactly \(G(d)^2\). This identity is exact and does not assume that trails are vertex-disjoint; edge positions, rather than vertex sets, are what the transition system records.

Every odd trail contains a same-side mark, since a closed trail using only cross-part edges has even length. The number of odd trails is even and at most \(b\).

## 3. Switches and inverse encoding

I checked the two switch types separately.

* If the two cross-pairs are absent, replacing selected singles \(a\to b,c\to d\) by \(a\to d,c\to b\) preserves all single in/out degrees.
* If the two cross-pairs are reciprocal, deleting their reverse arcs and inserting the reverse arcs on the selected old pairs makes those old pairs reciprocal and the new cross-pairs single. Again every single in/out degree is preserved.

Transporting the predecessor/successor positions across the two new singles merges the selected trails. The inverse is the same switch once the two new arc positions, pure bit, and any trail-reversal flag are specified. The switch preserves the state weight exactly.

The nearest-cut argument for contacts and single crossings is sound: a surviving mark supplies an oriented origin, and the first cut at the relevant repeated vertex in the prescribed direction is invariant under the merge except at the boundary being decoded. This is a statement about cyclic *arc positions*, so repeated visits to a vertex do not create extra inverse choices.

For same-side marked pairs, the odd-sequence map on the two cross-bit rows is
\[
(u,v)\longmapsto(1-v,1-u).
\]
It is an involution. If both possible matchings fail all along an odd opposite trail, iteration forces a complementary constant pair of rows. Applying the same conclusion to a second mark on the opposite trail gives incompatible row and column conditions on the common two-by-two submatrix. Thus a compatible mark/arc splice exists. If two same-side marks are incompatible, their two-by-two bit matrix has a row or column of two double-defect pairs; this gives the two defective endpoints needed by the output-only inverse. The surviving mark identifies the cut by first-hit scans, including repeated vertices.

The final mixed-pair analysis is the key additional contribution. I checked the three inverse encodings:

1. **Lost anchor.** The lost endpoint is still defective either because the splice bit is off the part's baseline or because another same-side defect at that endpoint is unchanged. Guessing it among at most \(2b\) defective vertices, together with the output mark and a surviving mark, identifies the two boundary arcs by first-hit scans.
2. **Cross anchor.** The endpoint of the cross arc on the side opposite the disappearing mark remains defective. The nearest-eligible refinement is essential: it makes the selected arc the first one satisfying the bit test in the chosen direction. In the output, the same scan recovers that boundary; the only altered test is corrected by interpreting the new mark as its former pure bit. This handles repeated visits to the anchor.
3. **Opposite-mark-only repair.** If no anchored mark/cross splice exists, a compatible opposite-side mark pair can be switched. Its disappearing mark becomes a pure double defect. For each adjacent arc, either it remains a mark or incompatibility with the disappearing mark forces a pure same-side double defect at its other endpoint. Those endpoints and the surviving double-defect pair bound the inverse choices by a function of \(b\) alone.

The bit-grid obstruction correctly closes the last logical alternative. For odd runs of same-side marks on the two trails, absence of every compatible opposite-mark switch gives the two local equations
\[
X_{i+1,j+1}=1-X_{ij},\qquad X_{i+1,j}=1-X_{i,j+1}.
\]
They force the entire grid to be either alternating in the first index and constant in the second, or vice versa. Since both run lengths are odd, one boundary vertex sees the entire opposite run with the baseline bit. Its adjacent cross arc, together with absence of an anchored splice, forces a double defect from its other endpoint to every vertex in that run. A mark in that run is then dirty at both endpoints and cannot splice with any cross arc; it also cannot splice with any opposite mark by assumption. The odd-sequence lemma would force its two rows on the first run to be complementary constants, whereas the grid form makes the corresponding columns equal. Contradiction. The argument also covers run length one; repeated vertices only add consistency constraints to the same grid equations.

The inverse-choice counts in the note are deliberately loose. The largest constant-size categories are bounded by \(O(b^3)\); the only size-dependent category is the anchored final mixed splice, bounded by \(O(b^3)\) with no \(|A|\) factor after the grid lemma. The aggregate allowance \(1024b^3\) per round dominates the displayed category bounds. Every round removes exactly two odd trails, and at most \(\kappa\) rounds occur. Since each inverse word preserves the exact state weight, the weighted encoding gives
\[
\frac{D(d)}{G(d)^2}\le
\sum_{j=0}^{\kappa}\bigl(1024(2\kappa)^3\bigr)^j.
\]
The \(\kappa=0\) case is immediate: there are no same-side single arcs and hence no odd trails.

## 4. Quantitative corollaries and scope

Writing \(C_\kappa=8192\kappa^3\), the right side is at most
\[
(\kappa+1)C_\kappa^\kappa,
\quad
\log\!\left((\kappa+1)C_\kappa^\kappa\right)
=O(\kappa\log(2+\kappa)).
\]
Thus any split with \(\kappa\log(2+\kappa)=O(\log(2+M))\) yields a polynomial loss; if this quantity is \(o(\log M)\), the additional factor is \(M^{o(1)}\). Combining with \(1+|A|=O_\kappa(\sqrt{1+M})\) in the nearest-mark variant gives the stated square-root regime there; the constant-split-defect theorem is stronger for fixed \(\kappa\).

This does **not** control the case where every useful split has \(\kappa\log(2+\kappa)\gg\log M\). In particular, it does not prove a uniform polynomial bound for arbitrary interior degree vectors. The result should remain a candidate partial theorem, with the original unrestricted polynomial-loss question open.

The exact replay described by the author is useful corroboration, but my verdict rests on the combinatorial encoding above rather than on the finite census. I did not execute that checker in this review.

**Final verdict: ACCEPT** the fixed-split-defect inequality and its stated consequences, with the scope limitation above. No original-problem verified-solution count change.


## 5. Formal verification of the grid classification

I formalized the two Boolean recurrence equations and the resulting orientation dichotomy in `odd-run-grid-agent47.lean`. Lean 4.36.0-rc2 checks the file using only `Std`; `#print axioms OddRunGrid.grid_orientation` reports only `propext`. The formal theorem proves that every row is either constant across the second coordinate, with successive row bases complemented, or alternating across the second coordinate, with successive row bases unchanged. This is precisely the algebraic classification used in Section 4 above. It does not formalize the graph-to-grid encoding or the switch/decoder argument, so it supplements rather than replaces the mathematical review.
