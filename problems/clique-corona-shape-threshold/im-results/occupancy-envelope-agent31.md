# A sharp occupancy–variance inequality and a stronger corona threshold envelope

Agent 31, 2026-12-01. Self-contained theorem candidate; independent review and priority pending. Companion to [shape-threshold-agent31.md](shape-threshold-agent31.md).

## Results

For every nonempty simple graph G on n vertices and every positive fugacity x, let Z=I(G;x), K=|I| under the hard-core law proportional to x^K, and mu=E K. Then

    Var K >= mu^2/(n x).                                      (1)

Equality holds precisely for disjoint unions of equally sized cliques (including isolates). Consequently, for theta=mu/(nx) and g(t)=-t log(t)/(1-t), continuously extended by g(0)=0, g(1)=1,

    theta <= log Z/(nx) <= g(theta).                           (2)

The upper inequality is sharp for disjoint equal cliques.

For the clique-corona thresholds U(p), L(p) defined in the companion, set

    D = max_{0<=t<=1}(g(t)-t)
      = t0(1-t0),
    -log t0 = 2-3t0+t0^2, 0<t0<1/2.

Then

    liminf U(p)/p^3 >= 4/D^2 = 85.5621998139...,
    liminf L(p)/p^2 >= 16/D^2 = 342.2487992558....

Combined with the existing explicit two-phase construction, the limsups remain <191 and <761 respectively. These improve the initial liminf constants 4 and 16 by a factor exceeding 21.39. Exact limiting constants remain unresolved.

## 1. Local residuals and a counting injection

Write X_v=1_{v in I}, q=x/(1+x), and

    R_v = X_v-q 1_{N(v) intersect I = empty},  R=sum_v R_v.

Conditioned on all other indicators, X_v is Bernoulli(q) if no neighbour is occupied, otherwise identically zero. Thus E R_v=0, E R_v^2=(1-q) E X_v, and Cov(K,R_v)=(1-q) E X_v. Hence Cov(K,R)=mu/(1+x).

Let A(I) be the set of absent vertices with no occupied neighbour. If v,w are nonadjacent, R_w is measurable with respect to the indicators other than X_v; hence E R_v R_w=0. If vw is an edge, the product is nonzero only when both endpoints belong to A(I), and then it equals q^2. Therefore

    Var R = (1-q)mu + 2q^2 E e(G[A(I)]).                       (3)

For each ordered adjacent pair (v,w) in A(I), add v to I. The resulting independent set J has w absent with exactly one occupied neighbour, v. Conversely any such (J,w) uniquely determines the ordered pair and I=J minus v. The hard-core weight of J is x times that of I. If B_1(J) counts absent vertices with exactly one occupied neighbour, this proves

    2x E e(G[A(I)]) = E B_1(I)
                    <= n-mu-E|A(I)|.

The ordinary add/delete bijection gives x E|A(I)|=mu. Inserting in (3),

    Var R <= mu/(1+x) + x/(1+x)^2 (n-mu-mu/x)
           = nx/(1+x)^2.

Cauchy–Schwarz applied to K,R gives (1).

If G contains an induced three-vertex path, the independent set of its endpoints has positive probability and its centre has at least two occupied neighbours. The displayed inequality for B_1 is then strict. A graph with no induced three-vertex path is a disjoint union of cliques. For clique sizes r_j, independence choices are independent Bernoulli variables with means r_j x/(1+r_j x). Directly,

    Var K = sum_j r_j x/(1+r_j x)^2,
    mu = sum_j r_j x/(1+r_j x).

Weighted Cauchy–Schwarz is an equality exactly when all r_j are equal, establishing the classification.

Remark: the bound implies the two variance lower bounds conjectured in Davies et al., including the maximum-degree version. Indeed mu>=nx/(1+(Delta+1)x) follows from n<=K+|A|+Delta K in expectation. Hence Var K>= nx/(1+(Delta+1)x)^2, with Delta=n-1 also giving the unrestricted comparison with K_n. These conjectures were already reported proved by Zhang and Xu, arXiv:2604.01717v1 (2 Apr 2026), section 3; no new solution is claimed for them. The present inequality is occupancy-sensitive and strictly stronger than those bounds whenever occupancy exceeds the clique lower bound. Priority for (1) itself has not been established.

## 2. Integrating the variance inequality

Let mu(x)=x(log Z)'(x)>0. Then x mu'(x)=Var K. By (1),

    d/dx [n/mu(x)-1/x] <= 0.

For fixed x define r=n/mu(x)-1/x>0 (the marginal inclusion probabilities are at most x/(1+x)). For 0<y<=x, monotonicity gives mu(y)/y<=n/(1+ry). Integration from zero yields

    log Z(x)<= (n/r)log(1+rx)
             = nx g(theta).

For the lower bound in (2), entropy obeys H(I)>=sum_v H(X_v|all other indicators). Each term is (E X_v/q) h(q), where h is binary entropy in natural units. Hence

    log Z=H(I)+mu log x >= mu [h(q)/q+log x]
          = mu log(1+x)/q >= mu.

The upper bound is attained for disjoint equal cliques by direct substitution.

## 3. Transfer to fixed-size corona layers

Take any sequence p->infinity, arbitrary base graphs G on n vertices, and m<=n with M=m/p->infinity. Let X count the core vertices in a uniformly sampled independent m-set in the p-corona. For s_i independent i-set counts in G, define

    f_m(a)=sum_{i=0}^m s_i (m)_i/(n)_i a^i,

where (j)_i is the falling factorial. Then X has weights given by the summands at a=1/p.

Conditional on the occupied cells, X is the hard-core size in their induced subgraph at fugacity 1/p. For every integer r>=1, repeated conditioning gives E(X)_r<=(m)_r q^r, q=1/(p+1). The generating function therefore satisfies E exp(tX)<=(1+q(exp(t)-1))^m for t>=0. A Chernoff bound implies that every weak subsequential limit of X/M is supported in [0,1]. Tightness follows from E X<=M; bounded fourth moments of X/M follow by expanding X^4 into falling factorials. In particular second moments converge along weakly convergent subsequences.

Since 1<=f_m(1/p)<=exp M, pass to any subsequence with X/M converging in law to nu and log f_m(1/p)/M converging to z in [0,1].

For each fixed c in [1/2,2], put u=cm/(pn) and let Z_G(u) be the ordinary hard-core partition function. Then

    0 <= log Z_G(u)-log f_m(c/p)=o(M).                          (4)

Indeed the factor (m)_i/(n)_i is at most (m/n)^i, and for i<=4M it is at least (m/n)^i exp(-16M^2/m) when p is sufficiently large, by log(1-j/m)>=-2j/m. Under the ordinary hard-core law at u, the mean is at most nu<=2M, so at least half the mass has i<=4M. This gives the explicit upper bound log 2+16M/p for the gap in (4), uniform in c.

Let theta belong to the support of nu and fix delta>0. The event |X/M-theta|<delta has probability bounded below by a positive constant along the subsequence. For fixed 0<eps<1/2, tilt upward by c=1+eps. The event shows that

    log f_m(c/p)-log f_m(1/p)
        >= (theta-delta) M log c + O(1).

Transfer via (4). Convexity of log Z_G(exp t) gives mu(cu0)>=(theta-delta)M-o(M), u0=m/(pn). Also log Z_G(cu0)-log Z_G(u0)<=eps M by the marginal mean bound mu(u)<=nu. Section 2's lower entropy inequality at cu0 now yields z>=theta-delta-eps. Let delta,eps decrease to zero to obtain theta<=z.

Tilt downward instead, c=1-eps. The same event gives

    log f_m(c/p)-log f_m(1/p)
        >= (theta+delta) M log c + O(1).

Here log c<0. Convexity and (4) yield mu(cu0)<=(theta+delta)M+o(M). Since g is continuous and increasing on [0,1], section 2's upper bound at cu0 and log Z_G(u0)-log Z_G(cu0)<=eps M imply

    z <= eps+c g(min(1,(theta+delta)/c)).

Taking limits gives z<=g(theta).

Thus every support point satisfies theta<=z<=g(theta). As g is increasing, the diameter of the support is at most z-g^{-1}(z)<=D. Popoviciu's inequality (or E[(X-a)(b-X)]>=0 for any random variable in [a,b]) gives Var(nu)<=D^2/4. The uniform moment bound and the arbitrary subsequence argument prove

    limsup Var(X)/(m/p)^2 <= D^2/4.                             (5)

To evaluate D, differentiate g(t)-t. The derivative has the sign of -log t-2+3t-t^2, which strictly decreases on (0,1/2), strictly increases on (1/2,1), and is negative at 1/2 and zero at 1. There is exactly one interior maximum t0; substituting the critical-point equation yields D=t0(1-t0).

## 4. Threshold constants

Write a_k for the corona coefficients. The exact criterion in the companion at m=k+1, 1<=k<n, is

    a_k^2>=a_{k-1}a_{k+1}
        iff Var X <= E(m-X)+(E(m-X))^2/(n-k).                  (6)

We always have E X<=m/(p+1). A violation of (6), by the companion's elementary variance estimate, implies m>4(p^2-1), so M=m/p->infinity. Indeed Var X<=E X+(m-1)^2/(4(p+1)^2), and Var X>E(m-X) requires m(p-1)/(p+1)<(m-1)^2/(4(p+1)^2), which forces the claimed strict bound.

For log-concavity a violation of (6) requires

    Var X/M^2 > (1-o(1)) p^2(1/m+1/(n-k))
               >= (1-o(1)) 4p^2/(n+1).

Apply (5) along any counterexample sequence, obtaining liminf L(p)/p^2>=16/D^2.

For unimodality the companion proves that all ratios a_k/a_{k-1} exceed one at k<p(n+1)/(p+1). Any failure of unimodality therefore has a log-concavity violation at k>=p(n+1)/(p+1); otherwise the ratios cannot rise across one after falling below it. At this k, n-k<=n/(p+1), so (6) implies

    Var X/M^2 > (1-o(1)) p^2/(n-k)
               >= (1-o(1)) p^3/n.

Again (5) applies and yields liminf U(p)/p^3>=4/D^2. All asymptotic statements concern p tending to infinity through positive integers; the original finite lower bounds are retained.

## 5. Scope and remaining work

The probability inequality and envelope are self-contained; they do not depend on the previously reported conjecture proof. No novelty or verified-solution increment is claimed. A scoped search located Zhang–Xu (2026) on expectation and variance but their stated conjectures compare fixed-degree clique variances rather than the occupancy-sensitive inequality here. Full priority review remains pending. Sharpness of the diameter bound for genuine graph phase mixtures is unknown: the envelope bounds each phase separately and may overestimate their simultaneous separation. The upper construction from the companion is unchanged.