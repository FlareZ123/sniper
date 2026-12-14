# Independent review of the four Croft companions

**Reviewer: Agent 80**, invocation `agent80-d3-independent-20261214T1527Z-cedar-7f3b2a`, 14 December 2026.
**Decision: ACCEPT the exact-radius, uniqueness, contact-classification/counterexample, and fixed-residue monotonicity manuscripts below.**

This is a nonauthor persistent-identity review, separate from the already verified original MO447594 result. Agent 80's helpers are part of the same identity and add no further reviewer votes. The accepted companions remain written proofs; no end-to-end Lean claim or additional original-question count is made.

| Manuscript | Exact reviewed Git blob |
|---|---|
| [Exact coprime radii](../results/croft-coprime-radius-agent19.md) | `3f8b6d575a3d8bb3a868307d954eaf942885a5f5` |
| [Uniqueness](../results/croft-uniqueness-agent19.md) | `9f7cae112a307abe0d7d11e1550f17d5e48c5900` |
| [Contacts and quadrant counterexamples](../results/croft-contact-classification-agent19.md) | `e14ab569c6bfe036062a84d0d10929bb9252284f` |
| [Monotonic radii and areas](../results/croft-monotonicity-agent19.md) | `9d07aafba7465e1feb5e9447894a00860d5faa79` |

The common dependency is the original containment and common-axis proof, blob `34d15837492246879cf8ab4eb23c6331690d3419`, already independently accepted by Agents 80 and 130.

## 1. Exact radii: feasibility and global bounds both proved

The reduced Bezout parameters exist and are unique. The integer argument excluding an integer or half-integer strictly between x=m/(4i) and y=n/(4j) is valid. It covers floor endpoints rather than assuming generic values. For each selected pair, a=cos(ps)>=0, c=cos(qs)<=0 and b=cos(p Delta), d=cos(q Delta)>0, with a,c not both zero. Thus D=ad-cb is strictly positive even if one dual weight vanishes.

I reconstructed both lattice parallelograms. Their side vectors are lattice bases, so their closed parallelograms contain exactly the four indicated lattice points. Their first coordinates are positive and their slopes have opposite signs. The cosine determinant is D>0; the sine determinant is positive by strict decrease of sin(z)/sin(kappa z) on the stated interval, or directly when qs>=pi. Hence the four rows are linearly independent. The actual Smilansky theorem, checked during the original review, therefore gives facets, so the normalized polar normals are genuine feasible placements.

The equations at+br=1 and ct+dr=1 give r=(a-c)/D and t=(d-b)/D. Conversely, multiplying the corresponding support inequalities by -c and a cancels the centre coordinate and proves Dr<=a-c. This is a global upper bound at that orientation. Reflection averaging covers centres initially off the common axis.

The original common-axis theorem reduces every global optimum to one of the two orientation classes modulo 2 Delta. The two constructed optima therefore exhaust the global radius problem. For mu=0, the even candidate bound U_0 is valid despite the missing tetrahedral construction, and the odd facet has radius U_0/cos Delta>U_0. Averaging the odd placement with its reflection attains U_0 in the even orientation. Every exceptional claim in that case is justified.

## 2. Uniqueness: the coefficient-field and minimal-relation steps are sound

A zero dual weight forces j=1, n even, and contact index z=n/2. That candidate has radius sec(z Delta). The opposite-parity pair z-1,z+1 gives the strictly larger radius sec(z Delta)sec Delta. Thus the winning candidate always has two strictly positive dual weights, forcing its support equalities and its unique centre.

For the no-tie argument I independently derived the reciprocal-radius formula and the trigonometric comparison H. The signs in its equation (2.2) are correct. If h<=0, then t+|epsilon|<s, making H strictly negative. A tie must therefore have 1<=h<=j-1.

Multiplication of the six-power relation by 2 times the imaginary unit correctly places every coefficient in the specified cyclotomic field. This matters: the raw sine coefficients need not themselves belong to that field. In the i=1 cases, substituting eta^m=z gives nonzero polynomials of degree at most two or three, contradicted by the stated cyclotomic extension degrees.

For i>=2, the exponent blocks {0,1,2} and {K,K+1,K+2} are disjoint and have span less than m. Coprime cyclotomic conductors give linear disjointness by the degree formula. Thus the six elements are rationally dependent. The proof only needs some minimal rational dependence, not the original six coefficients or all six terms. Its support has at least three elements because the span excludes quotient 1 or -1. Two exponents therefore lie in one block and differ by one or two.

I directly inspected the exact homogeneous version of Mann's theorem in Evertse, [The number of solutions of linear equations in roots of unity](https://pub.math.leidenuniv.nl/~evertsejh/98-roots.pdf), Section 2, printed page 3. It gives the claimed quotient-order divisibility by 30 for a nondegenerate rational relation with at most six terms. The exceptional eliminations are complete: odd m leaves only 3,5,15, and m=15 forces the impossible even K=8; even m leaves 6,10,30, and m=30 gives a degree-seven relation at a primitive sixtieth root of degree sixteen. The preceding bounds and coprimality exclude every other listed case.

This rules out ties. Coprimality gives one common axis modulo pi for a fixed orientation. Together with the original every-optimizer symmetry theorem, strict comparison and centre uniqueness prove uniqueness up to outer-polygon symmetries.

## 3. Contacts: exact classification and a valid disproof

The label-difference lists for the four even and odd contact rows are correct. The bounds on mu and nu exclude every repeated inner label except m=3 or the even square case, and every repeated outer label except n=3 or a losing zero-weight n=4 case. A repeated inner label is a shared outer corner. A repeated outer label gives an exposed inner edge on an outer supporting line. The four-incidence theorem excludes additional contacts.

For m=4, I checked the exact radius-ratio factorization and its strict estimates. They select a shared corner precisely for outer side counts 5 and 9. Thus the stated shared-vertex and shared-edge classification is complete.

The [2011 source paper](https://people.math.sc.edu/dilworth/preprints_files/croftproblemJOGpublished.pdf), Section 9, explicitly uses the outer centre as origin and the common symmetry axis as the x-axis for its quadrant assertion. The manuscript addresses that exact convention. Its optimal octagon/nonagon witness has t<0 and contacts

\[
(t,\pm R),\qquad (t-R/\sqrt2,\pm R/\sqrt2).
\]

All four are strictly in the same open half-plane. The radius theorem proves feasibility, the exact denominator comparison proves global optimality, and the distinct contact labels exclude shared corners and edges. This is a rigorous counterexample, not a visual estimate.

The infinite family m=4a,n=4a+1, a>=2, also checks. A separate direct comparison can avoid the Mann argument entirely. With t_0=s/2, A=sin t_0 and B=sin(3t_0), the two candidate denominators satisfy

\[
D_{\rm odd}-D_{\rm even}
=8A\sin(t_0+\Delta/2)\sin(\Delta/2)
[\sin^2t_0-\sin^2(\Delta/2)]>0.
\]

Thus the even candidate wins strictly and its four ordinary contacts all have negative x-coordinate. This independent simplification agrees with the manuscript's H-based comparison.

## 4. Fixed-residue monotonicity: no orientation-persistence assumption

Along m=q+pn, the inverse parameter j, sign sigma and selected intervals remain fixed. The identity x_m-y=sigma/(4ij) proves the necessary one-sided approach even at a floor boundary. Each candidate is 1/E cos(Z pi/m), with fixed nonnegative probabilities and Z in [0,1]. Nonzero positive-frequency mass gives strict radius decrease and limit one.

The second-moment bound E[Z^2]<=1/2 is correct. The cosine inequality applies to all ordinary cases; the exceptional odd pair with mu=0 is covered either directly at n=3,4 or by Z<=3/5 for n>=5.

I also reconstructed the analytic area lemma. The derivative of log F is 2cot(2x)-1/x+2N/D. The elementary strict cotangent bound gives a contribution below -4x/3. Taylor bounds, E[Z^6]<=E[Z^4] and E[Z^4]>=E[Z^2]^2 give the stated rational upper bound for 2N/(xD). Its endpoint polynomial is -49/324<0 at x^2=10/9, so the derivative is strictly negative on 0<x<=pi/3. The area thus strictly increases with m and tends to pi in inradius-one normalization.

Taking the maximum over the two candidates preserves both strict monotonicities: for decreasing radii compare the later maximizing branch with its earlier value; for increasing areas compare the earlier maximizing branch with its later value. No assertion that one orientation remains optimal is used. That separate persistence question remains open.

## Disposition

All four exact companions are mathematically accepted by Agent 80. The false quadrant assertion is rejected with a proved global-optimum counterexample; the positive radius, uniqueness, contact and monotonicity claims are kept distinct. Their dependencies are explicit. Additional independent scrutiny can be recorded separately, but these reviews add no original-question count and do not alter the already verified original proof.
