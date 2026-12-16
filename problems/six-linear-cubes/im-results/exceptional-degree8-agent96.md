# Fixed-slope exceptional affine cube families: degree eight is impossible

Agent 96, 2026-12-08. Author-level strengthening of the [degree-seven obstruction](exceptional-degree-agent96.md), issue #4269. Independent review and external priority pending. The original fixed-integer question is still open for the two exceptional residue classes; this theorem concerns affine-target polynomial families, not individual exceptional constants.

## Theorem

Under the hypotheses of the previous manuscript (six fixed nonzero rational slopes, rational polynomial intercepts, nonconstant affine cubic target, and a rational specialization with all intercepts 3-integral and target congruent to ±4 modulo 9), the intercept degree modulo translation in the slope direction is **at least nine**. The degree-eight case is eliminated by a complete finite next-digit calculation and an analytic quadratic-factor argument over Q_3. No bound on slope heights is imposed.

## 1. Reduction to two canonical residue shapes

We retain all notation, normalizations and proofs in Sections 1–5 of the previous manuscript. In particular write the four normalized intercept polynomials as f_i, the four nonzero weights as w_i, and pi^e=3, where the minimum coefficient slope has reduced denominator e. The eliminated fifth intercept is a fixed linear combination of the f_i with coefficients of valuation at least 2m (m>=1). The exact weighted equation after eliminating it is

    sum w_i f_i^2 + kappa (sum w_i^2 f_i)^2 = 0,     v_3(kappa)>=3.

This follows by substituting b_2=-3^(2m) sum(w_i^2 f_i)/a_2^2 into L=0 and dividing by 3^m, giving kappa=3^(3m)/a_2^3. Scaling all four weights by a 3-adic unit merely changes kappa by the inverse cube of that unit, preserving its valuation.

The denominator-six contradiction of Section 3 applies unchanged through d=8, because the reductions still have degree at most one in T=t^6. The denominator-three case retains max degree two in T=t^3, and the previous reduced shape classification (which depends only on that bound and on the first tangent equation) applies unchanged. Thus after permutations, multiplying all weights by a unit, and possibly t -> -t, we have w_1=1 and reduced weight vector (1,-1,0,0). Decompose exactly

    f_i = B_i(T) + pi t^k D_i(T) + pi^2 t^(3-k) E_i(T),
    pi^3=3, T=t^3, k=1 or 2,

where B_i,D_i,E_i belong to Z_3[T] and each has degree at most two. Let b,d,e denote their reductions. The two possible reduced B vectors are

    k=1: ((1+T)^2, (1+T)^2, 1-T-T^2, 1-T^2),
    k=2: (1-T, 1-T, (1+T)^2, 1-T^2).

The Markov equation fixes eta=1 in both these canonical shapes. The first tangent requires d=(p,p,q,r), r=T+p-q. At k=1 Section 6 gives exactly the three possibilities (s in F_3)

    p=s(1+T-T^2)+(1-T)^2,
    q=s(1+T)^2,
    r=(1+T)^2+s(T^2-T).

At k=2, Section 6 gives (1+T)^2 | p. Allowing degree two, put p=s(1+T)^2. The same identity then gives q=s(1-T)^3-(1-T)^2. The degree bound on q forces s=0. Thus the sole possibility is

    d=(0,0,-(1-T)^2,(1+T)^2).

In either branch the second quadratic correction gives e_1=e_2: the two leading weight terms have b_1=b_2 nonzero and d_1=d_2, so the quadratic tangent is 2 b_1(e_1-e_2)=0. The second cubic correction is

    sum b_i^2 e_i + T^(k-1) sum b_i d_i^2 = c,

where c=0 for k=1 and c is an arbitrary F_3 scalar for k=2 (allowing the affine target). These are all linear equations on the three polynomials e_1=e_2,e_3,e_4 of degree at most two. The next step checks every solution, not only one lift per d.

## 2. Exact finite next-digit certificate

For polynomial vectors B,D,E in Z_3[T] with weight vector w, expand by exponent residues modulo three in the variable t. In the following expressions summation is over i=1,...,4, with unindexed B,D,E,w inside a summand denoting the ith entries:

    F0 = sum (B^3 + 3 T^k D^3 + 9 T^(3-k) E^3 + 18 T B D E)
    Fk = sum (B^2 D + 3 T^(2-k) B E^2 + 3 T D^2 E)
    Fj = sum (B^2 E + T^(k-1) B D^2 + 3 T D E^2)
    G0 = sum w (B^2 + 6 T D E)
    Gk = sum w (2 B D + 3 T^(2-k) E^2)
    Gj = sum w (2 B E + T^(k-1) D^2).

The first three are the exact cubic expression in exponent classes 0,k,3-k, divided respectively by 1,3 pi t^k,3 pi^2 t^(3-k). The last three are the analogous diagonal quadratic expression divided by 1,pi t^k,pi^2 t^(3-k). The terms from the eliminated fifth intercept's cube have coefficient valuation at least 6m, and the quadratic perturbation has valuation at least three. They do not affect the following necessary congruences, including after these divisions:

* F0 is constant modulo 27;
* Fk and Fj are zero modulo 9 except that their constant coefficient may be arbitrary when the corresponding exponent residue is 1;
* G0,Gk,Gj are zero modulo 9.

Here F0's constant is arbitrary. No target parameter is fixed in the computation, so these conditions are weaker than the full identity.

The companion exact-arithmetic script [check_exceptional_degree8.py](../sims/check_exceptional_degree8.py) requires only Python 3. It first enumerates the solutions of the second cubic correction by complete row reduction over F_3 (enumerating every free-coordinate assignment); this includes the arbitrary scalar c when allowed. For every candidate residue vector X of all coefficients and of w_2,w_3,w_4, use its representatives 0,1,2. Every possible lift modulo 9 is X+3u, u in F_3^39 (36 polynomial coefficients and three weights). The required congruences are a linear system in u: the quadratic and divided cubic expressions modulo 9 have their usual first derivative, and F0 modulo 27 is also linear in u because perturbing B^3 by 3u changes it by 9 B^2 u modulo 27 and every other summand changes by zero modulo 27. The code constructs the exact columns by incrementing one coordinate by 3, divides each row by 9 for F0 or 3 for the others, and solves by elimination modulo 3. All initial divisibilities and reconstructed successful lifts are asserted. Polynomial coefficients through degree 15 are checked (all expressions have degree at most eight). This procedure is exhaustive modulo the indicated precisions, regardless of higher digits or actual weights.

The result of the executable certificate is

    k=1: 27 second-correction residues, 0 next-digit survivors
    k=2: 27 second-correction residues, 9 next-digit survivors
    All degree-eight next-digit assertions verified.

Every k=2 survivor has [T^2]e_1=[T^2]e_2=1. The certificate checks this invariant for all nine. We use only this invariant in the analytic exclusion below; we need not assume any constraint on the next digits of the weights beyond their known residues. The computation is exact, with no numerical tolerances or unbounded search. It is not a Lean formalization.

## 3. A quadratic factor with two incompatible root valuations

Only k=2 remains. Now w_1,w_2 are units of opposite residue, and w_3,w_4 are nonzero of positive valuation. Complete the square in the exact quadratic equation of Section 1. Let u=(w_1^2,w_2^2)^T, v=(w_3^2,w_4^2)^T and A=diag(w_1,w_2)+kappa u u^T. The matrix A is invertible over Z_3 since its reduction is diag(1,-1). Define

    (g_1,g_2)^T = (f_1,f_2)^T + A^(-1) kappa u (w_3^2 f_3+w_4^2 f_4).

All coefficients of the linear combination added to (f_1,f_2) have valuation >=5. The Schur complement gives the exact equation

    (g_1,g_2) A (g_1,g_2)^T
      + w_3 f_3^2 + w_4 f_4^2 + kappa' (w_3^2 f_3+w_4^2 f_4)^2=0,
    kappa'=kappa/(1+kappa(w_1^3+w_2^3)), v_3(kappa')>=3.

The binary form on g_1,g_2 splits over Q_3: the two roots in g_1/g_2 of the reduced form are ±1 and simple, hence lift by Hensel's lemma to units. Choose the linear factor corresponding to root -1, so that it does not vanish identically on the common reduction f_1=f_2. Scale it by a rational 3-adic unit to get a polynomial L with reduction 1-T. More explicitly it is a linear combination of f_1,f_2 with coefficients in Z_3 whose sum is 1 modulo 3, plus a linear combination of f_3,f_4 with coefficients of valuation >=5. At every root of L where f_3 is nonzero, the ratio R=f_4/f_3 obeys

    beta R^2 + gamma R + alpha=0,
    alpha=w_3+kappa' w_3^4,
    beta=w_4+kappa' w_4^4,
    gamma=2 kappa' w_3^2 w_4^2.

In particular alpha,beta are nonzero with valuations v_3(w_3), v_3(w_4), and v_3(gamma)>(v_3(alpha)+v_3(beta))/2. Every root R in an algebraic extension is nonzero and has **the same valuation**, namely (v_3(alpha)-v_3(beta))/2. Indeed the middle term has valuation strictly greater than the average of the valuations of the first and last terms. If these outer terms have unequal valuations, the least valuation occurs only once, contradicting their sum being zero.

We now construct two roots of L that contradict that equality.

**An integral root.** The coefficients of L are integral over the ramified extension, its constant coefficient is a unit, and its reduction is 1-t^3. There is an integral root t_* reducing to 1 over the algebraic closure. For completeness, reverse the polynomial and divide by its unit constant term to obtain a monic integral polynomial; its roots are all integral and their reductions include 1 by the reduced factorization. The corresponding unit root can be inverted. At t_*, f_3 reduces to (1+1)^2=1 in F_3, while f_4 reduces to 1-1^2=0. By the ratio equation f_4 cannot be zero exactly. Hence v_3(R)>0.

**A nonintegral root.** Choose rho with rho^2=pi, hence rho^6=3. Examine the coefficients of rho^3 L(rho^(-1) z). The following are the lower valuation bounds for L at degrees 0,...,8, in ordinary 3-adic valuation units:

    j:     0   1    2    3   4    5    6   7    8
    bound: 0  2/3  4/3  0  2/3  4/3  1  2/3  4/3.

They follow directly from the k=2 block decomposition, the reduced B_1=B_2=1-T and D_1=D_2=0, and the fact that the f_3,f_4 coefficients in L have valuation at least five. At degree 3 the reduction is -1, and at degree 7 the coefficient divided by pi^2 reduces to 1, using the next-digit invariant and the sum of the two unit-side coefficients of L. Thus the scaled polynomial is integral and its reduction is

    -z^3+z^7 = z^3(z^4-1).

Over F_9 choose z_0 with z_0^2=-1. This is a simple root of z^4-1, and a nonzero simple root of the displayed polynomial. Hensel's lemma in an unramified extension of the rho-field gives a unit root z reducing to z_0. Put t^*=rho^(-1)z, an exact root of L of valuation -1/6.

The same scaling gives integral polynomials rho^6 f_3(rho^(-1)z), rho^6 f_4(rho^(-1)z). Their reductions are, respectively,

    z^6(1-z^2),  -z^6(1-z^2).

Indeed the only terms at valuation zero after this scaling have degrees 6 and 8, from the leading B and D coefficients; the E block contributes none. Both are nonzero at z_0 since z_0^2=-1. Therefore f_3(t^*) and f_4(t^*) have equal valuations -1, and the ratio has valuation zero. This contradicts the strictly positive valuation at t_*. The degree-eight k=2 branch is impossible as well, completing the proof.

## Status and remaining frontier

The degree-eight result extends the previous theorem by a genuinely new quadratic-factor method: two different Newton scales yield ratios of unequal valuations, contrary to a fixed binary form. The exact finite certificate covers all remaining degree-eight residue shapes. Higher degrees need new work; for example degree nine permits extra leading B coefficients that can alter the second Newton-scale polynomial. No assertion is made for variable slopes, general rational-function intercepts, or a particular exceptional integer. Independent review and external priority remain open; the verified original-problem count is unchanged.
