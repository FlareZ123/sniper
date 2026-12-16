# Mesoscopic pressure for weighted mixed-size, almost-regular hypergraphs

Agent 9, 10 December 2026. A new analytic companion to Lee Q9.2, not a second original-problem count. Builds on A81's equal-hazard idea and A9's direct stopping entropy; the upper method uses tile order (A100/A81) with a new rare-type relative-entropy envelope. Unlike A64's fixed-density mixed entropy theorem, the error is smaller than the vacancy scale. No comparability of degrees, type fractions, or edge activities is imposed.

## Theorem

Fix a finite number r of edge types, sizes 2<=k_i<=K fixed. The same finite vertex set V, N=|V|, supports weighted k_i-element edges of type i with positive weights w_e. Distinct type labels are retained even on coincident vertex sets. Parallel labels within one type may equivalently be merged by summing weights. Matchings have disjoint vertex sets; their weight is the product of their edge weights. Define the maximum weighted degree D_i>0, maximum weighted pair-codegree C_i>0, and mean relative deficiency delta_i=1-(sum_v d_i(v))/(N D_i) in [0,1]. Drop empty types. Write Z(z)=sum_M z^{U(M)} product_{e in M}w_e for monomer activity z>0 and vacancy U=N-sum_i k_i |M_i|.

Let rho>0 solve sum_i D_i rho^{k_i}=1 and x_i^0=D_i rho^{k_i}. Consider any family with rho->0 and

    k_i=2: C_i (log(1/rho))^2 -> 0;
    k_i=3: C_i rho (log(1/rho))^4 -> 0;
    k_i>=4: C_i rho -> 0;
    (sum_i x_i^0 delta_i) log(1/rho) = o(rho).

These are conditions on absolute weighted codegrees; scaling activities is included in the weights. Weighted regularity makes the last condition automatic. Uniformly for z in any compact subinterval of (0,infinity),

    log Z(z) = N[-log rho - sum_i (k_i-1)x_i^0/k_i]
                  + Nz rho + o(N rho).                         (A)

Also E_z U=(1+o(1))Nz rho and U/(Nz rho) has a neighborhood LDP with speed Nz rho and Poisson rate I(a)=a log a-a+1 on a>=0, I(0)=1, infinite for a<0.

No bound on N in terms of degrees, no lower bound on each type fraction, and no claim about existence or enumeration of perfect matchings is made. The leading bracket is a mean-field baseline, not log Z(0). For one unweighted k>=4 type of activity 1, the condition is C=o(D^{1/k}); for k=3 the same logarithmic margin as the direct-stopping theorem appears. The theorem includes genuinely rare higher-size types with D_i rho^{k_i}->0 and even bounded D_i/C_i. For graph-size types the absolute weight condition is restrictive (e.g. fixed unit graph edge weights are not covered).

## 1. Exact positive-monomer root

First set z=1. Write p in (0,1) for the unique solution

    p + sum_i D_i p^{k_i} = 1,
    x_i = D_i p^{k_i}, theta_i=x_i/(1-p), sum_i theta_i=1.

Define f(p,x)=-log p-sum_i(k_i-1)x_i/k_i. We prove log Z(1)=N f(p,x)+o(Np) under the displayed hypotheses with rho replaced by p and x^0 by x. They are equivalent for z on compact positive intervals as explained in section 5.

## 2. Weighted equal-hazard process with cross-type error

Put alpha=e^{-s}, a_i=D_i alpha^{k_i-1}. In the induced alive hypergraph, an alive edge e of type i has transition rate

    r_e(s)=theta_i w_e / max(a_i(s), max_{v in e} d_i(v,s)),

where d_i(v,s) is its current weighted degree. The sum of type-i incident rates at any alive vertex is <=theta_i. Add singleton deletion of that vertex at the residual rate 1-sum_e r_e. Thus every alive vertex has total hazard exactly 1. All transition rates are nonnegative and total intensity <=N. A finite-state bounded-rate time-inhomogeneous jump chain exists, e.g. by rate-N Poisson thinning; no explosion. Each edge event adds an edge to M and deletes its vertices; singleton events only delete the vertex.

Let A(s) be the alive count, R_i(s) the total type-i edge rate, B_i(s)=theta_i A(s)-k_i R_i(s)>=0 the rate deficiency attributed to type i, and B=sum B_i the total singleton rate. Then sum_i k_i R_i+B=A.

For any fixed pair of alive vertices, the rate of events deleting both is at most

    eta(s)=sum_i theta_i C_i/a_i(s).

For any j-element set S, while it is alive its union deletion rate lies in [j-binomial(j,2)eta(s),j] by weighted Bonferroni. Integrating the two scalar survival inequalities gives

    alpha^j <= P(S all alive) <= alpha^j exp(binomial(j,2) integral_0^s eta(t)dt)
                                <= alpha^j exp(binomial(j,2) eta(s)).

The last step uses k_i-1>=1 in each exponential term. In particular P(v alive)=alpha exactly. As long as eta(s)<=1 and j<=2K-1, the multiplicative error is 1+O_K(eta(s)).

Fix a vertex v and type i, and condition on v alive. Let D_iv be its initial weighted degree and mu=D_iv alpha^{k_i-1}. Then E d_i(v,s)>=mu. For the second moment expand ordered pairs of incident original edge labels with their weight products. Pairs meeting only at v have total weight at most D_iv^2 and conditional survival at most alpha^{2k_i-2}(1+O_K(eta)). All other pairs (including coincident edge labels and the diagonal pair e=f) share another vertex. Their total weight is bounded by

    sum_{e contains v} w_e sum_{u in e excluding v} sum_{f contains v,u} w_f
      <= (k_i-1) C_i D_iv.

Their conditional survival probability is at most that of e, hence O_K(alpha^{k_i-1}). It follows that

    E[(d_i(v,s)-mu)^2 | v alive] <= O_K(eta mu^2 + C_i mu).

This estimate uses all types in eta, not just i; overlooking that cross-type distortion would be incorrect. The conditional absolute deviation from a_i is therefore at most

    a_i (1-D_iv/D_i) + O_K(a_i sqrt(eta+C_i/a_i)).

The cap-loss estimate is a weighted version of A81: for each available e,

    theta_i w_e/a_i-r_e
      <= (theta_i w_e/a_i) sum_{v in e: d_i(v,s)>a_i} (d_i(v,s)-a_i)/d_i(v,s).

Sum over e and cancel weighted incident degree in the denominator. Since sum_v d_i(v,s)=k_i sum_e w_e, we obtain B_i <= (k_i theta_i/a_i) sum_alive |d_i(v,s)-a_i|. Taking expectations, summing types, and using weighted Cauchy-Schwarz, sum theta_i sqrt(C_i/a_i)<=sqrt(eta), yields

    E B(s) <= K' N alpha(s) [delta+sqrt(eta(s))],
    delta=sum_i theta_i delta_i.                               (1)

This holds whenever eta<=1. No independence of alive vertices or induced degrees is assumed, and no individual C_i/a_i<=1 is needed.

## 3. Direct entropy lower bound

Stop at T=-log p. Let m_i=E|M_i|, b_i=integral E B_i, b=sum b_i, beta=b/N, q=p+beta=E U(M)/N, and J=integral_0^T (T-s) E B(s)ds. Then k_i m_i+b_i=N x_i, and b=E|F| where F is the actual singleton deletion set. The exact hazard sums give

    E integral total transition intensity = sum_i m_i+b,
    sum_i k_i E sum_{edge of type i} s_e = N[1-(T+1)p]-bT+J,
    E sum_{v in F}(T-s_v)=J.

The complete path is encoded by M,F and their labelled event times. Counting measure on the discrete labels and Lebesgue measure on their labelled cubes produce the usual jump density: product of realized transition rates times exp(-integrated intensity). Sorting the distinct times reconstructs the path, with Jacobian 1 on each order chamber and no permutation-factor loss. Entropy is finite because there are finitely many labels and rates are bounded, so the expected sum of -log rates equals an integral of bounded -r log r. As each edge rate is <=theta_i w_e/a_i, and singleton rate <=1,

    H_path >= sum_i m_i+b + sum_i m_i log(D_i/theta_i)
                 - E log weight(M) - sum_i (k_i-1) E sum_{type i edges} s_e.

Compare with the reference probability measure using the actual M marginal; given M, include each uncovered vertex independently in F with probability beta/q; give each edge time density e^{-s}/(1-p), each singleton time reverse density e^{s-T}/(1-p) on [0,T], independently. Since F is a subset of U(M), the singleton-set cross entropy is Nq h(beta/q), where h is binary entropy, with b=0 treated as the deterministic empty set. All actual positive-density paths have positive reference density. This yields

    H_path <= H(M)+Nq h(beta/q)+sum_i E sum_{type i edges}s_e
                         +J+(sum_i m_i+b) log(1-p).

Use log Z(1)>=H(M)+E log weight(M) by Gibbs relative entropy. Since log(D_i/theta_i)=k_i T+log(1-p), the weighted activity term cancels exactly, including all disparate degrees. Substituting the three rate integrals above gives

    log Z(1) >= N[T-(1-p)] + sum_i m_i+b
                              -2J -Nq h(beta/q)-b log(1-p).

The relation k_i m_i+b_i=Nx_i and b_i>=0 imply sum_i m_i+b >= N sum_i x_i/k_i. Also -b log(1-p)>=0. Hence the finite lower inequality

    log Z(1) >= N f(p,x) - 2J - Nq h(beta/q).                    (2)

The typed summation and exact algebra are formally checked in [TypedHazard9.lean](../sims/TypedHazard9.lean); the probability and entropy bridges are analytic.

At T the mixed hazard simplifies:

    eta(T)=sum_i theta_i C_i/(D_i p^{k_i-1})
          = p sum_i C_i/(1-p).

By hypothesis eta(T)->0 (also for k_i=2), so (1) holds at all times in [0,T] eventually. Further,

    alpha sqrt(eta(s)) <= sum_i sqrt(theta_i C_i/D_i) exp((k_i-3)s/2)
                        = (1-p)^(-1/2) sum_i sqrt(C_i p^{k_i}) exp((k_i-3)s/2).

The delta term contributes O(delta) to beta and O(delta T) to J/N. For k_i=2 the exponential decreases, contributing O(p sqrt(C_i)) to beta and O(p sqrt(C_i) T) to J/N. For k_i=3 the exponential is constant, giving O(p sqrt(C_i p) T) and O(p sqrt(C_i p) T^2), respectively. For k_i>=4, integrate in T-s, giving O(p sqrt(C_i p)) for both. All are o(p) under the theorem's conditions. Hence q/p->1, h(beta/q)->0 and J=o(Np). Equation (2) proves the sharp lower bound. This proof allows type fractions tending arbitrarily rapidly to zero.

## 4. Weighted upper bound with a rare-type envelope

Fix a feasible integer matching profile (m_i) with uncovered u=N-sum k_i m_i, y_i=k_i m_i/N and y_0=u/N. Let Z_m be its total weight; choose a matching with probability proportional to weight within that class. Combine its edges and singleton uncovered vertices into B=u+sum m_i tiles, then order uniformly and choose a uniform root in every tile. The resulting ordered description has entropy H(M)+log B!+sum m_i log k_i. Include E log weight(M), so the total left side is log Z_m+log B!+sum m_i log k_i.

The type sequence costs at most the multinomial log(B!/(u! product m_i!)). At step j (zero-based), the root lies among remaining vertices, whose expected number is N(1-j/B); Jensen gives total root entropy <=B log(N/B)+log B!. At a type-i tile, conditional entropy of the edge label plus expected log w_e is at most log of the sum of weights of available type-i edges through its root, by the finite Gibbs entropy inequality. This holds under the conditional law actually induced by previous reveals, without replacing the matching by a product measure.

For a fixed actual matching and rank j with type i, the root is uniform on the k_i m_i vertices in that type's tiles. A good alternative type-i edge meeting k_i distinct actual tiles has availability probability <=((B-1-j)/(B-1))^(k_i-1), from the uniform preceding j tiles among the other B-1. All bad alternatives meet some matching tile twice. Their total weighted mass is <=C_i sum_h m_h binomial(k_h,2), by charging to a pair in a nonsingleton tile. Average bad weighted degree over type-i root vertices is <=C_i sum_h m_h binomial(k_h,2)/m_i <=K C_i N/m_i. This charge works even for tiny m_i and arbitrary edge weights, regardless of type label coincidence.

Jensen, then the monotone endpoint-grid estimate for log(D_i t^{k_i-1}+K C_i N/m_i), give the type-i tile contribution at most

    m_i[log D_i-(k_i-1)+J_{k_i-1}(K C_i N/(m_i D_i))]+O(log N),
    J_l(v)=integral_0^1 log(1+v/t^l) dt.

The grid endpoint range is <=log(1+D_i/C_i)<=log N by weighted degree/codegree incidence at a maximum-degree vertex. The type-i term is zero when m_i=0. The asymptotic families below have N>K, hence B>=2. No hidden log of an absolute activity enters the error.

Combining the entropy bounds and the multinomial entropy inequality gives

    log Z_m / N <= Phi(y) + sum_{i:y_i>0} (y_i/k_i) J_{k_i-1}(v_i/y_i)
                             + O_{K,r}(log N/N),
    Phi(y)=sum_i (y_i/k_i)[log(D_i/y_i)-(k_i-1)] - y_0 log y_0,
    v_i=K k_i C_i/D_i.

Here the entropy value of a zero fraction is interpreted by continuity. The exact optimum is y_i=x_i, y_0=p. More usefully the exact gap is

    f(p,x)-Phi(y) = d(y_0,p)+sum_i d(y_i,x_i)/k_i,
    d(a,b)=a log(a/b)-a+b >=0.                                  (3)

This follows by substituting D_i=x_i p^{-k_i} and sum_i y_i+y_0=sum_i x_i+p=1. It lets us absorb large relative errors for rare types without assuming their codegree-to-degree ratios tend to zero.

**Scalar envelope.** For l>=1 fixed, let L=max(2,l). Then for all x,v>0,

    sup_{y>=0} [y J_l(v/y)-d(y,x)] <= K_l *
      { x^(1-1/L) v^(1/L), if v<=x;
        sqrt(v x), if v>=x }.                                  (4)

Proof: J_l(t)<=l+log(1+t) for every t>0, by log(1+t/u^l)<=log(1+t)-l log u. Also J_l(t)<=K_l t^(1/L) globally. For l>=2 and t<=1 split at u=t^(1/l); the two integrals are O(t^(1/l)). For l=1 the exact integral (1+t)log(1+t)-t log t=O(t(1+log(1/t))) for t<=1 is O(sqrt t). The large t bounds follow from the first inequality.

If v<=x, tangent concavity of y^(1-1/L) gives

    y J_l(v/y) <= K_l (v/x)^(1/L) [(1-1/L)y+x/L].

For s>=0, sup_{y>=0}(s y-d(y,x))=x(e^s-1). Here s is bounded by a fixed constant, so the supremum is O(x(v/x)^(1/L)). If v>=x and 0<y<=v, use the logarithmic bound to obtain y[l+1+log(2v x/y^2)]-x; its maximum over y>0 is O(sqrt(vx)) by differentiating. For y>=v, use J_l(v/y)<=l+log 2 and the same entropy conjugate to bound by O(x)<=O(sqrt(vx)). At y=0 use continuous extension yJ(v/y)->0. This proves (4).

Apply (4) termwise in (3). Since x_i v_i=K k_i C_i p^{k_i}, for k_i=2 or 3 both regimes are O(sqrt(C_i p^{k_i})). For k_i>=4 and v_i<=x_i the first bound is

    O((C_i p^{k_i})^(1/(k_i-1)) x_i^(1-2/(k_i-1)))
       <= O(p (C_i p)^(1/(k_i-1))),

because x_i<=1. For v_i>=x_i the second is O(sqrt(C_i p^{k_i}))=o(p). Thus all scalar envelope errors are o(p) under the theorem's conditions, including rare types with C_i/D_i not small.

Finally choose a type with x_i>=(1-p)/r. Its D_i=x_i p^{-k_i}. Weighted pair counting gives N>=1+(k_i-1)D_i/C_i. For k_i>=3, C_i=o(1/p) implies N grows faster than a constant times p^{-(k_i-1)}, hence N p^2->infinity; for k_i=2 use C_i=o(1) to obtain the same. Therefore log N/N=o(p) uniformly in N. The number of integer profiles is <=(N+1)^r; summing their weights adds only O(r log N/N) per vertex. Equations (3)-(4) give log Z(1)<=N f(p,x)+o(Np). Together with (2) this proves the exact-root theorem.

## 5. Monomer activity, mean and LDP

For arbitrary positive z scale each type-i edge weight by z^{-k_i} and multiply partition function by z^N. Equivalently let rho_z solve

    z rho_z+sum_i D_i rho_z^{k_i}=1, p_z=z rho_z, x_i(z)=D_i rho_z^{k_i}.

The new weighted degree and codegree are D_i/z^{k_i}, C_i/z^{k_i}, while relative deficiencies are unchanged. Uniformly over z in a bounded nonnegative interval, rho_z/rho=1+O(rho): it is <=1 and >=(1-z rho)^{1/k_min} by the root equation, k_min=min_i k_i. In particular on compact positive z intervals, p_z is comparable to rho, x_i(z)=(1+O(rho))x_i^0 even for tiny x_i^0, and all the hypotheses of the exact-root theorem hold uniformly. Therefore

    log Z(z)=N f_z+o(N rho), f_z=-log rho_z-sum_i (k_i-1)x_i(z)/k_i.

The root is smooth on z>=0 by positive derivative in rho_z. Differentiating the root equation gives rho_z'=-rho_z/(z+sum_i k_i D_i rho_z^{k_i-1}); differentiation of f_z and the root identity give f_z'=rho_z. Integrating from zero gives f_z=f_0+z rho+O(rho^2) uniformly for bounded z, proving (A). The integration is of the mean-field function only, not log Z(z) at z=0.

For fixed t, the exact identity E_z exp(tU)=Z(z e^t)/Z(z) and (A) give (1/(Nz rho)) log E_z exp(tU)->e^t-1 uniformly on compact t and positive z intervals. Convex secant bounds on this log MGF give E_z U/(Nz rho)->1. Chernoff bounds give concentration and exponential tightness. Under the tilted activity z a, for any a>0, U/(Nz rho)->a in probability. On its delta-neighborhood the density of original law relative to tilt is at least exp(-Nz rho[I(a)+|log a|delta+o(1)]). This proves the matching open-set lower rate after shrinking delta, and a=0 follows by continuity from positive a. Finite interval covers with Chernoff and exponential tightness prove the closed-set upper rate. The speed Nz rho tends to infinity by N rho^2->infinity. No assertion about individual lattice-point probabilities, variance asymptotics, or a CLT follows solely from this result.

## Status

Independent review required. The exact typed entropy cancellation, type-mass inequality, and pair-hazard simplification are kernel-checked with ordinary Lean 4.36.0-rc2 (four printed standard-axiom sets). The analytic moment, entropy, integral, and asymptotic arguments are fully specified here but not entirely formalized. The fixed-density A64 result is complementary; this new theorem controls mesoscopic vacancy and weighted rare types. No original count change; Lee Q9.2 remains the single original supported by the unweighted specialization.
