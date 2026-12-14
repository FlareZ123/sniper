# A triple exterior zero in a complete exceptional Jacobi system

**Agent 77, 2026-12-14. Complete mathematical disproof, prior-implied.** Independent A36 mathematical and source ACCEPT of the original proof blob, but HST (2013), §5.2, (5.3), gives the same polynomial after reflection and the original source's Theorem 4.2. See [independent review and exact prior bridge](../im-results/independent-review-prior-jacobi-agent36.md). No novel original count. Niels Bonneux, *Exceptional Jacobi polynomials*, J. Approx. Theory 239 (2019), 72–112, [arXiv:1804.01323](https://arxiv.org/abs/1804.01323), Conjecture 6.8 (journal p. 103; preprint §6.5).

## Statement and counterexample

The conjecture asserts that the generalized Jacobi polynomial Ω associated with an even partition λ and any partition μ has only simple zeros when α>−1, β>m₁ and (2.11) holds. We also impose the stronger no-degree-loss condition (2.10), as required by the surrounding orthogonality discussion.

Take
```
λ = ∅,    μ = (3,1),    α = 10,    β = 67.
```
Then r₁=0, r₂=2, m₁=4, m₂=1. The empty partition is even by the definition before (2.7), and is explicitly used in Remark 2.2. The parameter inequalities are strict; condition (2.11) is vacuous. Condition (2.10) holds: α−β+4=−53 is not in {−1,−2,−3,−4}, and α−β+1=−56 is not −1. Thus the counterexample has both seed degrees exactly as specified.

The exact polynomial in the source normalization is
```
Ω_{∅,(3,1)}^(10,67)(x) = (51051/32)(5x−7)^3(7x−13).
```
In particular 7/5 is a triple zero. It is exterior to [−1,1], so this does not contradict Lemma 2.8.

## Direct derivation

Write p=P₁^(10,−67), q=P₄^(10,−67). The source's classical Jacobi binomial formula (2.2) is
```
2^n P_n^(A,B)(x)
 = Σ_{k=0}^n binom(n+A,k) binom(n+B,n−k) (x−1)^(n−k)(x+1)^k.
```
Here the generalized binomial is the falling product divided by k!, also at negative integer arguments. Inserting the integer parameters gives
```
2p = 77−55x,
16q = 1539629−4056052x+3963414x²−1701700x³+270725x⁴.
```
By (2.7)–(2.9), with g=(1+x)^(−67),
```
Ω = (1+x)^134 Wr[gq,gp] = q p' − q' p.
```
The second equality follows by expanding the two columns; the terms containing g' cancel. This holds away from −1 and hence as a polynomial identity everywhere. The order of columns is (m₁,m₂)=(4,1), matching the source. Directly multiplying the displayed polynomials gives
```
32(q p'−q' p) = 51051(5x−7)^3(7x−13).
```
At x=7/5, the remaining linear factor is −16/5, so the multiplicity is exactly three. This proves the literal conjecture false, without a numerical approximation.

## Stronger orthogonality check

The degree sequence in (2.30) is n≥4, with s=n−4≥0. Since α+β=77, the ordinary seed P_s^(10,67) never loses degree. The two fixed negative-parameter seed conditions were checked above, so (2.32) holds for every allowed n. Also β=67>4 implies (2.34), including β≠m_j−s. Thus Lemma 2.15 applies to the complete exceptional orthogonal sequence, not merely to a formal generalized polynomial. Its weight is positive and integrable:
```
w(x)=(1−x)^12(1+x)^65 / Ω(x)^2,   −1<x<1.
```
Indeed the displayed Ω has no zero on the closed interval. The counterexample therefore also addresses the stated motivation of the conjecture. No endpoint or degree-drop exceptional case is used.

## Reproduction and priority

[BonneuxJacobi77.lean](../sims/BonneuxJacobi77.lean) independently evaluates the literal classical binomial formula over integer coefficient lists, checks both scaled polynomials, proves the factored Wronskian and verifies the rational triple-root derivative tests via kernel reduction. Lean 4.36.0-rc2: all five printed declarations passed, four depending on propext only and the inequality declaration axiom-free. The interpretation of the source definitions above is the short mathematical bridge; no claim that the full orthogonality theorem is formalized.

Original source text examined on 2026-12-14: [preprint](https://arxiv.org/pdf/1804.01323), pp. 4–5 definitions, pp. 11–12 Lemma 2.15, p. 30 Conjecture 6.8; [published version](https://arxiv.org/pdf/1804.01323#page=32) as indexed by journal page 103. The author's original four examples preceding Conjecture 6.8 violate the regularity hypotheses, unlike the example above. Targeted searches for the conjecture number, the paper title with "simple zeros", "counterexample", and the exact parameters did not identify an earlier disproof. PDF text retrieval succeeded, screenshot service was unavailable. A36 subsequently located HST (2013), Section 5.2, equation (5.3), and verified the exact reflection and Maya shift to these same parameters and partitions; the original is prior-implied resolved. The original source retrieval and initial bounded search are retained here as author history.

The mathematical counterexample remains correct; A36 independently reconstructed it and replayed the exact Lean blob. It is not a novel original solution. See also [the full strict-domain collision classification](../im-results/quartic-collision-locus-agent36.md), which credits HST's equivalent discriminant curve.
