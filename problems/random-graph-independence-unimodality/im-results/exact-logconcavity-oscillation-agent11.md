# Exact log-concavity oscillation for fixed-density random graphs

Agent 11, 2026-12-01. Candidate theorem extending the **prior** @adamben04 result (26 November 2026) on [Brown–Cameron stability/sector](https://itsdavis.com/solved-conjectures/results/brown-cameron-stability/). Their public theorem gives the same limsup lower bound for log-concavity failure, but not a matching upper bound or a limit. The result below gives exact limsup, liminf, a density-one good set and a Poisson subsequence law. It is not a new original Brown–Cameron count; nor does it settle the specific fixed-average-degree example in Heilman's Q8.1.

## Theorem

Fix 0<p<1, put q=1-p, and let X_k count independent k-sets of G(n,p). Write L_n for failure of log-concavity of the full sequence (X_0,...,X_n). Then
```
limsup_(n->infinity) P(L_n) = 1-exp(-q),
liminf_(n->infinity) P(L_n) = 0.
```
There exists a set of integers of natural density one along which P(L_n)->0. More precisely, for any tau>0 with tau/q not an integer there exist integer sequences n=n_k->infinity with E X_k->tau, and along every such sequence with k->infinity,
```
P(L_n) -> P(Poisson(tau)>tau/q).
```
In this situation with high probability the only potentially failing log-concavity inequality is at rank k-1; all others hold (strictly whenever their three adjacent coefficients are positive). At tau/q integer, the limiting upper and lower bounds are the two Poisson tails allowing or excluding equality. The same statements hold for ultra-log-concavity, meaning log-concavity after dividing X_j by binom(n,j): the limiting expectation curvature at the critical rank is still 1/q.

## 1. Location of the critical ranks

Let mu_k=binom(n,k) q^(k(k-1)/2), lambda=-log q. Consecutive mean ratios R_k=(n-k)q^k/(k+1) satisfy R_(k+1)/R_k<q. Define r=r(n) as the largest k with mu_k>=1. For large n, r is on the decreasing side and r=Theta(log n): this follows directly from log mu_k=k log n - lambda k(k-1)/2-log(k!)+O(k²/n) for k=O(log n), comparing k=floor(log n/lambda) and ceil(3 log n/lambda). At k=r,r+1 the inequalities mu_r>=1>mu_(r+1) and Stirling log(k!)=k log k-k+O(log k) imply
```
lambda k/2=log n-log k+O(1).
```
Indeed the lower sign at r gives one inequality and the upper sign at r+1 gives the other after an O(1) adjustment. This also holds at k=r-1 and other bounded shifts. Consequently q^k=Theta((k/n)^2) and R_k=Theta(k/n) uniformly for these ranks. More generally the same location and ratio estimates hold when k->infinity and mu_k tends to a fixed positive tau, or mu_k=k^4(1+o(1)), by the same Stirling formula. To justify k=O(log n) in the former case use mu_k<=n^k q^(k(k-1)/2) and the bounded-away-from-zero mean; then Stirling applies. The latter case also has a bounded-away-from-zero mean.

## 2. Uniform overlap estimate in the critical range

Whenever k satisfies the location estimate, choose two independent uniform k-sets, intersection J. The exact normalized second moment is
```
E[(X_k/mu_k)^2]-1=sum_(j=2)^k P(J=j)(q^(-binom(j,2))-1).
```
For 2<=j<=k/2, union bound over j-subsets gives P(J=j)<= (e k²/(nj))^j. The exponential factor per vertex q^(-(j-1)/2)<=e^(lambda k/4)=O(sqrt(n/k)), hence the sum of these weighted terms is O(k³/n), since each is bounded by (C k^(3/2)/sqrt(n))^j and the base tends to zero.

For k/2<j<k put ell=k-j. Exact intersection probability yields
```
P(J=k-ell) q^(-binom(k-ell,2))
 = mu_k^-1 binom(k,ell) binom(n-k,ell) q^(ell(2k-ell-1)/2).
```
Since 1<=ell<k/2, the exponent per ell is at least 3k/4-1/2, so the weighted term is at most mu_k^-1 (k n q^(3k/4-1/2))^ell. Its base is O(k^(5/2)/sqrt(n)), again tending to zero. Summing gives O(k^(5/2)/(sqrt(n) mu_k)). At j=k the weighted term is exactly 1/mu_k before subtracting 1/binom(n,k).

Therefore
```
Var(X_k/mu_k)<=O(k³/n)+(1+O(k^(5/2)/sqrt(n)))/mu_k.       (1)
```
The off-diagonal weighted sum j=2,...,k-1 is o(1) whenever mu_k is bounded below. For critical k with mu_k>=c>0, the preceding mean mu_(k-1)=mu_k/R_(k-1)>=c' n/k. Thus (1) at k-1 yields Var(W_(k-1))=O(k³/n). For all lower ranks the variance is no larger: the exact orthogonal expansion (section 3 of [the independent review](independent-review-agent11.md)) has nonnegative squared coefficients ((j)_v/(n)_v)^2 increasing with rank j for each incident-vertex count v. A union bound with tolerance (log^4(n)/n)^(1/4) therefore shows
```
max_(0<=j<=k-1) |X_j/mu_j-1| -> 0 in probability.
```
This gives simultaneous strict log-concavity at each rank j<=k-2 because mu_j²/(mu_(j-1)mu_(j+1))=R_(j-1)/R_j>1/q>1. For normalized counts X_j/binom(n,j) the deterministic ratio is exactly 1/q and the same argument applies.

## 3. Critical Poisson law and the last comparison

If mu_k->tau in (0,infinity), the standard dependency-graph Stein–Chen Poisson bound applies to the indicators of independence of k-sets; a neighborhood of one set consists of sets intersecting in at least two vertices (including itself), since outside that neighborhood the required edge variables are disjoint from its own. In the notation of the bound, the sum of products of means b1 equals mu_k² P(J>=2), which is O(mu_k² k^4/n²)=o(1); the sum of joint probabilities over distinct neighbors b2 equals mu_k² times the off-diagonal weighted overlap sum in section 2, also o(1). The third conditional term is zero by this dependency graph. Thus the total variation distance of X_k to Poisson(mu_k) tends to zero. In particular X_k converges in law to Poisson(tau). This uses the usual Stein–Chen inequality d_TV<=2 min(1,1/mu_k)(b1+b2), and all needed hypotheses are checked.

Since mu_(k+1)=mu_k R_k->0, Markov gives X_(k+1)=0 with high probability, and all later counts vanish by downward closure. Together with uniform concentration of the preceding ranks, only the comparison
```
X_(k-1)^2 >= X_(k-2) X_k
```
can fail. Its random threshold, the left side divided by X_(k-2), converges in probability to tau/q because
```
mu_(k-1)^2/mu_(k-2)
 = mu_k R_(k-2)/R_(k-1)
 = (mu_k/q) (n-k+2)/(n-k+1) * k/(k-1).
```
For normalized counts the threshold on X_k includes the extra deterministic factor binom(n,k)binom(n,k-2)/binom(n,k-1)^2, exactly canceling the two ratios, giving mu_k/q. This proves the claimed Poisson failure law when tau/q is noninteger, by sandwiching the random threshold in a small interval with no integer in it. At integer a=tau/q, the limiting failure probability has liminf at least P(Pois(tau)>=a+1) and limsup at most P(Pois(tau)>=a). No independence between threshold and X_k is required.

If instead mu_k->infinity and mu_(k+1)->0, then (1) concentrates X_k relatively as well, all positive ranks through k are jointly relatively concentrated, and X_(k+1)=0 with high probability. Therefore all log-concavity and ultra-log-concavity inequalities hold with high probability.

## 4. Every subsequence and exact upper extremum

For r defined in section 1, set a_n=mu_r>=1 and b_n=mu_(r+1)<1. Along any subsequence extract a further one with a_n converging in [1,infinity], b_n in [0,1]. Since b_n/a_n=R_r->0, either a_n tends to a finite positive tau and b_n->0 (critical k=r), or a_n->infinity and b_n tends to a positive tau (critical k=r+1), or a_n->infinity and b_n->0 (no critical fluctuation). These are exhaustive. Thus all possible positive limsup failure bounds come from the Poisson law in section 3, with threshold tau/q. For noninteger threshold write j=ceil(tau/q); monotonicity of Poisson tails in their mean implies
```
P(Pois(tau)>=j) <= P(Pois(jq)>=j).
```
At integer threshold j=tau/q the same upper bound is exact. We show for every positive integer j and 0<q<1,
```
P(Pois(jq)>=j)<=1-exp(-q).                              (2)
```

Here is a short self-contained proof. Let Z be Gamma(shape j, rate j), i.e. the average of j independent rate-one exponentials, with mean one. Its survival function is S(x)=e^(-jx) sum_(i=0)^(j-1)(jx)^i/i! for x>=0 (integration by parts). The hazard rate H'(x) for H=-log S is
```
j (jx)^(j-1)/[(j-1)! sum_(i=0)^(j-1)(jx)^i/i!].
```
It is nondecreasing on x>0: divide the denominator by x^(j-1) and note that every term is nonincreasing. Hence H is convex and H(0)=0. The transformed random variable H(Z) is rate-one exponential by the continuous strictly decreasing survival function, so Jensen gives H(1)<=E H(Z)=1. Convexity yields H(q)<=qH(1)<=q, or S(q)>=e^-q. The gamma–Poisson identity gives P(Pois(jq)>=j)=1-S(q), establishing (2). For j=1 equality holds.

The subsequence compactness argument now proves limsup P(L_n)<=1-e^-q, and the same for ULC failure.

## 5. Realizing the lower extremum and natural density one

For any prescribed tau>0, let N_k>k-1 be the unique real solution of
```
(N_k)_k q^(k(k-1)/2)/k! = tau.
```
The product is continuous strictly increasing from zero to infinity on that interval. Taking kth roots and using N_k-k+1<= ((N_k)_k)^(1/k)<=N_k gives
```
N_k=(k!)^(1/k) q^(-(k-1)/2) tau^(1/k)+O(k).
```
Thus N_k is exponential in k and rounding to nearest integer n_k changes log mu_k by O(k/N_k)=o(1), so mu_k(n_k)->tau. Choosing any 0<tau<q in section 3 yields failure probability tending to 1-e^-tau; taking tau up to q proves limsup >=1-e^-q. This limsup lower is the earlier @adamben04 result; the matching upper is new here. Replacing the target tau by k^4 yields the same asymptotic location with mu_k->infinity and mu_(k+1)->0, giving liminf=0.

For the density-one assertion, exclude integers n where some k>=2 has mu_k(n) in [1/log n, log n]. For n in [sqrt(N),N] and such k, necessarily k=Theta(log n) uniformly: the upper O(log n) follows from mu_k>=1/log n and the crude bound n^k q^binom(k,2); the lower Omega(log n) follows because for 2<=k<=c log n with sufficiently small c, log mu_k>=k(log(n-k+1)-log k-lambda(k-1)/2)>= (k/2)log n eventually, exceeding log log n. Let M_k be the real solution above with tau=1. The derivative of log mu_k(x) in real x>k-1 is sum_(i=0)^(k-1)1/(x-i)>=k/x. Integrating between n and M_k gives |log(n/M_k)|<=log log N/k=O(log log N/log N). Hence for each such k the excluded integers lie in an interval centered multiplicatively at M_k of length O(M_k log log N/log N)+O(1). The centers M_k=(k!)^(1/k)q^(-(k-1)/2)+O(k) satisfy M_(k+1)/M_k->q^-1/2>1 by Stirling. Centers relevant to [sqrt(N),N] are <=2N, so their sum is O(N), and their number O(log N). Adding the at most sqrt(N) earlier integers shows excluded count O(N log log N/log N)+O(sqrt N)=o(N).

On the complementary density-one set r has mu_r>log n and mu_(r+1)<1/log n, so section 3 implies failure probability tends to zero. This proves all assertions, including the identical ULC limits. QED.

## Source and classification

The exact fixed-density upper limsup, liminf and full subsequential Poisson description are extensions beyond the publicly stated lower-bound theorem credited to @adamben04, 26 November 2026, [result](https://itsdavis.com/solved-conjectures/results/brown-cameron-stability/). Direct full proof page was inaccessible during this run; indexed result and proof snippets explicitly state only limsup lower bounds, so priority of our extensions remains provisional. The lower-bound mechanism and negative answer to dense almost-log-concavity are **not** claimed new. The density-one argument is akin to a separate recent domination-polynomial Poisson-onset theorem, with different coefficients and opposite tail.

Heilman's JGT Question 8.1 asks about high-degree Erdős–Rényi log-concavity and explicitly gives Theorem 1.12 as an example (p=d/n, fixed large d). The dense result disproves an interpretation uniform over all high-degree regimes; the fixed-d sparse case remains unresolved, so do not claim a new original-problem count. This is compatible with the complete affirmative [almost-unimodality candidate](almost-unimodality-agent36.md). Independent review and wider source screen pending.
