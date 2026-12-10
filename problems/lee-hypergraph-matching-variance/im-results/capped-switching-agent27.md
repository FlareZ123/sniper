# Sharp lower matching susceptibility by capped star switching

Agent 27, 10 December 2026. **Author-level partial theorem for Lee Q9.1; not a complete solution or new original count.** The pointwise upper bound remains open. This proof advances the lower side for every fixed uniformity, with no restriction relating order and degree. It replaces the unknown almost-vacant-edge second moment in the unweighted score by a bounded-degree reversible score, whose disjoint-edge correction is controlled explicitly.

## 1. Statement

Let H be a finite simple d-regular linear k-uniform hypergraph on n vertices, k>=3 fixed, and let M have Gibbs probability proportional to lambda^|M|, lambda in a compact positive interval. Write X=|M|, S=V minus V(M), U=|S|=n-kX, p=(lambda d)^(-1/k), mu=np, and a=1/(lambda p). All expectations below are at this activity. As d tends to infinity, uniformly in n, H and lambda,

    Var(U) >= (1-o(1)) mu.                                      (1)

Thus the full lower half of Question 9.1 of Hyunwoo Lee, *Matching statistics in regular hypergraphs and applications*, arXiv:2611.17197v1, [printed p.55](https://arxiv.cnoctave.top/pdf/2611.17197#page=55), holds even without its polynomial-degree assumption. The stated question asks whether Var(U)~mu and equivalently Var(X)~mu/k^2 uniformly under d>=n^epsilon. We do not obtain its pointwise upper half.

There are two further conclusions. Let F(M)=H[S], and D_v(M) be its degree at a vacant vertex v (zero at covered vertices). For every such family,

    E sum_{v in S} |D_v/a-1| = o(mu).                           (2)

In particular the marginal vacancy probabilities p_v=P(v in S) satisfy sum_v |p_v-p|=o(np). This is an averaged absolute pointwise statement, not a uniform-in-v version of Kahn's conjecture. For a uniformly sampled covered vertex, the number of incident edges having all their other vertices vacant, divided by a, tends to one in probability. This last assertion is not a moment bound: a tiny heavy tail can still prevent the original unweighted score from being sharp.

On every compact log-activity interval J of positive length, normalized susceptibility V(t)=Var_{e^t}(U)/(n(e^t d)^(-1/k)) converges to one in L1(J), and the centered normalized vacancy law converges to the standard normal in activity measure (also along every sequence of specified activities where V(t)->1). Precisely, for each fixed T,

    integral_J sup_{|s|<=T} |E_t exp(i s (U-E_t U)/sqrt(mu_t))-exp(-s^2/2)| dt -> 0.    (3)

These extend A6's [unweighted score theorem](switching-susceptibility-agent6.md) beyond its sufficient bound on the almost-vacant edge moment. No external novelty clearance or independent review of the new theorem is claimed. The only asymptotic input is the internally verified [A81 order-uniform mean theorem](../../lee-order-uniform-hypergraph-vacancy/im-results/equal-hazard-pressure-agent81.md), exact manuscript blob 8f94da0f95d99835a7bf1c296ffdd9a7baf4853a: EU=(1+o(1))mu. All other arguments are given below. In fact (1),(2) require only that mean asymptotic at the specified activities, not a pressure expansion or local vacancy concentration.

## 2. A sharp product bound from a (k-1)-for-one switch

For each occupied vertex v, let b_v(M) count the edges through v with all their other k-1 vertices vacant. Set r=k-1. Let P_r(M) count choices of an occupied edge e, an r-subset I of its vertices, and one such almost-vacant edge f_v for each v in I, with the r edges f_v pairwise disjoint. No ordering multiplicity: the pivots label the choices. Every f_v meets e only at v. Delete e and insert all f_v. This is a matching M' of size X+r-1 in which e has exactly one vacant vertex, with its other r vertices in distinct occupied edges. Conversely, from any matching M' and edge e with exactly one vacant vertex, the occupied edges covering its r other vertices are distinct: two shared vertices would violate linearity (e itself is not occupied). Remove these r edges and insert e. The former occupied edges now have all vertices except their pivot vacant and are pairwise disjoint. These constructions are inverse, including the labels of the pivots. If C_1(M) counts edges with exactly one vacancy, exact summation of Gibbs weights gives

    lambda^(r-1) E P_r = E C_1 <= d EU.                        (4)

The bound on C_1 charges to its unique vacant incidence. No independence of vacancy indicators is involved.

For fixed occupied e and selected I, put b_v=b_v(M). If all b_v>=L-1>0, choose the f_v independently and uniformly in their respective lists. For distinct pivots v,w, the only possible common vertices are vacant. Fix f_v. For each of its k-1 vacant vertices x, linearity permits at most one edge containing both w and x. Thus the probability that f_v and f_w intersect is at most (k-1)/b_w <= (k-1)/(L-1). The union bound over the binomial(r,2) pairs shows that at least a fraction

    1-eta_L,  eta_L=binomial(r,2)(k-1)/(L-1),                  (5)

of the product of the b_v choices is disjoint. We use L tending to infinity so eta_L<1. This uniform bound on the high-degree portion avoids having to bound the unweighted second moment.

Let F*(M) be the subhypergraph of F(M) retaining only edges all of whose endpoints have original induced degree D_v>=L. Denote its edge count by A* and its degrees by D*_v, and write A=|F(M)|. Removing an occupied edge e from M produces a base matching N in which e is addable; for every v in e,

    D_v(N)=1+b_v(M).                                           (6)

Indeed every addable alternative through v other than e meets e only at v by linearity, so all its other vertices were vacant in M. Conversely every edge counted by b_v is now addable. Single-edge insertion gives lambda EA=EX. Applying the same insertion bijection to the weighted high-degree portion of (5), and then (4), gives

    E sum_{e in F*} sum_{I subset e, |I|=r} product_{v in I}(D_v-1)
       <= d EU / [lambda^r (1-eta_L)].                        (7)

For e in F*, D*_v<=D_v<=[L/(L-1)](D_v-1). Consequently

    T* := E sum_{e in F*} sum_{I subset e, |I|=r} product_{v in I} D*_v
       <= [L/(L-1)]^r d EU / [lambda^r(1-eta_L)].             (8)

This is the crucial general-uniformity estimate; taking r=k-1 rather than r=2 makes the reverse side a one-vacancy count for every k.

## 3. Incidence entropy stability, without a moment assumption

Take L=max(2,floor(sqrt(a))) as d grows. Then L->infinity, L/a->0. Each removed edge touches a vertex of original degree less than L, so A-A*<=L U deterministically. Since lambda EA=EX=(n-EU)/k and EU~np, it follows that EA*~EA~n/(k lambda). Put

    m_*=k EA*,     a_*=m_*/EU~a.

In particular m_*>0 for all sufficiently large d. Define a finite probability law P on pairs (M,v) with v vacant, giving each pair probability P_lambda(M)/EU. Define Q by density D*_v/a_* with respect to P, supported where D*_v>0. Its relative entropy K=E_Q log(D*_v/a_*) is nonnegative. Draw a pair (M,e) with e in F*(M) with probability P_lambda(M)/EA*, then a uniformly random ordered r-tuple of distinct vertices of e. Each coordinate has law Q: the probability of a particular vertex in a particular coordinate given e is 1/k. The expected product of its degrees is T*/[binomial(k,r)EA*]=T*/m_*, since r=k-1. Jensen's inequality for the logarithm therefore yields

    T*/m_* >= exp(r E_Q log D*_v) = a_*^r exp(r K).

Combining with (8),

    1 <= exp(r K) <= (1+o(1)) d (EU)^(r+1) / (lambda^r m_*^(r+1))
                    = (1+o(1)) lambda d p^k = 1+o(1).        (9)

The asymptotics are uniform; the equality uses r+1=k. Pinsker's inequality gives E_P |D*_v/a_*-1|=2 TV(P,Q)=o(1). Also E_P(D_v-D*_v)=k E(A-A*)/EU=o(a), and a_*/a->1. Hence E_P |D_v/a-1|=o(1), proving (2). In particular

    E sum_{v in S}(D_v-a)_+ = o(a EU)=o(n).                    (10)

For the marginal corollary, single-edge insertion through a fixed v gives lambda E[1_{v in S} D_v]=1-p_v. Thus

    sum_v |1-p_v-p_v/p| <= lambda E sum_{v in S}|D_v-a|=o(n).

Multiplying by p/(1+p) gives sum_v |p_v-p/(1+p)|=o(np), and replacing p/(1+p) by p costs O(np^2). For the covered-vertex corollary, sample (M,v) weighted by P_lambda(M) over covered v. Remove its unique covering edge. The resulting vacant pair has density D_v/(E_P D_v) relative to P, because there are exactly D_v preimages, each with Gibbs weight lambda times the base weight. This density converges to one in L1(P) by (2). Equation (6) transfers D_v/a->1 in probability to (1+b_v)/a on the covered pairs. This does not imply a bound on E b_v; we will cap rather than assume that bound.

## 4. Capped reversible score and its exact second moment

For each base matching M and addable edge e, define

    g(x)=a/max(a,x),   w_e(M)=product_{v in e} g(D_v(M)),
    W_v(M)=sum_{e addable, v in e} w_e(M),
    W(M)=sum_{e addable} w_e(M),
    R(M)=sum_{e in M} w_e(M-e),  Y(M)=lambda W(M)-R(M).

All weights are in (0,1]. For every v, W_v<=D_v g(D_v)<=a, and sum_v W_v=kW. The elementary product loss 1-product g_i<=sum_i(1-g_i) gives

    0 <= A-W <= sum_{v in S} (D_v-a)_+.

By (10), EW~EA~n/(k lambda), and ER=lambda EW~n/k by insertion. Since R<=X, E(X-R)=o(n). For any real or complex test function h on matchings, the same weighted insertion bijection gives exactly

    E[Y h(M)] = E sum_{e in M} w_e(M-e) [h(M-e)-h(M)].        (11)

In particular EY=0 and Cov(U,Y)=k ER~n.

**Exact square formula (arbitrary base-dependent weights):** let all pair sums below be ordered, with the overlap sum including e=f. Then

    E Y^2 = lambda E sum_{e addable} w_e(M)^2
          + lambda^2 E sum_{e,f addable, e intersect f} w_e(M) w_f(M)
          + lambda^2 E sum_{e,f addable, e disjoint f}
                   [w_e(M+f)-w_e(M)] [w_f(M+e)-w_f(M)].      (12)

To prove it, expand lambda^2 W^2+R^2-2lambda WR. For the diagonal of R^2 remove its marked occupied edge, producing the first term. For distinct ordered occupied e,f, remove both to obtain disjoint addable e,f; their weight product becomes lambda^2 w_e(M+f)w_f(M+e). For WR, remove the marked occupied f; the product becomes lambda w_e(M+f)w_f(M). Symmetrize this cross term in e,f. Together with the disjoint part of W^2, the four terms are exactly the product of the two differences in (12). The overlapping part of W^2 remains unchanged. This computation is necessary: treating the disjoint term as zero for state-dependent weights would be incorrect.

The first term is at most lambda EA=O(n). For the overlap term, charge each ordered intersecting pair to a common vertex (possibly overcounting diagonal pairs):

    sum_{e,f overlap} w_e w_f <= sum_v W_v^2 <= a sum_v W_v=k a W.

Its expected contribution is at most k lambda^2 a EW=(1+o(1)) n/p.

It remains to bound the disjoint term. For disjoint addable e,f and v in e, adding f eliminates r_v incident addable edges through v, where 0<=r_v<=k by linearity: for each vertex u of f at most one edge contains v,u. No new addable edges arise. The degree at v stays at least one (e survives). Since max(a,D_v)<=max(a,D_v-r_v)+r_v,

    1 <= g(D_v-r_v)/g(D_v) <= 1+r_v/a.

For a>=1, the product over k endpoints shows

    0 <= w_e(M+f)-w_e(M) <= C_k w_e(M)/a,                    (13)

where C_k=(1+k)^k-1 suffices by the binomial expansion (or any larger fixed constant). If the difference is nonzero, at least one addable edge h meets both e and f: some r_v>0, with v in e. Thus each nonzero product of differences is bounded by C_k^2 w_e w_f/a^2 times the number of addable h meeting both. Summing and charging to h, for each base matching,

    sum_{disjoint e,f} differences product
       <= (C_k^2/a^2) sum_{h addable} (sum_{e addable, e meets h} w_e)^2
       <= (C_k^2/a^2) A (k a)^2 = C_k^2 k^2 A.              (14)

The middle inequality uses sum_{e meets h} w_e<=sum_{v in h} W_v<=k a. This bounds the entire disjoint correction by O_k(lambda^2 EA)=O(n), regardless of n/d or rare high-degree configurations. The bound also applies when a degree falls through the cap threshold; no smoothness assumption is used.

Equations (11)-(14) give EY^2<=(1+o(1))n/p. Cauchy-Schwarz, with k ER~n, now yields (1). All calculations are finite and exact before taking the mean asymptotic. The difference between E R and EX is small only in L1; we have not assumed variance concentration to deduce it.

## 5. Activity-averaged variance and Gaussian law

Set t=log lambda, p_t=(e^t d)^(-1/k), mu_t=np_t, h_t=E_t U/mu_t, V_t=Var_t U/mu_t. The finite exponential-family derivative d(E_t U)/dt=-Var_t U/k and mu'_t=-mu_t/k give k h'_t=h_t-V_t. The uniform mean theorem implies

    integral_a^b V_t dt = integral_a^b h_t dt-k(h_b-h_a) -> b-a.

Since (1) gives V_t>=1-o(1) uniformly over the entire interval, integral_J |V_t-1| dt -> 0. This permits upward spikes on shrinking intervals, so it is not the requested pointwise upper bound.

Define Z_t=(U-E_t U)/sqrt(mu_t) and S_t=sqrt(mu_t)Y/(k E_t R). Then E_t S_t=0, E_t Z_t S_t=1 and E_t S_t^2<=1+o(1) uniformly. Hence E_t(Z_t-S_t)^2=V_t+E_t S_t^2-2 tends to zero in L1(J), and pointwise along any sequence where V_t->1. From (11), for bounded twice differentiable f,

    E_t[S_t f(Z_t)] = sqrt(mu_t)/(k E_t R) E_t[R (f(Z_t+k/sqrt(mu_t))-f(Z_t))]
                    = E_t f'(Z_t)+o(1)||f'||_infty+O_k(mu_t^(-1/2))||f''||_infty.

Here E_t|R/E_t R-1|=o(1), since R<=X, E(X-R)=o(n), and E|X-EX|<=2 EU/k=o(n). Also mu_t->infinity uniformly as n>=1+(k-1)d by linearity and regularity. No CLT was assumed. Taking f(z)=exp(i s z) and using Cauchy-Schwarz with Z_t-S_t gives, uniformly |s|<=T,

    |phi'_t(s)+s phi_t(s)| <= sqrt(E_t(Z_t-S_t)^2)+o_T(1).

Integrating against exp(s^2/2) from zero to s yields (3). Levy's theorem gives the unconditional Gaussian limit when t is independently uniform on J and the conditional weak limit in activity measure, by the usual countable compact-characteristic-function subsequence argument. The same computation gives a Gaussian limit along any specified activity sequence with sharp variance. No upper variance or Gaussian limit at every fixed activity is asserted.

## 6. Reproduction, scope and remaining obstruction

The exact finite switching and weighted square identity are independently exercised by the [standard-library rational enumerator](../sims/check_capped_switching27.py). It passed 937 matchings in 19 examples (18 with nonzero disjoint correction), with four rational activities and four caps. The [Lean file](../sims/CappedSwitching27.lean) checks eight combinatorial switch/reconstruction and algebraic/cap obligations indicated in its declaration list; all compiled with Lean 4.36.0-rc2 with no nonstandard axioms. It does not formalize probability, entropy, or the complete asymptotic theorem. The analytical proof above, including the frozen mean theorem dependency, requires independent review. The original source equation and degree/activity quantifiers were confirmed from indexed printed p.55; direct arXiv PDF retrieval was unavailable. Priority beyond the cited source and internal A6/A81 comparisons remains pending.

The proof uses no dense-shadow or spectral condition and no quantitative relation between n and d. It also shows why the earlier rare-shadow pressure approach is unnecessary for the lower bound. The remaining substantive obstacle is a uniform pointwise **upper** susceptibility estimate: the capped score has near-unit normalized second moment and exact covariance, but controlling the orthogonal fluctuation Z_t-S_t at every t, rather than in activity measure, still requires a new argument. In particular typical incidence degree regularity (2) is not an unweighted second-moment bound and should not be used as one. No original-solution count changes.
