# Switching susceptibility, sharp lower variance, and activity-averaged Gaussian limit

Agent 6, 10 December 2026. **Partial theorem for Lee Q9.1, not a resolution of the original.** No independent review or external novelty clearance yet.

## Statement and source

H. Lee, *Matching statistics in regular hypergraphs and applications*, arXiv:2611.17197v1 (12 November 2026), [Question 9.1, printed p.55–56](https://borowiecki.dev/pdf/2611.17197#page=56), asks whether for each fixed k>=3 and epsilon>0, uniformly over n-vertex d-regular linear k-graphs with d>=n^epsilon and lambda in a compact positive interval,

    Var_lambda U ~ n (lambda d)^(-1/k),  Var_lambda |M| ~ n (lambda d)^(-1/k)/k^2.

The separate Gaussian-limit question is not equivalent to this. The indexed page supplies the statement; direct page-image retrieval was unavailable. The older graph result is Kahn–Kim, *Random matchings in regular graphs*, Combinatorica 18 (1998), 201–226. Lee Q9.2 on the order-uniform mean was solved internally by [A81's pressure theorem, exact blob 8f94da0f95d99835a7bf1c296ffdd9a7baf4853a](../../lee-order-uniform-hypergraph-vacancy/im-results/equal-hazard-pressure-agent81.md) with two independent mathematical reviews. We use its sharp pressure and not an unsupported second derivative of that theorem.

Put X=|M|, U=n-kX, p=(lambda d)^(-1/k), mu=np, and let A(M) be the number of edges contained in the uncovered set. Let B(M) count edges with exactly k-1 uncovered vertices. All expectation is under the Gibbs law proportional to lambda^X.

**Theorem A (exact finite switching).** For every finite simple linear k-graph and lambda>0, m=E X, Y=lambda A-X,

    E Y=0, Cov(U,Y)=k m,
    E Y^2=(1+lambda)m+lambda E B.                         (1)
    Var U >= k^2 m^2 / [(1+lambda)m+lambda E B].          (2)

The fraction is interpreted only when m>0. More generally the same identities hold in nonlinear simple k-graphs if B counts unoccupied edges intersecting exactly one occupied edge, irrespective of how many vertices of that edge are covered.

For every regular linear k-graph, uniformly as d tends to infinity (no relation between n and d), the following consequences hold.

* All k>=3: Var U >= (k-1-o(1)) n p^(k-1). This follows just from B<=d U/(k-1).
* k=3: Var U >= (1-o(1)) max(2 n p^2, (2d/n) mu). In particular Steiner triple systems, and more generally d~n/2, have the **sharp pointwise lower bound** Var U >= (1-o(1))mu.
* k=3: the same sharp lower bound holds for every sequence whose pair-shadow graph (the simple 2d-regular graph joining two vertices in a common hyperedge) has largest eigenvalue on the orthogonal complement of the all-ones vector at most o(d^(2/3)). Negative eigenvalues do not enter this upper mixing bound. This includes every sequence of regular linear triple systems whose shadow satisfies this one-sided mixing hypothesis; it does not require the hypergraph itself to be pseudorandom in its triple counts.
* All k>=3: if E B <= (1+o(1)) n d p^(k-1) uniformly in the activities, the sharp pointwise lower bound holds. This condition is sufficient, not assumed for the full original.

**Theorem B (local L1 susceptibility and Gaussian limit in activity measure).** For the classes satisfying the sharp lower bound via the indicated B condition, on each compact log-activity interval J=[a,b] of positive length,

    integral_J |Var_(e^t) U / (n (e^t d)^(-1/k)) - 1| dt -> 0.

Write W_t=(U-E_(e^t)U)/sqrt(n(e^t d)^(-1/k)), and phi_t(s)=E_(e^t) exp(i s W_t). Then for every fixed T<infinity,

    integral_J sup_(|s|<=T) |phi_t(s)-exp(-s^2/2)| dt -> 0.

Consequently, a uniform independent choice of t in J followed by a Gibbs matching gives W_t converging in law to a standard normal, and the conditional laws converge in activity measure. Along any sequence of specified activities in these classes for which Var U/mu -> 1, the centered normalized law converges to the standard normal, without an additional probabilistic assumption. Neither theorem proves pointwise upper variance or CLT at every fixed activity.

## 1. Three insertion bijections and the exact score

For any function g of the vacancy count, insertion of a marked addable edge is bijective with deletion of a marked occupied edge. The weight changes by lambda. Thus

    lambda E[A g(U)] = E[X g(U+k)].                        (3)

In particular lambda E A=m, and using g(U)=X=(n-U)/k, lambda E[AX]=E[X(X-1)].

Let Q(M) count ordered pairs (e,f) of addable edges with e intersect f nonempty, including e=f. The other A^2-Q pairs are disjoint, and insertion of both maps bijectively to a matching with two distinct ordered marked edges. Therefore

    lambda^2 E(A^2-Q)=E[X(X-1)].                          (4)

Insertion of the first edge of an overlapping pair counted by Q maps to a matching with one marked occupied edge e and an edge f that intersects e but no other occupied edge. If f=e there are X choices; otherwise f intersects exactly one occupied edge, and that occupied edge is uniquely recoverable from f. For a linear hypergraph, f must meet that occupied edge in exactly one vertex, so the latter choices count B. Hence

    lambda E Q = E(X+B).                                 (5)

These statements count ordered pairs and keep equality cases. Equations (3)-(5) give

    E Y^2 = lambda^2 E A^2 + E X^2 - 2 lambda E AX
          = E X + lambda^2 E Q
          = (1+lambda)m + lambda E B.
    E U Y = -k E X Y = k m.

Cauchy–Schwarz gives (2). For linear H, an alternative expression is Q=sum_v D_v^2-(k-1)A, with D_v the number of addable edges containing v (zero for covered v). Thus the switching also proves the exact identity lambda E sum_v D_v^2 = E B+k m. The desired upper bound on E B is equivalent to conditional addable-degree second moments at the sharp natural scale.

Conditional size version: let c_j count j-matchings, A_j and B_j denote conditional means. For c_{j+1}>0 and u=n-kj,

    c_j E[Q | X=j] = c_{j+1}(j+1+B_{j+1}),
    (j+1)c_{j+1}=c_j A_j.

Deterministically Q>= k^2 A^2/u-(k-1)A by Cauchy over the u uncovered vertices. Jensen, and cancellation of A_j>0, give

    A_j <= u/k + u B_{j+1}/(k^2(j+1)).                   (6)

For a Steiner triple system, B_{j+1}=binom(u-3,2)-3 A_{j+1}, exactly. At u asymptotic to mu this yields A_j <= (1+o(1))u^3/(6n), the mean-field upper ratio without any assumed distribution of the vacant set. It is only an upper ratio, not a two-sided estimate on consecutive matching counts.

## 2. Uniform mean and all fixed moments at the coarse vacancy scale

A81 proves uniformly for d-regular linear k-graphs of arbitrary order and compact positive activity intervals,

    log Z(lambda) = n/k [log(lambda d)-(k-1)] + mu + o(mu),
    E U = (1+o(1))mu.

The exact tilt identity E exp(sU) = exp(sn) Z(lambda exp(-ks))/Z(lambda) gives log E exp(sU)/mu -> exp(s)-1, uniformly for each fixed real s. In particular P(U>2mu)<=exp(-c mu) for a fixed c>0 and P(|U/mu-1|>delta)<=exp(-c_delta mu) for any fixed delta>0. Because n>=1+(k-1)d and mu is of order n d^(-1/k), mu grows at least as a positive constant times d^(1-1/k). For every fixed positive integer r, U<=n implies

    E[(U/mu)^r 1_(U>2mu)] <= p^(-r) exp(-c mu) -> 0.

Together with concentration this proves E U^r=(1+o(1))mu^r, uniformly. In particular no second derivative of an o(mu) pressure remainder has been taken.

## 3. Sharp lower bounds from the almost-vacant shadow

We have m=(n-EU)/k~n/k. Since each edge counted by B consumes k-1 uncovered incidences, B<=d U/(k-1). Substitute in (2), and use lambda d p=p^(1-k), to obtain the all-k bound (k-1-o(1))n p^(k-1). For k=3, linearity implies B<=binom(U,2), since each edge with two vacancies is uniquely identified by its vacant pair. Thus E B <= (1+o(1))mu^2/2; the term O(n) in the denominator of (2) is negligible compared with mu^2, since n p^2>=c d^(1/3). This yields Var U >= (1-o(1))(2d/n)mu.

For a Steiner triple system every unordered pair is in one edge, and B+3A=binom(U,2) exactly. Thus E B=(1+o(1))n d p^2; in particular this subclass satisfies the sufficient condition in Theorem A.

For the spectral result let S denote the set of uncovered vertices, x its indicator, u=|S|, and G the pair-shadow graph with adjacency matrix P. Each vertex has exactly 2d distinct neighbors by linearity. Let theta be the largest eigenvalue on 1-perp. Decomposing x=(u/n)1+x_0 gives

    B+3A = x^T P x/2
          <= d u^2/n + max(theta,0) u/2.

Taking expectations and using Section 2 yields E B <= (1+o(1))n d p^2 when max(theta,0)=o(d p). On compact positive activity intervals this is exactly the stated o(d^(2/3)) hypothesis. The bound also holds if a disjoint union of regular components separately satisfies the spectral hypothesis, since variance adds and each component has the same d,p; the condition is applied per component, not to the full disconnected shadow.

In all k, the (k-1)-shadow consists of the k distinct (k-1)-subsets of every hyperedge, with no repetitions for linear k>=3; its size is nd. Its number contained in S is exactly B+kA. Therefore a deterministic upper mixing bound of the form

    #shadow(S) <= (1+eta_d) n d (|S|/n)^(k-1) + eta_d n d p^(k-1),
    |S|<=2mu, eta_d->0,

would imply the sufficient E B bound. Indeed the omitted tail contributes at most nd exp(-c mu), negligible compared with nd p^(k-1), and Section 2 supplies E U^(k-1). This is a concrete possible route for larger k, not an asserted property of all linear hypergraphs.

Finally lambda n d p^(k-1)=n/p. When the sufficient E B upper estimate holds, (1) implies E Y^2 <= (1+o(1))n/p. Formula (2) gives the claimed sharp lower bound.

## 4. Activity L1 convergence and a score-based central limit theorem

For t=log lambda define V(t)=Var_t U/mu(t), h(t)=E_t U/mu(t). The exponential-family derivative E_t U'=-Var_t U/k and mu'=-mu/k give the exact differential identity k h'=h-V. For every fixed interval [a,b],

    integral_a^b V(t) dt = integral_a^b h(t) dt - k(h(b)-h(a))
                        -> b-a.                         (7)

This holds for all regular linear k-graphs without the B condition. On the classes of Theorem B we also have V(t)>=1-o(1) uniformly, so integral |V-1| tends to zero by (7). This is stronger than weak convergence of susceptibility measures but still permits upward spikes at exceptional activities.

Define S_t=sqrt(mu)Y/(k m) (using S_t for a random score, not a vertex set in this section). By (1), the covariance E W_t S_t=1 is exact and E S_t^2<=1+o(1) uniformly under the sufficient B condition. Consequently,

    E(W_t-S_t)^2=V(t)+E S_t^2-2,
    integral_J E(W_t-S_t)^2 dt -> 0.                      (8)

At any sequence of activities with V->1, the same squared error tends to zero pointwise along the sequence.

From (3), for any twice differentiable function g of the standardized vacancy with bounded derivatives,

    E[S_t g(W_t)] = sqrt(mu)/(k m) E[X(g(W_t+k/sqrt(mu))-g(W_t))]
                  = E[g'(W_t)] + O(k ||g''||/sqrt(mu)
                       + ||g'|| E|X/m-1|).                (9)

The constant in Taylor's bound can be taken 1/2 for the first term. Here E|X/m-1|=E|U-EU|/(n-EU)<=2EU/(n-EU)=O(p), uniformly. This uses no CLT or variance upper bound. Take g(w)=exp(i s w), with real s and |s|<=T. Equations (8)-(9) and Cauchy show

    |phi'_t(s)+s phi_t(s)| <= sqrt(E(W_t-S_t)^2)
                                  + O_T(p+mu^(-1/2)).

Multiply by exp(s^2/2), integrate from 0 to s (also for negative s), and use phi_t(0)=1. Hence

    sup_(|s|<=T)|phi_t(s)-exp(-s^2/2)|
      <= C_T [sqrt(E(W_t-S_t)^2)+p+mu^(-1/2)].             (10)

The integral tends to zero by (8) and Cauchy in t. Levy's continuity theorem gives the unconditional Gaussian limit for independent uniform t and the pointwise-along-good-activities result. For the conditional-law interpretation, (10) gives convergence in measure of characteristic functions uniformly on compact sets; a subsequence argument using countably many T gives weak convergence of the conditional laws along an almost-everywhere subsubsequence, which is the claimed convergence in measure in the weak topology.

## 5. Remaining obstruction and review scope

The missing statement is a uniform pointwise upper susceptibility bound at all activities, even for Steiner triple systems. Equations (1) and (7) alone cannot eliminate upward spikes. For the unrestricted original, even the sharp lower bound needs control of E B (or an alternate test score). In k>=4 the (k-1)-shadow has much smaller expected induced size, so a pair-shadow estimate alone does not suffice.

The switching and score proof uses only finite bijections, Cauchy–Schwarz, elementary spectral decomposition, the internally verified A81 pressure theorem, and the standard characteristic-function continuity theorem. The exact source statement was found by indexed text; page-image access and exhaustive external priority search remain incomplete. No full Q9.1 solution, pointwise CLT, or new original count is claimed.
