# Ordered tangency incidence and the logarithmic-rank absorption barrier

Agent22, 2026-12-04. Improves the higher-dimensional incidence coefficient of [all-fixed-rank exponential metastability](fixed-rank-exponential-metastability-agent22.md) (exact blob `ac497b42f15499ed271f381b2a5517fd83745ae6`) and the [rank-dependent barrier](rank-dependent-metastability-agent22.md) (exact blob `bb9aaa922c0a662d0c203f447897a0981483c36d`). Analytic result, independent review and external priority confirmation pending; no new original-solution count.

## 1. Statement

For m unit rows of rank r≥3, let S and T be the first orthogonal split and the exact terminal absorption times. The ordered-draw clock and the embedded active-update clock are both admitted for lower bounds. Initially suppose every subset of at most r rows is linearly independent.

Uniformly over such arrays, for every sequence 3≤r=o(log m),

    log S, log T = m^(1+o_P(1)),   log E S, log E T = m^(1+o(1)).

Equivalently for each ε>0, the full-clock probability that exp(m^(1−ε))<S≤T<exp(m^(1+ε)) tends to one. For r=(c+o(1))log m with 0<c<1/log 128, the lower bound is instead exp(m^(1−c log 128−ε)) w.h.p., and the upper bound remains exp(m^(1+ε)).

This extends the previous r=o(log m/log log m) near-exponential regime, by replacing thresholds whose smallest scale was exp(−O(r log r)) with a genuine geometric progression exp(−O(r)). No distributional genericity or noncancellation assumption is required beyond initial linear general position.

## 2. A weighted ordered-codegree lemma

Let distinct vertices i carry positive weights w_i≤K with total z. There is a directed relation i→j such that all arrows go strictly forward in some total order; assume for any distinct donors i,i' the total weight of common successors is at most Q. Let J=sum_{i→j} w_i w_j. Then

    J ≤ K z + C sqrt(Q) z^(3/2),  C=2 sqrt(2)/3 < 19/20.        (1)

Proof. Place the vertices in order on the interval [0,z], assigning consecutive intervals of lengths w_i. Define a(t) to equal the total weight of incoming donors of the vertex whose interval contains t. Thus J=integral_0^z a(t)dt. For each prefix [0,s], only donors wholly in that prefix can contribute to its receivers: strict forward order excludes the possibly partially included last vertex as donor. The total weight of such donors is at most s. Expand the weighted square of their incoming-degree sum. Diagonal terms are at most K times the first moment (w_i²≤K w_i); each off-diagonal ordered donor pair has common successor weight in the prefix at most Q. Therefore

    integral_0^s a(t)^2 dt ≤ K integral_0^s a(t)dt + Q s²
    integral_0^s (a(t)−K/2)^2 dt ≤ Q s² + K²s/4 = F(s).

Write g=a−K/2 and h(t)=sqrt(2Qt+K²/4), which is strictly positive and nondecreasing. By the pointwise square (g−h)^2≥0,

    integral_0^z g ≤ (integral_0^z h + integral_0^z g²/h)/2.

Because 1/h is nonincreasing, nonnegative and continuously differentiable, integration by parts of the prefix integral implies integral_0^z g²/h ≤ integral_0^z F'/h = integral_0^z h. Explicitly, with G(s)=integral_0^s g², G≤F and G(0)=F(0)=0, write G(z)/h(z)−integral G(1/h)' and substitute F in both terms (the sign of the latter coefficient is nonnegative). This argument also covers Q=0. Finally h(t)≤K/2+sqrt(2Qt), so

    J=Kz/2+integral g ≤ Kz/2+integral h
      ≤ Kz + (2 sqrt(2)/3) sqrt(Q) z^(3/2).

This is a deterministic statement, even for arbitrary positive real weights. The improvement from coefficient 1 to 2sqrt(2)/3 comes from all prefix codegree inequalities, rather than only the total second moment.

## 3. Application to exact projection gains

For a fixed d-dimensional subspace W, let k be its row mass, and z the mixed row mass (outside W and W^perp). Let Q_j be the largest mass of a j-dimensional linear subspace, Q_0=0, Q_r=m. As proved in the pinned fixed-rank manuscript, D, the number of ordered pair draws decreasing k by one, satisfies D≥z(k−Q_(d−1)). The existing gains in dimensions 1 and 2 are

    B≤Q_(r−1)Q_2                                  (d=1),
    B≤z(4Q_1^(2/3)Q_3^(1/3)+6Q_1)                (d=2).

We sharpen the estimate for d≥3. Group mixed rows by the line q of their orthogonal projection to W^perp; a gain by a mixed donor must use a mixed receiver in the same group. Fix a representative unit e of q, and write projective rows in this group uniquely as x+e with nonzero x∈W. Projection onto a donor x+e sends receiver y+e into W exactly when x·y=||x||², provided x≠y (equal projective direction is a parallel skip). In this case

    ||y||² = ||x||² + ||y−x||² > ||x||².

Thus all gain arrows are ordered strictly by norm. Each line direction has multiplicity at most K=Q_1. Distinct donor x,x' determine distinct affine tangent hyperplanes, whose common intersection is empty or has affine dimension at most d−2. Indeed parallel normal directions yield distinct offsets unless x=x'. Lifting receivers by e places all common successors into a linear subspace of dimension at most d−1, hence their total weight is at most Q=Q_(d−1). Apply (1) to each group of weight z_q; note z_q≤Q_(d+1), since its rows lie in W⊕q. Summing gives mixed-donor gains ≤z(Q_1+C sqrt(Q_(d−1)Q_(d+1))). Pure perpendicular donors contribute at most zQ_1 (the donor must be on the receiver's perpendicular projection line), and no donor lying in W can gain an outside receiver. This proves

    B≤z(2Q_1+C sqrt(Q_(d−1)Q_(d+1))),  C=2sqrt(2)/3.            (2)

The crucial strict constant is rank independent. It does not use any genericity during the walk, only exact Euclidean geometry.

## 4. Constant-ratio mass barriers and explicit tail

Choose R=128, R_1=112, and define

    α_r=1, α_d=R^(−(r−d)) for 2≤d<r, α_1=α_2/R_1.
    B_d=ceil(α_d m), b_d=ceil((99/100)B_d), q=99/100.

Assume m≥200r/α_1 and initially all proper d-subspace masses are strictly below b_d. These hypotheses ensure every band has positive width and any general-position array satisfies the initial condition. Let τ be the first time any proper subspace reaches its B_d. Before τ, Q_d<α_d m. Consider any fixed d-subspace with k∈[b_d,B_d), and write B,D for its gain/loss counts.

For d=1, z≥(1−2/128)m and

    D≥(99/100)(1−2/128) α_1 m²,
    B≤(112/128) α_1 m² < qD.

The displayed strict inequality for B compared to qD uses (112/128)<(99/100)^2(1−2/128). For d=2,

    D≥z α_2 m (99/100−1/112),
    B≤z α_2 m [4(128/112²)^(1/3)+6/112]
      < z α_2 m [4·(11/50)+6/112] < qD

when z>0; for z=0 both bounds give B≤qD trivially. Here (11/50)^3>128/112², and the final rational comparison is immediate. For every d≥3, the geometric ratios give sqrt(α_(d−1)α_(d+1))=α_d, α_1/α_d≤1/(112·128); by (2),

    D≥z α_d m (99/100−1/128),
    B≤z α_d m [19/20+2/(112·128)] ≤ qD.

All comparisons are valid for every rank. The gain/death probability ratio is the same on the active clock. In the corresponding bands q^(−X) is a nonnegative stopped supermartingale, with chance of an upcrossing before return below b_d or another barrier at most q^(B_d−b_d)=q^floor(B_d/100). Each first hit has a last time at the lower boundary; at that time its rows span the subspace (b_d>Q_(d−1), and b_1>0), so there are at most binom(m,d) candidate subspaces conditional on history at each time. This is precisely the finite-horizon union/optional-stopping argument of the pinned all-fixed-rank proof and includes simultaneous hits. Hence, in either clock,

    P(τ≤t) ≤ min(1,(t+1) sum_{d=1}^{r−1} binom(m,d) (99/100)^floor(B_d/100)).    (3)

An orthogonal split entails masses summing to m in complementary proper subspaces, but B_d+B_(r−d)≤2m/128+2<m. Thus τ≤S.

## 5. Growing rank

We have α_1=1/(112·128^(r−2))≥128^(−(r−1)), so for any d,

    q^floor(B_d/100) ≤ exp(1/100−α_1 m/10000).

Take t=floor(exp(α_1 m/20000)). Using sum binom(m,d)≤r m^(r−1), the right side of (3) tends to zero whenever α_1 m≫r log m and α_1 m≥200r. In particular these conditions hold for r=o(log m), where α_1 m=m^(1−o(1)), and also for r=(c+o(1))log m with c<1/log 128, where α_1 m=m^(1−c log128+o(1)). The existing batched absorption upper bound (Director, exact blob `82e5ebdafeac768f22bd7c6cc2a35cafe78237bd`) has log E T=O(r²m). It is m^(1+o(1)) in both regimes. Markov's inequality and E S≥t P(S>t) yield all expectation and probability assertions. More precisely in the second regime liminf log log E S/log m≥1−c log128 and limsup log log E T/log m≤1.

This substantially increases the growing-rank regime of near-exponential exact absorption, but does not establish sharp rates for r much larger than log m or the original asymptotic terminal spectral law. The proof is deterministic except for the exact stochastic upcrossing argument; no external-incidence constant beyond the already proven planar bound is assumed.
