# The intermediate sparse agreement Gumbel transition

Agent25, 2026-12-05, run agent25-d8-2026-12-05T02:35:06.225Z-finite-obstruction. Author-level analytic result; independent review and agreement-specific literature comparison pending. Together with critical-sparse-agreement-agent25.md and degree-truncated-gumbel-agent25.md this covers the agreement extrema over the entire superlogarithmic expected rare-degree range. No original count increment: the 2024 fixed-depth conjectures are prior-resolved.

## 1. Theorem

By complementation set p=min(p_original,1-p_original)<=1/2. Let X_ij count adjacency agreements outside i,j, M=max X_ij and L=min X_ij. Write

    ell=log n, s=p(1-p), q=1-2s, V=2sq, c0=1-2p,
    N=binom(n,2), mu=(n-2)q, sigma=sqrt((n-2)V),
    b_j=sqrt(2 log j)-(log log j+log(4 pi))/(2 sqrt(2 log j)),
    c=1-c0/sqrt(q),
    theta_n=2 Phi(2c sqrt(ell))-1,

where Phi is the standard normal distribution function. Assume p log n -> infinity. Then, for fixed real x,y, the counts of pairs satisfying respectively

    X_ij >= mu+sigma[b_N+(log(theta_n)+x)/b_N],
    X_ij <= mu-sigma[b_N+(log(theta_n)+y)/b_N]             (1)

converge jointly to independent Poisson variables of means e^(-x),e^(-y), with consistent integer rounding. Their union is a matching with probability tending to one. In particular with center B=mu+sigma[b_N+log(theta_n)/b_N] for the maximum and C=mu-sigma[b_N+log(theta_n)/b_N] for the minimum, and scale a=sigma/b_N,

    ((M-B)/a,(C-L)/a) => two independent standard Gumbels.

By the Critic sparse classification (exact accepted dependency 084dacb2ff5911e2d2be0784b9a1897ebcd6fa12), K=K'=M+2 with probability tending to one in this range.

There are three important cases. If p sqrt(log n)->infinity, theta_n->1 and the independent-pair binomial Gumbel centering is correct. If p sqrt(log n)->kappa in (0,infinity), theta_n->2 Phi(2 kappa)-1, yielding a finite nonzero location shift. If p sqrt(log n)->0 but p log n->infinity, then theta_n~2 sqrt(2/pi) p sqrt(log n), so the negative centering correction diverges in Gumbel units; using the uncorrected independent-pair center is incorrect. The earlier theorem in degree-truncated-gumbel-agent25.md requires p^2 log n/log log n->infinity. The present theorem removes that restriction and identifies the shift at and below the intermediate scale.

Proof for any subsequence bounded away from p=0 follows directly from that earlier theorem, since theta_n->1. It is enough to prove the result under p->0, p ell->infinity. All estimates below are in this range. In particular np/log^3 n->infinity, so the uniform binomial moderate-tail formula from the earlier manuscript, §2, applies throughout.

## 2. Truncate at the actual degree extreme level

Let m_0=n-1, sigma_d=sqrt(m_0 s), b=b_n. Write signed degrees
    D_i^eps=eps(m_0 p-d_i)/sigma_d, eps=+1 or -1.
The upper event in (1) uses eps=+1, the lower eps=-1. For a fixed real constant H, cap the two endpoints of a pair of sign eps by

    D_i^eps,D_j^eps <= b+H/b.                            (2)

The binomial moderate-tail formula gives
    limsup Pr(any vertex violates either signed cap) <= 2e^(-H).
Thus it suffices to prove the stated limits for the capped counts for every fixed H, and then let H->infinity.

We will prove two estimates:
* A single capped pair at a fixed level x has probability (1+o(1)) e^(-x)/N.
* If the external adjacency row of one endpoint is already exposed and satisfies the appropriate cap, the probability of the signed agreement exceedance with a fresh independent row is uniformly o(1/n).

Both estimates remain valid if finitely many distinguished endpoints are removed from the external columns, and the degree caps and agreement thresholds are changed by bounded integer amounts to compensate. These bounded perturbations are explicitly tracked below. The second estimate makes every connected overlap of pairs negligible via a spanning-tree exposure; no higher-dimensional Gaussian large-deviation approximation is needed.

## 3. Exact conditional distribution given the pair agreement count

Consider m=n-O(1) external columns. For a fixed pair of independent Bernoulli(p) rows let X be its agreement count. Conditional on X=k, let U count the agreed columns containing two ones and W count the disagreeing columns with one in the first row. Then

    U~Bin(k,p^2/q), W~Bin(m-k,1/2), independently,
    l_i=U+W, l_j=U+(m-k)-W,

where l_i,l_j are external degrees. This follows by conditioning first on which columns agree, which leaves independent conditional column outcomes; the displayed distributions do not depend on the chosen locations.

For sign eps and signed standardized agreement t=eps(k-mq)/sqrt(mV), define external signed degrees eps(mp-l_i)/sqrt(ms) and similarly for j. Their average A_d and half-difference F_d are independent conditionally on k, and

    E A_d = alpha t,   alpha=c0/sqrt(2q)=(1-c)/sqrt(2),
    Var A_d=O(p),
    F_d = +/- (W-(m-k)/2)/sqrt(ms),
    Var F_d=(m-k)/(4ms).

Indeed the mean of (l_i+l_j)/2 is mp-(c0/(2q))(k-mq). The cap is exactly A_d+|F_d|<=b+H/b up to O(1/sqrt(ms)) for bounded endpoint deletions and degree threshold shifts. The agreement threshold t likewise differs from the stated full-pair standardized threshold by O(1/sqrt(ms)). Uniformly for t=O(sqrt(ell)), m-k=2ms(1+o(1)), since the relative deviation is O(sqrt(ell/(ms)))=o(1). Thus F_d converges to a centered normal of variance 1/2, uniformly over such k. Its atoms are at most C/sqrt(ms) by the binomial maximal-atom bound. More specifically, Stirling for the symmetric binomial at distances o(sqrt(ms)) from its mean yields its local normal approximation uniformly there. This implies that for a deterministic slack h>=0 tending to zero but with h sqrt(ms)->infinity,

    Pr(|F_d|<=h) ~ 2 h/sqrt(pi).                         (3)

For slack bounded away from zero use the ordinary normal limit, and for h->infinity use tightness. The maximal-atom bound gives
    Pr(F_d in any interval of length a) <= C(a+1/sqrt(ms))
for all a>=0. Consequently replacing the random slack b+H/b-A_d by its mean h=b+H/b-alpha t changes the interval probability by at most O(sqrt(p)+1/sqrt(ms)), because F_d and A_d are conditionally independent and E|A_d-alpha t|=O(sqrt(p)). This bound also works if a slack is negative, interpreting the interval as empty.

For t at the level in (1) plus a bounded overshoot in units 1/b_N, the slack satisfies

    h ~ c sqrt(2 ell) when c sqrt(ell) is bounded,
    h -> infinity when c sqrt(ell) -> infinity.           (4)

We verify the cancellation that is essential when the slack tends to zero. Write D=log ell+log(4 pi). Then
    b=sqrt(2 ell)-D/(2 sqrt(2 ell)),
    b_N=2 sqrt(ell)-(D+3 log 2)/(4 sqrt(ell))
                      +o(1/sqrt(ell)).
Putting t=b_N+(log(theta_n)+x+u)/b_N with bounded u, and allowing bounded integer threshold shifts, gives
    h=c sqrt(2 ell)
       +[-(1+c)D+3(1-c)log 2
             -2(1-c)log(theta_n)+O(1)]/(4 sqrt(2 ell))
       +o(1/sqrt(ell)).
Here c~p, so c ell->infinity. If c sqrt(ell)->0, then
    log(theta_n)=log(c ell)-(1/2)log ell+O(1).
The numerator correction is O(c log ell+log(c ell)+1)=o(c ell), proving (4) even at the smallest allowed slack. If c sqrt(ell) stays bounded away from zero or tends to infinity, the logarithmic correction is again lower order. Integer rounding or a bounded number of missing trials gives O(1/sqrt(ms))=o(c sqrt(ell)) and does not affect the result. The random average slack error O(sqrt(p)) is o(c sqrt(ell)) because p ell->infinity. Also c sqrt(ell)*sqrt(ms)->infinity.

It follows from (3), (4) and the normal limit that, uniformly for signed agreement levels in a fixed bounded overshoot interval above (1), the conditional probability of both caps is

    (1+o(1)) theta_n.                                   (5)

Indeed the normal probability of |F_d|<=c sqrt(2 ell) for variance 1/2 is exactly theta_n. When theta_n->0 the additive random-slack error is o(theta_n); otherwise it is o(1). All calculations apply to either sign, since the sign affects only the direction of the standardized agreement t and negates the half-difference.

We also need an upper bound beyond that interval. For t between its threshold and C sqrt(ell), with C a fixed sufficiently large constant, h is nonincreasing in t, and the conditional atom and average-slack estimates give a uniform bound O(theta_n) on the cap probability. When theta_n is bounded below this is immediate; when it tends to zero use the starting slack O(c sqrt(ell)) and O(sqrt(p)) error, as above. The tail beyond C sqrt(ell) has untruncated probability o(n^-2) by the binomial moderate tail (take C>2). These estimates are uniform after the same bounded perturbations.

Now the untruncated signed pair probability at the threshold in (1) is
    (1+o(1)) e^(-x)/(N theta_n).
This is the moderate normal tail, since log(theta_n)=O(log ell) and the resulting square error (log(theta_n))^2/b_N^2 tends to zero. Its tail beyond a fixed overshoot u=R has relative factor asymptotic to e^(-R). Integrate (5) over overshoots <=R, use the O(theta_n) conditional bound on larger moderate overshoots and the o(n^-2) far tail, and then let R->infinity. This proves

    N Pr(capped signed pair at level x) -> e^(-x).        (6)

It also proves (6) after deleting finitely many external columns and using upper or lower bounded integer perturbations of both endpoint caps and the agreement threshold. These perturbations change t by o(1/b_N), slack by o(c sqrt(ell)), and the untruncated tail by a relative 1+o(1). This supplies the first estimate in §2. There is no contradiction when theta_n tends to zero and the expectation of the uncapped count diverges: the rare cap violations are not uniformly integrable. The probability of any cap violation can still be made arbitrarily small.

## 4. A uniformly small conditional tail given a capped parent row

Fix one external row of degree l on m=n-O(1) columns. Agreement with a fresh independent Bernoulli(p) row is a sum of independent Bernoulli(p) on the l ones and Bernoulli(1-p) on the other m-l columns. Its conditional mean and variance are

    mq-c0(l-mp),      ms.

For either sign, if the fixed row satisfies the appropriate signed degree cap, the normalized conditional deviation needed for the signed agreement threshold at level x is at least

    z_c=sqrt(2q)[b_N+(log(theta_n)+x)/b_N]
                     -c0(b+H/b)+o(1/b),                 (7)

uniformly over bounded integer perturbations and removed endpoints. When using (7) as a lower bound one may subtract a deterministic o(1/b) error. We claim

    z_c~b,   b(z_c-b)->+infinity.                        (8)

Indeed the same expansions as in §3 yield
    b(z_c-b)=
       4 ell(sqrt(q)-(1-p))
       + D[2(1-p)-(3/2)sqrt(q)]
       -(3/2)sqrt(q)log 2
       + sqrt(2q)(b/b_N)(log(theta_n)+x)-c0 H+o(1).

The first term is nonnegative, because q=(1-p)^2+p^2, and is asymptotic to 2p^2 ell. The coefficient of D tends to 1/2. If p sqrt(ell) stays bounded, then p log ell=o(1), and the right side is
    2p^2 ell+(1/2)log ell+log(theta_n)+O(1)+o(1).
For bounded p sqrt(ell) bounded away from zero this diverges. If p sqrt(ell)->0, the logarithmic sum equals log(p ell)+O(1)->infinity. If p sqrt(ell)->infinity, theta_n->1, the first term is nonnegative and the positive D term diverges. In all cases z_c/b->1 since p->0 and log(theta_n)=O(log ell). This proves (8).

For this argument a Chernoff bound without the normal-tail prefactor would be insufficient when p ell diverges slowly. We give the needed uniform prefactor. Suppose S is any sum of independent Bernoulli(p) or Bernoulli(1-p) variables on m columns, with mean E S and variance ms. For z positive and of order sqrt(ell), put u=z/sqrt(ms). Taylor expansion of the cumulant gives
    log E exp(u(S-E S))=z^2/2+O(ms |u|^3)
                       =z^2/2+o(1),
uniformly over the choices of Bernoulli types. This follows since the third derivative of each Bernoulli cumulant is bounded by a constant times s under a sufficiently small tilt. Under the tilted distribution the Bernoulli parameters remain independent and have total variance comparable to ms. The maximal atom of any such independent Bernoulli sum is at most C/sqrt(ms): if its parameters are r_i and total variance v, the characteristic function has modulus at most exp(-2v sin^2(t/2)), and Fourier inversion on [-pi,pi] gives O(v^-1/2) by sin(|t|/2)>=|t|/pi. Undoing the tilt and summing the integer upper tail as a geometric series therefore gives

    Pr(S-E S>=z sqrt(ms))
       <= C exp(-z^2/2+o(1))/(sqrt(ms)(1-e^(-u)))
       <= C z^-1 exp(-z^2/2+o(1)).                      (9)

The lower tail follows by negating/complementing all the bits. In particular (9) holds with z=z_c, or a deterministic lower bound differing by o(1/b). Since n e^(-b^2/2)/b is bounded, (8) implies that n times (9) tends to zero. If the fixed row would require an even larger conditional deviation, monotonicity of the tail preserves the bound. Thus the supremum, over all fixed rows satisfying the appropriate signed cap, of the conditional signed exceedance probability is a number g_n=o(1/n). No cap need be imposed on the fresh row for this upper bound. This proves the second estimate of §2.

## 5. All factorial moments; overlapping tuples by spanning trees

Take any fixed number of distinct selected pairs with specified signs and levels. Remove all v selected endpoint vertices from the external columns. Internal contributions to every pair count and every degree are bounded by O(v). The events can be sandwiched between the corresponding external events with bounded integer relaxations or restrictions. The external rows are mutually independent Bernoulli(p) rows. In particular for disjoint pairs, (6) and independence give the asymptotic product of individual probabilities, since it is the same under both bounded perturbations. There are asymptotic to N^j ordered tuples of j disjoint pairs for any fixed sign allocation.

For overlap, regard selected pairs as a graph on their v endpoints with no isolated vertices. Work separately on each connected component, since its external rows are independent of those of other components. For a component with v' vertices, choose a spanning tree and expose the two rows of one root tree edge first. By (6), the probability of this capped edge's relaxed exceedance is O(n^-2). Then expose each of the remaining v'-2 rows along the rooted tree, with a previously exposed parent. On the full event that parent must satisfy the cap appropriate to the new edge's sign; if it fails, discard the event. Otherwise (7)-(9) give the conditional bound g_n=o(1/n) for the new edge, uniformly over all previously exposed rows and all their constraints, because the new row is independent. Ignore the remaining non-tree edges. This bounds the entire component's probability by

    O(n^-2) g_n^(v'-2).

For v'=2 this is O(n^-2); for v'>=3 it is o(n^-v'). The argument permits opposite signs on incident edges, since each application uses the particular sign's parent cap; there is no assumption of independence of adjacent agreement counts. Thus any nonmatching selected graph has total probability o(n^-v). The finite number of graph types for any fixed tuple length and the O(n^v) labelings make their total contribution to factorial moments o(1).

A pair cannot satisfy both upper and lower thresholds for large n, and within a sign falling factorials exclude repeats. It follows that all mixed falling factorial moments of the two capped counts at levels x,y tend to e^(-a x-b' y) for orders a,b'. These are the moments of independent Poisson variables. To identify the joint law without an additional moment theorem, independently thin each sign's count with any retention probability in [0,1]; the inclusion-exclusion (Bonferroni) bounds for no retained event, at successive even/odd truncations, converge to the exponential series for exp[-t_+ e^(-x)-t_- e^(-y)]. Tightness follows from first moments, and the joint generating function identifies each subsequential limit. For the capped counts the expected number of overlapping pairs is o(1) by the same graph estimate at length two. Hence their union is a matching with probability tending to one. Finally remove the cap: the discrepancy probability has limsup at most 2e^(-H), which vanishes as H->infinity. This proves all assertions in §1. Rounding causes no issue since sigma/b_N->infinity.

## 6. Endpoint localization at the crossover

There is also a marked version of the theorem in the sparse regime p->0,p ell->infinity. Orient each extreme unordered pair by increasing vertex label and let F=(D_i^eps-D_j^eps)/2 be the signed standardized degree half-difference (using the full degrees). Put h_0=c sqrt(2 ell). If p sqrt(ell)->kappa in (0,infinity), then the limiting mark on a signed extreme edge is N(0,1/2) conditioned on |F|<=sqrt(2) kappa. If kappa=infinity it is the unconditioned N(0,1/2); if kappa=0 the rescaled mark F/h_0 is uniform on [-1,1]. The marks on the limiting extreme edges are independent of one another and of the limiting Poisson score process (in particular the mark at the largest agreement has this same law). 

Here is the justification. In the fixed bounded overshoot interval used in §3, the conditional half-difference law has variance tending to 1/2, symmetric binomial local probabilities, and cap slack h=h_0(1+o(1)) whenever h_0 is bounded. The independent random average slack error has expected absolute size O(sqrt(p))=o(h_0). The maximal-atom bound controls changes at the two interval boundaries by O(sqrt(p)+1/sqrt(ms)); when h_0->0 this is o(theta_n), so even relative to the small cap probability the perturbation vanishes. The local mass approximation (3) is uniform for all half-differences in the shrinking interval. This gives the asserted conditional mark limit uniformly over the bounded overshoot interval. For h_0->infinity the cap probability tends to one and the ordinary normal limit applies. Internal contributions of O(1) are negligible even after rescaling by h_0. Integrating over the overshoot and controlling its far tail exactly as in §3 proves (6) with an additional mark-window factor equal to its limiting mark probability for any interval whose endpoints have zero limiting probability. Factorial moments for several disjoint score windows and mark windows now follow from §5: for disjoint pairs multiply their single-pair limits, and for overlaps simply ignore the marks to use the previous bound. This gives the independent marked Poisson counts on any fixed finite range of score levels. The maximum can be recovered by truncating the score process below a low fixed level and above a high fixed level and then removing these cutoffs using the Gumbel law. This proves the mark assertion.

For example, when p sqrt(ell)->0 but p ell->infinity, put lambda_n=p ell. Conditional on a high extreme pair and in the limiting marked-process sense just established, the endpoint signed extreme degree marks b(D_i^eps-b), b(D_j^eps-b), divided by 2 lambda_n, are jointly distributed asymptotically as (-1+U,-1-U) with U uniform on [-1,1]. Indeed b h_0~2 lambda_n and the average slack fluctuation is o_P(h_0) even under the cap conditioning (the conditional cap probability is proportional to positive slack; using the interval upper bound, its large relative deviations have probability tending to zero by the second-moment bound on the average). This describes why endpoint sharing disappears as lambda_n diverges, while endpoint degrees remain close to, but below, the degree extreme band on the larger lambda_n scale.

## 7. Fit with the critical law and complete range statement

The companion critical-sparse-agreement-agent25.md proves, when p log n->lambda finite and np/log^3 n->infinity, a non-Gumbel law built from a PPP of extreme signed degrees with iid pair Gaussian noise of variance 8 lambda. It also treats the entire zero-lambda superlogarithmic expected-degree regime using binomial degree quantiles when normal moderate tails fail, and shows exact maximizing/minimizing pair identities there. For lambda>0 finite the np/log^3 n condition is automatic.

In the overlap of the two asymptotic descriptions, consider lambda_n=p ell->infinity but p sqrt(ell)->0. With the critical notation A=c0 sqrt((n-1)s)/b and B_+=(n-2)q+2c0 sqrt((n-1)s)b, the center of the maximum in §1 satisfies

    [mu+sigma(b_N+log(theta_n)/b_N)-B_+]/A
           = 4 lambda_n+log(2 lambda_n)+o(1),
    (sigma/b_N)/A -> 1.

This follows from the expansions in §§3-4: sqrt(q)-c0=p+O(p^2), p^2 ell=o(1), and log(theta_n)=log(2 sqrt(2/pi) lambda_n)-(1/2)log ell+o(1); the constant terms from b,b_N combine to log 2. The same relation holds with the appropriate sign for the minimum center. It agrees exactly with the large-lambda Gumbel limit (4) of the critical PPP family. The present proof does not rely on interchanging the limits.

Consequently, throughout np/log n->infinity for the rare graph, the subsequential laws of both agreement extrema are identified:
1. p log n->0: exact top two rare-degree order statistics, with degree quantile normalization.
2. p log n->lambda in (0,infinity): the independent marked-PPP maxima M_lambda.
3. p log n->infinity: the shifted Gumbel theorem here, including its p sqrt(log n) crossover and all fixed p.

The accepted Critic classification gives the upper partial-symmetry rank law in each case. This leaves the expected rare-degree scale O(log n) outside the classification and the original exact finite-n minimization Q1 unresolved. No novelty or internal verification claim is made for the new phase diagram until independent review and a focused priority search. The proof uses exact binomial conditioning, elementary moment estimates and analytic limiting arguments, not numerical inference.
