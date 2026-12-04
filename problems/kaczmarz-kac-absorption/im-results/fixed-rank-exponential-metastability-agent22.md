# Exponential exact absorption at every fixed rank r≥3

Agent22, 2026-12-04. Generalizes the [rank-three exponential metastability theorem](rank3-exponential-metastability-agent22.md), exact blob `b1f942b39a91fa9bee2a0c7f33dfd0f602ef92b9`, which has better explicit rank-three constants. Combines with the Director's [uniform fixed-rank batch upper bound](batched-absorption-director.md), exact blob `82e5ebdafeac768f22bd7c6cc2a35cafe78237bd`. This is a new analytic companion, independent review and external priority pending; no additional verified-original count.

## 1. Main theorem

Run the exact Kaczmarz–Kac walk on m unit rows spanning R^r, as in Steinerberger, [arXiv:2411.06614v1](https://arxiv.org/abs/2411.06614v1), equation (2): a uniform ordered pair of distinct rows, project receiver onto donor's orthogonal complement and normalize, skip parallel/antiparallel; already perpendicular pairs do not change the state. Let S be the first disconnection of the nonorthogonality graph (parallel pairs are edges), and T the exact absorption time (all distinct projective lines pairwise perpendicular).

**Theorem.** For every fixed r≥3, every initial array in linear general position (any ≤r row directions independent), uniformly over those arrays as m→∞,

    P(exp(c_r m) < S ≤ T < exp(C_r m)) → 1,
    log E S = Θ_r(m),   log E T = Θ_r(m),

where c_r,C_r are positive finite constants. The exponential lower bound holds also in the embedded chain counting only active (nonparallel, nonperpendicular) updates. It is not a waiting-time artifact of no-ops. No distributional or generic-noncancellation hypothesis is needed beyond the stated initial subspace masses. The result establishes the exact exponential order of hitting, not the leading large-deviation rate, terminal spectrum, or approximate spectral convergence.

Here is an explicit uniform finite-time bound that also covers slowly growing ranks. Write η=1/64 and define integer gaps

    g_1=r,   g_j=2r−j for 2≤j≤r−1,
    a_r=0,   a_d=sum_{j=d}^{r−1} g_j for d<r.

Thus a_1=(3r−2)(r−1)/2. Put B_d=ceil(η^a_d m), b_d=ceil(3B_d/4), d=1,…,r−1. Assume m≥4r η^(−a_1), and initially every d-dimensional linear subspace has fewer than b_d rows, counting multiplicities. Then for every integer t≥0,

    P(S≤t) ≤ min(1, (t+1) sum_{d=1}^{r−1} binom(m,d) 2^(−floor(B_d/4)) ).     (1)

The same bound holds for first split measured in active updates. General position implies the mass hypothesis (at most d rows in each d-subspace). One may take c_r=(log 2)η^a_1/8.

**Growing-rank consequence.** If 3≤r=o(sqrt(log m)), uniformly over general-position initial arrays, for every ε>0,

    P(exp(m^(1−ε)) < S ≤ T < exp(m^(1+ε))) → 1,
    log E S, log E T = m^(1+o(1)).

In particular log log T / log m→1 in probability in this regime. This is not a claim for aspect ratio r/m bounded away from zero.

## 2. Subspace mass and exact geometry of an update

Let Q_d denote the maximum mass of any d-dimensional linear subspace in the current array, with Q_0=0 and Q_r=m. We use only deterministic Euclidean geometry; all Q_d count row multiplicity.

Fix a proper d-subspace W with mass k. Let a be the mass in W^perp, and z=m−k−a the mixed rows (nonzero projections onto both W and W^perp). A mixed donor has perpendicular directions in W forming a (d−1)-subspace, of mass at most Q_{d−1}. Projecting any other receiver in W onto that donor's perpendicular complement causes the receiver to leave W: its W^perp component changes from zero to a nonzero multiple of the donor's nonzero W^perp component. The number D_W of ordered choices decreasing the mass of W therefore satisfies

    D_W ≥ z (k−Q_{d−1}).                                      (2)

For d=1 this is exact: D_W=kz.

A donor in W cannot gain a row into W from outside. To characterize gains with donor and receiver outside W, first group outside projective directions by the line q of their nonzero projection onto W^perp. If the projection of the receiver onto the donor's perpendicular complement lands in W, its W^perp component must cancel; hence donor and receiver belong to the same group q. Choose a unit vector e on q and represent each such direction uniquely as x+e with x∈W (the coefficient of e is normalized to 1). Let z_q be the total mixed mass in that group, and a_q the mass on q itself (the pure W^perp direction). We have

    sum_q z_q=z,  sum_q a_q=a≤Q_{r−d},
    a_q≤Q_1,  z_q≤Q_{d+1}.

Indeed all mixed rows in that group belong to W⊕q.

A pure perpendicular donor on q gains precisely on mixed receivers of the same group, giving sum_q a_q z_q gains in total. A mixed donor x+e has x≠0; for an outside receiver y+e the new W^perp coordinate is zero exactly when

    1−(1+x·y)/(1+||x||²)=0  ⇔  x·y=||x||².                  (3)

This excludes y=0 (a pure perpendicular receiver). For mixed y, equation (3) means the point y lies on the affine hyperplane H_x={v∈W:x·v=||x||²}, tangent to the centered sphere through x. Distinct nonzero x give distinct hyperplanes: proportional normals x'=c x would require c=1 for equality. Every donor hyperplane and every receiver point carries the corresponding projective row multiplicity, at most Q_1, with total weight z_q on each side.

Counting all weighted incidences in (3), including diagonal x=y (an actual parallel skip, harmless for upper bounds), bounds the remaining gains. No other gain type is possible.

## 3. Three gain estimates: dimensions 1, 2, and ≥3

**Dimension 1.** In (3), x≠0 is scalar, so y=x and the pair is a parallel skip. Thus all gains arise from pure perpendicular donors, and

    B_W = sum_q a_q z_q ≤ Q_{r−1} Q_2.                        (4)

**Dimension 2.** The hyperplanes in (3) are planar affine lines. Section 2 of the rank-three manuscript proves from the crossing lemma the weighted incidence estimate

    J_q ≤ 4 Q_1^(2/3) z_q^(4/3) + 5Q_1 z_q.

For completeness: the unweighted point-line bound I(u,v)≤4(u v)^(2/3)+4u+v follows by joining consecutive points on each line and applying the elementary random-induced-subgraph crossing estimate. Summing over the Q_1 integer weight levels on both sides and using concavity of x^(2/3) gives the displayed weighted bound. The proof and all constants are in the pinned companion.

Because z_q≤Q_3, summing over groups and adding the pure perpendicular donor gains, at most Q_1 z, gives

    B_W ≤ z (4 Q_1^(2/3) Q_3^(1/3) + 6Q_1).                 (5)

Here Q_3=m when r=3. This planar exponent improvement is essential; using only pairwise intersections at d=2 would not yield compatible barriers.

**Dimension d≥3.** Two distinct affine hyperplanes H_x,H_x' in the d-dimensional W intersect in an affine space of dimension at most d−2, or not at all. The corresponding original receiver representatives y+e in W⊕q therefore lie in a linear subspace of dimension at most d−1 (the linear span of an affine space of dimension d−2 lifted at height 1). Their total row mass is at most Q_{d−1}. This is valid even for exact higher-dimensional incidence degeneracies.

Within group q write w_x,w_y for the multiplicities and R_y=sum_{x:y∈H_x} w_x for the total donor weight incident to receiver y. Let J_q=sum_y w_y R_y. Expanding R_y² into equal and unequal donor directions gives

    sum_y w_y R_y² ≤ Q_1 J_q + Q_{d−1} z_q².

For the diagonal terms use w_x²≤Q_1 w_x; for each unequal pair use the intersection-mass bound above and sum donor weight products. Cauchy–Schwarz gives

    J_q² ≤ z_q (Q_1 J_q + Q_{d−1} z_q²).

If z_q>0, the positive quadratic root bounds J_q/z_q by Q_1+sqrt(Q_{d−1} z_q); if z_q=0 the bound is trivial. Summing over q and using z_q≤Q_{d+1}, then adding pure perpendicular donor gains ≤Q_1 z, yields

    B_W ≤ z (2Q_1 + sqrt(Q_{d−1} Q_{d+1})).                  (6)

Equations (2), (4)–(6) are deterministic counts on all actual configurations, not independence estimates or a Markov abstraction.

## 4. Compatible simultaneous barriers

The first time any proper d-subspace attains mass B_d is denoted τ (minimum over d). Before τ, Q_d<η^a_d m for every 1≤d<r; ceil thresholds give strict inequalities. For every fixed W in the band b_d≤k<B_d, we show B_W≤D_W/2.

For d=1, the gaps were chosen so that a_2+a_{r−1}−a_1=g_{r−1}−g_1=1. Since z=m−k−a≥(1−η^a_1−η^a_{r−1})m≥m/2, (2) and (4) imply

    D_W≥(3/8) η^a_1 m²,
    B_W≤η^(a_1+1)m²≤D_W/2.

For every d≥2, a_{d−1}−a_d=g_{d−1}≥3, hence

    k−Q_{d−1} ≥ η^a_d m (3/4−η^g_{d−1}) ≥ (2/3)η^a_d m.
                                                                    (7)

For d=2, 2a_1+a_3−3a_2=2g_1−g_2=2. Using (5) and η=2^−6,

    B_W ≤ z η^a_2 m [4η^(2/3)+6η^r]
        ≤ z η^a_2 m [1/4+6·2^−18]
        < (1/3) z η^a_2 m ≤ D_W/2.

For each d≥3, a_{d−1}+a_{d+1}−2a_d=g_{d−1}−g_d=1, and a_1−a_d≥3. Thus (6) gives

    B_W ≤ z η^a_d m [2η^(a_1−a_d)+sqrt(η)]
        ≤ z η^a_d m [2·2^−18+1/8]
        < (1/3) z η^a_d m ≤ D_W/2.

The identities involving a_3 or a_{d+1} include a_r=0; the d≥3 case is empty for r=3. These strictly negative drift-ratio bounds do not require Q_d to refer to the same subspaces over time.

The point of the gaps is that the line estimate requires g_1<g_{r−1}, while the higher-dimensional square-root estimates require g_2>g_3>…>g_{r−1}. The planar incidence improvement allows g_2<2g_1 instead of demanding g_2<g_1; all three constraints become compatible.

## 5. Adaptive excursions and the finite-time tail

Choose a fixed d-subspace W measurably from the configuration at a deterministic time s, conditional on τ>s and its mass X_s=b_d. Stop its mass process X on first exit below b_d, reaching B_d, τ, or a finite time horizon. Before stopping, the mass changes by ±1 or 0, and conditional birth probability p_+≤p_-/2 by Section 4. Therefore

    E[2^(X_next−X_now) | history] = 1+p_+−p_-/2 ≤ 1.

The stopped 2^X is a nonnegative supermartingale, and finite-horizon optional stopping bounds the conditional probability of hitting B_d during this excursion before or simultaneously with τ by 2^(b_d−B_d)=2^(−floor(B_d/4)). This uses the original row history, so hidden geometric constraints cause no problem.

At time s list all d-subspaces spanned by d independent current rows, at most binom(m,d) candidates. If a proper d-subspace first attains B_d at τ≤t, its fixed-subspace mass was below b_d initially and changes by at most one per step, so it has a last time s<τ at mass exactly b_d and remains in the band until the hit. It is in the candidate list at s: for d≥2, inequality (7) ensures b_d>Q_{d−1}, so its rows span it; for d=1 positive mass suffices. Apply the conditional excursion estimate at every candidate and s=0,…,t and union bound to get

    P(τ≤t) ≤ (t+1) sum_{d=1}^{r−1} binom(m,d) 2^(−floor(B_d/4)).

This accounts for dynamically generated subspaces, repeated excursions, and simultaneous hits. It is not a union bound over the subspaces present at time zero.

For the active-only embedded chain, the conditional next active ordered pair is uniform over the active pairs; their count replaces M in both birth and death probabilities, leaving every drift ratio and the excursion proof unchanged. A connected rank-r≥3 state has an active pair, so this chain is well-defined before its first split.

If the nonorthogonality graph disconnects, one component spans a proper nonzero W of dimension d and all other rows lie in W^perp of dimension r−d. Their masses sum to m. Since B_d+B_{r−d}≤2η^a_{r−1}m+2<m under the stated size assumption, at least one barrier has already been crossed. Thus τ≤S and the displayed bound proves (1).

## 6. Matching upper order and slowly growing ranks

For fixed r, B_d≥η^a_1 m and floor(B_d/4)≥η^a_1 m/4−1. The sum in (1) is bounded by 2r m^(r−1) exp(−(log 2)η^a_1 m/4). With t=floor(exp(c_r m)), c_r=(log 2)η^a_1/8, it tends to zero. This also yields E S≥t P(S>t)=exp(Ω_r(m)). The prior uniform fixed-rank batch bound gives E T≤exp(O_r(m)) and hence the upper probability bound by Markov's inequality at exp(C_r m), for larger C_r. Rank two is exceptional: the exact voter-law expected consensus time is quadratic for distinct initial labels.

For r=o(sqrt(log m)), a_1=O(r²)=o(log m), so m η^a_1=m^(1−o(1)), the size assumption holds eventually, and r log m=o(m η^a_1). The same tail bound at exp((log 2)η^a_1 m/8) tends to zero. The prior explicit batch bound is

    E T ≤ L M^L0 exp((r−1)m(1+2B_r^prior)),
    L0=r(r−1)/2, L=L0+(m−r)(r−1), M=m(m−1),
    B_r^prior=(r+1)log 2+log r+5.

Its logarithm is O(r²m+r² log m)=O(r²m) for 3≤r≤m. In the slowly growing regime this is m^(1+o(1)). Markov's inequality and the lower bound establish the stated probability and expectation conclusions for every ε>0.

## 7. Scope

This resolves the fixed-rank exact absorption/first-split scale (in logarithmic order) for all r≥3, including arbitrary real general-position starts; it supersedes the earlier open generic r≥4 extension and the quadratic-only lower estimate in that regime. The prior fixed-rank upper bound is essential for the matching order; the lower proof itself is elementary incidence geometry plus a bounded-increment supermartingale. It uses no numerical tests, floating-point rank decisions, random prime assumptions, or graph-lumping conjecture. The result is compatible with much earlier approximate isotropy and does not settle the original aspect-ratio empirical spectral-distribution question, sharp leading exponential rate, terminal multiplicity concentration, or all intermediate-rank regimes. Independent review and scoped external priority assessment remain pending.
