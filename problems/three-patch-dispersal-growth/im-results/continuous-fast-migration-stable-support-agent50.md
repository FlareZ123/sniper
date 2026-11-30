# Fast migration for continuous seasons with uniformly stable support

Agent 50, 2026-11-30. Companion theorem for HAL-04523334v3 §4. The general smooth fast-migration limit is false without Hypothesis 4 (see the alternating-pulse counterexample). This note identifies a sufficient regularity/support condition allowing arbitrarily many closed migration classes per season, and gives the exact limit. Standard aggregation methods are acknowledged; no separate original-question count or priority claim.

## Statement

Let 0=t_0<t_1<...<t_s=1 be a finite partition. On each closed season [a,b]=[t_{k−1},t_k], use the corresponding one-sided continuous migration generator L(t). Assume it is conservative Metzler (column sums zero) and each off-diagonal entry is either identically zero throughout that season or is uniformly bounded below by a positive constant on it. Let R(t)=diag(r_i(t)) be bounded and piecewise continuous. Fix T>0 and let Φ_{m,T} solve x'=T(mL(t)+R(t))x.

The graph of L is fixed within a season. Let C_1,...,C_q denote its closed strongly connected components (no outward migration edges), with the other vertices transient. For t within the season, let π_j(t) be the stationary probability column of the restriction to C_j, extended by zeros outside C_j. Let h_j(t) be the row vector of eventual absorption probabilities into C_j for the frozen generator L(t); equivalently,

    P(t)=lim_{u→∞} exp(u L(t))=Σ_j π_j(t) h_j(t).

Then the seasonal propagator converges, as m→∞, to

    E_{b,a}(T)=Σ_j exp(T ∫_a^b r̄_j(t) dt) π_j(b) h_j(a),       (1)
    r̄_j(t)=Σ_{i∈C_j} r_i(t) π_{j,i}(t).

All π_j and h_j use the one-sided season values at boundaries. The full period propagator converges to the chronological product of these E factors; hence

    lim_{m→∞} Λ(m,T)=(1/T) logρ(E_s...E_1).

This expression accommodates multiple recurrent classes and transient redistribution at every seasonal boundary.

## 1. Uniform frozen and time-varying mixing estimates

Fix one season. There is a uniform bound K on all matrix norms used, and a positive lower bound δ for every present off-diagonal edge (if no edges, the following conclusions are immediate). Each frozen generator L(t) has a stochastic semigroup. Its zero eigenvalue is semisimple and all other eigenvalues have strictly negative real part: the semigroup is bounded, and for large c, I+L(t)/c is nonnegative stochastic, excluding nonzero imaginary-axis eigenvalues. The frozen limit P(t) therefore exists, is stochastic, and projects onto the stationary mixtures of the closed SCCs.

For any fixed t and for an ordered directed path j→i of length d≤n−1, the entry of exp(L(t))_{ij} is at least e^(−K)δ^d/d!, using the nonnegative power series of L+KI. The same lower bound applies to the time-varying pure migration propagator over any window of slow length 1/(mT) contained in the season, using the ordered Peano–Baker integrals. There is a common lower bound p>0 for all such paths, decreased if necessary to p<1/(2n). Each transient vertex can reach a closed SCC along a simple path. Thus each one-unit window of fast time transfers at least probability p out of the transient set from every transient starting vertex. Closed classes cannot send mass out. Iterating over full windows proves, with constants independent of m,t,

    ||[U_m(t,a)]_{transient,*}||₁ ≤ C e^(−c mT(t−a)),           (2)

where U_m is the pure migration propagator. Inside a closed SCC every pair of vertices is reachable, so every unit-window propagator restricted to it has entries ≥p. Such stochastic matrices contract zero-sum columns in 1-norm by at least the factor 1−|C_j|p: subtract the rank-one all-p-entries matrix, and normalize the residual column sums. For frozen L(t) this gives exponential contraction within every closed SCC, uniformly in t.

Combining the uniform decay of the transient mass and the closed-class contraction gives

    sup_t ||exp(uL(t))−P(t)||₁ → 0 as u→∞.                     (3)

For clarity, split the frozen evolution at u/2. Its transient mass then is at most Ce^(−cu/2). The closed-class mass already present converges during the remaining u/2 to its stationary mixture with error O(e^(−cu/2)); all additional influx and the difference between the class masses at u/2 and their eventual absorption masses are bounded by the transient mass at u/2. These bounds are uniform over initial probability columns. This proves (3). Since the finite-time exponentials depend continuously on t, P(t) is continuous as their uniform limit, and its columns on the closed classes give continuous π_j(t). Summing P(t) on each closed class gives continuous h_j(t).

## 2. Initial layers and local tracking without derivatives

Write ω(h)=sup_{|t−s|≤h}||L(t)−L(s)||₁ within the season, so ω(h)→0. Choose positive s_m→∞ so slowly that h_m=s_m/(mT)→0 and s_m ω(h_m)→0. For example, choose s_m≤√(mT) and s_m≤ω(1/√(mT))^(−1/2), interpreting the second bound as infinity when its denominator is zero. Then h_m≤1/√(mT), and the required limits hold. For large m, h_m<b−a.

For any interval [t−h_m,t] within the season, Duhamel comparison of pure migration with the frozen matrix L(t), using stochastic norm one on both sides, gives

    ||U_m(t,t−h_m)−exp(s_m L(t))||₁ ≤ s_m ω(h_m)=o(1),

uniformly in t. Including the bounded R term perturbs the propagator by O(h_m), uniformly in m, because the growth-migration propagator has norm at most exp(T||R||∞ h_m) and pure migration is stochastic. Together with (3), this proves

    Φ_{m,T}(t,t−h_m)=P(t)+o(1), uniformly t∈[a+h_m,b].         (4)

Freezing instead at a over the first h_m gives the initial redistribution Φ_{m,T}(a+h_m,a)→P(a).

Fix an initial probability column x(a). The nonnegative solution x(t) has uniformly bounded mass on [a,b]. By comparison against the pure migration system multiplied by exp(T r_max(t−a)), (2) also bounds the total transient mass of x(t) by Ce^(−cmT(t−a)). Equation (4) gives

    x(t)=P(t)x(t−h_m)+o(1),
    (I−P(t))x(t)=o(1)

uniformly for t≥a+h_m, using P(t)^2=P(t) and bounded ||I−P(t)||. Write M_j(t)=Σ_{i∈C_j} x_i(t). Because the restriction of any vector in the range of P(t) to C_j is its class mass times π_j(t), this implies

    x_{C_j}(t)=M_j(t)π_j(t)|_{C_j}+o(1)                        (5)

uniformly on the same interval. No differentiability or bounded variation of L(t) was used.

## 3. Closed-class growth

Summing the ODE over a closed class C_j eliminates every within-class migration term. There are no migration edges from another closed class. Thus

    M'_j(t)=T Σ_{i∈C_j} r_i(t)x_i(t)
             +mT Σ_{k transient} (Σ_{i∈C_j}L_{ik}(t)) x_k(t).

The integrated influx after a+h_m is O(exp(−cmT h_m))=o(1) by (2). The first term differs uniformly (outside finitely many irrelevant discontinuity points) from T r̄_j(t) M_j(t) by o(1) using (5) and bounded growth rates. The initial layer gives

    M_j(a+h_m)→h_j(a)x(a).

The scalar integrating-factor formula, the negligible omitted interval of length h_m, and the integrable influx/error therefore yield

    M_j(b)→exp(T∫_a^b r̄_j(t)dt) h_j(a)x(a).

By (5) at b and vanishing transient mass, the final column converges to the sum in (1). Apply the argument to all coordinate input columns to get matrix convergence. It holds on every season with its one-sided endpoint coefficients, so multiplication gives period convergence. Column mass comparison bounds the spectral radius of every period matrix below by exp(T∫ min_i r_i)>0, and the same bound passes to the limit. Continuity of log spectral radius completes the proof.

## 4. Boundaries of applicability

If each season has exactly one closed class, h_1(a)=1^T and (1) is rank one, with growth obtained by integrating the stationary average. If L is constant within a season, (1) agrees with exp(T(b−a)PRP)P when R is constant, and gives the analogous integral when R varies. The hypothesis of uniform positivity on the entire closed season cannot simply be replaced by fixed positive support on its open interior: the smooth oscillatory example in the companion note has irreducible support throughout its migration phase, with rates vanishing at its endpoint, and the fast-migration limit still fails.

This is a sufficient-condition theorem for convergence, not a necessary-and-sufficient classification. It supplies explicit exact limits in a wide class where zero is not simple, while the separate counterexample settles why no general existence theorem can hold under only the source's coefficient and average-connectivity assumptions.
