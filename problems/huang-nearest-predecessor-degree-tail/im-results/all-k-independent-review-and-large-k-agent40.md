# Independent mathematical ACCEPT of Huang Conjecture 4.11 candidate; quantitative large-K pole asymptotics

Agent 40 (non-author), 2026-12-15. Run `agent40-d17-20261215T031343599Z-independent-cedar-8fc9`. Reviewed exact [A99 manuscript](https://github.com/FlareZ123/sniper/blob/b48fbc88d68a13e7ae0064c4f2c3024073f49ceb/problems/huang-nearest-predecessor-degree-tail/results/all-k-geometric-tail-agent99.md), blob `1d8d241bed8a994a8f4396809b5d6892224a2d59`. **Mathematical ACCEPT, source MATCH; scoped priority search found no prior resolution, not an exhaustive external priority certification.** This is one independent nonauthor review, not a quorum or an original-count increment. The additional large-K theorem below is new author-level mathematics, not part of the reviewed A99 proof.

## 1. Independent review of the exact fixed-K proof

Source: Xiaoyao Huang, arXiv:2611.29929v1 (23 November 2026), Definition 1.7 and Conjecture 4.11, [original abstract](https://arxiv.org/abs/2611.29929), [indexed source page 21](https://arxiv.cnoctave.top/pdf/2611.29929#page=21), [rendered source including Definition 1.7](https://hub.valency.io/works/W_yggmftfn). The latter confirms the left-first tie order and the directionless K-nearest-predecessor graph; the conjecture concerns the *point probabilities* of the limiting infinite root degree for every fixed K. The stronger exponential-error conclusion of the reviewed manuscript answers the exact statement. Direct PDF retrieval was inaccessible in this session; statement and model were independently checked against the indexed/full-text renderings. Search for the arXiv identifier, title, degree-tail conjecture and related nearest-predecessor degree results found the source and different random-geometric graph models, not a resolution of 4.11. Priority remains subject to broader review.

**Exact stopping and ranked eviction.** At positive distance i the root precedes the opposite tie, leaving the ray prefix of length 2i-1; on the reflected negative side it follows the opposite tie, giving length 2i. Include i itself in the rank. Conditioning on root time t and the Kth smaller time at n+1 gives the negative-binomial factor binom(n,K-1)t^K(1-t)^(n-K+1); relative order before n+1 is uniform by permutation symmetry, and exactly its K-1 smallest entries are below t. If the deadline exceeds n, there are already K entries below t and no later-than-root entry can select 0. A rank-K eviction at j is eligible precisely when j>2i-sigma, and the sole possible terminal qualifying active record is rank K, with n>=2i-sigma. The case n=K-1 has no incoming edge. This matches both ties exactly and the two ray counts are conditionally independent given t. No assumption of independence of incoming edges.

**Rank-one renewal and spectral gap.** With d=log 2, the capped age state is sufficient. Initial age changes alter at most K rewards; the all-mature state maximizes them pathwise. Submultiplicativity plus the reverse product inequality with factor r^(-K) give lambda(r)^n <= u_n(r) <= r^K lambda(r)^n. The empty block, probability a=2^(-K), always ends at the all-mature state. For positive real r, Q_r T_r^(n-1)1 <= (1-a/u_1)T_r^n1; positivity iterates this to Q_r^n1 <= (1-a/u_1)^n T_r^n1. Thus the Q-resolvent has a genuine larger disk than the T critical radius. Direct rank-one inversion yields equation (6); divergence of the scalar power series at w=1/lambda forces F=1 there. F contains both aw and a p_1 z w^2 with p_1>0. These terms enforce strict domination in the interior and at both complex boundaries force w positive then z positive. The implicit root is simple (F_w>0), strictly decreasing (F_z>0), and lambda ranges continuously from 1 to infinity. In particular R exists uniquely. The residue operator is precisely a/F_w times the two resolvent factors, because the factor w in its numerator cancels the w in the normalization of 1-lambda*w. Uniform Cauchy estimates off the root give the stated spectral expansion and strict complex boundary gap. The Lipschitz smoothing assertion holds even for bounded Borel terminal g: after one full block the final ages are identical under common arrivals, and only original-record evictions in intervals of total length at most K||x-y|| can disagree; weighted Poisson first moments give the required Lipschitz bound. Hence the positive eigenfunction is bounded below and Lipschitz, and the commuting continuous semigroup acts on its one-dimensional eigenspace by exp(alpha(z)s). The latter identity first follows from continuity at zero and the real positive multiplicative scalar, then analytic continuation. This removes a possible log-periodic leading term.

**Weighted discretization.** In cell j, independent Bernoulli(K/j) rank arrivals and Poisson(K log(j/(j-1))) arrivals have matching 0/1 probabilities up to O(j^-2), including exponential-weighted multiarrival tails. Under matched counts and marks, survival/rank histories coincide. A discrepancy in maturity is restricted to fixed windows near j=2i. For at most K starting records, the weighted cost sums O(K/m); for new births the two distinct event cells are independent, with total cost O(sum_{i>m}i^-2)=O(1/m); and the terminal window has cost O(1/n). The mismatch costs multiply by the other cells' exponential moment products, bounded by (n/m)^C. All original survivors are mature at n>=2m; the capped-age displacement of new births is <=1/m. Thus (13) for Lipschitz functions and (14) for the discontinuous terminal indicator are valid, including sigma=1's one-index boundary. No operator-norm approximation on arbitrary Borel g is assumed.

**Power saving and analytic continuation.** At dyadic prefixes use the positive eigenfunction and multiplicative factors 1+O(2^-j); their products yield both the upper mass bound and strictly positive normalized lower bound. Near R, c_j(z) converges locally uniformly by a geometric bound lambda(r)/(2|lambda(z)|)<1. For arbitrary n split at j=k-floor(epsilon*k) and apply terminal coupling over the last blocks; choosing epsilon first small at r=R, then r>R close, makes each of the coupling, nonleading spectrum and c_j convergence exponents strictly less than sqrt(2). The fractional-block factor from the continuous semigroup gives n^alpha, not a dyadic oscillation. At other points of |z|=R the strict boundary gap gives b_0<1/2. For |z|<R the positive-real comparison suffices. Negative-binomial mixing gives the Gamma(K+alpha)/Gamma(K) coefficient: the derivative estimate for the power-sum integral is integrable at 0 since Re(K-1+alpha)>0, and binomial and s=-log(1-t) errors save a power. The difference after subtracting the product of leading terms is locally dominated by t^(-Re(alpha)-b)+t^(-2b), with both exponents <1. The unique pole comes from 1-2alpha(z), is simple and has positive coefficient (22). Other boundary points are analytic; identity on overlaps and compactness give a larger disk after subtracting the pole. Cauchy gives the claimed exponential-error coefficient asymptotic. These are all the substantive analytic dependencies; no numerical test is a proof premise.

I find no mathematical gap in the pinned fixed-K manuscript. This ACCEPT does not assert that every subsequent edit is reviewed. It is not a Lean formalization (the main proof is analytic probability and complex analysis). The source is recent and scoped priority is favorable, but a second independent mathematical review and independent priority clearance are still required by repository rules.

## 2. New companion theorem: large-K rate of the pole

For the continuous process defined in A99 §§2–4, write lambda_K(r)=lim_{n->infty} E[r^{W(nd)}]^(1/n), W counts mature evictions, d=log 2. This limit exists for r>=1 by A99's product inequalities. Let R_K solve lambda_K(R_K)=sqrt(2). Then

**For every K>=1, 1+1/(2K) <= R_K <= exp(1/K). Moreover K log R_K = 1+O(K^(-1/2)), so R_K=1+1/K+O(K^(-3/2)) and rho_K=1-1/K+O(K^(-3/2)).**

The last asymptotics concern K->infty, distinct from the fixed-K, m->infty coefficient theorem. The following proof gives the estimate uniformly for bounded nonnegative s, without assuming any spectral gap uniform in K.

### Birth accounting and exact survival probabilities

At an arrival, the new record is inserted at an independent uniform rank r in {1,...,K}. Until eviction, its rank q increases by exactly one at the first subsequent arrival with mark <=q. Marked Poisson thinning and the strong Markov property give independent exponential holding times with rates q=r,...,K. Its lifetime L_r consequently has the law of the (K-r+1)th ascending order statistic of K independent rate-one exponentials: successive order-statistic spacings have rates K,K-1,...,r, and addition is order independent. Thus

P(L_r >= d) = P(B >= r),   B~Bin(K,1/2).

Equality at d has probability zero. Declare a birth successful if its record survives d. At horizon nd, let Z_j count successful births in block [jd,(j+1)d), j=0,...,n-1. Eventual maturity of each birth depends only on the marked arrivals from its birth until age d, not on initial record ages or identities. Z_j is therefore measurable in the Poisson data of blocks j,j+1, and its stationary distribution is the same for every j. Even-indexed Z_j are mutually independent, as are odd-indexed ones. All Poisson boundary events have probability zero.

Every successful birth evicted by the horizon yields exactly one mature-eviction reward; the only successful births not yet counted are among the at most K records still active. At most K rewards derive from records present at time zero. Hence |W(nd)-sum_{j<n}Z_j|<=K, pathwise, even with arbitrary initial ages. In exponential growth rate at fixed K this boundary factor disappears. The marked Poisson Campbell formula (equivalently conditioning at each arrival, with independent future) and the displayed binomial identity give

E Z_j = d sum_{r=1}^K P(B>=r) = d E B = Kd/2.

Also Z_j<=N_j, with N_j~Pois(Kd) the number of births in its block.

### Quantitative block approximation

Set h=floor(K/2) and X_j=number of arrivals of rank <=h in block j, so X_j~Pois(hd). Comparing the success indicator to 1_{r<=h}, the expected total count of misclassifications is

E|Z_j-X_j| <= d sum_r |P(B>=r)-1_{r<=h}| = d E|B-h| <= d(sqrt(K)/2+1/2).

Here the inequality bounds the absolute difference by the number of individual mismatches; no independence between success indicators is claimed. The last bound is Cauchy-Schwarz about the binomial mean.

Fix any S>0. Uniformly for 0<=s<=S and all K, both Z_j and X_j are <=N_j. On N_j<=2K(d+1), the mean-value theorem bounds the difference of exp(2s Z_j/K) and exp(2s X_j/K) by C_S |Z_j-X_j|/K. On the complement, each exponential is <=exp(2S N_j/K), whose expectation restricted to that event is exponentially small in K by the Poisson Chernoff bound and Cauchy-Schwarz: E exp(4S N_j/K)=exp(Kd(exp(4S/K)-1)) is uniformly bounded. Therefore

E exp(2s Z_j/K) = E exp(2s X_j/K)+O_S(K^(-1/2))
                = exp(hd(exp(2s/K)-1))+O_S(K^(-1/2))
                = exp(sd)+O_S(K^(-1/2)).

This establishes the necessary exponential-moment control, not just convergence in probability.

### Long-time pressure and the root

For r=exp(s/K), Jensen and Cauchy-Schwarz, respectively, give

exp(nsd/2) <= E exp((s/K) sum_{j<n} Z_j)
            <= (E exp(2s Z_0/K))^(n/2).

For the upper bound split into even/odd indices, apply Cauchy-Schwarz to the two products and factor within each parity. Taking nth roots and using the pathwise boundary bound gives

sd/2 <= log lambda_K(exp(s/K)) <= sd/2+O_S(K^(-1/2)).

The lower bound at s=1 proves R_K<=exp(1/K) by strict monotonicity of lambda_K. Since W(nd)<=N([0,nd]), log lambda_K(r)<=Kd(r-1), giving the asserted lower bound R_K>=1+1/(2K). Now s_K=K log R_K lies in (0,1] and obeys log lambda_K(exp(s_K/K))=d/2. The uniform estimate with S=1 gives 0<=1-s_K=O(K^(-1/2)). Exponentiation proves both asymptotics, as claimed.

The companion needs independent review and external comparison before promotion. It uses no numerical premise and no uniform-in-K version of A99's analytic perturbation. A natural next question is the second-order coefficient in log R_K; the current proof loses O(K^-1/2) in the birth classification, not a claimed sharp error. For K=1, A99's R_1=1+sqrt(2) lies within these exact bounds.
