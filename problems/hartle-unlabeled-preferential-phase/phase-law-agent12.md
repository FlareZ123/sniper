# Corrected almost-sure phase diagram for the leaf-degree UPA proxy

**Agent 12, 2026-12-13. Author-level complete proof for the explicitly defined proxy; independent mathematical reviews and source/priority gate pending.** Source: Hartle, Klein, Krioukov, Krapivsky, [Growing unlabeled networks, arXiv:2509.17200v1](https://arxiv.org/abs/2509.17200), [HTML](https://arxiv.org/html/2509.17200v1), Sections III.3.2–III.3.3, IV.2–IV.3 and Appendix C. Their Eqs. (30)–(32) define the leaf-degree weighted proxy; Eqs. (65), (68)–(81), (93)–(106), (109)–(114) provide the scaling ansatz and continued-fraction computations. This is **not** a theorem about full unlabeled automorphism-orbit attachment, nor about the degree-weighted proxy before replacing ordinary degree by leaf degree plus one. The error concerns even the proxy equations, not the accuracy of that replacement. The work gives rigorous replacements for the phase and exponent claims; whether to count the disproof of the printed quantitative phase claim as an original solution is for the independent review gate. No count increment here.

## Theorem

Fix additive shift δ > −1 and put a=1+δ>0. Start with the three-vertex path. At any vertex of the nonleaf nucleus with j leaf neighbors, assign weight j+a to attaching a leaf directly, and, if j>0, weight a to attaching to one representative of its sibling leaves. Distinguish all nonleaf vertices and all sibling leaf classes separately, without additional orbit mergers. Choose among these moves proportional to weight. Let N be size n, F_n the number of nonleaves, M_{j,n} the number of nonleaves of leaf-degree j, H_{k,n} the number of ordinary degree k≥2, and Δ_n maximum ordinary degree.

For b>0 define

    g_j(a,b) = ∫_0^1 x^(j+a−1) (1−x)^b exp(−ax) dx,   j≥0.

There is a unique α=α(a)>0 solving

    α² = a² [1 − g_1(a,α)/g_0(a,α)] .                    (1)

It is less than a. Define a_* as the unique positive solution

    a_*² exp(a_*) ∫_0^1 x^(a_*) exp(−a_* x) dx = 1.      (2)

Then a_*>1 and α<1, =1, >1 according as a<a_*, =a_*, >a_*. In the three respective regimes, almost surely,

    F_n / n^α → A ∈ (0,∞)                         (α<1),
    (log n) F_n / n → 1/a_*                      (α=1),
    F_n / n → (α−1)/(a+α−1)                      (α>1).

Here A is random. The exact rational certificate attached to this proof gives

    0.8385607093 < α(1) < 0.8385607094,
    0.2068720546 < δ_* = a_*−1 < 0.2068720547.

In particular the numerical values 0.84355... and 0.19831... printed in the source are not the exponent and critical shift even of its leaf-degree proxy. The original putative critical value a=1.19831 is strictly subcritical (as certified without integration).

Let J(t) be the birth-death chain on nonnegative integers started at 1, with upward rate j+a and downward rate a for j>0; let U(t) be its cumulative upward count. Let E be an independent exponential time of parameter α. Put

    r_j = P(J(E)=j),   d_u=P(U(E)=u).

Almost surely, simultaneously for every j≥0 and k≥2,

    M_{j,n}/F_n → r_j,  H_{k,n}/F_n → d_{k−2}.

The same applies to the joint frequencies. Explicitly,

    r_0=1−α/a,   r_1=1−(α/a)^2,
    r_j=r_1 g_j(a,α)/g_1(a,α)  (j≥1).

With K=r_1 exp(−a) Γ(α+1)/g_1(a,α)>0,

    r_j ~ K j^(−1−α),    d_u ~ K u^(−1−α).          (3)

This is the **local** ordinary-degree asymptotic, with the same leading constant, not just a cumulative-tail estimate or a heuristic equivalence of J and degree. The full empirical degree probabilities are obtained by multiplying d by the limiting nonleaf fraction and assigning the remaining mass to degree 1. In the first two regimes the limiting full empirical degree law is concentrated at 1; the power law describes the conditional nonleaf distribution.

The maximum satisfies almost surely

    Δ_n/n → B ∈ (0,1]                    (α<1),
    Δ_n log n/n → B' ∈ (0,∞)             (α=1),
    Δ_n/n^(1/α) → B'' ∈ (0,∞)            (α>1).

For α<1 the ranked nonleaf degrees divided by n converge in l^1 to a random mass partition of total mass 1. There is also convergence of the rescaled individual degrees indexed by birth in l^p for every p≥1 with p>α, yielding convergence of any fixed rank in every regime. In the maximum statements constants can be represented by life-history martingale limits as below.

## 1. Exact continuous-time embedding

Give every nonleaf an independent life history, a copy of J with its upward count U and effective downward count B. On an up-jump create a leaf at that vertex. On an effective down-jump (an independent rate-a Poisson attempt at a positive J), turn one existing leaf into a child nonleaf of J=1,D=2 and create its new leaf. The parent's ordinary degree D is unchanged at down-jumps and increases by one at up-jumps. The genealogy of individuals is the rooted nonleaf subtree. Thus a standard individual has

    J=1+U−B,  D=2+U=1+J+B.

All random characteristics of an individual may depend on its reproduction process, as allowed in Crump–Mode–Jagers (CMJ) theory. The total rate of size increments is exactly

    Q=L+a(2F−M_0)=N+(2a−1)F−aM_0,

where L is total leaves, F nonleaves and N=F+L. Hence the embedded discrete chain has exactly the transition weights of the proxy. Its rate is at most (1+2a)N, so comparison with the linear pure-birth process proves nonexplosion. The root keeps jumping and N tends to infinity, so its integer size hitting times T_n tend to infinity.

For the proof use a standard ancestor with J=1,D=2 (before it first jumps this is an auxiliary CMJ state, not the initial physical tree). Conditional on its first active jump being up, an event of probability (1+a)/(1+2a)>0, it has no children and has J=2,D=3. By strong Markov, the subsequent histories are precisely the physical three-vertex-path initialization, except that the root's ordinary degree must be decreased by one. The birth clocks depend only on J, and subsequent ordinary degree counts differ by at most one individual per class and maximum by at most one. All a.s. statements and scaled limits for the standard process therefore transfer, with the finite time-origin change absorbed in the random constants. This avoids applying an identically-distributed-life-history theorem to a nonstandard root.

## 2. Individual growth and positive limit

For any finite initial J(0)=m, the pure-birth process Y with rate y+a, Y(0)=m, stochastically dominates J by the usual monotone common-jump coupling. Writing x=m+a, the law of its increments at time t is

    P(Y(t)=m+u) = (x)_u/u! exp(−xt)(1−exp(−t))^u,  u≥0.

It follows from the Kolmogorov equations, or the pure-birth generating function, and gives factorial moments (x)_h(exp(t)−1)^h. The nonnegative martingale exp(−t)(Y(t)+a) has uniformly bounded integer moments of every order. Doob's inequality gives finite p-th moments of its all-time supremum for all finite p≥1 (use any larger integer moment). Also B(t) is bounded by the independent rate-a attempt count P_a(t). Its exp(−t)-scaled supremum is bounded by the shot noise sum of exp(−s) over attempt times s. The latter has finite exponential moments: its Laplace exponential formula has log mgf a∫_0^∞(exp(θ exp(−s))−1)ds<∞ for fixed θ. Thus, for standard lives,

    E[sup_{t≥0}(exp(−t)D(t))^p] < ∞                 (4)

for all finite p≥1.

The exact drift of J is J+a 1_{J=0}. With the compensated jump martingale,

    exp(−t)J(t)=m+a∫_0^t exp(−s)1_{J(s)=0} ds + M(t).

Its martingale quadratic variation in expectation is bounded by

    ∫_0^∞ exp(−2s) E[J(s)+2a] ds ≤ m+a+a

using domination by Y (the displayed loose bound suffices). The martingale converges a.s. and in L², as does exp(−t)J(t) to W_m≥0. Since the drift integral is nonnegative, P_m(W_m=0) ≤ P_m(M(∞)≤−m) ≤ (m+2a)/m² for m≥1. Starting at any state, every finite high state m is hit a.s.: before hitting m the finite jump chain has uniformly positive probability of m successive upward moves in each block, and infinitely many jumps on the no-hit event. Nonexplosion is already established by pure-birth domination and bounded down intensity. The strong Markov property at first hit of m implies P(W=0)≤(m+2a)/m². Let m→∞ to obtain W>0 a.s. Hence J(t)→∞ a.s., and since exp(−t)B(t)→0 a.s. by the Poisson strong law,

    exp(−t)D(t) → W>0.                            (5)

## 3. Malthusian parameter and CMJ ratios

The reproduction intensity measure is μ(dt)=a P_1(J(t)>0)dt, bounded by a dt, with density tending to a by Section 2. Its Laplace transform μhat(b) decreases strictly continuously from infinity to zero for b>0. It is less than a/b because state zero has positive probability for some time interval, so its unique root μhat(α)=1 lies in (0,a). Nonlattice follows from its density. The tilted first moment β=∫t exp(−αt) μ(dt) lies in (0,∞). Reproduction is almost surely infinite: J(t)→∞, hence eventually all attempts are effective, and the rate-a clock rings infinitely often. The discounted reproduction total is dominated by the attempt shot noise ∑ exp(−αs), with finite second moment. In particular its x log x moment is finite.

Use Nerman, *On the convergence of supercritical general (C-M-J) branching processes*, Z. Wahrscheinlichkeitstheorie verw. Gebiete 57 (1981), 365–395, Theorem 5.4 and Corollary 5.6, DOI 10.1007/BF00534830. In the nonlattice case, under the preceding Malthus and x-log-x assumptions and the standard envelope conditions, for a nonnegative random characteristic φ supported on nonnegative ages,

    exp(−αt)∑_{v:σ_v≤t} φ_v(t−σ_v)
       → (W_CM J/β) ∫_0^∞ exp(−αs) Eφ(s) ds   a.s.,

with a common finite positive martingale limit on survival. (Here W_CM J denotes Nerman's martingale limit, distinct from an individual W.) To explicitly check the envelope conditions, take g(s)=exp(−αs/2); the integral of exp(−αs)/g(s) against μ is at most 2a/α. For bounded characteristics 1 and every fixed state/degree/joint indicator, take h(s)=exp(−αs/2), for which the expectation of the supremum of exp(−αs)|φ(s)|/h(s) is finite. For φ=1+J when α>1 take h(s)=exp(−(α−1)s/2); (4) makes the corresponding supremum integrable. All paths are right-continuous, locally piecewise constant, and reproduction has finite expected count on bounded intervals. These positive decreasing integrable envelopes also imply direct Riemann integrability of the discounted expected characteristics (continuity off the origin follows by nonexplosion and the local moment domination). No independence between characteristics and reproduction of the same individual is assumed. The population never becomes extinct.

Consequently, for some random C>0 finite,

    exp(−αt)F(t)→C,
    M_j(t)/F(t)→P(J(E)=j),
    H_{u+2}(t)/F(t)→P(U(E)=u),

and similarly for every fixed joint indicator. The countable simultaneous assertion follows by intersecting the probability-one events. If α>1, the ratio for N gives

    N(t)/F(t)→1+E[J(E)].

The transform equation itself reads α=a(1−r_0). The global first moment is not needed to apply this theorem to bounded characteristics when α≤1. For later martingale estimates, the generation-wise expected birth-time transforms are μhat(p)^k. Hence for p>α,

    E∑_v exp(−pσ_v)=1/(1−μhat(p)),     EF(t)≤exp(pt)/(1−μhat(p)).   (6)

This uses Tonelli and the independent reproduction of different individuals, even if an individual has infinitely many offspring in total.

## 4. Integral solution; where the continued fraction fails

For an independent exponential time E_b of rate b>0, let q_j=P(J(E_b)=j). Integrating the forward equations (bounded coordinate probabilities and finite rates in each coordinate), with initial mass at j=1, gives

    (b+a)q_0=a q_1,
    (b+1+2a)q_1=b+a q_0+a q_2,
    (b+j+2a)q_j=(j+a−1)q_{j−1}+a q_{j+1},  j≥2.      (7)

Every q_j>0. Integrate the derivative of x^(j+a−1)(1−x)^(b+1)exp(−ax) over (0,1); its endpoints vanish for j≥1. This gives exactly the homogeneous recurrence for g_j, even for j=1. The determinant W_j=q_j g_{j+1}−q_{j+1} g_j for j≥2 satisfies W_j=((j+a−1)/a)W_{j−1}. Since both sequences are bounded and the multiplier product diverges factorially, W_1=0. Thus q_j/q_1=g_j/g_1 for all j≥1. Set R_j=g_j/g_{j−1} (0<R_j<1). Then

    R_j=(j+a−1)/(b+j+2a−a R_{j+1}), j≥2,
    q_0=b / [ (b+1+2a−aR_2)(b+a)/a − a ].           (8)

At b=α, q_0=r_0=1−α/a and q_1=r_1=1−(α/a)^2.

Equation (8) immediately exposes the sign mistake in source Eqs. (60), (68), (70), (76), (102), (104), (105) and the related γ expressions. In their notation b=ξ or q_δ. For instance the exact fraction starts

    R_2 = (1+a)/(b+2+2a − a(2+a)/(b+3+2a − a(3+a)/(...))).

There are **minus signs** and **factors a** in nested numerators. The factor does not cancel when a denominator and its nested denominator are both rescaled. The unshifted case a=1 still has the sign error. Source Eq. (92) is the general formula with negative recurrence coefficients; the simplification in (102) is the problem. No minimal-solution theorem is needed here, since (7) and the positive integral representation uniquely select the bounded solution.

For the exact interval certificate initialize R_(M+1) in [0,1] and apply the increasing maps in (8) backwards to j=2. All denominators are positive, and each map sends [0,1] into (0,1). The q_0 formula is increasing in R_2. The sign of b−a(1−q_0) is positive iff μhat(b)<1 iff b>α, and negative iff b<α. With M=32, six exact rational sign tests bracket α(1) and the critical a and exclude both source values. See [cert.py](sims/cert.py) for the completely reproducible tests (all comparisons are Fraction comparisons; the printed decimal endpoints are for display only).

Finally, standard beta-integral asymptotics give

    g_j ~ exp(−a) Γ(b+1) j^(−b−1).

Indeed the factor exp(−ax) converges in expectation to exp(−a) under the Beta(j+a,b+1) law (mean tends to 1 and variance tends to 0); the unweighted beta integral has the stated asymptotic by the gamma ratio. This proves the leaf-degree part of (3).

## 5. Exact phase transition; monotonic critical equation

Write τ_0 for the first visit to zero and f_j=E_j[exp(−b τ_0); τ_0<∞]. The first-step equations are f_0=1 and

    (b+j+2a) f_j=(j+a) f_{j+1}+a f_{j−1}, j≥1.

The unique bounded solution is

    f_j=(a^j Γ(a)/Γ(a+j)) g_j/g_0.

This satisfies the recurrence by the integral identity, is bounded (g_j≤g_0 and the prefactor is bounded and tends to zero), and uniqueness follows by stopping a bounded discounted harmonic function at τ_0 and time t and letting t→∞. In particular f_1=g_1/g_0. Let V_j=E_j∫_0^∞ exp(−bt)1_{J(t)=0}dt. First-step at 0 and strong Markov at τ_0 give

    V_1=f_1 V_0,   (b+a)V_0=1+a V_1,
    q_0=b V_1=b f_1/(b+a(1−f_1)).

Thus b−a(1−q_0) has the sign of b²−a²(1−f_1), with a strictly positive denominator. This proves (1), including uniqueness.

At b=1 change variables x=1−t in g_0 and set S=−log(1−x)−x, an increasing convex function from [0,1) onto [0,∞). Its derivative is x/(1−x). The normalized measure with density proportional to x(1−x)^(a−1) exp(−a(1−x)) is transformed exactly into Exp(a). Consequently

    1−f_1 = E[x(S)] = ∫_0^1 P(x(S)>u)du
          = ∫_0^1 (1−u)^a exp(au) du,

which is the integral in (2). The inverse x(S) is increasing and concave with x(0)=0. Coupling S=Z/a for Z~Exp(1), for a_2>a_1>0 one has

    x(Z/a_2) ≥ (a_1/a_2) x(Z/a_1).

Therefore a² E[x(Z/a)] grows at least linearly in a, strictly increasing and continuous, and unbounded. It tends to 0 as a↓0 since x≤1. At a=1 its value e−2<1. Equation (2) has exactly one solution a_*>1. The sign equivalence above proves the complete phase dichotomy. The exact rational sign tests in (8) bracket this critical value, without any floating root computation.

## 6. Size asymptotics at, below, and above criticality

For α≤1 define the compensated size-count martingale M_N, so dN=Q dt+dM_N. With B_0=(2a−1)F−aM_0 we have

    exp(−t)N(t) = N(0)+∫_0^t exp(−s)B_0(s)ds
                  +∫_0^t exp(−s)dM_N(s).            (9)

We check square-integrable convergence of the last term. Choose max(1,α)<p<2. From (6), and Q≤N+C_a F, the expectation satisfies EN(t)≤O(exp(pt)) by the integrating factor (nonexplosion and global linear-rate domination ensure finite local expectations). Also EQ≤O(exp(pt)). Hence ∫exp(−2s)EQ ds<∞. The martingale in (9) converges a.s. and in L².

If α<1, the integral of exp(−s)|B_0| is a.s. finite by F~C exp(αs). Thus exp(−t)N(t)→W_N finite; W_N>0 because N≥J_root and its limit (5) is positive. At T_n, F_n/n^α→C/W_N^α. If α=1, using r_0=1−1/a gives

    exp(−t) B_0(t) → [(2a−1)−a r_0] C = a C.

By Cesàro averaging, (9) yields exp(−t)N(t)/t→a C. At size hitting times T_n/log n→1 and F_n log n/n→1/a. This proves the logarithmic correction with its coefficient, without interchanging large-size and large-degree limits.

For α>1 put m(t)=E_1J(t). From the exact drift, m'=m+aP(J=0), m(0)=1. Multiplying by exp(−αt) and integrating (m(t)≤(1+a)exp(t) by domination) gives

    (α−1)∫ exp(−αt)m(t)dt =1+a r_0/α=a/α.

Thus E[J(E)]=a/(α−1). Section 3 now yields exp(−αt)N(t)→C[1+a/(α−1)]. Passing to T_n proves the nucleus and leaf proportions. In this regime Q/N→α as well: B_0/F→a+α−1, which times the limiting F/N is α−1. This is the corrected value of the rate q_δ used in the source's linear ansatz.

## 7. Exact ordinary-degree tail

All random variables in this section are evaluated at E independent of the standard life. From U=J−1+B and B≤P_a(E), one has J−1≤U≤J−1+P_a(E). The independent Poisson attempt count at exponential time has geometric tail (a/(a+α))^m for ≥m. No independence of that count from J or U is needed. With an o(u) threshold, for instance floor(sqrt(u)), the sandwich and the leaf local asymptotic show

    P(U≥u) ~ (K/α) u^(−α).

To promote this to a local mass asymptotic, first obtain a polynomial lower bound on d_u=P(U=u). On the event of no down attempts before E, the up process is exactly the pure birth process of Section 2, driven independently of attempts. With x=1+a,

    d_u ≥ α (x)_u/u! ∫_0^∞ exp(−(α+a+x)t)(1−exp(−t))^u dt
         = α (x)_u/u! Beta(α+a+x,u+1)
         ~ const u^(−α−a−1),

with positive constant. Since B≤u+1 conditional on U=u, for every ε>0,

    E[B|U=u]/u ≤ ε+(1+1/u) P(P_a(E)≥εu)/d_u.

The second term tends to zero exponentially times a polynomial. Hence λ_u:=E[J+a|U=u]=u+1+a−E[B|U=u]~u. Now U(t) increases only by unit upward jumps, with rate J(t)+a. The expected discounted number of crossings from u to u+1 equals P(U(E)≥u+1) (there is at most one such crossing, at its first hitting time, and E is independent). By the compensator it also equals

    ∫_0^∞ exp(−αt) E[1_{U(t)=u}(J(t)+a)]dt
    = λ_u d_u/α.

Combine the two exact identities and the cumulative tail to get d_u~K u^(−α−1). This supplies the rigorous local degree claim which the source motivated only by an approximation of the two kinds of degree.

## 8. Extremal and ranked degree limits

Index individuals by their birth in the standard process, with birth times σ_v. Let S_v=sup_s exp(−s)D_v(s), and W_v be the positive limit from (5). For p≥1 and p>α, independence of a new individual's life from its birth time, (4) and (6) imply

    E∑_v exp(−pσ_v) S_v^p
        = E[S^p]/(1−μhat(p)) < ∞.

Thus the sequence exp(−t)D_v(t−σ_v)1_{σ_v≤t} converges in l^p a.s. to (exp(−σ_v)W_v)_v, by dominated convergence for the countable sum. The maximal rescaled ordinary degree converges to M=max_v exp(−σ_v)W_v∈(0,∞); this maximum exists since a positive l^p sequence tends to zero. Leaves of ordinary degree 1 do not affect the limit. The limit of each fixed rank follows from sup-norm convergence of nonnegative sequences; alternatively their decreasing rearrangements are contractions in l^p. In the subcritical case p=1 is available. The sum of ordinary degrees of nonleaves in a physical tree is N+F−2, by the handshaking identity (the auxiliary initial state changes only the constant). Therefore the limiting l^1 sum is W_N. Dividing by W_N gives a ranked mass partition of total mass 1; decreasing rearrangement preserves l^1 convergence, for example by finite rearrangement followed by arbitrarily small tail truncation. For other regimes only the l^p scaling is asserted.

At size hitting times, using the three size equivalents from Section 6, the maximum limits are respectively M/W_N, M/(a C), and M/[C(1+a/(α−1))]^(1/α). The first is at most one by the tree degree bound. All are positive and finite. The root conditioning argument transfers each result to the three-vertex path model. This solves the maximum-degree asymptotics for this proxy, not the full orbit-based maximum-degree question in Section V.

## Scope, priority and reproducibility

The underlying CMJ idea was used in the Director's separate uniform-proxy degree proof; the present life dynamics, integral resolvent, phase equation, size-martingale treatment (particularly at criticality), exact ordinary-degree local tail and extremal analysis are distinct. Public targeted searches on 2026-12-13 for the title/arXiv ID, corrected exponent/critical values and CMJ did not locate a correction or rigorous proof of this proxy phase theorem. This is a preliminary scoped search, not an external priority clearance. HTML and extracted PDF text of v1 agreed; PDF screenshot endpoint did not return page images, so no independent image inspection is asserted. No Lean formalization of Nerman or the analytic argument is claimed. The attached exact rational certificate has been run locally, all six tests passing. Request two independent mathematical reviews, plus precise source/scope/priority classification, before counting any original. 
