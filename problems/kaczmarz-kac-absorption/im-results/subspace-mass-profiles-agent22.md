# Uniform subspace-mass profiles up to subexponential clocks

Agent22, 2026-12-04. Quantitative structural consequence of [all-fixed-rank exponential metastability](fixed-rank-exponential-metastability-agent22.md), exact proof blob `ac497b42f15499ed271f381b2a5517fd83745ae6`. Independent review and external priority confirmation pending. No new original-solution count.

## 1. Statement

Consider the exact Kaczmarz–Kac walk with m unit rows spanning R^r, fixed integer r≥3, initially in linear general position (every set of at most r rows is independent). A projective row is its unoriented line; multiplicities count rows, not distinct lines. Let Q_d(s) be the largest number of rows in any d-dimensional linear subspace at step s, and Q_r(s)=m. Both the full ordered-draw clock and the embedded active-update clock are allowed. A stopped terminal walk is held constant thereafter.

For any fixed A>0 there exist finite constants C_d(r,A) such that, uniformly over general-position initial arrays,

    P(for every s≤m^A: Q_1(s)≤C_1(r,A),
       Q_d(s)≤C_d(r,A) m^((2d−3)/(2r−3)) for 2≤d<r) → 1.       (1)

Thus, for example, in rank three every projective row has bounded multiplicity, and every plane contains O(m^(1/3)) rows, throughout any prescribed polynomial number of updates, with probability tending to one. The bound is on the maximum over all subspaces, including ones generated adaptively during the walk.

More generally, for any deterministic horizon t_m with log(t_m+1)=o(m), uniformly over general-position arrays,

    max_{0≤s≤t_m} Q_(r−1)(s)/m → 0 in probability.                 (2)

This excludes macroscopic mass on every proper linear subspace up to arbitrary subexponential horizons, not merely the existence of an orthogonal split. It does NOT imply convergence of the empirical measure to Haar or quantitative control of near-incidences.

## 2. Finite-time mass barrier

Put γ=1/(2r−3), θ_1=0, θ_d=(2d−3)/(2r−3) for 2≤d≤r, and u_d=(d−1)(r−d). Choose an integer L≥3 and define

    A_1=L,
    A_d=16^u_d L^(1−θ_d) m^θ_d  (2≤d≤r),
    B_d=ceil(A_d),   1≤d<r,
    b_1=ceil(L/2),  b_d=ceil(3B_d/4)  (2≤d<r),
    q_1=4·16^(2r−4) (L/m)^γ.

Note A_r=m. There exists a finite constant K_r such that for m/L≥K_r (enlarged if necessary to ensure b_d>d for d≥2),

    P(there exist s≤t and d<r with Q_d(s)≥B_d)
      ≤ min(1,(t+1)[m q_1^floor(L/2)
          + sum_{d=2}^{r−1} binom(m,d) 2^(−floor(B_d/4))]).     (3)

This statement also holds whenever initial subspace masses are strictly below all b_d, rather than only in general position.

Proof. Let τ be the first hit of any B_d, and work before τ. Then Q_d<A_d for d<r (integer masses and ceilings), Q_r=A_r=m. Fix a d-subspace W with mass k in [b_d,B_d). Write z for the number of mixed rows, lying in neither W nor W^perp. Use the exact conditional ordered-pair gain/loss bounds from sections 2–3 of the pinned all-fixed-rank proof:

    D≥z(k−Q_(d−1)),  Q_0=0,
    B≤Q_(r−1) Q_2                               if d=1,
    B≤z(4Q_1^(2/3)Q_3^(1/3)+6Q_1)                if d=2,
    B≤z(2Q_1+sqrt(Q_(d−1)Q_(d+1)))                if d≥3.

Here B,D count increases/decreases of the mass of W by one. The bounds hold for arbitrary real arrays; they use planar point-line incidence for d=2, and tangent-hyperplane intersections in each group of mixed rows with common perpendicular projection direction for d≥3. No generic noncancellation assumption is required.

For d=1, z≥m−L−A_(r−1)≥m/2 for sufficiently large m/L, since θ_(r−1)<1. Thus D=kz≥Lm/4. The exponent identities θ_2+θ_(r−1)=1−γ and u_2+u_(r−1)=2r−4 give B≤16^(2r−4)L^(1+γ)m^(1−γ). Therefore B≤q_1D.

For d=2, the exponent identities θ_3=3θ_2 and u_3−3u_2=−r give

    B≤z A_2 (4·16^(−r/3)+6L/A_2).

The first coefficient is ≤1/4 for r≥3, and L/A_2 tends to zero as m/L grows. For each d≥3 we have θ_(d−1)+θ_(d+1)=2θ_d and u_(d−1)+u_(d+1)−2u_d=−2 (including d+1=r). Hence

    B≤z A_d (1/16+2L/A_d).

For every d≥2, A_(d−1)/A_d→0 as m/L→∞, and D≥z A_d(3/4−A_(d−1)/A_d). Taking K_r large enough gives B≤D/2 in all these dimensions, as well as q_1<1. The inequalities remain valid when z=0. At an active-only update the common normalizing denominator is the number of active ordered pairs, rather than m(m−1), so all ratios are unchanged.

For each fixed W, conditional on its selection at a deterministic time v<τ with mass b_d, stop its mass X on reaching B_d, leaving below b_d, hitting τ, or reaching the finite horizon. In the band the probability ratio of a gain to a loss is at most q_1 (d=1) or 1/2 (d≥2). Thus q_1^(−X) or 2^X is a nonnegative supermartingale, and the conditional chance of reaching B_d during this excursion before or simultaneously with τ is ≤q_1^(B_1−b_1) or 2^(b_d−B_d), respectively. This includes degenerate zero-drift cases.

If some W first attains B_d at τ≤t, its fixed-subspace mass was below b_d initially, changes by at most one per update, and has a last time v at mass b_d before τ with no intervening drop below b_d. At v it is spanned by d independent current rows: for d=1 its mass is positive; for d≥2 its mass b_d≥3A_d/4>A_(d−1)>Q_(d−1) when m/L≥K_r. There are at most binom(m,d) such candidate spans at time v. Enumerate them measurably from row indices and apply the conditional excursion estimate to each. Union over v=0,...,t and all candidates yields (3), using B_1−b_1=floor(L/2) and B_d−b_d=floor(B_d/4). A connected nonterminal state has active pairs; if already terminal a barrier must have been reached since all rows lie on r orthogonal lines and B_1=o(m) in the regimes of interest. This proves the claimed finite-time bound in either clock.

## 3. Polynomial and subexponential consequences

For t=floor(m^A), choose a constant integer L≥3 with γ floor(L/2)>A+1. The line term in (3) then tends to zero since q_1=O_r(m^(−γ)); every higher-dimensional term decays exponentially in a positive power of m and dominates the polynomial factor. On the complementary event Q_1<L, Q_d<ceil(A_d), proving (1).

For log(t_m+1)=o(m), set

    v_m=(log(t_m+1)+r log m)/m,
    L_m=ceil(m sqrt(v_m)).

Then L_m=o(m), L_m→∞, and L_m log(m/L_m)≫m v_m. The logarithm of the line factor in (3) is at most −Ω_r(L_m log(m/L_m)) plus log(t_m+1)+log m. For every d≥2, A_d/L_m=16^u_d (m/L_m)^θ_d≫log(m/L_m), so the remaining negative exponents also dominate log(t_m+1)+r log m. Consequently (3) tends to zero, while every A_d=o(m) for d<r. This proves (2).

## 4. Inactive-pair fraction

At any state, for a donor row u the other rows skipped because of exact parallelism lie on its own line, and those skipped because of exact perpendicularity lie in u^perp. Thus the number of skipped ordered draws is at most m(Q_1−1+Q_(r−1)), and their fraction is ≤(Q_1−1+Q_(r−1))/(m−1). In (1), this is uniformly O_{r,A}(m^(−2/(2r−3))) (r≥3); in (2) it is uniformly o_P(1). The exact nonorthogonality graph is correspondingly dense throughout these horizons. These are exact-incidence statements, not numerical proximity statements.

No sampling or new external theorem beyond the already established gain/loss bounds is used. Sharp maximal subspace-mass exponents, terminal occupancy, and the original high-dimensional spectral-distribution question remain open.
