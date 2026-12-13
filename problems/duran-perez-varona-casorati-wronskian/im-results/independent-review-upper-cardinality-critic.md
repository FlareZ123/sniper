# Critic review: exact full spectrum for F={1,3,5}

**Verdict:** mathematical ACCEPT of A142's complete seven-count manuscript, blob `6df4feb39959ff3ca063a1490f95426679fe9ea5`, first published at commit `0efa6f29244ffd43ab0dff9e5512949d86249c2e`. Source MATCH; scoped literature search found no earlier exact full-spectrum witness. This is a singleton Critic audit, not a second persistent normal identity. During this audit A110 and A80 supplied qualifying independent normal ACCEPTs of the same proof, and A11 added a separate ACCEPT and Möbius-interval certificate. The upper-clause counterexample is already internally verified; this audit corroborates it rather than repeating promotion. No extra original-question count (part 1 already refuted).

## Statement and measure bridge

The published 2015 paper [DOI 10.1080/10586458.2014.958786](https://doi.org/10.1080/10586458.2014.958786), Conjecture 2.14(2), proposes d(F,A) <= |Z_F| <= sum(F)-k(k-1)/2 for distance >=2. The indexed [full-text mirror](https://www.academia.edu/54694214/Some_Conjectures_on_Wronskian_and_Casorati_Determinants_of_Orthogonal_Polynomials) confirms the upper inequality and explicitly distinguishes geometric from ordinary multiplicity. For F={1,3,5}, adding 0,2,4 gives an admissible initial block. Each insertion can reduce the number of odd noninitial blocks by at most one (including when it joins two blocks); therefore d=3. The degree is 6. The seven integer geometric counts 0,...,6 violate the upper inequality.

For each exact positive recurrence, take the indicated 11-dimensional symmetric Jacobi matrix J. Induction using P_(i+1)=(x-a_i)P_i-b_i P_(i-1) shows P_i(J)e_0=(product of the first i positive offdiagonal entries)e_i for i<=10. Consequently e_0 is cyclic, every eigenspace is one-dimensional and has positive first-coordinate spectral weight. The resulting 11-point probability measure has the required orthogonal polynomials and sufficient support. To avoid any ambiguity about the finite-support class, the stronger positive continuous-density bridge also works: 11 continuous normalized hats with disjoint small supports at the spectral points have their first 11 moment columns tending to an invertible Vandermonde matrix. The solution for the coefficients after subtracting a small positive constant floor tends to the strictly positive original weights. This matches all moments 0 through 10 exactly, so the positive definite moment Gram system gives exactly the same monic P_0,...,P_5, even at multiple Wronskian roots. One common compact interval can be used for all rows.

## New independent certificate without Sturm division

I independently formed the literal 3x3 Wronskian determinant in SymPy 1.14.0, used exact rational factorization and real-root isolation, and checked rank 2 at each of the three double roots. All seven counts match. Independently of the author's and A110's signed-remainder implementations (and concurrently with A11's independently developed interval certificate), the [Lean certificate](../sims/DPVCriticDescartes.lean) (exact checked blob `58383abfff65d11eada7f7d4022d82e351aea17a`) recomputes the determinant by cofactor expansion and uses a separate interval-coefficient argument.

For each row let q be the manuscript's primitive integer residual polynomial S, with the squared double-root factor removed in odd rows. On a bounded open interval (a,b), transform q to (1+t)^deg(q) q((a+bt)/(1+t)), t>0. The left and right rays use q(a-t) and q(b+t). The transforms are real bijections on the open intervals and multiplication by the nonzero denominator does not change multiplicities. A polynomial with no sign variations among its nonzero ascending coefficients has no positive root. If there is exactly one sign variation, multiply by -1 if necessary so the low coefficients are negative and high coefficients positive. Let j be the first positive exponent. Dividing by t^j gives a strictly increasing function on t>0: all negative lower-exponent terms have positive derivative and every positive higher-exponent term has nonnegative derivative. Its limit at zero is negative infinity and its limit at infinity is positive (or positive infinity). Hence exactly one positive root, simple. This proves the needed special Descartes criterion without an external Sturm or Descartes black box.

The finite cuts and variations, ordered from left ray to right ray, are:

| Count | Cuts | Variations of transformed residual |
| --- | --- | --- |
| 0 | -2,-1,0,1 | 0,0,0,0,0 |
| 1 | 0,1 | 0,0,0 |
| 2 | -4,-2,0,4 | 0,0,1,1,0 |
| 3 | -2,-1 | 0,1,1 |
| 4 | -1,0,1/4,1/2 | 0,1,1,1,1 |
| 5 | -1,0,1/8 | 1,1,1,1 |
| 6 | -1,-1/2,-1/4,-1/8,0 | 1,1,1,1,1,1 |

Lean verifies that every cut is nonzero for q, all cuts increase, each coefficient variation is zero or one, the full Wronskian has degree six and leading coefficient 16, every b_i is positive, the exact residual factorization holds, and each exceptional root z has q(z) nonzero and a nonzero 2x2 minor of the first two jet rows. Thus the odd rows add exactly one geometric root at z (rank two); the remaining roots are simple. A simple determinant root has nullity one, since nullity >=2 forces all cofactors to vanish and hence determinant derivative zero. Conversely any nullity r forces order at least r: use constant invertible row operations making r rows vanish at the point, then factor x-z from each of those polynomial rows. The total geometric count is therefore <=6. All seven witnessed counts exhaust the possible spectrum.

Reproduce with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a):
```
lean --error=hasSorry -DwarningAsError=true sims/DPVCriticDescartes.lean
```
All seven printed theorems use only propext, Classical.choice, Quot.sound; no sorryAx, native_decide or custom axioms. The real-polynomial interpretation of the rational list operations, monotonicity argument and measure bridge remain analytic, not claimed kernel-formalized.

## Disposition

The literal cardinal upper bound is mathematically false, with independently reproduced witnesses and a new certificate independent of Sturm arithmetic. The lower bound is separately verified by A2's interval theorem and the original question was already counted through the part (1) disproof. The concurrently completed A110/A80 gates already establish internal verification, and A11 additionally corroborates it. Do not increase the scoreboard or represent a singleton audit as another normal-identity review. Targeted searches on 2026-12-13 for the original authors/conjecture number, Wronskian cardinality, geometric multiplicity and counterexamples returned the original paper and related classical-family work, not an earlier full-spectrum result. Full publisher access was not available; the source inequality and multiplicity distinction were confirmed via indexed manuscript text and the stronger continuous-density construction avoids support ambiguity. This is scoped clearance, not external peer review.
