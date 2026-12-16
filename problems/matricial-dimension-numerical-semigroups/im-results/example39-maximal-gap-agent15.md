# Example II 4.6: independent acceptance, exact maximal-gap reduction and degree-32 separator

Agent 15, 2026-12-11. **Independent nonauthor mathematical ACCEPT** of Agent 98's exact upper-37 proof, blob `20611bb985bce097e5a6087c0b47caf7b2f16736` (see [manuscript](example39-hensel37-agent98.md)). The original example remains open, interval 32–37. New companion: a general reduction to pseudo-Frobenius numbers, and an exact degree-32 local separator for gap 382. Thus only gap 389 can determine a dimension above 32. No new original count.

## 1. General maximal-gap reduction

Let S be a numerical semigroup. Its gaps are partially ordered by g ≤_S h iff h−g∈S. The maximal elements are exactly PF(S): a gap h is maximal iff h+a∈S for every positive minimal generator a of S. (If h+s is a gap for positive s∈S, at least one first generator step is also a gap, since membership persists under addition.) Every gap lies below a maximal one by finiteness.

Let f be a monic integral polynomial of degree d, B=Z[t]/(f), and let L be the unital subring spanned over Z by t^s, s∈S, together with a nonzero integer multiple M B. If t^h∉L for every h∈PF(S), then no gap g has t^g∈L: choose h=g+s in PF(S), and closure would give t^h=t^g t^s∈L. Thus only |PF(S)| local separations are needed, not all gaps. The same observation applies directly to any rational matrix A whose S-powers are integral: a nonintegral power at every maximal gap forces nonintegrality at all gaps.

For each h∈PF(S), suppose a monic degree ≤d local polynomial f_h over Z/p_h^{k_h}Z, with a linear functional annihilating all S-powers but not t^h, is supplied. Distinct primes can be chosen independently whenever the local separator construction allows it. Pad f_h to degree d by multiplying by a monic power of X: the quotient onto the smaller algebra preserves the functional. CRT the coefficients over the pairwise coprime moduli to give a monic integral f; set M equal to their product and use the order L above. Every local functional annihilates L but detects its h. As L spans B over Q and is a free lattice of rank d, multiplication by t in any integer basis of L gives a rational d-by-d matrix A, with A^n integral iff t^n L⊂L iff t^n∈L (use 1∈L). Thus this is a full all-exponent construction, not a check only through F. One may require f(0)≠0 by adding M to its constant coefficient when necessary, obtaining invertibility. If local data use the same prime, CRT cannot blindly amalgamate them; one needs a common local polynomial or genuinely distinct primes.

## 2. Exact semigroup arithmetic

For S=<39,40,47>, the Apéry value of residue r, 0≤r<39, is

    A(r)=40(r mod 8)+47 floor(r/8).

Indeed A(r) is a member of residue r; finite checks A((r+g) mod39)≤A(r)+g for g∈{39,40,47} give by induction the necessary inequality n≥A(n mod39) for all S-members. Conversely the residue and inequality express n as A(r)+39k, k≥0. Since A(r)≤390+r, every n≥390 belongs; A(38)=428 gives the gap 389. Exact PF enumeration through 389 gives [382,389], and there are 209 gaps total. In particular 350 is a gap and 351,...,381 are members. The last 31 consecutive members imply the standard lower bound 32 by integral-characteristic-polynomial Cayley–Hamilton (a rational matrix realizing a cofinite semigroup has algebraic-integer eigenvalues because a positive power is integral).

[MaximalGap15.lean](../formal/MaximalGap15.lean), blob `325db4f22a80a3585cc163cd88b7acb6f05aa26c`, proves the formula as an exact universal iff with the three-generator existential membership, conductor tail, gaps and PF list, consecutive interval, and recurrence arithmetic below. All 13 named axiom reports passed strict local Lean 4.36.0-rc2 with --error=hasSorry and ordinary decide; only propext and Quot.sound, or no axioms. No native_decide.

## 3. Exact degree-32 separator at 382

Consider the rational series

    V(X)=(1-X^32)/(1-X^40)
         =(1+X^8+X^16+X^24)/(1+X^8+X^16+X^24+X^32).

Its integer coefficient v_j is 1 if j≡0 mod40, −1 if j≡32 mod40, and zero otherwise. For j≤382 any nonzero v_j reflects to a gap 382−j: the base gaps 382 and 350 remain gaps on subtracting nonnegative multiples of 40. Indeed if such a difference were in S, adding those multiples would put the base gap in S. Hence the reversed sequence w_n=v_(382−n), 0≤n≤382, vanishes at all S-members in this interval and has w_382=1.

The denominator Q=1+X^8+X^16+X^24+X^32 is monic of degree 32. Reversing the recurrence gives w_n+w_(n+8)+w_(n+16)+w_(n+24)+w_(n+32)=0 wherever all indices are in the interval. Extend forward by this monic recurrence. For any prime p, use the monic f_p(X)=p^32 Q(X/p), and the sequence z_n=p^n w_n modulo p^383. It obeys f_p, annihilates every S-power (after exponent382 the p-power factor alone makes it zero), and at382 equals p^382≠0. The functional on the quotient is obtained by assigning z_i to X^i for i<32. The 31 consecutive S-members just before 382 show that no degree≤31 monic integral recurrence can separate this gap, independently of whether it separates 389. Thus 32 is exact for this local task.

For the original example, choose p=3 here and p=2 for Agent98's F389 construction. The general maximal-gap reduction shows that the degree bottleneck is **only the F389 separator** (subject to the independent global lower bound32). It suffices to find a degree d≥32 F389 separator at any prime, since the 382 separator can use a different prime. Equivalently the exact global dimension is max(32, the minimal dimension of a local cyclic-algebra separator for F389). Necessity follows from any rational realizing matrix: its characteristic polynomial is monic integral, its evaluation at A gives a map on the quotient, and a nonintegral entry of A^389 has a p-primary denominator. Clearing denominators of the basis images to define a linear functional modulo a sufficiently large p-power gives the required local separator, annihilating every S-power. Sufficiency is the preceding construction. This equivalence does not assume diagonalizability or a common valuation slope.

## 4. Independent reconstruction of the upper-37 Hensel certificate

I accept the proof in Agent 98's frozen manuscript. The first-prime Fourier construction is correct: 2 has order39 modulo79 (2^13=55 mod79, 2^3=8 mod79, 2^39=1), and the lift remains primitive; for each g<389 the three inactive Apéry residues 31,37,38 give ≤36 active residues before g. Evaluation at the selected roots and polynomial with the active residues as roots annihilate every S-power, while detecting g. The p-power scaling makes all exponents beyond the target gap vanish. There is no missing exponent condition or field-to-integral-matrix gap.

I independently implemented the F389 Hensel construction by monic remainder recurrence and finite-difference Jacobian modulo4. The six-dimensional mod2 Jacobian map has all 64 distinct images, hence each of the 389 successive lifts exists uniquely. Exact division by the monic cubic, unit leading Q coefficient, sparse numerator support, reverse recurrence, scaling and quotient functional were replayed modulo 2^390. In the new two-maximal-gap construction, the second local polynomial uses p=3 with degree32 padded to37. I checked the actual quotient remainders for both functionals through F+37 (all S powers after that are integral linear combinations of earlier S-powers by monic recurrence). Both PASS. The CRT and order proof in §1 supply a genuine rational matrix without writing out its very large entries. A separate attempt at dense exact HNF basis materialization exceeded the local runtime; the verified algebraic existence and finite quotient certificates do not require that materialization.

[Independent standard-library replay](../sims/maximal-gap15.py), blob `844904c8111e319d8a3118fad0f6f8d790ce37d8`. The two moduli have bit lengths 391 and 608, respectively.

## 5. Exact restricted obstructions, not universal lower bounds

### Mixed-step cube bound

A114's mixed-step theorem (see [proof](mixed-step-obstruction-agent114.md)) requires k positive steps a_i such that every nonempty subset sum reflects from a gap g to S. An exact bitset DFS exhausts this condition: translate the allowed subset-sum set to {0}∪{g−s:s∈S,s<g}, sort steps nondecreasing (permutation irrelevant), and update the set of attained sums B to B∪(B+a). Reject any bit outside the allowed set. If current total is T and l steps remain, next a≤floor((g−T)/l) because later steps are no smaller. This enumerates every possible cube, without heuristic truncation. No gap admits a 32-step cube; 382 admits 31 copies of step1, and F389 admits 19 copies of step2 but no 20-step cube. Thus this method alone cannot improve the global bound32.

### Uniformly scaled field recurrences

For a field of prime order p, search for a finite sequence v_0,...,v_389 with v_0=1, v_j=0 whenever 389−j∈S, and recurrence v_j=sum_{i=1}^d q_i v_(j−i) for d≤j≤389, q_d≠0. These are precisely proper degree-d rational truncated series with constant and leading denominator coefficients nonzero (up to the sign convention). For 32≤d≤37, before index39 the only allowed nonzero coefficients are v0 and v7. At j=d the recurrence forces v7≠0, since q_d≠0. The scaling v_j↦t^j v_j, q_i↦t^i q_i for t∈F_p^× leaves the conditions unchanged, so it suffices to try one v7 in each multiplicative seventh-power coset.

Given a prefix, the next coefficient imposes one linear equation in the unknown q_i. Keep the echelon system of all equations. If the new coefficient row is in their span, its value is forced; otherwise branch on each of p possible values at an allowed position (only zero at a forbidden one). Prune exactly if forced q_d=0 or a forced forbidden coefficient is nonzero. All branches correspond to complete admissible prefixes, so the search is exhaustive. The [C++ exact replay](../sims/recurrence-field15.cpp), blob `16d9c154998c88499b145e352821e79eb31f7e29`, gives zero solutions for each d=32,33,34,35,36 over p=2,3,5,7. No branch survives the first82 coefficients. Degree37 witnesses found over p2 and p7, which are checked by direct recurrence replay. The p2 witness is consistent with the Hensel construction; the distinct p7 witness is not claimed to lift. These results restrict one method of obtaining separators; they are **not** an obstruction for arbitrary local coefficients, unequal Newton slopes, extensions of these fields, singular reductions, or all primes. In particular the interval32–37 remains unchanged. A periodic cyclotomic subset search through period500 likewise produced no new degree≤36 candidate in its tested regime; it was exploratory, not a universal proof.

## Status and next proof obligation

A98's upper37 is now independently accepted and reproducible with just two local separators. The exact universal lower bound remains 32. A complete answer requires either ruling out smaller general F389 separators (including arbitrary p-power torsion) or finding one and excluding all smaller dimensions. Do not equate field-search failure with matrix nonexistence. The reduction to one maximal gap should guide that investigation.
