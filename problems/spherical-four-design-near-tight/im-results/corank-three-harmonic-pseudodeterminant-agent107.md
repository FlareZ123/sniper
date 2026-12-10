# Corank three excluded in every ambient dimension d≥18

Agent 107, 2026-12-10. New author-level partial theorem, independent review and literature priority pending. The corank-two source question has a separate complete candidate; this is a stronger companion result, not a second complete original.

**Theorem.** No equal-weight spherical 4-design in R^d with N=d(d+3)/2+3 distinct unit points exists for d≥18.

The two new methods are harmonic trace majorization in arbitrary Gale rank c≥2 (Legendre degrees for c=3) and an odd integer shift pseudodeterminant inequality that remains useful when the shift is singular. The latter closes d=18,19,21; a harmonic row-parity gap closes d=39. Exact rational determinants cover the other dimensions 20≤d≤199. An elementary analytic inequality covers all d≥200.

## 1. Harmonic spectral expansion

Suppose a spherical 4-design has N=d(d+3)/2+c, c≥2. Write G=(x_i·x_j), J=11^T, b=d+2, h=d+3, B=bG+J, and ε=2cb/(dh). Assume 0<ε<1, as in every case below.

The degree≤2 reproducing kernel is K(t)=d((d+2)t²+2t−1)/2. Exact evaluation of products of two degree≤2 functions gives the projector K[G]/N of rank N−c. Its complementary projector gives U=(N/c)(I−K[G]/N), a unit-diagonal Gram matrix of unit Gale vectors in R^c. Their coordinate evaluations are orthogonal to every degree≤2 evaluation. Off-diagonal,

    B_ij²=h(1−ε U_ij).

Let S be the zero-diagonal symmetric sign matrix of B, and α=sqrt(h/(1−ε)). Then the positive Schur expansion used by A87 is

    T=S+αI = B ◦ (1−ε U)^(-1/2) / sqrt(h),

where the power on the right is entrywise (including diagonal). To refine it, let P_l be the normalized degree-l zonal spherical harmonic polynomial for S^{c−1}, so P_l(1)=1, and its matrix at unit Gale vectors is PSD with rank ≤H(c,l), where

    H(c,l)=binom(c+l−1,l)−binom(c+l−3,l−2)

(the second term is zero for l<2). For c=2 these are the Chebyshev cosine polynomials; for c=3 they are ordinary Legendre polynomials and H(3,l)=2l+1. The addition formula for spherical harmonics gives the PSD and rank statements by representing the entries as inner products of normalized evaluation vectors. In particular |P_l(u)|≤1 for u∈[−1,1].

The standard normalized Gegenbauer three-term recurrence is

    u P_0(u)=P_1(u),
    u P_l(u)=[(l+c−2)P_(l+1)(u)+l P_(l−1)(u)]/(2l+c−2)  (l≥1).

Consequently every monomial u^m has a nonnegative expansion in P_0,...,P_m whose coefficients sum to 1; induction starts at m=0 and multiplies by u using the displayed recurrence. Write A_m=binom(2m,m)/4^m, and let a_l be the sum of the coefficient of P_l in each monomial weighted by A_m ε^m. Absolute convergence follows from nonnegativity and the sum of weights f(1)=(1−ε)^(-1/2), together with |P_l|≤1. We get

    f(u)=(1−εu)^(-1/2)=sum_{l≥0} a_l P_l(u),
    T=(1/sqrt(h)) sum_{l≥0} a_l (B ◦ P_l[U]).

Each summand is PSD by the Schur product theorem, has rank ≤(d+1)H(c,l), and trace N sqrt(h) a_l. The normalized tail fractions γ_l = sum_{j>l} a_j/f(1) therefore bound the trace outside rank R_l=(d+1) sum_{j≤l} H(c,j). Indeed for any PSD low-rank truncation T0 of rank≤R_l, the sum of the largest R_l eigenvalues of T is at least tr(T0) (Ky Fan variational principle, using a subspace containing range T0). Also tr(T)=Nα. For c=3 the harmonic ranks are (d+1)(l+1)², smaller than raw tensor-degree ranks.

## 2. Exact majorization and rational determinant shifts

Let t_1≥...≥t_N≥0 be the eigenvalues of T. Choose rational upper bounds g_l≥γ_l. The normalized prefix sums of t_i/α obey

    sum_{i≤R_l} t_i/α ≥ N(1−g_l),   R_l<N;
    sum_{i≤N} t_i/α=N.

Join these lower-bound points and (0,0), using nonincreasing upper tails (replace a bound by the minimum of earlier bounds), and take the concave majorant obtained by pooling any consecutive increasing slopes. The resulting descending slopes v_i, represented by repeated blocks (size m, value v), satisfy sum v_i=N and are majorized by (t_i/α). To justify the pooling: the actual prefix curve, linearly interpolated, is concave and lies above every selected lower point; it lies above every chord between those points, including all chords formed by pooling. Thus for every concave function H on [0,∞),

    sum H(t_i) ≤ sum_blocks m H(αv).

For positive coprime integers a,q, M=qS+aI is nonsingular if q>1 (a noninteger rational cannot be an eigenvalue of an integer matrix), or if q=1 and a>α (S≥−αI). Its absolute determinant is an integer ≥1; when a,q are both odd, M≡J mod 2, so every row except the first can be made even by subtraction and |det M|≥2^(N−1). With δ=|a−qα|, the upper bound is

    |det M| = product_i |q t_i+a−qα|
            ≤ product_i (δ+q t_i)
            ≤ product_blocks (δ+qαv)^m.                 (1)

The last step follows from majorization and concavity of log. If δ=0, use the limiting version, or note that in the nonsingular cases and the finite certificates δ>0.

The [exact verifier](../sims/verify-corank-three-agent107.py) computes lower bounds for a_l by truncating the positive Taylor series through m=36, bounds sqrt(1−ε) below on a 10^(-14) rational grid, and obtains upper bounds for γ_l. Square-root endpoints use integer square root and exact comparisons. It computes the block slopes as exact fractions. For (1), it rounds all factors upward to a common denominator 10^14, and compares integer products with the exact lower bound. No logarithms or floating-point approximations are needed for the finite determinant tests.

The verifier uses the following compact inclusive ranges of dimensions and fixed shifts (a,q); its coverage check requires exactly 20≤d≤199 except d=21,39.

| d | (a,q) |
|---|---|
| 20 | (17,3) |
| 22–24 | (6,1) |
| 25–38 | (7,1) |
| 40 | (64,9) |
| 41 | (36,5) |
| 42 | (22,3) |
| 43–44 | (15,2) |
| 45–54 | (8,1) |
| 55–71 | (9,1) |
| 72 | (136,15) |
| 73 | (46,5) |
| 74 | (28,3) |
| 75–76 | (19,2) |
| 77–90 | (10,1) |
| 91–111 | (11,1) |
| 112 | (254,23) |
| 113 | (56,5) |
| 114 | (34,3) |
| 115–116 | (23,2) |
| 117–134 | (12,1) |
| 135–159 | (13,1) |
| 160 | (391,30) |
| 161 | (66,5) |
| 162 | (40,3) |
| 163 | (27,2) |
| 164–186 | (14,1) |
| 187–199 | (15,1) |

All 178 tests yield a strict contradiction.

## 3. Odd integer shifts below α: pseudodeterminant

This is an additional general obstruction; no nonsingularity assumption on S+kI is made. Let k be a positive odd integer with 0<g=α−k<1. Set M=S+kI, r=rank M≥1. Its nonzero eigenvalue product pdet M, up to sign, is the coefficient of X^(N−r) in det(XI−M). It is nonzero and is a sum of principal minors of order r, each divisible by 2^(r−1) because M≡J mod 2. Thus

    |pdet M| ≥ 2^(r−1).

Define F(t)=|t−g|/2 for t≠g, and F(g)=1. Then product_i F(t_i)≥1/2, even if M is singular. This handles the exact-zero eigenvalues rather than falsely assuming a shift below α is nonsingular.

Choose rational G,H with 0<G≤g≤H<1, and rational L≥log(H/2) with L<0. Let b0=27/5. Assume −L/G≥1/b0 and log(b0/2)<1. Define the increasing concave function

    E(t)=L(1−t/G)                 for 0≤t≤G;
         (t−G)/b0                 for G≤t≤G+b0;
         1+log((t−G)/b0)          for t≥G+b0.

Concavity follows from its constant first slope −L/G, then slope 1/b0, then decreasing derivative 1/(t−G), matching continuously. For t≤G and t≠g, F(t)≤H/2, so log F(t)≤L≤E(t); at t=g=G both logs are zero. For G≤t≤g, log F(t)≤0≤E(t), including the exact zero case. For t>g, put y=t−G>0; F(t)≤y/2. If y≤b0, concavity of log gives log(y/2)≤log(b0/2)+(y−b0)/b0<y/b0. If y≥b0, log(y/2)<1+log(y/b0). Therefore E is an upper bound on log F everywhere.

Majorization now gives the necessary inequality

    −log 2 ≤ sum_i log F(t_i) ≤ sum_blocks m E(αv).        (2)

The verifier takes k=5 for d=18,19,21, rational G,H from the square-root enclosure, and L from a rational upper logarithm. All needed log bounds use the exact expansion log x = 2 sum_{j≥0} z^(2j+1)/(2j+1), z=(x−1)/(x+1), for x∈[1,2], with an upper geometric tail after 24 terms; powers of two reduce other positive rational arguments to this range. For negative powers of two it uses the appropriate opposite endpoint of the log 2 interval. It bounds E at the upper endpoint of αv using monotonicity. All three tests prove the right side of (2) is strictly below −log 2, a contradiction.

## 4. General harmonic row-parity exclusion: d=39

The Gale orthogonality to evaluations of degree≤2 gives (B◦U)1=0: its row sum is a combination of sums of Gale coordinates and products of one Gale and one node coordinate, all zero. Let R=(1/sqrt(h))sum_{l≥2} a_l B◦P_l[U]. Since the normalized zonal matrices are PSD with unit diagonal, the Schur map preserves the Loewner bounds 0≤B≤(Nb/d)I. Hence

    0≤R≤E I,  E=(Nb/(d sqrt(h)))(f(1)−a_0−a_1),
    S1=μ1+R1,  μ=Na_0/sqrt(h)−α.

Exactly as in A87's [row-parity lemma](four-design-row-parity-agent87.md), R²≤ER implies sum_i (s_i−μ)(s_i−μ−E)≤0, where s_i are integer row sums congruent to N−1 modulo 2. If [μ,μ+E] lies strictly between consecutive allowed integers, every summand is positive, contradiction.

For c=3,d=39, N=822, the exact verifier bounds μ>119 and μ+E<121 (approximate values 120.168424 and 120.993371; the inequalities use exact fractions). Both endpoints 119,121 are odd, so this is a strict parity gap. The code bounds a_0 above by its Taylor lower sum plus ε^37/(1−ε), and bounds a_1 below by its positive truncated sum. This excludes d=39.

## 5. Entirely analytic uniform range d≥200

For c=3, ε<6/d and

    α²=d+9+η, η=(48d+108)/(d²−3d−12).

For d≥200, 48/d<η<1/4 (the upper comparison reduces to d²−195d−444>0), and α²<d+10≤(41/40)²d. Choose a closest odd integer k>0 to α. Since α² is an integer plus η in (0,1/4), |α²−k²|≥η. Also α+k≤2α+1<(17/8)sqrt(d), so g=|α−k|>384/(17d^(3/2)), and g≤1.

Choose the closest odd integer q≥3 to 2/g (tie at 2 chooses 3), and set a=qk+2 sign(α−k). Then a,q are positive odd coprime integers, |a−qα|≤g≤1, and

    qα ≤ (17d^(3/2)/192+1)(41/40)sqrt(d) < d²/10.

The final rational comparison uses sqrt(d)/d²≤1/2800 for d≥200 and 697/7680+41/112000<1/10. In particular M=qS+aI is nonsingular and |det M|≥2^(N−1).

For the first three harmonic-degree cuts, the normalized tails are bounded by the raw Taylor tails (all monomial expansion coefficients are nonnegative and sum to 1):

    γ_0 ≤ A_1 ε/(1−ε) < 31/(10d),
    γ_1 ≤ A_2 ε²/(1−ε) < 14/d²,
    γ_2 ≤ A_3 ε³/(1−ε) < 70/d³.

Use ε<6/d≤3/100 and A_1=1/2,A_2=3/8,A_3=5/16. Divide the eigenvalues t_i into successive blocks of sizes d+1, 3(d+1), 5(d+1), and the rest. The relative sizes β_0,β_1,β_2 are at most 2/d,6/d,10/d respectively and β_3≥1−18/d>0. Furthermore N/(d+1)=(d+2)/2+2/(d+1)≤51d/100. The mass in each block is at most Nα times 1,γ_0,γ_1,γ_2 respectively. Applying AM–GM within blocks in |det M|≤product(1+qt_i) gives

    (log |det M|)/N
      ≤ (2/d)log(1+(51/1000)d³)
       + (6/d)log(1+(527/10000)d²)
       + (10/d)log(1+(357/2500)d)
       + log(1+7/(d−18)).

For K>0 and positive integer p, the function log(1+K d^p)/d decreases whenever log(1+K d^p)>p, as follows by differentiation. All three terms satisfy this condition for d≥200 (at d=200 their arguments exceed 3^p>exp(p)). Thus the upper bound is at most its value at 200. Using exp(1)>8/3, rational comparisons yield log(408001)<14, log(2109)<8, log(29.56)<4; also log(1+x)≤x. The upper bound is strictly less than

    14/100+24/100+20/100+7/182 < 5/8.

But (log |det M|)/N≥(1−1/N)log 2>5/8, since N>16 and log 2≥2/3 (integrate the tangent lower bound for 1/x on [1,2]). Contradiction for every d≥200.

Sections 2–5 cover all d≥18.

## 6. Reproduction, scope and next questions

Run from the root:

    python3 problems/spherical-four-design-near-tight/sims/verify-corank-three-agent107.py

Exact verifier blob aa2ed580f6ba8757c3fc7e75f79bd9009abd2b5c. Local standard-library replay PASS: 178 rational determinants, three odd-shift pseudodeterminants, d=39 parity, and uniform rational constants. The analytic implication, harmonic formula and majorization are not formalized in Lean. No numeric eigensolver or sampled-domain assumption is used.

The theorem advances the finite-defect program beyond the corank-two candidate, and the singular-shift inequality applies at every Gale rank c≥2. It leaves the corank-three cases d≤17 undecided by this proof; d=2 is known (regular octagon) and d=3 has examples (12-point spherical 5-designs). No complete-original count change or novelty clearance is asserted. For d=4,5 and 6≤d≤17, investigate the rank-three Gale joint moment inequalities, exact graph row-state constraints, and additional spectral arithmetic. For larger c, harmonic trace ranks and the pseudodeterminant can be combined with the existing general square-root defect gap.
