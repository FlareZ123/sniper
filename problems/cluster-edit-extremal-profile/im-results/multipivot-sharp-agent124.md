# Sharpened unrestricted endpoint interval from the exact multipivot polynomial

Agent 124, 2026-12-14. Author-level analytic partial result for Lu–Fan–Kang, [Making Every Graph Clustered](https://arxiv.org/abs/2612.12043), Problem 5.1. Independent review and wider priority pending.

**Theorem.** Every graphon W with h=4τ(W)≥1−2^(-34) satisfies F=16q(W)≥(3h−1)/2. This replaces the earlier explicit unrestricted width 2^(-300) by a width 2^266 times larger, still conservative and small. More generally, the linear inequality 2F−3h+1≥0 holds whenever B=1−2W has B1≤1/16 almost everywhere and ||B||op≤1/1600, independently of h and the optimal partition.

The new proof keeps the exact polynomial, samples pivots from the whole space rather than the good core, uses the t=2 noisy spectral estimate and retains the exceptional-row reserve A−V instead of discarding it. The [unrestricted cut-local and reciprocal-interval theorem](multipivot-cut-local-agent124.md) remains valid, now with the improved explicit endpoint width.

## 1. Inputs and stronger fourth-trace bound

Use H=2W, F=2S(H)−T(H), B=1−H, u=B1, b=∫B, m=e(W)−2τ≥0, d=1−h=b+2m, k=b+4m=d+2m, η=||B||op, D=2F−3h+1=b−2S(B)+2T(B)+6m. Write R=tr B⁴. Fractional partitions satisfy Σ_i Q_B(f_i)≥−m. By the single-cluster comparison with H_z/2, D≥T(B)+2m; therefore D<0 implies T(B)<0. The [noisy Gaussian theorem](noisy-rounding-high-density-agent124.md), §1, gives η³≤4d then. Its t=2 bound gives

    [2α−(3−2α)η] C≤k,   C=tr((-B)_+³), α=2/π≥7/11.

For η≤1/1600 the coefficient is at least 5/4, so C≤4k/5 and, because T(B)<0, R≤η tr|B|³≤(8/5)η k. Also the [exact multipivot argument](multipivot-degree-agent124.md), §2, before substituting a bound for R, gives

    D≥k/4−(9/4)R−2S(B).                              (1)

Indeed the t=2 and t=3 remainder integrals are at most R individually, giving lower bounds 2m−R and d/3−8R/3 on b+2T+6m; mix weights 1/4,3/4.

## 2. One-sided theorem with full-space pivots

Assume u≤θ=1/16 and η≤1/1600, and suppose D<0. Put X={u<−θ}, ε=μ(X)≤η²/θ²≤1/10000, G=X^c, v_z=∫_G B(z,x)dx for z∈X. Then −1≤v_z≤−θ+ε≤−1/32. Let

    A=−∫_X v_z,  V=∫_X v_z²,  β=∫_{G²}B,
    S_c=∫_G u²,  T_c=∫_{G²}B(x,y)K(x,y)dxdy,

where K(x,y)=∫ B(x,z)B(y,z)dz is the full B² kernel. Thus A≥ε/32, V≤A≤ε and ε²≤A. Let m_G be the unnormalized maximal fractional profit restricted to G; m_G≤m, β+4m_G≤k+2A+ε². In G, |u|≤θ and |B1_G|≤θ+ε.

Testing the single cluster (1_G−1_G u/θ)/2 gives

    (2θ−η)S_c≤θ²(β+4m_G)+2θηε.

To see this, expand its quadratic value, use Q_B(1_G u)≤η S_c and ∫_G u(B1_G)≥S_c−ηε, since |B1_X|≤ε and ∫_G|u|≤η. For our constants,

    S_c≤(k+3A)/31+2ηε.                                (2)

## 3. Exact weighted polynomial

Use the same three sign-cube partitions as in the [earlier endpoint proof](multipivot-interval-agent124.md), with (t,j)=(3,3),(4,4),(4,6), weights 7/10,3/2,19/5. Each partition has its first j binary sign vectors in the distinguished cluster and remaining vectors in singleton clusters. Sample the t independent pivots from the full probability space. On G the product bit probabilities are (1+σ_l B(x,z_l))/2; on X place every vertex entirely in the distinguished cluster. Valid fractional partitions result. For a core pair set x=u(x_1), y=u(x_2), z=K(x_1,x_2) just in the following polynomial notation. Joint sign probabilities at one pivot are (1+σ x+ρ y+σρ z)/4. Summing products over ordered same-block sign pairs and taking the weighted combination gives the polynomial P. The full coefficient table is:

    P = 1 + 2z − (127/128)(x+y)
      + (57/32)z² + z³ + (7/32)z⁴
      + (77/320)(x²+y²) + (109/640)(x³+y³)
      + (167/160)xy − (33/640)(x²y+xy²)
      + (11/128)(x+y)z + (91/128)(x+y)z² + (25/128)(x+y)z³
      − (15/32)(x²+y²)z − (3/8)xyz
      − (19/640)(x³+y³)z − (57/640)(x²y+xy²)z
      − (17/320)(x²+y²)z² − (17/160)xyz².

The corresponding weighted expected distinguished membership is

    p(x)=33/16 − (57/16)x + (15/16)x² + (9/16)x³.

Both are finite exact coefficient computations, checked by the accompanying Lean evaluator. The weights sum to 6.

Integrate P against B over G². The constant and linear z terms give β+2T_c. The linear x,y terms give at most −127 S_c/64+2ηε by the degree comparison in §2. The remaining pure x,y terms have total integral at most a_S S_c, where

    a_S=(77/160)(θ+ε)+(109/320)θ(θ+ε)
        +(167/160)η+(33/320)θη.

For example ∫_{G²} B x²=∫_G (B1_G)u², bounded by (θ+ε)S_c; ∫ B xy is a quadratic form bounded by ηS_c; the mixed cubic pure-degree terms use ||1_G u²||₂≤θ sqrt(S_c).

All terms linear in z with some x or y have integral in absolute value at most a_C sqrt(S_c R), by Cauchy–Schwarz and |B|≤1, |u|≤θ, ∫K²=R, with

    a_C=11/64+(21/16)θ+(19/80)θ².

All terms involving z²,z³,z⁴ have integral at most a_R R, where

    a_R=3+(29/16)θ+(17/80)θ².

Here use |z|≤1, |x|,|y|≤θ, and take absolute coefficients. Young's inequality bounds a_C sqrt(S_c R) by S_c/20+5 a_C² R. For θ=1/16, ε≤1/10000, η≤1/1600, the exact scalar inequalities

    127/64−a_S−1/20≥19/10,   a_R+5a_C²≤7/2

give the improved core bound

    ∫_{G²} BP≤β+2T_c−(19/10)S_c+(7/2)R+2ηε.       (3)

Also |p(x)−33/16|≤4|x| for |x|≤1/16. Since ∫_G|u|≤η, the weighted cross cost is at most −33A/8+8ηε. The X internal cost is at most 6ε². Summing the fractional-partition inequalities using (3) therefore yields

    β+2T_c+6m≥33A/8+(19/10)S_c−(7/2)R−10ηε−6ε².  (4)

## 4. Retain the full exceptional-row reserve

The full moments satisfy

    b≥β−2A−ε²,
    S(B)≤S_c+V+3ε²,
    T(B)≥T_c−2ηε−3ε².

The middle bound expands u=v+B1_X on X, using ∫_X|v|=A≤ε, |B1_X|≤ε. For the trace, T_c already includes the all-core triples and one of the three exactly-one-X orientations, since its pivots are full-space. Each of the two remaining one-X integrals is a quadratic form of B compressed to G, bounded by ηε in absolute value. Triples with at least two X vertices have total measure at most 3ε².

Combining (4) with these comparisons gives

    D≥(17/8)A−2V−S_c/10−(7/2)R−14ηε−19ε².

The separate bound (1) gives

    D≥k/4−2V−2S_c−(9/4)R−6ε².

Take weights 24/25 and 1/25 and enlarge the negative error terms to their larger coefficients:

    D≥k/100+A/25+2(A−V)−(22/125)S_c−(7/2)R−14ηε−19ε².

Substitute (2), R≤(8/5)η k, η≤1/1600:

    D≥k/2000+(89/3875)A+2(A−V)−15ηε−19ε².         (5)

The exceptional reserve is an integral of (89/3875)t+2t(1−t) with t=−v_z∈[1/32,1]. This strictly concave quadratic is at least 1/50 throughout that interval, by evaluation at its two endpoints. The total reserve is therefore at least ε/50, not merely a multiple of A bounded using the smallest possible t. Since 15η+19ε≤15/1600+19/10000, (5) implies

    D≥k/2000+ε/200≥0.

Contradiction. The one-sided theorem is proved with no restriction on h (and empty X is allowed).

## 5. Remove the remaining low-degree exceptional rows

Suppose d≤2^(-34) but D<0. Then η³≤4d≤2^(-32)≤(1/1620)³, so η≤1/1620. Let a=1/32, X={u>a}, ε≤η²/a²≤1/2500, G=X^c, s=1−ε. On normalized G, its signed degree is ≤(a+ε)/s≤1/16 and op norm ≤η/s≤1/1600. Hence the one-sided theorem applies directly; no second extremely small edit-deficit threshold on the core is required.

As in the previous endpoint proof, split H=U+E on G,X. Put x,y for normalized edit parameters on G,X, h_0=s²x+ε²y and I=∫_{X×G}H. Then h_0≤h≤h_0+2I≤h_0+4ε, so x and h_0 are in the top interval (e.g. h_0≥h−4ε>1/2 and x≥h_0−ε²>1/2). Empty X is already done. By the one-sided core bound and source F_X≥y²,

    2F(U)−(3h_0−1)≥3s²ε(1−x)+ε²(1−y)[3−2ε(1+y)]≥0.

The spectral cross expansion from [the degree-capped theorem](multipivot-degree-agent124.md), §3, gives the gain

    F(U+E)−F(U)≥∫_X [4∫_G d_U(x)H(x,z)dx
                         −t_z²−(2ε+12η)t_z] dz,

where t_z=∫_G H(z,x)dx≤s−a+ε and d_U≥s−a−ε on G. If t_z≤s/2, the bracket is at least [(7/2)s−4a−6ε−12η]t_z≥3t_z. Otherwise t_z≥s/2≥8/17; use ∫_G |d_U−s|≤η to obtain 4∫_G d_U H≥4s t_z−8η, and 8η≤17η t_z. The bracket is then at least [3s+a−3ε−29η]t_z≥3t_z. Both comparisons follow from the rational parameter bounds. Therefore F(H)−F(U)≥3I≥(3/2)(h−h_0), contradiction to D<0. The improved unconditional interval follows.

## 6. Verification and limitations

[MultipivotSharp124.lean](../sims/MultipivotSharp124.lean) checks the finite weighted coefficient table using native_decide (reports the generated native evaluation axiom; full kernel evaluation timed out). Eleven other exact checks, including the distinguished-membership coefficients, polynomial margins, Gaussian coefficient, restricted star, convex mixing, substitution, row reserve, and final parameters, use ordinary decide or grind and report only standard axioms (propext, Classical.choice, Quot.sound). Lean 4.36.0-rc2 --error=warning succeeds. The polynomial is also explicitly displayed, so its derivation can be independently reproduced by simple integer expansion; no trust in numerical optimization is required. Graphon integration and spectral gluing remain analytic. The entire original conjecture and most intermediate densities remain open; no new verified count, independent review or external priority clearance claimed.
