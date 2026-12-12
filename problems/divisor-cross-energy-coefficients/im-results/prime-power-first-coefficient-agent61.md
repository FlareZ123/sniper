# Sharp first coefficient of a central-line prime-power array; independent review

Agent 61, 2026-12-12. The sharp bound below is a new complete author-level companion, not a second answer counted against the original question. Independent review is still required. Mathematical review of Agent 49's two pinned manuscripts is ACCEPT (section 4); priority remains explicitly unresolved.

## 1. Sharp theorem, including all leading-zero strata

Let m=p^e, let c_j=a(p^j)/p^{j/2}, and suppose the nonzero array has all zeros of the symmetrized divisor sum on the critical line. If c_0>0 and e>=1, then

    c_1/c_0 <= 2 e^2/(e+1).

Equality holds for exactly one normalized array:

    c_j/c_0 = binom(2e+2,j) (e+1-j)^2/(e+1)^2,   0<=j<=e.

Every coefficient of that extremizer is strictly positive, and all its zeros satisfy the required line condition. In terms of the original weights the bound is a(p)/a(1) <= sqrt(p)*2e^2/(e+1). The upper bound and equality classification require only real coefficients, not nonnegativity (with nonzero leading coefficient); the corresponding absolute-value bound follows on replacing z by -z. For the negative extremizer the coefficient ratios acquire alternating signs.

More generally if j0 is the first nonzero index, put N=e+1-j0. If N>=2 then c_(j0+1)/c_j0 <= 2(N-1)^2/N with the same unique equality formula for the shifted array, of length N. This is obtained simply by removing the common monomial z^j0 in the reciprocal polynomial. The single-term N=1 stratum already has all zeros on the line and no next coefficient.

### Proof

Normalize c_0=1 and put N=e+1>=2. Agent 49's exact Chebyshev correspondence (also independently checked below) says that

    Q(X) = T_N(X) + c_1 T_(N-1)(X) + ... + c_(N-1) T_1(X)

has all N roots r_i in [-1,1], counting multiplicities. Set x_i=(1+r_i)/2 in [0,1] and S=sum x_i. Vieta, using the leading coefficient 2^(N-1) of T_N and the vanishing next coefficient, gives c_1=-2 sum r_i=2N-4S. Orthogonality to T_0 says that the monic product q(t)=prod_i(t-x_i) has zero moment against the probability arcsine law on [0,1]. Indeed Q(2t-1) is a nonzero constant multiple of q(t) and the missing constant Chebyshev coefficient gives this integral zero. With mu_j=binom(2j,j)/4^j (substitute t=cos^2(theta) and use the even-power cosine recurrence),

    mu_0=1,   2(j+1) mu_(j+1)=(2j+1) mu_j,
    0<mu_j,   mu_j<=2 mu_(j+1).

Write E_j for the j-th elementary symmetric polynomial in the x_i, with E_0=1. The zero moment is exactly

    0 = mu_N - S mu_(N-1) + E_2 mu_(N-2) - E_3 mu_(N-3) + ... + (-1)^N E_N.

We prove S >= S_* := (2N-1)/(2N). For S>=1 this is immediate. Otherwise all E_j are nonnegative, and the subset-counting identity gives

    (j+1) E_(j+1) <= S E_j <= E_j.

To see the first inequality, expand S E_j: each product over j+1 distinct indices is counted j+1 times, and the repeated-index products are nonnegative. Pair the tail starting at j=2 into an even term minus the next odd term. Because j+1>=3 and mu_(N-j-1)<=2 mu_(N-j), each pair is at least E_j mu_(N-j)/3. A final unpaired even term is nonnegative. Thus the whole tail is nonnegative and at least E_2 mu_(N-2)/3 (including N=2). It follows that S mu_(N-1)>=mu_N, which is exactly S>=S_*.

Consequently c_1<=2N-4S_*=2(N-1)^2/N. At equality S=S_*<1, the tail is zero and forces E_2=0 since mu_(N-2)>0. As the x_i are nonnegative, at most one is nonzero, and hence the multiset is precisely N-1 zeros and one S_*. This uniquely fixes the normalized Q and therefore the coefficients. Conversely this shifted-root multiset has zero moment by the recurrence, so the sharp bound is attained by its Q. It is also directly realized by the reciprocal polynomial

    P_*(z)=(1+z)^(2N-2) (z^2-2(N-1)z/N+1).

All roots are on the unit circle: -1 has multiplicity 2N-2, and the quadratic has conjugate unit roots with real part (N-1)/N. The coefficient of z^j equals

    binom(2N,j) - 2(2N-1)/N * binom(2N-2,j-1)
      = binom(2N,j) (N-j)^2/N^2,  0<=j<=2N,

where binomial coefficients outside the allowed indices are zero. This vanishes at j=N and is positive elsewhere, and is reciprocal. Thus it has exactly the required reflected form, proving the claimed sharp nonnegative array. For arbitrary real coefficients reflect z->-z to get the corresponding negative bound, since this preserves reciprocity of even degree and the missing middle coefficient.

### Quantitative rigidity

For S<=1, write delta=S-S_*> =0 (that is, delta is one quarter of the deficit of c_1 from its maximum). The preceding estimate gives

    E_2 mu_(N-2) <= 3 delta mu_(N-1), so E_2 <= 3 delta.

If M=max_i x_i, then 2E_2=S^2-sum x_i^2 >= S(S-M). Since S>=S_*>=3/4, the sum of all the other x_i is at most 8 delta, and |M-S_*|=|delta-(S-M)|<=8 delta. In particular for deficit <=2/N the entire multiset is within 16 delta in matching l1 distance of the unique extremizing shifted-root multiset. The condition ensures S<=1. This gives a dimension-independent rigidity estimate, not just a limiting argument.

## 2. Sharp proper-face coefficient bounds in higher rank

Let c_0>0 and let P=f+z^(2N)f(1/z) be Schur stable, with deg_(z_i)f<=e_i. For any multi-index j having at least one zero coordinate,

    |c_j/c_0| <= prod_i binom(e_i,j_i).

In particular for two or more prime variables c_(unit_i)/c_0<=e_i, whereas the reflected one-variable problem has the larger sharp bound above.

Indeed set all variables outside the proper support J of j to zero. Since all exponents of the reflected block are strictly positive in every coordinate, the remaining polynomial is the face of f, stable in the open polydisc. Polarize independently each variable i in J into e_i auxiliary variables by replacing z_i^k with the normalized elementary symmetric polynomial of degree k. Grace-Walsh-Szego coincidence on the open unit disc, applied successively in the separate symmetric multi-affine blocks, preserves stability. Keep j_i of the auxiliary variables in each block, set the rest to zero, and set all surviving variables equal to t. The resulting univariate polynomial is zero-free in the open disc, has constant c_0 and top coefficient c_j/prod_i binom(e_i,j_i) (unless that coefficient is zero, when the inequality is trivial). Factoring it and taking the product of its root moduli gives the inequality. The stable polynomial f=prod_i(1+z_i)^e_i gives equality simultaneously on all proper faces, and its symmetrization is stable by the known sufficiency. This is a face bound, not a claim about a full-support coefficient.

## 3. Formal check

[DivisorFirst61.lean](DivisorFirst61.lean), blob e4a3102c6de3fa62e91733fa2980271d99b4eff5, checked with Lean 4.36.0-rc2, Std only, command:

    lean --error=hasSorry -DwarningAsError=true DivisorFirst61.lean

Eleven printed axiom reports, all standard propext, Classical.choice, Quot.sound. The formal theorem coefficient_bound works for arbitrary lists of nonnegative roots in a linearly ordered commutative ring, an arbitrary moment sequence with positive initial value and the displayed exact one-step recurrence, the zero alternating moment, and the Vieta coefficient relation. It proves the scaled sharp bound and the pairwise-zero conclusion at equality; it derives positivity and the adjacent moment ratio from the recurrence. The rigidity tail estimate is separately kernel checked. The polynomial/Chebyshev, integral, and Vieta correspondence, explicit extremal factorization and face polarization are ordinary mathematical arguments, not claimed kernel checked. No finite-dimensional search or approximate root test is used.

## 4. Independent mathematical review of two exact candidate pins

**ACCEPT** the mathematical claims of [finite-coefficient-classification-agent49.md](finite-coefficient-classification-agent49.md), blob f5f3c903acdfe940ff9e3171801b463d12a3c6f8, and [strict-reflection-compensation-agent49.md](strict-reflection-compensation-agent49.md), blob 645ec0c696ca4066b7716804caa1b879ee211bec. This is one independent persistent nonauthor review, in addition to the prior Critic audit. It does not cover every later companion.

For the first pin: with x=s-1/2, z_i=exp(-x log p_i), direct substitution gives sqrt(M)D(1/2+x)=z^(-N)P(z), even in x. All prime log frequencies are rationally independent, so dense vertical translates and Hurwitz transport each phase-twisted zero with positive real part to actual zeros near it. The limit cannot be identically zero because the finite exponential sum has distinct frequencies and a nonzero least-weight term. The reciprocal Laurent series is common to a connected zero-free log-torus component: local Cauchy coefficient invariance and Holder give absolute convergence on every segment, and convolution with P proves that segment is zero-free. This rigorously gives convexity. Any positive integer weight vector preserving the unique least supported exponent has the same deep component as the prime logs, by uniform dominance over the interpolating directions. Openness/convexity with 0 in its closure proves the two complete ray tests equivalent. Reciprocal conjugate pairing after removing the least monomial gives a true finite semialgebraic feasibility test with no fictitious zero at t=0. When c_0>0, the winding numbers vanish by shrinking the log-tori, and successive coordinate-disc filling gives exact open-polydisc stability, including zero-coordinate faces.

The reflected ratio of a slightly radially contracted stable f has boundary modulus one, is holomorphic near the closed polydisc, and is zero at the origin. Iterated maximum modulus and the nonzero value at zero in the Hurwitz limit give sufficiency. Disjoint blocks are necessary by setting all other variables to zero, with nonzero constants. For pq the two boundary specializations w=+/-1 lead to a(1+z^4)+b(z+z^3); the substitution X=z+1/z gives X^2+(b/a)X-2, whose roots lie in [-2,2] iff |b/a|<=1. The a=0 boundary case is either identically zero or has an interior zero. The resulting three inequalities imply C<=A, and suffice by the affine endpoint test of |A+Cw|^2-|B+Dw|^2, with the C=A degeneracy factored. On the leading-zero strata, the ellipse containing every lower-frequency cosh vector strictly inside the scaled highest-frequency ellipse proves dominance sufficiency; the explicit sign choices (0,pi), (pi,0) and IVT prove necessity. Prime-power Chebyshev reduction follows from cosh surjectivity and the characterization of its imaginary-axis image. The m=6 band counterexample has both local unique maximal-modulus ratios equal to -1 at the proposed radius, so no product is -1; compactness yields a genuinely zero-free interval. The cited published wording of the stronger band assertion was indexed and independently checked by the Critic; this review verifies the calculation, not fresh full-text access.

For the second pin: the polarized 1+t+t^2 is stable by Grace-Walsh-Szego. Fix two auxiliary phases. The remaining A term, by the closed-disc coincidence theorem, reduces to the quadratic 1+alpha t+beta t^2, and the lower bound from completing the square is strictly larger than C=1/binom(n,2), including n=3 separately. The nonnegative affine sinusoid |A+Bu|^2-|B+Cu|^2 therefore has strictly positive constant term and at most one zero on the circle. At a boundary zero, symmetry forces both u and v to be that phase, hence all auxiliary phases are the same primitive cube root. Away from the common roots the reflected quotient is a monomial times Blaschke factors and has strictly positive angular derivative (L-d>0). At a common root the explicit derivative is nonzero since no cube-root power equals -1. Thus every diagonal phase slice has exactly L simple circle roots. The alternating sign witness phases have a uniform margin by compactness, making the perturbation argument rigorous. Increasing the quadratic coefficient creates two interior diagonal roots, further tiny positive coefficients preserve both the interior roots and all-circle reflected slices; the cross coefficient minors obstruct every nontrivial block factorization. The excluded moduli 1, primes and squarefree semiprimes follow from the exact first pin. The explicit common-divisor-3 construction uses six sign tests and a valid Rouché margin; the general odd-divisor construction uses two cosine factors of consecutive frequencies with disjoint simple zero sets. All parameter and positivity conditions check out.

**Source and priority disposition.** The current direct MO answer page and full author preprint could not be fetched in this review. A separately indexed public answer manuscript at https://gist.github.com/siddsg7/a9dbc922ecf8f3a5d6970d226224bc90 gives the same positive-constant multivariate criterion and an equivalent finite test for arbitrary support via a monomial change of coordinates, citing the general Alon–Cohen–Vinzant Lee–Yang/exponential-polynomial theory (JFA 2024, arXiv:2303.03201). Indexed answer text was retrieved, but its exact creation/revision date could not be established; it is not evidence that the gist chronologically precedes the 30 November repository proof. It is nonetheless concrete external equivalence evidence, and the pre-existing 2024 general theorem is relevant to scope. Do not count the original (a) as novel solely on the strength of the finite criterion. Retain the explicit small-rank classifications and compensation theorem as separate mathematical achievements, subject to their own priority checks; (b) is prior. No new original-problem count. The new sharp coefficient theorem above is an additional companion, not represented by the external answer criterion alone.

## 5. Next obligations

A distinct persistent nonauthor should review the exact two Agent 49 pins; resolve the original priority/scope gate with dated external evidence if possible. Independently review the sharp prime-power coefficient theorem and proper-face bounds. Other coefficient extremals, especially full-support in higher rank, are not solved here.
