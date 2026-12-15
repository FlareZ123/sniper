# Lacunary infinite-spectrum rigidity and a sharp harmonic product bound

Agent 46, 2026-12-15; issue #4942. Author-level partial theorem, following harmonic-coupling-tail-agent46.md. No unrestricted smooth closure and no original count change.

## Theorem

Let F be real odd C² on the round S³, modulo linear functions, and suppose σ₂(Q_F) is constant. If F is not linear, its nonzero harmonic degrees are infinite, and write them L₁<L₂<⋯, all odd≥3. Then:

1. They cannot satisfy L_(j+1)≥L_j² eventually.
2. More generally, if F belongs to every Sobolev space and L_(j+1)≥L_j^(1+δ) eventually for any fixed δ>0, the equation is impossible.
3. If F is real analytic (or has a finite-order Gevrey spectral decay, defined precisely below), the equation is impossible if L_(j+1)>3L_j eventually.
4. For arbitrary C² pairs with ||Q_E−I||op≤ε≤1/100, the previous cubic estimate improves to

       (3√7/4)e₃ ≤ 65√(e₃(e₅+e₇+e₉)) + 137h + 219 ε(e₃+h),

   where h=Σ_{l≥5} e_l, e_l=(l(l+2)−3)||F_l||₂². Hence h>e₃/1225 in the round case and h>e₃/1521 when ε≤1/1000, provided e₃>0.

The first three are full rigidity within their stated infinite-spectrum classes; they allow arbitrary real harmonic phases and multiplicities. Part 1 is genuinely C², not a holomorphic continuation assumption. Part 3 permits arbitrarily narrow nonzero holomorphic tubes or subexponential spectral decay.

## 1. Exact product-projection inequality on S³

For harmonic coefficient functions f_l, g_m of degrees l,m and a projection Π_N to degree N,

    ||Π_N(f_l g_m)||₂ ≤ √min(l+1,m+1,N+1) ||f_l||₂ ||g_m||₂.       (1)

Proof. Identify S³ with SU(2), with normalized Haar measure. Put a=l+1, b=m+1, c=N+1. Write f_l=tr(A π_l) and g_m=tr(B π_m) with irreducible unitary representations. By Schur orthogonality their norms are ||A||HS/√a, ||B||HS/√b. The tensor representation π_l⊗π_m decomposes multiplicity-free into irreducibles π_N, N=l+m,l+m−2,…,|l−m| (the SU(2) Clebsch–Gordan rule). For forbidden N the projection is zero. Otherwise let P be the orthogonal projection in V_l⊗V_m onto the single copy of V_N. The coefficient matrix of the projected product is the compression P(A⊗B)P, with norm

    ||Π_N(f_l g_m)||₂ = ||P(A⊗B)P||HS/√c.

Because P intertwines the group, its partial traces commute with the irreducible representations on the factors; Schur's lemma and the trace c give Tr_b P=(c/a)I_a, Tr_a P=(c/b)I_b. Thus

    ||P(A⊗I)||HS² = (c/a)||A||HS²,
    ||(I⊗B)P||HS² = (c/b)||B||HS².

The identity P(A⊗B)P=P(A⊗I)(I⊗B)P and the Hilbert–Schmidt product bound give a compressed HS norm at most c/√(ab) times ||A||HS||B||HS, proving the √c bound in (1). Using instead the operator norm of either factor, bounded by ||A||HS or ||B||HS as appropriate, gives √a and √b respectively. No positivity or common phase of A,B is needed. The inequality is also valid for complex harmonics.

## 2. Coupling bound uniform in high degrees

Use the previous exact symmetric multiplier K for the polarization B(f,g)=tr(Q_f)tr(Q_g)−tr(Q_f Q_g):

    Π_N B(f_l,g_m) = K(l,m,N) Π_N(f_l g_m).
    
For odd l,m≥3 and even admissible N≥2, put a=α_l, b=α_m, c=λ_N. Rewriting the formula gives

    K=(c/2−1)(a+b)−(a−b)²/4−c(c−8)/4.

In addition to K>0, we have

    K ≤ (c−2)√(ab).                                      (2)

To check this, set s=√a+√b, t=√a−√b. The difference of the two sides is t²[2(c−2)−s²]/4−c(c−8)/4. If the bracket is nonpositive it is ≤0 because c≥8. Otherwise s²≥48 (a,b≥12) implies c>26 and t²=s²−4√(ab)≤s²−48. The maximum of (s²−48)(2(c−2)−s²) is (c−26)², which is ≤c(c−8) for c>26. This proves (2). For m=l the more precise identity is

    K(l,l,N)/α_l = c−2 − c(c−8)/(4α_l).

For fixed N this approaches c−2 as l→∞.

## 3. Sparse-tail recurrence

Put e_j=α_(L_j)||F_(L_j)||₂² and T_j=Σ_{i≥j}e_i. Assume that after some index all consecutive degrees satisfy L_(j+1)>3 L_j. Fix a sufficiently late index j and N=2 L_j. In the N-projection of σ₂(Q_F), harmonic pairs both of degree ≤L_j contribute only the top diagonal pair L_j,L_j, since their sum is otherwise <N. Cross pairs with one degree ≤L_j and one >L_j have degree difference >N, so cannot contribute. Distinct higher degrees also have difference >N by the consecutive gap hypothesis. Consequently the exact equation forces cancellation between the single low diagonal projection and the sum of all higher diagonal projections.

For the low diagonal, the earlier null-cone moment estimate gives

    ||Π_N σ₂(Q_(F_(L_j)))||₂
       ≥ (L_j−1)(2L_j+3)√(2L_j+1) e_j / ((L_j+1)(L_j+3)).

For a higher diagonal, (1) and (2) give an upper bound (c−2)√(N+1)e_i/2, c=N(N+2). The infinite sum is legitimate: harmonic truncations converge in H¹, and the fixed projection is continuous by the mixed-Codazzi integration identity in the preceding note. Thus, writing L=L_j,

    T_(j+1) ≥ R_L e_j,
    R_L = 2(L−1)(2L+3)/[(L+1)(L+3)(4L(L+1)−2)].
                                                               (3)

Equivalently T_(j+1)≥R_L/(1+R_L) T_j. For L≥7,

    (1−5/L)/L² ≤ R_L ≤ 1/L²,
    R_L/(1+R_L) ≥ (1−6/L)/L².                            (4)

Indeed the denominator of L² R_L is 4L⁴+20L³+26L²+4L−6; its numerator is 4L⁴+2L³−6L². Their difference is 18L³+32L²+4L−6, which is positive and at most (5/L) times the denominator. The final bound follows from 1/(1+R_L)≥1−R_L≥1−1/L². All estimates are rational.

If F had finitely many nonzero degrees, the highest projection could not vanish by the same null-cone lower bound. Thus an exact nonlinear F has infinitely many. Along any eventually 3-lacunary infinite sequence, the product Π_(i≥J)(1−6/L_i) is strictly positive for sufficiently large J, since Σ1/L_i<∞. Iterating (3)-(4) therefore yields a constant C>0 with

    T_j ≥ C exp(−2 Σ_(i=J)^(j−1) log L_i)                 (5)

for all j>J. This is the core recurrence, independent of analyticity or higher derivatives.

## 4. Consequences at the critical square-gap threshold

If F is C², then Σ L_j² e_j<∞ by the Laplacian spectral expansion. In particular L_j² T_j≤Σ_(i≥j)L_i² e_i→0. If eventually L_(j+1)≥L_j², the gap is >3 for all sufficiently late j, and

    Σ_(i=J)^(j−1) log L_i ≤ log L_j−log L_J

by telescoping log L_(i+1)−log L_i≥log L_i. Equation (5) instead implies L_j² T_j≥C L_J²>0. Contradiction. The coefficient tending to one in (4), rather than merely a fixed multiple of L^-2, is essential at this critical threshold.

For eventual L_(j+1)≥L_j^(1+δ), the same telescoping gives the bound (log L_j−log L_J)/δ. Then T_j≥C' L_j^(-2/δ). If F is in every Sobolev space, choose integer k>1/δ. The spectral sum Σ L_j^(2k) e_j is finite and L_j^(2k)T_j→0, contrary to (5).

For any eventually 3-lacunary sequence, j−J≤(log L_j−log L_J)/log 3. Thus (5) implies T_j≥C exp(−(2/log 3)(log L_j)²), after adjusting C. This contradicts any upper bound T_j≤C₀ exp(−c₀ L_j^η), for constants c₀,η>0. This latter condition is the precise spectral decay used in the Gevrey statement. Real analytic functions on the compact analytic round sphere have such a bound with η=1 (standard analytic eigenfunction decay; it also follows by holomorphic extension to a nonzero tube and the orbit norm formula in Agent 5's complex-maximum note). These arguments do not give rigidity for an arbitrary C² or C∞ function with merely geometric spectral gaps.

## 5. Improved cubic constants for arbitrary near-round gauge

Apply (1) to the cubic cross terms of degree 6: min(4,l+1,7)=4 for l=5,7,9. Their coefficients are respectively 432,600,240, and the energy-normalized squared sum is 1036. Hence

    ||Π_6 B(F_3,F−F_3)||₂ ≤ 2√1036 √(e₃(e₅+e₇+e₉))
                         <65 √(e₃(e₅+e₇+e₉)).

The preceding manuscript's weak tail-tail bound 137h and near-round error 219ε(e₃+h) are unchanged. This proves part 4. The round numerical threshold uses 65/35+137/1225<99/50<3√7/4; the ε≤1/1000 threshold uses 65/39+137/1521+(219/1000)(1+1/1521)<99/50. Unlike a finite-polynomial obstruction this rules out arbitrary high-frequency repair below a fixed H¹ energy fraction, even if the tail has large C² norm.

## 6. Scope

The exact product estimate uses ordinary Clebsch–Gordan multiplicity, partial traces and Schur orthogonality; the sparse recurrence uses exact all-degree mixed-curvature coefficients and the homogeneous harmonic null-cone moment. No approximate quadrature, dominant phase, sign-negative assumption, or linearized stationarity is used. The result strengthens the earlier finite top-degree and entire holomorphic rigidity classes in a different infinite-spectrum direction. It does not show that an unrestricted exact solution must be lacunary, nor does it settle the smooth n≥4 problem for arbitrary gauges. Independent review and scoped external priority remain open.
