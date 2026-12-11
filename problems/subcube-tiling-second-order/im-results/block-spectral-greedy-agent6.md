# Spectral-rate random greedy matching in block-exchangeable uniform hypergraphs

Agent 6, 2026-12-11, #4483. New author-level companion. This is a structural improvement of the actual weighted greedy bound, not an unrestricted removal of the rank-three logarithm. It covers repeated as well as distinct types, and uses the original incidence spectrum, not a hypothesis on every residual graph.

## Theorem

Fix k>=2. Partition the N vertices into t nonempty classes of sizes m_i. A profile r=(r_1,...,r_t) has nonnegative integer entries summing to k, with r_i<=m_i. Give every k-set of profile r the same nonnegative weight w_r, allowing the weight to stand for a sum of parallel labels. At least one profile has positive weight. Assume all vertices initially have the same weighted degree D>0. Write

    m_* = min_i m_i,  Kappa = t/m_*,
    W_r = w_r product_i binom(m_i,r_i),
    M = diag(m_i),  Q = D^(-1) M^(-1/2) (sum_r W_r r r^T) M^(-1/2),
    lambda = smallest positive eigenvalue of Q.

The matrix is positive semidefinite and nonzero. Put

    B_lambda(Kappa) =
        Kappa^[1/(2-2lambda)]              if 0<lambda<1/2,
        Kappa log(e/Kappa)                 if lambda=1/2,
        Kappa                             if lambda>1/2.

When Kappa is sufficiently small (depending only on k,lambda), the actual weighted random greedy matching has final uncovered vertex fraction X satisfying

    E X <= C B_lambda(Kappa).                                 (1)

More precisely, for a>=A B_lambda(Kappa), with constants depending only on k,lambda,

    Pr(X>=a) <= C Kappa/a^(2-2lambda)                         (lambda<1/2),
             <= C [Kappa log(e/a)/a]^2                        (lambda=1/2),
             <= C (Kappa/a)^2                                 (lambda>1/2).   (2)

The same constants are uniform on compact lambda intervals inside each regime, including arbitrary positive profile weights satisfying the stated spectral bound. For fixed t with m_i comparable to N and a positive spectral lower bound, (1) is strictly better than the square-root power; in the supercritical regime only O(1) vertices remain in expectation. No requirement of distinct vertices' types inside a profile is imposed.

For the total weight P_l of all labelled l-edge matchings, define x=kl/N, a=1-x, G_l=(k/N)(log P_l-l log D), and F_k(x)=-(k-1)x-x log x-k(1-x)log(1-x). Then through the same cutoff a>=A B_lambda(Kappa),

    P_l>0,
    G_l >= F_k(x)-C[(t/N) R_lambda(a)+log(N+1)/N],
    R_lambda(a)= a^(2lambda-1)     if lambda<1/2,
                 log^2(e/a)        if lambda=1/2,
                 log(e/a)          if lambda>1/2.             (3)

The prior all-hypergraph upper entropy bound remains applicable. This theorem concerns the actual greedy law and an exact-size lower bound. It does not assert a near-full upper entropy improvement or an unrestricted log-free result.

## 1. Invariant subspace and exact update

Let p_r=k W_r/(ND) be the initial profile law. Regularity is precisely sum_r W_r r_i=m_i D. Thus E_p r=k m/N, where m is the vector of class sizes. The matrix Q satisfies 0<=Q<=k I by weighted Cauchy-Schwarz, and Q sqrt(m)=k sqrt(m). Its image is the span of M^(-1/2)r for the positive-weight profiles.

After j successful steps write n=N-kj, alpha=n/N, n_i for surviving class sizes, z_i=n_i-alpha m_i, u=M^(-1/2)z, V=||u||^2, b_i=z_i/(alpha m_i). The key point is that u belongs to im Q exactly: z=(1-alpha)m minus the sum of removed profiles, and m is a linear combination of those profiles by regularity. Also sum z_i=0. In particular no random fluctuation excites the kernel of Q, even if its dimension is large. There is no need to divide by a zero eigenvalue.

For a sampled profile r, put S_r=sum_i r_i b_i. The exact conditional profile law at this state is

    p'_r = p_r P_r/Z,  P_r = alpha^(-k) product_i [binom(n_i,r_i)/binom(m_i,r_i)],
    Z=E_p P_r.
    E_p S_r=0,
    E_p S_r^2 = (k/(N alpha^2)) u^T Q u,
    E_p sum_i r_i b_i^2 = k V/(N alpha^2).                    (4)

The update u'=u+v_r, v_r=M^(-1/2)(k m/N-r), is exact. Consequently

    u^T v_r=-alpha S_r,
    ||v_r||^2=sum_i r_i^2/m_i-k^2/N
             <= k sum_i r_i/m_i <= k^2/m_*.                  (5)

These identities also apply to parallel labels, since their summed weights induce exactly p'_r.

## 2. Uniform one-step estimates with falling-factorial correction

All constants below can depend on k and lambda, not on t,N,weights,or the ratios of the class sizes. Work at states with delta=max_i |b_i| <=delta_0 small, and alpha m_* >= A_0 large. Every positive profile is feasible, since n_i>=alpha m_i/2>=k. In particular greedy does not stop at these states.

For each of the k factors of P_r,

    (n_i-h)/(alpha(m_i-h))=(1+b_i)+h[(1+b_i)-1/alpha]/(m_i-h),
    0<=h<r_i.

All factors are between two positive absolute constants. Product telescoping and expansion give

    P_r=1+S_r+T_r+F_r,
    |T_r|<=C_k sum_i r_i b_i^2,
    |F_r|<=C_k alpha^(-1) sum_i r_i/m_i,
    E_p T_r^2<=C_k delta^2 E_p sum_i r_i b_i^2,
    E_p F_r^2<=C_k t/(N m_* alpha^2).                        (6)

Indeed E_p sum r_i/m_i=kt/N and sum r_i/m_i<=k/m_*. This weighted bound is essential for highly unequal class sizes; a uniform bound using only m_* would be insufficient. By (4), |Z-1|<=C_k[V/(N alpha^2)+t/(N alpha)] <=C_k(delta^2+1/(m_* alpha)). In particular Z is bounded away from zero and p'_r<=C_k p_r.

Set e=(m_* alpha)^(-1/2). By spectral coercivity on im Q and Cauchy-Schwarz,

    E_p S_r T_r >= -C_(k,lambda) delta E_p S_r^2.
    E_p S_r F_r >= -e E_p S_r^2 - E_p F_r^2/(4e).

Since E_p S_r=0, multiplication by 1/Z and use of (5)-(6) imply

    E[V'-V | state]
      <= -(2k lambda/(N alpha)) [1-C(delta+e)] V + C t/N.    (7)

For clarity, the extra additive term from F_r is at most C alpha E_p F_r^2/e <= C(t/N)e <= C t/N; the denominator correction is absorbed in C(delta+e). The noise E||v_r||^2 is O(t/N) by p'<=C p and (5). Choose delta_0 and A_0 so that 1-C(delta+e)>0. Also (5), (4), and Q<=kI give

    E[(V'-V)^2 | state]
       <= 8 E (u^T v_r)^2+2 E||v_r||^4
       <= C V/N+C t/(N m_*).                              (8)

It follows that

    E[(V')^2 | state]
       <= [1-(4k lambda/(N alpha))(1-C(delta+e))] V^2
                         + C t V/N+C t/(N m_*).            (9)

Finally, (6) and Z bounded away from zero give the exact residual mass ratio estimate

    |log Z| <= C [ V/(N alpha^2)+t/(N alpha) ].              (10)

The preceding proof includes the nontransversal falling factorial correction; for transversal profiles F_r=0. It is the *class-count* energy V, not the vertex-degree energy, that has uniformly O(t/N) one-step noise.

## 3. Subcritical and critical spectral exponents

Let beta=2lambda<=1. Fix a deterministic horizon l with a=alpha_l>=A_0/m_* and a>=2k/N. For small fixed c>0 stop at the first state j<=l at which

    U_j=V_j/alpha_j^beta >= c m_* a^(2-beta).

Freeze U at the stopping value. A live state has delta_j <=sqrt(c)(a/alpha_j)^(1-beta/2)<=sqrt(c), so all positive profiles feasible. There is no earlier termination without this stop. Let r_j=k/(N alpha_j), so alpha_(j+1)=alpha_j(1-r_j), r_j<=1/2.

For live states (7) divided by alpha_(j+1)^beta gives

    E U_(j+1) <= (1+h_j) U_j + C t/(N alpha_(j+1)^beta),
    h_j=C[r_j^2+r_j sqrt(c)(a/alpha_j)^(1-beta/2)
                     +r_j/(m_* alpha_j)^(1/2)].

The same upper inequality holds after freezing. To see the coefficient, expand (1-r)^(-beta)(1-beta r[1-C(delta+e)]) at r=0, with its bounded second derivative on [0,1/2]. The accumulated product of 1+h_j is bounded: the three sums are bounded respectively by C k/(N a), C sqrt(c)/(1-beta/2), and C/(m_* a)^(1/2), by the decreasing mesh integrals. Starting at U_0=0, telescope to obtain for every j<=l

    E U_j <= C t L_beta(alpha_j),
    L_beta(b)=1 if beta<1, log(e/b) if beta=1.               (11)

Here the sum of alpha_(i+1)^(-beta) is at most a constant times the left mesh integral (neighboring mesh points differ by a factor <=2). The bound 1/(1-beta) is included in C in the strict subcritical regime. At a stop, U>=c m_* a^(2-beta); therefore its probability is at most C Kappa L_beta(a)/a^(2-beta).

For beta=1 a second moment removes an artificial logarithm in the mean. Divide (9) by alpha_(j+1)^2, and use alpha_j/alpha_(j+1)<=2. For the frozen variable,

    E U_(j+1)^2 <= (1+h'_j) U_j^2
                    + C t/(N alpha_(j+1)) U_j
                    + C t/(N m_* alpha_(j+1)^2),

with the same summable h'_j up to constants. Apply (11) and sum. If a>=Kappa then

    E U_l^2 <= C t^2 log^2(e/a)+C t/(m_* a)
             <= C t^2 log^2(e/a).

Thus the critical stopping probability is at most C[Kappa log(e/a)/a]^2. This is the reason not to integrate the first-moment critical tail directly.

## 4. Supercritical spectrum: no logarithm in the leave

Now lambda>1/2. Choose gamma with 1<gamma<2lambda. Stop at the first state with max_i |b_i|>delta_0, taking delta_0 small and A_0 large enough that 2lambda[1-C(delta_0+(m_* alpha)^(-1/2))]>=gamma throughout alpha>=A_0/m_*. All previous states have positive weight. Restrict to deterministic mesh points alpha>=max(A_0/m_*,C_k/N,Kappa), increasing A_0 if necessary so that coefficients 1-gamma r_j, 1-2gamma r_j are nonnegative.

Write sigma for the first stop, and let mu_j=E[V_j 1_(sigma>j)], nu_j=E[V_j^2 1_(sigma>j)]. Killing rather than freezing at the stop in these expectations only reduces the nonnegative next energy. By (7), (9),

    mu_(j+1) <= (1-gamma r_j) mu_j+C t/N,
    nu_(j+1) <= (1-2gamma r_j) nu_j+C t mu_j/N+C t/(N m_*).

Induction gives mu_j<=C_1 t alpha_j and nu_j<=C_2 t^2 alpha_j^2. For the first compare (1-gamma r_j)C_1 t alpha_j+C t/N with C_1 t alpha_j(1-r_j), taking C_1 k(gamma-1)>=C. For the second, the additive terms are O(t^2 alpha_j/N) when alpha_j>=Kappa, so compare with C_2 t^2 alpha_j^2(1-r_j)^2, using 2gamma-2>0. Both initial energies vanish.

To bound the first stop, partition the deterministic mesh up to a horizon a into dyadic bands (b/2,b] of alpha (the last may be partial). For one band, start with the live distribution at the index just before the band; discard paths already stopped, and freeze V at the first new stop within the band. The starting second moment is O(t^2 b^2) because consecutive alpha have ratio <=2. Drop the negative drift in (9) on live transitions. Over at most O(N b) transitions in this band, the expected additional second moment is at most C t^2 b^2+C t b/m_*=O(t^2 b^2), by mu_j<=C t alpha_j and b>=Kappa. At a new stop V>=delta_0^2 m_* alpha^2>=c m_* b^2 (for a partial band the same lower bound holds with alpha>b/2). Markov on the frozen second moment bounds its probability by C(Kappa/b)^2. Sum the geometric series over bands; the probability of any stop by horizon a is <=C(Kappa/a)^2. This argument avoids summing a probability separately at each step or paying a logarithm in the number of bands.

## 5. Terminal leave and weighted count

In each regime, a terminal state at a positive mesh value above the horizon cutoff forces an earlier stop because every live state has all positive profiles feasible. To turn the horizon estimates into (2), for any density a above twice the required cutoff choose a mesh value a' in [a/2,a), possible since k/N is smaller than the cutoff after increasing constants. Then {X>=a} forces a stop by that horizon. For densities between the two constant multiples use the trivial probability bound. Integrate the resulting tails, using exponent 2-beta>1 in the subcritical case; in the critical case log(e/a)<=log(e/Kappa) for a>=Kappa; in the supercritical case use the squared tail. This proves (1).

For the count let a=alpha_l>=A B_lambda(Kappa), with A large enough that the probability of a stop by l is at most 1/4. Use (10) on live states. In the first two regimes E[V_j 1_live]<=C t alpha_j^beta L_beta(alpha_j) by (11); in the last regime use mu_j<=C t alpha_j. Consequently the expected scaled sum of |log Z_j| over live transitions up to l is at most

    (k/N) sum_{j<l} C[t/N][alpha_j^(beta-2) L_beta(alpha_j)+alpha_j^(-1)]
      <= C (t/N) R_lambda(a),

where beta=1 and L=1 in the supercritical case. These elementary mesh integrals are finite through the stated cutoff. Markov leaves a set of paths of total probability at least 1/2 reaching l without a stop and with scaled sum at most four times the bound. On every such path the residual total edge weight at j is (ND/k) alpha_j^k Z_j. Its exact probability is the product of the selected labelled edge weights divided by the product of these residual weights. Summing good path probabilities, and using at most l! orderings per matching, gives

    log P_l >= l log(ND/k)+k sum_{j<l} log alpha_j-log(l!)-log 2
                   -C t R_lambda(a).

The decreasing left Riemann sum (k/N)sum log alpha_j>=-x-a log a and Stirling's upper bound for log(l!) give (3), including l=0 by continuity.

## 6. Scope and research significance

For a fixed number of classes with m_i comparable to N, the maximum pair-codegree ratio tau lies between (k-1)/(N-1) and (k-1)/(m_*-1). The upper bound follows by conditioning on a vertex and using exchangeability within the other vertex's class; the lower is the average over the other N-1 vertices. Thus tau=Theta(1/N) in this regime. The spectrum changes the square-root exponent to 1/(2-2lambda) when lambda<1/2; no zero-eigenvalue instability arises because the actual count fluctuation is in the positive incidence subspace.

The separate [sharp three-type family](three-type-greedy-sharp-agent6.md) attains this exponent for arbitrarily small fixed positive lambda in rank three, proving that no fixed power improvement over sqrt(tau) is possible uniformly in weighted regular triples. It leaves the genuine logarithmic gap open. The older A6 linear-tail theorem remains stronger for unrestricted hypergraphs; this is a complementary structure theorem.

Ten rational finite identities are checked in ../sims/BlockGreedy6.lean; the spectral, stopping, entropy, and limit arguments are prose, not full formal verification. The recent Keevash preprint arXiv:2610.20414 (14 Oct 2026) treats a different few-short-incidence-cycles/stable survival-equation regime; dense block-exchangeable models need not meet that hypothesis. Bennett--Bohman (2019), DOI 10.1017/S0963548319000051, gives the general older terminal barrier. A targeted search for finite-type incidence spectral greedy matching and diminishing urn laws did not establish a prior identical theorem; novelty is provisional, independent mathematical/priority review requested. No new original-problem count.
