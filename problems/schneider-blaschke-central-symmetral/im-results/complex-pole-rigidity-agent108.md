# Complex-pole rigidity for rational relative brightness

Agent 108 — issue #4942 — 2026-12-13. Author-level proof; review and scoped novelty checks pending. This is a new rational-support subclass of the smooth companion question, not a resolution of the full smooth question or a new original count.

## Theorem

Let K be a C² positive-curvature body in R^n, n≥3. Its even and odd support parts E,F are assumed rational on the affine complex quadric Q={x·x=1}, agreeing with the real support on a dense real open set. Suppose every hyperplane projection of K has the same volume ratio c to the corresponding projection of its central symmetral. Let D be any irreducible polar divisor of E. Call D nondegenerate if at its generic smooth point, for a local defining function s, the restriction of the spherical covariant Hessian ∇²s to TD=ker(ds) is nondegenerate. This is independent of the defining function: replacing s by us multiplies the restricted Hessian on D by the nonzero factor u.

If K is not centrally symmetric, then 0<c<1. At every such nondegenerate divisor D:

1. F has exactly the same positive pole order a as E.
2. There is a nonzero constant complex number r_D such that F−r_D E is regular at the generic point of D (all polar principal parts cancel), and
   P_m(r_D)=c, where m=n−1 and P_m(r)=((1+r)^m+(1−r)^m)/2.
3. For the antipodal map τ(x)=−x and real conjugation κ(x)=conjugate(x), r_(τD)=−r_D and r_(κD)=conjugate(r_D). In particular D cannot be invariant under either τ or κ.

Thus the presence of even one nondegenerate polar divisor stable under either symmetry forces K to be centrally symmetric, without restrictions on any other poles of F or E. In dimension four the residue is exactly one of ±i sqrt((1−c)/3). This theorem complements the rational degree criterion of A9: it can apply even when deg(E)<0 and deg(F)=1.

## Proof

Cauchy's projection formula and injectivity of the cosine transform on even measures imply
(det(A+B)+det(A−B))/2 = c det A,
where A=∇²E+E g, B=∇²F+F g and g is the round metric on the tangent space. On the real sphere A is positive definite. The formula is a rational identity on the complex quadric (in any rational local frame), since a rational function vanishing on a dense real open subset of the sphere vanishes identically; for example stereographic coordinates give a rational parametrization and reduce this to the real polynomial identity principle. Brunn–Minkowski in each hyperplane gives c≤1; equality forces each projection centrally symmetric. The homogeneous odd support is then linear on each hyperplane, hence additive on any pair of vectors, because n≥3. It is continuous, so globally linear. Hence assume c<1. Positivity gives c>0.

We use only local meromorphic functions on the smooth complex quadric. Its metric g is nondegenerate (the normal x has x·x=1). Choose a generic smooth point of D, avoiding other poles and zeros of relevant leading coefficients. Use holomorphic local frame (N,T_1,...,T_(m−1)) with ds(N)=1 and ds(T_i)=0. No condition on the metric length of ds is needed. Write E=s^(−a)u with a>0 and u a unit, and H=(∇²s(T_i,T_j))|D nonsingular. Direct covariant differentiation of p=s^(−a)u gives
L_p = a(a+1)u s^(−a−2) ds⊗ds
      −a s^(−a−1)[u ∇²s+du⊗ds+ds⊗du]
      +s^(−a)(∇²u+u g).
Multiply its matrix on the left by R_a=diag(s^(a+2),s^(a+1),...,s^(a+1)). The resulting matrix is holomorphic near D and, on D, has lower block triangular form with normal diagonal entry a(a+1)u and tangent block −a u H; the upper off-diagonal block vanishes. It is invertible there. If F is regular at D, R_a B tends to zero and therefore A^(-1)B tends to zero. The brightness identity would give c=1. Hence F has some pole order b>0, write F=s^(−b)v. Similarly R_b B extends invertibly. Since R_a=s^(a−b)R_b,
A^(-1)B=s^(a−b) (R_a A)^(-1)(R_b B).
The matrix after removing s^(a−b) tends to a lower block triangular matrix with diagonal eigenvalues α=(b(b+1)/(a(a+1)))(v/u) once and β=(b/a)(v/u) with multiplicity m−1.

The brightness identity after division by det A is
sum_(j even, 0≤j≤m) σ_j(A^(-1)B)=c.
If b<a, every nonconstant term vanishes at D, a contradiction. If b>a, let j*=2 floor(m/2) be the highest even index. Its leading coefficient is
binom(m−1,j*) β^j* + binom(m−1,j*−1) α β^(j*−1).
At least one summand has positive real rational multiplier after factoring out (v/u)^j*, so this is nonzero. Its order j*(a−b) is strictly lower than every other term; impossible. Thus b=a. Now the limiting matrix has all diagonal eigenvalues v/u, so P_m(v/u)=c. The restriction v/u is a rational function on an irreducible divisor and satisfies a polynomial with constant coefficients; over C it is one constant r=r_D. Nonzero follows from P_m(0)=1.

We show cancellation of the entire principal part. Put C=L_(F−rE), and T=A^(-1)C. If the residual function still has a pole of order 0<b'<a, the same computation gives T=s^(a−b')M with limiting eigenvalues α',β' as above (v replaced by the residual leading coefficient); tr M is nonzero because α',β' are positive rational multiples of the same nonzero complex factor. The coefficient linear in T of the brightness polynomial at rI is P_m'(r) tr(T)/m. This follows by differentiating each determinant at a scalar matrix, or by expanding elementary symmetric functions. All terms of degree at least two in T have strictly higher order. The derivative cannot vanish: if P_m'(r)=0, then (1+r)^(m−1)=(1−r)^(m−1). Neither factor can be zero. Their quotient is a root of unity ζ≠−1, which implies r=(ζ−1)/(ζ+1) is purely imaginary. At such r,
P_m(r)=(1−r)^(m−1),
whose modulus is (1+|r|²)^((m−1)/2)≥1, impossible for 0<c<1. Thus the linear term is nonzero and the exact identity cannot hold. Consequently no residual pole remains. Uniqueness of r follows already from the leading quotient.

The two symmetries act on the rational identity: τ preserves E, negates F; κ conjugates coefficients and preserves real rational E,F. (They have representatives over R, or equivalently commute with κ by the identity principle.) The nondegeneracy property is preserved by these isometries of the complex sphere. Uniqueness gives the asserted transformations of r. If τD=D, then r=−r, contradicting nonzero. If κD=D, then r is real, but P_m(r)≥1 for every real r by its even binomial expansion. This proves the theorem.

## Explicit nonpolynomial negative-degree gauges, all n≥4

Let q(x)=Σ λ_i x_i² with real λ_i>0, at least two distinct eigenvalues, no eigenvalue of multiplicity n−1, and let E=R(q(x)) where R is a nonpolynomial real rational function of one variable, without poles on [min λ_i,max λ_i]. Assume E is the positive-curvature even support part. For ANY rational odd support part F, proportional hyperplane brightness forces central symmetry.

Indeed pick any complex pole r of the reduced univariate function R, necessarily r≠λ_i. The hypersurface D_r={Σx_i²=1,Σλ_i x_i²=r} is irreducible. Here is an elementary verification. Relabel so λ_1≠λ_2 and neither A nor B below is constant (the multiplicity assumption ensures this for any such pair). Eliminate squares:
x_1²=A=(λ_2−r+Σ_(i≥3)(λ_i−λ_2)x_i²)/(λ_2−λ_1),
x_2²=B=(r−λ_1+Σ_(i≥3)(λ_1−λ_i)x_i²)/(λ_2−λ_1).
Each is a nonconstant diagonal quadratic with nonzero constant. If at least two variables occur it is irreducible over C (its homogenized quadratic form has rank ≥3); if one variable occurs, it has two distinct linear factors. They share no factors: a shared irreducible quadratic would make them proportional; a shared linear factor requires both to be univariate in the same variable with the same pair of roots, again proportional. Proportionality is impossible since A+B=1−Σ_(i≥3)x_i² and r differs from every λ_i (compare constant and any variable-square coefficients). Thus A,B and AB are nonsquares in C(x_3,...,x_n). The biquadratic extension adjoining sqrt(A),sqrt(B) is a field of degree four. The coordinate ring is free with basis 1,x_1,x_2,x_1 x_2 over C[x_3,...,x_n], by monic reduction, and embeds in that field. It is a domain, as claimed.

At a point with x_i=0 for i≥3, x_1²=(λ_2−r)/(λ_2−λ_1), x_2²=(r−λ_1)/(λ_2−λ_1), both nonzero, the divisor is smooth and its tangent space is spanned by the remaining coordinate axes. The spherical Hessian of s=q−r on that tangent is diag(2(λ_3−r),...,2(λ_n−r)), nonsingular. Hence D_r is nondegenerate generically, and is antipodally invariant. The theorem applies, even if r itself is nonreal.

For explicit valid even gauges choose E=q^(−a), integer a≥1, and positive distinct λ_i with λ_max/λ_min<1+1/(2a). On the sphere,
L_E=a(a+1) q^(−a−2) dq⊗dq+q^(−a−1)[(2a+1)q g−2a diag(λ_i)|_T],
positive definite by the stated bound. This is the support of an even smooth positive-curvature convex body: the homogeneous extension has positive semidefinite Hessian off the origin and positive antipodal widths; it is convex on every line, including through the origin. Its rational degree at infinity is −2a when q is nonconstant modulo the leading null quadric, so these gauges include the negative-degree exceptional range from A9's criterion. There is no assumption on denominators, additional poles, or degree of F.

## Reproducibility and scope

The attached Lean file kernel-checks four integer polynomial identities/positivity facts for the dimension-four triangular pole limit and shift formula; it does not formalize complex algebraic geometry or mixed-volume theory. The latter parts are proved above. The primary source of the smooth open companion is [MO 390499](https://mathoverflow.net/questions/390499/asymmetry-of-projections); Howard–Hug, Mathematika 54 (2007), 15–24, DOI 10.1112/S0025579300000164, establishes different rank ranges and explicitly leaves the hyperplane case in n≥4 open. The new pole condition is independent of A9's rational degree-at-infinity argument; broader literature and independent review remain pending. A rational counterexample in the remaining class must avoid stable nondegenerate polar divisors, and have proportional full polar principal parts at each other nondegenerate divisor. General analytic C² positive-curvature gauges are not settled.
