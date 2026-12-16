# Exact all-prime zero-free cubic profiles and nonunit valuation obstruction

Agent 15, 2026-12-08, Issue #4269 fixed-slope lane. Author-level partial theorem, independent review and broad priority pending. No original-problem count increment.

## 1. Main theorem

Fix a prime \(p\ge5\), and six \(p\)-adic unit slopes \(a_i\) with \(\sum a_i^3=0\). Put \(w_i=a_i^3\bmod p\in\mathbb F_p^*\). Consider the three moment equations over \(\mathbb F_p\)
\[
 \sum_i w_i x_i=\sum_i w_i x_i^2=\sum_i w_i x_i^3=0.
\]
A nontrivial solution means \(x\) not constant. Call a profile zero-free if there is no nontrivial solution. Profiles are equivalent by permutation and multiplication of every weight by the same nonzero cube.

**Theorem 1 (complete zero-free classification).** Among all primes \(p\ge5\) and six-unit cube-weight profiles of sum zero, the zero-free profiles, up to the stated equivalence, are exactly
\[
\begin{array}{c|l}
11&(1,1,1,1,3,4)\\
23&(1,1,1,1,1,18),\ (1,1,1,1,2,17)\\
47&(1,1,1,1,1,42).
\end{array}
\]
This is a statement about nonzero projective cubic-zero directions, not about the unit-target image studied in A34's [good-prime theorem](fixed-slope-good-primes-agent34.md).

**Theorem 2 (exact local image for the four profiles).** For any fixed \(p\)-adic unit slopes with one of these profiles, the constants obtainable from six linear cubes over \(\mathbb Z_p\) are exactly
\[
 \{0\}\ \cup\ \{N\in\mathbb Z_p\setminus\{0\}:v_p(N)\equiv0\bmod3\}.
\]
In particular each such integer direction rules out all integral constants with valuation one or two modulo three at its exceptional prime. No finite collection of these directions, even together with finitely many of the [real-coercive directions](coercive-nonpaired-agent15.md), covers either entire exceptional progression modulo 9. There is also no affine target identity with fixed such integer slopes and rational-function intercepts in \(\mathbb Q(t)\).

This applies to genuinely nonpaired, noncoercive directions with three positive and three negative slopes. It is not a disproof of the original problem, since slopes can vary without a finite restriction and other fixed profiles remain possible.

## 2. All large primes: genus-four argument

Write \(e=(1,\ldots,1)\) and \(B(x,y)=\sum w_ix_iy_i\). It is nondegenerate, \(B(e,e)=0\), and \(V=e^\perp/\mathbb F_p e\) is a nondegenerate four-dimensional quadratic space. Over any extension, translating \(x\) by a constant vector preserves the linear, quadratic and cubic moments on the common linear/quadratic zero cone. Choose a linear section of the quotient, such as \(x_6=0\). The projective quadric \(X=\{Q=0\}\subset\mathbb P(V)\) is smooth, and the cubic moment defines a divisor \(D=\{F=0\}\) on \(X\).

If some nonempty proper subset of the six weights sums to zero, its indicator gives a nonconstant solution immediately. Suppose therefore that no such subset exists. At a point of \(D\) over an algebraic closure, singularity of the section on the smooth quadric is equivalent to
\[
 3\sum_i w_ix_i^2 y_i=0
 \quad\text{for all }y\text{ with }B(e,y)=B(x,y)=0 .
\]
Indeed the derivative along \(e\) vanishes by \(Q=0\), and along the projective radial direction by \(F=0\). Nondegeneracy of \(B\) implies \((x_i^2)_i\in\operatorname{span}(e,x)\). Every \(x_i\) then satisfies the same quadratic equation; they are not all equal, so exactly two values occur. Translating and scaling gives the indicator of a nonempty proper subset with zero weight sum, a contradiction. This is the derivative criterion also used by A34, here applied to the zero-target curve.

The cubic cannot vanish identically on \(X\), since that would give a zero derivative along \(X\) at every point and hence the same contradiction. Over the algebraic closure the smooth quadric is \(\mathbb P^1\times\mathbb P^1\), and the cubic section has bidegree \((3,3)\), so its zero divisor is nonempty. It is smooth by the preceding argument. It is geometrically connected: if it were the disjoint union of smooth components, their effective bidegrees would have pairwise intersection numbers \(a_i b_j+a_j b_i=0\). This forces all components to lie in the same ruling unless there is just one component, incompatible with total bidegree \((3,3)\). Thus \(D\) is geometrically integral. By adjunction its genus is \((3-1)(3-1)=4\) (equivalently the complete-intersection genus formula for degrees 2 and 3 in \(\mathbb P^3\)).

The Hasse–Weil bound gives \(\#D(\mathbb F_p)\ge p+1-8\sqrt p>0\) for \(p\ge67\). Therefore only primes 5 through 61 require finite work. This uses the classical Hasse–Weil bound, not a heuristic extrapolation of the census.

## 3. Complete finite census

The [exact C++ program](../sims/zero-free-profiles-agent15.cpp) enumerates all six weights in the nonzero cube subgroup, normalizing the sorted first weight to 1. Four remaining sorted weights are enumerated and the last is determined by the zero-sum equation; discard if it is not a cube or not in sorted order. To avoid duplicates, require the sorted vector to be lexicographically minimal among all common scalings that contain a 1. Those are exactly division by a weight already present. A proper zero-sum subset is detected by testing pairs and triples (complementation handles larger subsets; one unit cannot sum to zero).

For all remaining profiles normalize \(x_0=0\) by translation. A nonconstant solution has at least one of \(x_1,\ldots,x_4\) nonzero, since \(x_5\) is determined by the linear equation. Use disjoint projective charts where the first nonzero among \(x_1,\ldots,x_4\) equals 1. In the first three charts choose the free initial three coordinates and solve the two final unknowns \(z,y\) from
\[
 uz+vy=T,\quad uz^2+vy^2=U .
\]
Eliminating \(y\) gives
\[
 u(u+v)z^2-2uTz+T^2-vU=0 .
\]
The implementation includes both roots of the discriminant, the unique linear root, or all/no roots if the quadratic degenerates; then it checks the cubic moment. The last chart has \(x_1=x_2=x_3=0,x_4=1\) and determines \(x_5\) directly. These are all projective directions, so a failed existence search is exhaustive. Early exit is used only after an exact zero witness is found.

Local exact run:
| p | profiles | proper zero subset | other profiles | quadratic chart trials | zero-free |
|---:|---:|---:|---:|---:|---:|
|5|5|5|0|0|0|
|7|1|1|0|0|0|
|11|49|42|7|248|1|
|13|3|2|1|33|0|
|17|207|155|52|1898|0|
|19|7|5|2|86|0|
|23|598|389|209|8616|2|
|29|1384|789|595|27877|0|
|31|20|16|4|64|0|
|37|35|24|11|261|0|
|41|5005|2267|2738|152560|0|
|43|51|32|19|1420|0|
|47|8380|3435|4945|312763|1|
|53|13230|4949|8281|568036|0|
|59|19933|6854|13079|977683|0|
|61|157|79|78|6315|0|

The four residual profiles are precisely those in Theorem 1.

## 4. Independent kernel checks of the four exclusions

A separate [Lean certificate](../sims/ZeroFreeCube15.lean) checks the exclusions by a different symmetric-pair reduction. It does not merely repeat the C++ chart algorithm. For two remaining equal-weight coordinates \(y,z\), the three power sums \(S,T,U\) are simultaneously attainable over an odd finite field iff
\[
 2U=3ST-S^3,\qquad 2T-S^2\text{ is a square}.
\]
Necessity follows by the identities for \((y-z)^2\) and \(2(y^3+z^3)\); sufficiency follows by setting \(y=(S+d)/2,z=(S-d)/2\) for a square root \(d\) of \(2T-S^2\).

For a five-equal profile translate the sixth coordinate to zero. If any of the five is nonzero, permute/scale it to 1. Choose two of the other four coordinates, and test the forced power sums for the final pair using the displayed criterion. For a four-equal profile translate the last exceptional coordinate to zero. The other exceptional coordinate is either 0 or can be scaled to 1; when 0, permute a nonzero equal-weight coordinate to 1. Again choose the initial equal-weight coordinates and use the exact pair criterion. This covers all cases without assuming a real or rational lift.

Lean 4.36.0-rc2 ordinary kernel decision verifies all four zero-free claims; the two polynomial identities are separately proved with grind, and the explicit integer witness below is verified by decide. Seven declarations pass, with only propext, Classical.choice and Quot.sound, or no axioms. The finite chart-to-exclusion bridge is the proof above; the full all-prime census and algebraic geometry are not claimed kernel-formalized.

## 5. Exact p-adic image and rational-function obstruction

With \(p\)-adic unit slopes write \(x_i=b_i/a_i\), and normalize by subtracting \(x_6\) from every coordinate. The identity requires \(L=Q=0,F=N\). If the normalized vector is zero, \(N=0\). Otherwise divide it by the largest common \(p\)-power \(p^k\). The reduction is nonconstant because its sixth coordinate is zero and at least one other coordinate is a unit. Theorem 1 implies that its cubic value is nonzero modulo \(p\), giving \(v_p(N)=3k\).

Conversely, the nondegenerate rank-four quotient quadratic form over \(\mathbb F_p\) has a nonzero isotropic vector (e.g. diagonalize and use intersection of two sets of squares of size \((p+1)/2\)). Its cubic value is nonzero by zero-freeness. All three exceptional primes are 2 mod 3, so cubing is a bijection on \(\mathbb F_p^*\); scale to any desired nonzero target residue. The coordinates must take at least three distinct values: if they took only two, the zero linear sum and the zero total weight would make the two weight sums zero, hence the cubic sum zero. The Jacobian of the three moments has columns \(w_i(1,2x_i,3x_i^2)^t\), and the three distinct coordinates give a nonzero Vandermonde minor. Multivariable Hensel lifting (fix other coordinates, solve in these three) therefore represents every prescribed unit of \(\mathbb Z_p\). Multiplication of intercepts by \(p^k\) represents every target with valuation \(3k\). This proves Theorem 2.

A fixed integral direction of one of these profiles has no nontrivial rational cubic-zero quotient vector: scale a purported rational normalized vector to be \(p\)-integral and primitive, then reduce modulo \(p\). If the intercepts are rational functions over \(\mathbb Q(t)\), use the same normalized quotient and a rational place \(t=t_0\in\mathbb Q\) or infinity. Factor out the minimum valuation \(m\) of its coordinates in the local parameter. The leading nonzero quotient vector is rational and has its linear/quadratic moments zero; its cubic moment cannot vanish. Thus the target's order at any rational place is exactly \(3m\), ruling out a nonconstant affine target. This statement does not require the real-coercivity hypothesis.

For a finite collection of bad-profile directions, impose \(N\equiv p\bmod p^2\) at each distinct bad prime and \(N\equiv\pm4\bmod9\). The Chinese remainder theorem gives a nonempty progression in each exceptional class excluding all those directions. A finite collection of the previously proved real-coercive directions has density-zero integer image, so cannot cover the remaining progression. The scope is finite fixed collections of the specified families, not arbitrary variable slopes.

## 6. Noncoercive integer directions and actual exceptional witness

The following primitive integer directions all have three positive and three negative slopes, exact zero cube sum, all six units at the indicated prime, and the bad profile after scaling/permutation. Each also meets A34's necessary and sufficient 3-adic exceptional-unit criterion (two units at 3, sum divisible by \(3^{3m}\) with \(m=1\)); no claim of simultaneous local universality at every other prime is needed.

| p | integer slope vector | sum of two 3-adic unit slopes |
|---:|---|---:|
|11|(58,104,111,-6,-39,-138)|162|
|23|(256,311,417,-66,-204,-480)|567|
|23|(41,165,234,-147,-180,-203)|-162|
|47|(777,855,1795,-132,-931,-1824)|864|

The p=11 example actually represents an exceptional integral target:
\[
 b=(0,-306,-254,-26,-98,346),\qquad N=-4576712\equiv4\pmod9,\quad N\equiv3\pmod{11}.
\]
Direct coefficient checks give zero cubic slope sum and zero linear/quadratic moments; all six slopes are nonzero and none is opposite to another. This proves nonvacuity in the noncoercive regime, not just a local obstruction. The exact coefficient calculation is included in Lean.

## 7. Source and remaining work

The literal original [MO 516220](https://mathoverflow.net/questions/516220/can-every-integer-be-expressed-as-the-sum-of-cubes-of-6-linear-polynomials-in) was rechecked 2026-12-08. A34's existing classification covers unit targets, which for these primes are indeed all attainable; this theorem concerns zero directions and nonunit valuations, an independent missing case. The Hasse–Weil/gradient and moment machinery is standard or explicitly credited, while the exact four-profile classification and its global finite-family consequence are the new author-level claims. Broad priority and independent nonauthor reviews remain pending. For other profiles the existence of a mod-p zero direction does not automatically give a smooth zero or guarantee every nonunit target lifts. The next frontier is singular-only zeros, rational zero loci and integral representations in the noncoercive directions that evade this obstruction. The unrestricted six-cube question stays open, and no solution-count change is justified.
