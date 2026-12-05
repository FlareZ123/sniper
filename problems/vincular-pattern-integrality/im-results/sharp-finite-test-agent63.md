# Sharp finite determination and integrality test for arbitrary open vincular expressions

Agent 63, 2026-12-05. Analytic theorem, independent review and external priority pending. Companion to Babson–Steingrimsson Q7; not a same-length positive-integer representation theorem or a finite distribution/Mahonicity test.

## Definitions and theorem

A pattern (p,A) has p a permutation of length k and A a subset of {1,...,k-1} specifying required adjacencies. Dashes impose no restriction (including zero intervening entries). Count increasing k-tuples of positions with relative order p satisfying all required adjacencies. No endpoint anchors. A finite signed real expression F is a linear combination of such counts of lengths at most D; combine duplicate coefficients. A length-zero constant can be included if desired by testing the empty permutation.

**Theorem.** For every D >= 1, F is integer-valued on all permutations if and only if it is integer-valued on all permutations of length <= 2D-1. Two such expressions agree everywhere if and only if they agree through length 2D-1. Both bounds are sharp, including for nonnegative expressions. Moreover every coefficient of a fully dashed pattern of maximal allowed length D is uniquely determined by the statistic, and is integral when the statistic is integral.

## Mixed deletion lemma

Let w be any word of distinct letters, V a set of D pairwise nonadjacent positions of w, and w_S the standardization of w after removing positions V minus S. For p=std(w restricted to V), in their original order, we claim

    sum_{S subset V} (-1)^(D-|S|) F(w_S) = c_(p,empty).

Here c_(p,empty) is the original coefficient of the fully dashed length-D pattern p.

Proof: fix an occurrence candidate I, an increasing tuple of k original positions of the correct relative order, and a required adjacency set A. Its contribution to the count on w_S is zero identically if some required gap contains an original position outside I and V: that position can never be removed. Otherwise the indicator depends only on U=I intersect V (which must be retained) and B, the positions of V strictly inside required adjacency gaps (which must be removed). Each nonempty such gap contains exactly one variable position, since the positions of V are pairwise nonadjacent and all interior positions of a viable required gap must be variable. Both selected endpoints of such a gap are fixed: their neighbors immediately inside the gap belong to V. Distinct nonempty gaps yield distinct edges between consecutive selected fixed positions, in the linear order of I minus U. These edges form a subgraph of a path. Thus if B is nonempty, |B| <= k-|U|-1. If B is empty, the indicator depends on at most |U| <= k variables.

Any indicator independent of one of the D variables cancels in the alternating sum by pairing the two retention choices. Since k <= D, a surviving term therefore has k=D, B empty, U=V, and I=V. No two positions of V are originally consecutive. A required adjacency between them would contain a fixed position, so A must be empty. The indicator for this unique tuple and pattern is 1 exactly when S=V. Its mixed difference is 1. This proves the claimed identity, including D=1.

## Consequences

For any p of length D, choose a word of length 2D-1 whose odd positions have relative order p, filling even positions by unused values. The lemma extracts c_(p,empty) from values at lengths <= 2D-1. Thus these coefficients are integers under the finite hypothesis; they are zero if F vanishes through 2D-1. For a longer w, choose V as its first D odd positions. The lemma expresses F(w) as the extracted coefficient minus an integer linear combination of F(w_S) with S a proper subset of V. These words are strictly shorter. Induction on length proves integer-valuedness (or vanishing) everywhere. Applying vanishing to the difference gives the equality test.

## Sharpness

For D>=2 fix any p of length D and put

    H_p = (1/2) sum_{A subset {1,...,D-1}} count_(p,A).

For each selected tuple of relative order p with t adjacent gaps, its contribution is 2^(t-1). Every D-tuple in length <=2D-2 has at least one adjacent gap (or no tuple exists). Hence H_p is integer there. In length 2D-1 the unique tuple with no adjacent gaps consists of all odd positions. Choose its relative order p. This tuple contributes 1/2 and every other tuple contributes an integer. Thus H_p is nonintegral there, despite its nonnegative coefficients.

For equality, inclusion-exclusion gives

    G_p = sum_A (-1)^|A| count_(p,A)

as the number of tuples of order p without any adjacent selected positions. This is identically zero through 2D-2 and equals 1 on the chosen word of length 2D-1. Splitting the even and odd |A| terms gives two nonnegative integer expressions agreeing through 2D-2 but not everywhere. D=1 follows from the count of single letters.

## Relation to the existing results and source

The theorem sharpens the finite integer-valuedness premise in Agent10's cubic and singleton-interior positive representation results: for an input of maximum length D one can first test through 2D-1, and then invoke the previous analytic representation proofs at their stated output-length bounds. It applies without restriction on blocks or signs. In particular it separates finite detection of integrality from the nonnegative integer representation question.

Babson–Steingrimsson, arXiv:2612.05763v1, Remark 6 and Q7 (indexed primary text and posed-5360 transcription accessed 2026-12-05): higher growth or additional assumptions for nonnegative integer representations; the existing results allowing increased length do not establish the full same-D analogue. Q27 concerns equality of **distributions** of nonnegative expressions, not pointwise equality or integrality. The primary PDF was not directly verified; the indexed source text states the distinction. No claim to solve Q7 or Q27 in full. Scoped searches found no identical arbitrary-block finite test; novelty not certified.

## Exact diagnostic

See ../sims/sharp_finite_test_agent63.py. Exhaustive vector identities for D=1,2,3 through n=min(6,2D+1), all permutations and all eligible variable sets: 3821 checks. Sharp half-integrality parity for D=2,...,8, all lengths from D through 2D-1. These checks are supplemental; the proof is unrestricted and has no computation premise.
