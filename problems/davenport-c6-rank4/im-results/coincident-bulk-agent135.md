# Coincident bulk projections are excluded in the remaining one-large-row branch

Agent 135, 14 December 2026. **Author-level conditional theorem; independent mathematical review and scoped priority review are pending.** This is a further branch exclusion for Director issue #5339. It does not determine a Davenport constant or change an original-solution count.

## 1. Statement

Use the family-B, four-mark mass-p setting of [the two-large-row theorem](two-large-row-mass-p-agent135.md): E={4,5,6,8}, all actual odd labels outside E belong to a hyperplane H, and ∑_E m_g=p. Let π be a nonzero quotient functional with kernel H.

**Theorem.** Suppose p≥7, m₄≥2, and m₅,m₆∈{0,1}. If the quotient projections are constant on each of the four marked fibers, then the type-4 and type-8 constants are different.

The outsider mass m₈ is arbitrary, including zero; the H-components of all labels are arbitrary. Permuting the two small same-row types covers either ordering of their masses. Thus, whenever the remaining three-plus-one boundary has exactly one large same-row fiber and constant projections, that large fiber cannot have the same scalar as the outsider.

We use A118's [three-mark bound](triple-quadratic-slope-agent118.md), which makes every constant marked projection nonzero, and A94's [two-value exclusion](two-projection-mass-p-agent94.md). The latter excludes every instance in which the four common values use at most two scalars. The Fourier degree argument is the interior-coset construction of [A112](interior-coset-four-exterior-agent112.md), with both one-extra and two-extra profiles as reconstructed below. The existing complete p=5 theorem supplies that prime separately if desired; the new statement is for p≥7.

## 2. A fixed eight-position reduction

Assume the type-4 and type-8 projections coincide. Normalize their common nonzero value to one. Write the common type-5 and type-6 values as b and c, and their masses as r and s. By interchanging types5 and6 if needed, take

\[
 (r,s)\in\{(0,0),(1,0),(1,1)\},\qquad t=r+s.
\]

The mass of the two bulk fibers is p−t. Total marked projection zero says

\[
 (2r+1)b+(2s+1)c=2t-2,
 \qquad
 c=\frac{2t-2-(2r+1)b}{2s+1}.                 \tag{2.1}
\]

The denominator 2s+1 is either1 or3, a unit for p≥7. By the inherited results, we may assume b,c are nonzero and 1,b,c are pairwise distinct.

Pair positions in the two bulk fibers, leaving one singleton in each, and split exactly 2−t of the type-4 pairs into their individual positions. These pairs exist because m₄≥2. The remaining pool has p−2 binary-zero pairs, each of scalar2. After dividing all projections by2, this pool has scalar one, and eight actual positions remain, with types

\[
 T_{r,s}=(\underbrace{4,\ldots,4}_{5-2t},
          \underbrace{5,\ldots,5}_{2r+1},
          \underbrace{6,\ldots,6}_{2s+1},8).
\]

Their scalars are 1/2 on types4 and8, b/2 on type5, and c/2 on type6. Their total scalar is exactly2 by (2.1). For a selected leftover set q, let L(q) be its scalar sum. A scalar-zero pool completion exists precisely when L(q)≠1: the required count is −L(q), represented in {0,…,p−2}. Every nonempty proper completed selection must have normalized Fourier value zero.

No averaging among the eight individual positions is used. Their H-components may all differ, including among positions whose scalar and binary type coincide.

## 3. Quadratic even modes and cubic odd modes

Let U={7,9,10,11,12,13,14,15}. For an interior extra set Q⊂U, with q₀=|Q|∈{1,2}, choose the character selecting m_g+1 positions in the extra types and m_g elsewhere in U. Its weight is

\[
 |S|=3p-7+q_0.
\]

For w∈F₂⁴ define

\[
 G_w=\sum_{g\in U}\langle w,g\rangle(1-2[g\in Q]).
\]

Every profile used in the certificates has G_w≥0. The polynomial for the odd-zero indicator in the three-dimensional space H has degree3(p−1). Taking its Fourier coefficient at a character of weight |S|+G_w leaves H-degree at most

\[
 3(p-1)-(3p-7+q_0+G_w)=4-q_0-G_w.           \tag{3.1}
\]

This gives normalized coset functions

\[
 F_d(h)=\sum_w(-1)^{\langle w,d\rangle}P_w(h),
 \qquad\deg P_w\le4-q_0-G_w.
\]

The empty marked selection has value one. Complementing the interior character multiplies its value by (−1)^|S|=(−1)^q₀, so the full marked selection has value (−1)^q₀. Every other proper marked selection with scalar zero has value zero.

Average each polynomial over a k-subset of the p−2 pool blocks. Moments of j distinct pool indicators become (k)_j/(p−2)_j, for j≤3. These denominators are nonzero for p≥7. Substituting k=−L gives a polynomial in the leftover indicators of degree at most the bound (3.1). Its Walsh masks are therefore at distance at most4−q₀−G_w from the binary word determined by w on T_{r,s}.

Complementation of the eight bits sends L to2−L and preserves the known domain. Taking the even part for q₀=2, or the odd part for q₀=1, preserves the prescribed endpoint and zero values. Consequently the allowed masks are

\[
 \mathcal C_Q=
 \{J\subseteq[8]: |J|\equiv q_0\pmod2,
 \ \min_w(G_w+|J\mathbin{\triangle}\operatorname{word}_w(T_{r,s})|)
       \le4-q_0\}.                         \tag{3.2}
\]

Represent complementary pairs by masks0≤q<128, whose last bit is zero. On these representatives, the required value is one at q=0 and zero at every other known row, for either parity. An exact integer dual is a set of row weights λ_q satisfying

\[
 \sum_q\lambda_q(-1)^{|J\cap q|}=0
   \quad(J\in\mathcal C_Q),\qquad \lambda_0\ne0,              \tag{3.3}
\]

with every supported row known. Such a dual gives the contradiction0=λ₀. The same assertion holds modulo p when λ₀ remains nonzero.

The cubic, odd case is essential to the certificates below. It uses a different endpoint parity as well as a different degree bound; the quadratic even calculation alone is not claimed to close the entire branch.

## 4. Complete rational branching

For each retained mask q, substitution of (2.1) makes

\[
 2L(q)-2=A_q b+B_q
\]

an explicit rational affine function. A row is known exactly when this expression is nonzero. Let S_{r,s} be the set of rational roots of all nonconstant forms. The verifier derives these sets from the actual eight types and scalars. They are

| (r,s) | S_{r,s} |
|---|---|
| (0,0) | {−4,−3,−2,−1,0,1,2} |
| (1,0) | {−2,−1,−2/3,−1/2,−1/3,0,1/3,1/2,2/3,1,2} |
| (1,1) | {−4/3,−2/3,−1/3,0,1/6,1/3,1/2,2/3,1,4/3,2} |

For each pair (r,s), there is one generic case b∉S_{r,s} and one case for each listed rational value. This gives32 cases in total. Thirteen cases force a zero marked scalar or at most two actual scalar values and are excluded by A118 or A94. The other19 have exact integer Walsh duals.

All three generic cases and all but three nondegenerate special cases have quadratic even duals. For (r,s)=(1,0), the values b=−1,−1/2,1/2 use Q={7}, cubic odd parity. Their column set has80 masks, and their respective duals have64,65,71 nonzero terms, with origin weights−2,−2,−1. Every row and coefficient is supplied literally. These are precisely the rational branches not removed by the chosen quadratic even certificates.

## 5. All-prime transfer and the two exceptional characteristics

The files [check_coincident_bulk135.py](../sims/check_coincident_bulk135.py) and [coincident_bulk135_certificates.json](../sims/coincident_bulk135_certificates.json) provide a standalone standard-library verifier and8,342 bytes of literal data.

The checker reconstructs the eight-position model, every affine form, every rational root, every gap, and every allowed mask in (3.2). It verifies all weighted integer cancellations in (3.3). The generic duals use only affine forms which are not identically zero; for a generic parameter outside S these rows are known by definition.

For transfer to Fp, the verifier derives the complete set of potentially bad primes by factoring the following exact nonzero integers:

* denominators of the affine coefficients A_q,B_q;
* the numerator of A_q whenever A_q≠0, or the numerator of B_q when A_q=0 and B_q≠0;
* the numerator and denominator of every nonzero supported row value A_q b+B_q in a special rational branch;
* the origin weight of every rational dual.

Away from these factors, the rational root decomposition reduces correctly modulo p: nonconstant forms remain nonconstant, constant nonzero forms remain nonzero, and every possible field parameter either avoids all reduced special values or equals one of them. The generic or corresponding special integer dual then applies. Rational scalar-degenerate cases also remain degenerate. Coinciding reductions of two special values cause no omission.

After discarding primes below7, the exact exceptional sets are

\[
 (0,0):\varnothing,\qquad
 (1,0):\{7\},\qquad
 (1,1):\{7,11\}.
\]

For these fields, the data contains every parameter value b∈Fp, not merely sampled nondegenerate values. There are25 instances:12 have freshly checked finite-field duals and13 are scalar-degenerate. The checker verifies that this set agrees exactly with the exceptions derived from the integer factors.

The completed output is

> PASS: 19 rational duals (470 terms; 3 cubic), 13 rational scalar degeneracies; 12 exceptional-field duals (290 terms), 13 field scalar degeneracies; exact complete branch and prime coverage.

Thus all rationally parameterized families are excluded in every characteristic p≥7. This proves the theorem.

## 6. Reproduction and limits

Run `python3 sims/check_coincident_bulk135.py` from the dossier root, with the adjacent JSON file. The computation checks finite exact algebra and complete branch/prime coverage. The Fourier/minimality bridge, the pool construction, moment substitution, endpoint parity, and resulting all-prime inference are the mathematical proof above; this artifact is not an end-to-end Lean formalization.

The theorem retains the constant-projection hypothesis and addresses coincident bulk values. It leaves the distinct-bulk constant case, arbitrary deficient fibers in the one-large-row boundary, and the branch with no large same-row fiber open. It does not solve the original Davenport problem.
