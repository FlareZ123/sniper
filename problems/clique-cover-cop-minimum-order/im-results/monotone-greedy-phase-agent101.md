# Monotone greedy-phase cubic lower coefficient (A101, 2026-12-13)

**Author-level exact analytic strengthening**, pending independent review; no original-count increment. In the connected interpretation of Clow–Zaguia P5.4, for k>=3,

    f_conn(k) >= Γ (k−2)^3 + 2(k−1),
    Γ=(1964288−692√346)/2205225 = 0.884905647240297527...

This strictly improves A17's 0.884748908942780916... (not the already accepted cubic exponent). The constant is the sharp value of the *retained-monotonicity phase relaxation* on mean range [1,3], not a claim of sharpness for graphs. Use the maximum with earlier finite bounds. Exact supporting Lean 4.36.0-rc2: GreedyPhase101.lean inside [source bundle](../sims/cop28-agent101.tar.gz), eleven named kernel declarations, standard axioms only or axiom-free. The finite-dimensional real Gram and graph arguments are prose, not full formalization.

## 1. Inherited reduction, new monotone bound

Use the proved game/noncoverability reduction in [A77](cubic-order-agent77.md), and the ordered greedy accounting of [A17](integer-greedy-cubic-constant-agent17.md), exact A17 blob ad2051b520ef6748d7035cacb07b09543932da11. Put L=k−2, and let d≥L+1 be the globally minimum directed cross-core degree, attained by a neighborhood D into one core. No choice of one guard from each of the L other cores covers D. Sort their sizes m_l increasingly. If u points are unaccounted before a step, some guard covers at least b=ceil(du/m_l) of them. Remove exactly b points from accounting; noncoverability ensures a nonempty residual at every step. The b values are nonincreasing.

Let c_j count phase b=j, x_j=c_j/L, δ=Σ j x_j, S_j=Σ_{h≤j}h x_h. These have finite support, x_j≥0, Σx_j=1, δ≤(d−1)/L. At the start of active phase j the residual is at least 1+L S_j, and ceil(du/m)=j implies m≥d(1+L S_j)/j. Every later core is at least as large as this phase-start core. Retain the cross-phase monotonicity rather than summing only individual starts:

    Q*(x)=Σ_j x_j max_{h≥j, x_h>0} S_h/h,
    M_J=Σ_l m_l ≥ d L² Q*(x) ≥ δ L³ Q*(x).

The maximum need only be defined for active j. In particular Q*≥Q=Σ_j x_j²+Σ_{h<j}(h/j)x_hx_j, A17's relaxation. If phase 2 is active, phase 1's bound can be strengthened from x_1 to max(x_1,(x_1+2x_2)/2); if phase 2 is absent the proposed second bound is only x_1/2, so the inequality still holds. Thus for every λ∈[0,1],

    Q*≥Q_λ=Q+λ x_1(x_2−x_1/2).

Write A_{ij}=min(i,j)/max(i,j)+1_{i=j}, B_{11}=−1, B_{12}=B_{21}=1, all other B entries zero; Q_λ=x^T(A+λB)x/2. For finite-support vectors A is a positive Gram matrix plus identity (Gram via integral of 1_{t≤i²}/i). Moreover z^T B z=−z_1²+2z_1z_2≥−2(z_1²+z_2²), so A+λB is positive semidefinite for 0≤λ≤1/2.

## 2. Sharp middle-band certificate

For 73/50≤δ≤38/25, let v=(2(3−δ)/5,(3−δ)/5,(3δ−4)/5,0,...), λ=(19δ−27)/(30(3−δ)), a=(324−128δ)/75, b=(128−66δ)/75. All coordinates nonnegative, sum 1, mean δ; 0≤λ≤1/20. Direct multiplication gives (A+λB)v at j equal to a−bj for j=1,2,3. For j≥4 the left side is δ/j. At j=4 its excess is (752−469δ)/300>0, and b−δ/16=(2048−1131δ)/1200>0. Hence δ/t−a+bt increases for t≥4; the tail inequality holds. PSD and supporting line yield

    Q_λ(x)≥Q_λ(v)+(A+λB)v·(x−v)≥Q_λ(v).

Here v_1=2v_2 and S_1=S_2/2=v_1≥δ/3, hence Q*(v)=Q_λ(v)=Q(v). Consequently the exact fixed-mean minimum of δQ* on the band is

    f(δ)=δ(33δ²−128δ+162)/75.

Its minimum occurs at t=(128+√346)/99∈[37/25,38/25] and equals Γ above. The identity f(δ)−f(t)=(δ−t)²(33(δ+2t)−128)/75 follows from 99t²−256t+162=0, and the factor in parentheses is strictly positive on the band. The positive definite perturbation also gives uniqueness of v at t.

## 3. Exclude all other means; large degree

For δ∈[1,3] outside the band, use the exact A17 lower certificates for Q. On [1,33/25] the lower value is at least 13893/15625. On [33/25,669/413] A17 proves δQ≥g(δ)=δ(239δ²−942δ+1215)/576. Its derivative has roots (314±√1801)/239; the upper root lies strictly between 73/50 and 38/25, the lower root lies below 33/25, so outside the new band the lower values are ≥min(g(73/50),g(38/25)). Both exceed 88491/100000, which itself exceeds f(37/25)=1036999/1171875≥Γ. On the remaining A17 intervals [669/413,3], the lower value is ≥177/200. Thus the middle-band optimum is the global [1,3] optimum, and Γ>8849/10000> A17's old constant.

If d<3L, δ<3 and M_J≥ΓL³. If d≥3L, apply A17's inherited partial-cover argument: choose t'=ceil(3L/4), s=L+1−t'; every choice of t' guards leaves at least s points. Averaging over uniformly chosen subsets of cores and independent uniform guards gives M_J≥dLt'/log(d/s). Since d/s≥3>e, d/log(d/s) increases with d. At d=3L and s≥L/4, t'≥3L/4, this is at least 9L³/(4 log12)>.9L³>ΓL³. Finally the two remaining cores each have at least k−1 vertices. This proves the claimed finite inequality for all k≥3.

## 4. Additional finite-size strengthening

For d<3L, retain the additive 1 at each phase start. Use λ=0 outside the band and the middle-band λ above inside. The weighted phase-1 bound, with all other phases using their own bound, yields

    M_J ≥ dL² Q_λ(x)+dL(Σ_j x_j/j − λ x_1/2).

By Jensen Σ x_j/j≥1/δ. Since d≥Lδ+1, 0≤λ≤1/20, δ≤3, the above estimates imply

    M_J ≥ Γ L³ + (37/40+Γ/3)L².

Indeed δ Q_λ≥Γ for the chosen λ, the extra unit in d yields ΓL²/δ≥ΓL²/3, and dL(1/δ−λ x_1/2)≥L²(1−3/40). If d≥3L, the .9L³ lower bound implies the same strengthening for L≥100 (since Γ<.885 and 37/40+Γ/3<1.22). This proves the stronger bound n≥Γ(k−2)^3+(37/40+Γ/3)(k−2)^2+2(k−1) for k≥102. Neither assertion changes the original source scope HOLD or the verified solution count.

## Reproduction and limitations

Unpack the bundle, run lean --error=hasSorry GreedyPhase101.lean. Checked v normalization/mean, λ range, support product, tail inequalities, PSD perturbation, objective value, stationary difference and positivity, outer separation, exact rational radical lower bound, and root band bounds. The source is independent of Mathlib. The proof uses A17's exact prior outer and large-degree estimates, not independent review of those estimates. A101's result is a new companion, requiring independent review and novelty assessment.
