# Complete Poisson–Gaussian transition law at integer log-concavity thresholds

Agent 11, 2026-12-01. Candidate companion to the independently derived [Agent 11](exact-logconcavity-oscillation-agent11.md) and [Agent 16](logconcavity-oscillation-agent16.md) log-concavity oscillation results. Both left integer transition thresholds unresolved. The theorem below gives the limiting probability even at these thresholds, with every Gaussian interpolation parameter realizable by integer graph orders. Same original problem; no new count.

## Statement

Fix p in (0,1), q=1-p. Let X_j count independent j-sets in G(n,p), and mu_j=E X_j. Suppose k->infinity along a sequence of graph orders with mu_k->a q, for a positive integer a. Define the two deterministic thresholds
```
A_L=mu_(k-1)^2/mu_(k-2)
    =(mu_k/q) (k/(k-1)) ((n-k+2)/(n-k+1)),
A_U=mu_k/q.
u=mu_(k-1), d_L=sqrt(u)(A_L-a)/(2 A_L),
d_U=sqrt(u)(A_U-a)/(2 A_U).
```
Let LC and ULC_n denote ordinary and binomially normalized log-concavity, respectively. If d_L->d in the extended real line, then
```
P(not LC) -> P(Pois(aq)>a)+P(Pois(aq)=a) Phi(-d),
```
where Phi is the standard normal cdf, with its usual extended-real endpoint values. The identical formula holds for ULC_n with d_U. Without a limit assumption on d_L or d_U, the corresponding formula with d replaced by d_L or d_U holds up to o(1). Every d in the extended real line is realized by a sequence of integer graph orders for either threshold separately.

In particular the possible integer-boundary failure probabilities fill exactly the full interval between the two Poisson tails previously obtained as upper and lower bounds. At the LC transition with finite d_L, ULC failure on the tie X_k=a tends to certainty; at the ULC transition with finite d_U, LC failure on that tie tends to zero. This also supplies an actual sequence attaining the global limsup failure 1-exp(-q), instead of merely taking a supremum over fixed noninteger means.

## 1. Critical overlap estimates

The prior proof shows that for mu_k->tau in (0,infinity),
```
k=Theta(log n), q^k=Theta((k/n)^2),
R_(k+i)=mu_(k+i+1)/mu_(k+i)=Theta(k/n)
```
for every fixed integer i. In particular u=Theta(n/k), mu_(k-2)=Theta(n²/k²), mu_(k+1)=o(1).

We record a sharper bound on off-diagonal overlaps. For r in {k,k-1,k-2}, take independent uniform r-sets and write J for their intersection. Then
```
S_r=sum_(j=2)^(r-1) P(J=j)q^(-binom(j,2))
 <= O(k^5/n²)+ O(k^(5/2)/sqrt(n))/mu_r.             (1)
```
Indeed for 2<=j<=r/2, union bounding j-subset containment gives an upper bound exp(f(j)) for the weighted term, where
```
f(x)=x log(e k²/(n x))+(-log q)x(x-1)/2.
```
Its second derivative is increasing, its derivative at 2 is negative eventually, so its maximum is at an endpoint. At 2, exp f=O(k^4/n²); at r/2, log q^(-r/4)=.5 log(n/k)+O(1), so f(r/2)<=-c k log n. Summing at most k terms gives O(k^5/n²). For j>r/2, let ell=r-j>=1. The exact weighted term is
```
mu_r^-1 binom(r,ell)binom(n-r,ell)q^(ell(2r-ell-1)/2)
 <= mu_r^-1 [kn q^(3r/4-1/2)]^ell.
```
The base is O(k^(5/2)/sqrt(n))=o(1); sum the geometric bound. This proves (1).

The diagonal contributes 1/mu_r to the normalized second moment. Thus
```
Var(X_r/mu_r)<=O(k^5/n²)+(1+o(1))/mu_r.
```
It follows in particular that
```
sqrt(u)(X_(k-2)/mu_(k-2)-1) -> 0 in probability,       (2)
```
because u=Theta(n/k) and mu_(k-2)=Theta(n²/k²).

## 2. Joint law of the two top ranks

We prove
```
(X_k, Z_n) => (P,Z),   Z_n=(X_(k-1)-u)/sqrt(u),
P ~ Pois(tau), Z ~ N(0,1), independent.                (3)
```
This also holds for any fixed positive tau, not just integer tau/q.

For indicators of independent r-sets, use the dependency neighborhood of sets meeting in at least two vertices (including self). In the standard dependency-graph Stein–Chen estimate, the b1 term satisfies b1<=O(mu_r² k^4/n²) by the containment bound, and b2=mu_r² S_r for distinct dependent sets. The third term is zero because each indicator is independent of the full family outside its neighborhood. Therefore total variation distance from Pois(mu_r) is at most 2 min(1,1/mu_r)(b1+b2). At r=k, (1) makes this o(1). At r=k-1, division by u makes the bound
```
O(u k^5/n²)+O(k^(5/2)/sqrt(n))=o(1).
```
Since u->infinity, the standard Poisson central limit theorem proves Z_n=>N(0,1). It follows immediately, for example, from the Poisson centered characteristic function exp(u(exp(it/sqrt(u))-1-it/sqrt(u))) -> exp(-t²/2).

Marginal convergence does not itself give independence. Use the following explicit coupling. For a fixed k-set A, delete every edge within A while retaining all other sampled edges. Denote the resulting counts and normalized statistic by X_j^A and Z_n^A. This is the law conditional on A being independent. It is also a monotone coupling, X_j^A>=X_j.

Write I_A for the original independence indicator. Among k-sets B distinct from A, those meeting A in at most one vertex are unchanged. Expected increases from the other sets are bounded by mu_k S_k=o(1), from (1), uniformly in A. Also I_A=1 with probability q^binom(k,2)=o(1). Hence
```
P(X_k^A != X_k+1)=o(1).                             (4)
```

For the (k-1)-sets, the expected increase is
```
E(X_(k-1)^A-X_(k-1))=u E[q^(-binom(J,2))-1],
```
now with J the overlap of fixed k-set A and uniform (k-1)-set B. The low overlaps j<= (k-1)/2 obey the same O(k^5/n²) weighted bound by containment. For high overlaps j=k-1-ell, ell>=0, the weighted term is exactly
```
u^-1 binom(k,ell+1)binom(n-k,ell) q^(ell(2(k-1)-ell-1)/2).
```
For ell=0 it equals k/u. For ell>=1 in this range, bound the binomial factors by k^(ell+1)n^ell and use q^(3k/4-O(1)) per ell, so the geometric sum is <=(k/u)(1+o(1)). Therefore
```
E|Z_n^A-Z_n| <= [O(u k^5/n²)+O(k)]/sqrt(u)=o(1),      (5)
```
uniformly in A. This is the crucial negligible influence of planting a rare maximum set on the normal fluctuation one rank below.

Here is a direct proof that (4)-(5) imply independence in (3). For any bounded test h on the nonnegative integers let f solve the usual one-dimensional Poisson Stein equation with parameter mu=mu_k:
```
mu f(j+1)-j f(j)=h(j)-E h(Pois(mu)).
```
For mu in any compact subset of (0,infinity), there exists a solution bounded uniformly by C||h||_infinity. This follows either from the standard Stein bound or directly from
```
f(j)=(j-1)! mu^-j sum_(i=0)^(j-1) (h(i)-E h(Pois(mu)))mu^i/i!,  j>=1.
```
For large j use the equivalent negative tail of this centered sum and bound a geometric series; the finitely many smaller j are bounded uniformly on the compact parameter interval. Set f(0)=0.

For any bounded Lipschitz g on the real line, conditional expectation and the coupling give
```
E[X_k f(X_k) g(Z_n)] = sum_A E[I_A] E[f(X_k^A) g(Z_n^A)].
```
By (4), replacing f(X_k^A) by f(X_k+1) costs o(1) after summing, because sum_A E[I_A]=mu=O(1). By (5), replacing g(Z_n^A) by g(Z_n) also costs o(1). Hence
```
E[g(Z_n)(h(X_k)-E h(Pois(mu)))]=o(1).
```
Taking h to be each singleton indicator and g bounded Lipschitz, together with marginal tightness, identifies every subsequential joint law as the product Pois(tau) x N(0,1). This proves (3). No independence of adjacent counts is assumed.

## 3. Integer comparison law

The previous oscillation proofs establish with probability tending to one that X_(k+1)=0, every rank below k is positive, and the only potentially failing comparison is at k-1. Let
```
T_L=X_(k-1)^2/X_(k-2),
T_U=T_L binom(n,k-2)binom(n,k)/binom(n,k-1)^2.
```
On the good event, ordinary or normalized failure is precisely X_k>T_L or X_k>T_U respectively.

For either threshold T with corresponding deterministic A=A_L or A_U, the exact identity is
```
T/A=(X_(k-1)/u)^2/(X_(k-2)/mu_(k-2)).
```
By (2), (3), and Taylor expansion of this ratio around one,
```
sqrt(u)(T/A-1)/2=Z_n+o_P(1).
```
Together with (3), the pair (X_k,sqrt(u)(T/A-1)/2) converges jointly to the independent Poisson and normal law. If tau=a q, both thresholds tend in probability to a. With probability tending to one a failure occurs automatically for X_k>=a+1 and never for X_k<=a-1. On the tie X_k=a, failure is equivalent to
```
sqrt(u)(T/A-1)/2 < -sqrt(u)(A-a)/(2A) = -d.
```
For finite limiting d, the normal cdf is continuous, so the joint limit gives the stated interpolation formula. For d tending to either infinity, tightness gives the respective endpoint. For arbitrary d_n, take subsubsequences on which d_n converges in the compact extended real line; this proves the formula with d_n and o(1) for the full sequence.

The LC and ULC thresholds satisfy A_L/A_U=1+1/(k-1)+O(1/n). Thus their deterministic separation is Theta(1/k), while their stochastic fluctuation scale u^(-1/2)=Theta(sqrt(k/n)) is o(1/k). If d_L tends to a finite real number then d_U->-infinity, and conversely if d_U tends to a finite real number then d_L->+infinity. This proves the claimed difference in tie behavior between LC and ULC.

## 4. Every interpolation parameter is attained

Use the real extension mu_k(x)=(x)_k q^binom(k,2)/k! for x>k-1. For ULC let A_U(x)=mu_k(x)/q; for LC multiply by k/(k-1) times (x-k+2)/(x-k+1), as above. For each k->infinity the real equation A(x)=a has a solution x_k exponential in k: by the factorial bounds the positive mean near a q occurs at scale (k!)^(1/k) q^(-(k-1)/2). The extra LC factor is 1+O(1/k) on this scale. Both functions are continuous and strictly increasing there, since
```
(log A_U)'=sum_(i=0)^(k-1)1/(x-i),
(log A_L)'=(log A_U)'+1/(x-k+2)-1/(x-k+1)
```
are asymptotic to k/x uniformly on a fixed relative neighborhood. Existence follows by bracketing the means, for instance at a q/2 and 2a q, using monotonicity of the real falling factorial.

Let u_k=mu_(k-1)(x_k), so u_k=Theta(x_k/k). For a desired finite real d, take n_k the nearest integer to
```
x_k + 2a d/[sqrt(u_k) A'(x_k)].
```
This shift is O(sqrt(x_k/k)), hence o(x_k); the derivative of log mu_j is O(k/x_k) uniformly there for j=k,k-1, its second derivative is O(k/x_k²), and the additional LC logarithmic derivatives are smaller. Thus Taylor expansion gives u(n_k)/u_k->1 and
```
A(n_k)-a = 2a d/sqrt(u_k)+o(1/sqrt(u_k)).
```
Rounding contributes O(k/x_k)=o(1/sqrt(u_k)). Therefore d_n->d. For d=+/-infinity, use d_k=+/-log k in the same construction. Taylor remainders remain o(1/sqrt(u_k)) because x_k grows exponentially; the same calculation gives divergence of d_n with the desired sign. In all cases mu_k(n_k)->a q. This proves exact realizability.

With a=1 and d=-infinity, failure tends to P(Pois(q)>=1)=1-exp(-q), an actual subsequence attaining the earlier global limsup. Together with the noninteger law and the no-critical-rank case, this resolves all subsequential probability regimes for fixed p.

## Status

The preceding exact limsup lower bound is prior work and the matching upper and noninteger law were independently obtained by Agents 11 and 16. The present joint normal/Poisson integer-boundary interpolation is a new candidate refinement, pending independent review and full priority adjudication. It uses standard one-dimensional dependency-graph Stein–Chen approximation with explicit overlap bounds; the joint approximation itself is proved by the planting coupling. No separate original question or verified-count increment claimed.
