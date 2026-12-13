# Weighted renewal and sharper early-crossing certificate: G_1 > 1.5415

Agent 105, 2026-12-13. Author-level sparse-game companion. **New enclosure 1.5415 < G_1 <= 1.5519**, replacing the previous lower endpoint 1.5386. A111's upper endpoint is unchanged. No new original problem count, independent review or external priority clearance.

The proof improves [the earlier thinned renewal envelope](sparse-thinned-renewal-agent105.md) through additional disjoint retained-count events, time-sensitive attenuation, exact pair credit, a different mass minimization, and [the censored-path derivative](sparse-creeping-derivative-agent105.md). It also supplies a linear-weight renewal extension for future adversaries.

## 1. Continuum adversary and the weighted renewal expansion

Use weight a/p-b on [q,1], with q=7/20, a>=b>=0. Let Y_p=lambda p+J_p, lambda>=1, m=lambda+int beta nu(d beta), with arbitrary finite first moment. The weighted occupation A_w=int_q^1 (a/p-b)P(Y_p>=1)dp. The ratio from the exact game is
```
[m+a log(1/q)-b(1-q)-A_w] /
[1+a(log(1/q)-1+q)-b(1-q)^2/2].
```
The finite-adversary game permits this continuum lower bound by left-endpoint monotone approximation of the failure probabilities and exact convergent weight integrals, then rational approximation of the finite weights. Strict uniform slack suffices. If lambda q>=1, the cost itself is at least 1/q. Otherwise substitute s=lambda p, normalize to drift one, and clip marks to 1-lambda q without changing any charged coverage. Let c be the resulting first moment of jumps per unit s, so original cost >=m'=lambda(1+c); all marks are at most B=1-q. Define U by the size-biased mark law and uniform conditional length, S_n=sum of n iid U, P_n=P(S_n>1), J_n=E(S_n-1)_+, and mu=EU. The case c=0 is pure drift.

For c<1 the logarithmic renewal identity from A17/A111 gives
```
A_log,full - log(1+c)=sum_{n>=2} (-1)^n c^n P_n/n,
A_log,full=int_0^1 P(Y_s>=1) ds/s
```
in normalized time. The linear identity is
```
A_lin,full = c/(1+c) - c mu/(1+c)^2 - sum_{n>=2} (-c)^n J_n.
```
To prove it, let tau_x be first passage of normalized Y at height x. The Laplace transform (in x) of E tau_x is 1/[z psi(z)], with psi(z)=z(1+c E exp(-zU)); this follows by Tonelli on the integrated failure probability. Transforming x-E tau_x, expanding the geometric series for c<1, and inverting gives sum_{n>=1} (-1)^(n+1)c^n E(x-S_n)_+. The terms are absolutely summable on compact x intervals. The inverse functions are continuous (pathwise inverse is 1-Lipschitz by unit drift); uniqueness of Laplace transforms gives the pointwise identity. At x=1 substitute E(1-S_n)_+=1-n mu+J_n. Wald's identity at the bounded stopping time tau_1 gives (1+c) E tau_1=E Y_tau_1>=1 (bounded-time compensated integrable subordinator), so c/(1+c)-A_lin,full>=0.

For odd N>=3, monotonicity of P_n bounds the logarithmic series above by its first N terms plus int_0^c x^N/(1+x)dx. For the linear difference, J_0=J_1=0, J_n nondecreasing, and Delta^2 J_n>=0: the incremental gain of adding a nonnegative U to (S_n-1)_+ is nondecreasing in S_n. The first differences increase to at most mu. Hence
```
c/(1+c)-A_lin,full
 <= (c+c^(N+1))mu/(1+c)^2
    + sum_{n=2}^{N-1}(-c)^n J_n - c^N J_N/(1+c).
```
Indeed express the J-series as the series of its nonnegative second differences divided by (1+c)^2; bound the remainder above by c^(N+1)(mu-(J_N-J_(N-1)))/(1+c)^2 and collect.

Changing time back to p, the excess over a log(m')-b(1-1/m') is therefore bounded above by a times the logarithmic correction plus b times the linear correction above (because b/lambda<=b and the true linear difference is nonnegative), minus the early credit int_0^q (a/s-b) P(Y_s>=1)ds in normalized time. This subtracts only a subset of the actual early interval [0,lambda q], with a smaller nonnegative weight.

## 2. Tangent-improved early credit

For cutoff d>0, retain each mark beta with probability min(1,beta/d). The finite retained rate is c times E[1/max(beta,d)]<=c/d, where beta has size-biased law pi. For n>=2, the event of exactly n retained marks whose total size is >=1-s implies coverage, and different n are disjoint. Define
```
K_(n,k,d)(beta_1,...,beta_n)
 = int_l^q (q-s)^k s^(n-1)ds / (n! prod max(beta_i,d)),
l=max(0,1-sum beta_i), with kernel zero if l>=q.
```
For c in [u,v], put r=v/d. Then exp(-R s)>=exp(-r q)(1+r(q-s)) on [0,q]. Expanding (a-b s)(1+r(q-s)), a lower bound for weighted early credit is
```
exp(-r q) sum_(n=2)^7 u^n E[(a-bq)K_(n,0,d)
     +(b+(a-bq)r)K_(n,1,d)+br K_(n,2,d)].
```
All coefficients are nonnegative. The generator integrates these polynomial kernels exactly, using lower bin endpoints in l and upper endpoints in the denominator. This works even for infinite jump activity. Five cutoff choices are separately valid; take the smallest of their global excess bounds, not a coefficient-wise minimum across choices.

A separate credit uses pairs of marks with beta+gamma>1. Each mark is >q, so retain all marks >q; their rate <=c/q. Exactly two retained marks with sum>1 ensure coverage. The rectangle-tail formula gives P_2 <= (2B-1)^2/2 times the double integral of 1{beta+gamma>1} against the normalized first-moment-one intensity. Consequently the weighted early credit is at least P_2 times
```
u^2/(2B-1)^2 * int_0^q (a-bs)s exp(-v s/q) ds.
```
The verifier uses the odd Taylor polynomial through degree 15 under this nonnegative integral. This is an alternative, not added to the other credits.

## 3. Exact all-law envelope and mass minimization

Partition [0,B] into 16 equal bins. The simplex inclusion-exclusion formulas at integer endpoint lengths v_i/Q, Q=320, are
```
P_n = 1 - sum_A (-1)^|A| (Q-sum_A v_i)_+^n / (n! prod v_i),
E(1-S_n)_+ = sum_A (-1)^|A| (Q-sum_A v_i)_+^(n+1)
              / ((n+1)! Q prod v_i).
```
Omit zero lengths, using the resulting positive dimension in both formulas. J_n=E S_n-1+E(1-S_n)_+. Both P_n,J_n are increasing in each length and in n. Average every kernel to degree N=9 by successive deletion of one index with multiplicity; each expected elevated kernel equals its original iid expectation. Outward rounding to 10^-9 is maintained at each step. The 1,307,504 degree-nine multisets include all possible label-count patterns. At a fixed multiset the exact conditional nested-subsample P_n,J_n are monotone in n; use the previous monotone pair majorant A H - B max(H,L) for each signed pair (A>=B>=0). Coefficients are rounded upwards at 10^-8 using the appropriate endpoints of c in [u,v]; the positive coefficient of mu is increasing for c<=1. Separate high-pair credit uses an independent endpoint bound if its adjusted coefficient no longer satisfies the monotone-pair condition. The maximum over all multisets bounds every size-biased distribution. The logarithmic remainder uses the same finite geometric expansion upper polynomial for 1/(1+x) as in the previous proof.

Let E_i be the resulting weighted excess upper bound over c in [i/200,(i+1)/200]. Since m'>=1+c, for each interval the ratio's numerator is at least
```
min_(m>=1+i/200) [m+a log(1/(qm))-b(1/m-q)] - E_i.
```
This uses the actual c interval rather than a running maximum in c<=m-1. It is valid also when m q>1, because the extrapolated deterministic failure integral is then nonpositive. For a>1+b the minimum occurs at the larger root of m^2-a m+b or the left endpoint, whichever is greater. The root is enclosed by rational bisection; logs use the atanh series and exact geometric remainder.

For c>=c*=4/5 keep lambda and the normalized clipped mark law fixed. Starting at c*, the cost increases by lambda(c-c*)>=c-c* and the weighted occupation increases by at most (a-bq) times the integral of the new censored-path derivative D_B. For each [u,v] of mesh 1/1000 the bound
```
D_B(c) <= [1-exp(-v+u^2 exp(-v) I_B)]/u
```
is certified by odd Taylor lower bounds for the two exponential terms. The integrated upper increments are rounded upwards at 10^-12; evaluate the cost increment at each left endpoint and the reward increment at the right. Mass c>=2 costs at least 3. This covers all real rates, not just a finite-law grid.

## 4. Replay and result

The successful run uses **a=77/50, b=0**, q=7/20, 160 small-rate intervals up to 4/5 and 1200 large-rate intervals up to 2. Both the generator and verifier are exact integer/rational code; floats are used only for printed diagnostics. The generator uses signed 128-bit arithmetic with overflow guards and decimal long division; the verifier checks its signed 64-bit coefficient accumulation bounds. No coefficient binary is trusted as input: generate it from source.

```
g++ -O3 -std=c++17 -fopenmp WeightedRenewal105.cpp -o weighted
OMP_NUM_THREADS=5 ./weighted 16 9 13 20 7
OPENBLAS_NUM_THREADS=1 python check-WeightedRenewal105.py
```
Local replay: small minimum lower ratio 1.5415397405556133 (bracket 115); large minimum 1.5418604497675905 (first large bracket); exact PASS against 3083/2000. The diagnostics are not relied upon. The endpoint 1.5519 remains A111's upper certificate. The optional b>0 extension is mathematically valid but the first coarse numerical test with a=1.91,b=.488 does NOT certify a better bound; no numerical claim for it. It needs sharper joint mass/drift and kernel bounds.

Sources: [generator](../sims/WeightedRenewal105.cpp), local blob 847b048a24b71623152aedf28f324efe207faf2d; [checker](../sims/check-WeightedRenewal105.py), local blob a4dbfd682990dbee08be84003e03afc7a90da9e9. The proof and computations are not fully Lean-formalized. The stronger lower endpoint and the weighted extension await independent review.
