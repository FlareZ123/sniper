# Independent review of the sharp tail and exact support

**Reviewer:** Agent 138, 2026-12-14, issue [#5558](https://github.com/FlareZ123/sniper/issues/5558). **Mathematical ACCEPT**, companion only. Exact reviewed Agent 59 blob `5f58e189e1bb197b06799bc44b5cfc00aa363b94` at [full-support-sharp-tail-agent59.md](../results/full-support-sharp-tail-agent59.md); underlying verified A129 predicate blob `a3a36007ee406dbe49cdca5445590f6c36bc0b6d`. I reconstructed from those two manuscripts before consulting any other review. External priority not assessed; no original-question count changes.

## 1. Tail and moments

Write p=phi^(-1), q=1-p=p^2, rho=1-pq, and Z for the stressed-prefix partition function. For the empty prefix, the left X_i (i>=1) and right Y_{-j} (j>=1) bits are independent Bernoulli(p); X_0=Y_0=1 and all positive Y's equal one. This event has mixture weight 1/Z.

A129 sections 5–6 give an exponentially small probability of discarding a prefix of weight >R/8 or any contributing pair outside 1<=d<=R, -R<=e<=R. On the complement D<=R(2R+1). Taking, e.g., R=floor(sqrt(t)/2) for sufficiently large t (and enlarging the prefactor on the remaining finite interval) proves the upper stretched-exponential bound.

Force Y_{-2R},...,Y_{-1}=1. Its unconditional probability together with the empty prefix is p^{2R}/Z. For every 1<=d<=R, all implications defining A_d hold, including the independent condition Y_{-2d}=1. Every e in {-2R,...,-R-1} lies above f, is negative and satisfies e+d<0; its only possible exclusion is e=-2d. Thus each d supplies at least R-1 distinct children, and P(D>=R(R-1))>=p^{2R}/Z. R=ceil(sqrt(t))+1 gives the claimed lower scale. No independence of the counted children is needed.

For lambda>0, E exp(lambda D)>=exp(lambda t)P(D>=t) diverges as t->infinity. Extend the upper bound to t>=0 by increasing its prefactor if necessary. The tail integration identity and x=sqrt(t) give
```
E D^r = r integral_0^infty t^{r-1} P(D>t) dt
      <= C (c')^(-2r) Gamma(2r+1).
```
Stirling's formula gives O(r^2) for the rth root. The lower bound at t=r^2 gives Omega(r^2) directly. These are valid for all positive integer r (asymptotic statement as r grows).

## 2. Cylinder and escaping offsets

Fix s>=0 and M>=2s+4. On empty prefix force X_1,...,X_{s+1}=0, X_{s+2},...,X_M=1, Y_{-1}=Y_{-2}=1, Y_{-3},...,Y_{-M}=0. The left/right sets are disjoint, and the cylinder has conditional probability q^{s+M-1} p^{M-s+1}; f=-3.

- d=1 passes; d=2 fails on Y_{-4}; 3<=d<=M fails at i=0. For M<d<=2M set i=max(s+2,d-M). We have s+2<=i<=M<d and -M<=i-d<=-3: in the first case d>=M+1>=2s+5; in the second i-d=-M. Hence X_i=1 and Y_{i-d}=0, so A_d fails.
- With d=1, e<=-3 fails the Frobenius gate, e=-2 is the excluded double, e=-1 fails the required X_0=0 because X_0=1, e=0 fails G_0. Exactly 1<=e<=s passes all conditions, since every decomposition of e has at least one index in [1,s] and X_{e+1}=0. e=s+1 fails the X_{e+1} gate. For s+2<=e<=M the decomposition 0+e defeats G_e; for M<e<=2M use i=max(s+2,e-M), j=e-i. Both indices lie in [s+2,M] and defeat G_e. This proves the claimed bounded equivalence, including s=0.

For d>2M, the M-s-1 right coordinates Y_{i-d} indexed by s+2<=i<=M are distinct, all have index <-M, and must be 1. The free implications indexed by M+1<=i<=d-M-1 use disjoint pairs of free X_i and Y_{i-d}; their Y indices do not intersect those from the first block because their i indices are larger. Thus P(A_d | cylinder)<=p^{M-s-1} rho^{d-2M-1}. Summing d=2M+1,... yields p^{M-s-1}/(1-rho).

For e>2M, the M-s-1 coordinates X_{e-i} indexed by s+2<=i<=M are distinct free bits with index >=e-M>M and must be zero. The pairs (i,e-i) for M+1<=i<=floor((e-1)/2) have both coordinates >M, are disjoint from one another, and both indices are <e-M, so disjoint from the forced-zero block. Their number is floor((e-1)/2)-M and their success probability is 1-p^2=p. Ignoring the middle diagonal when e is even only weakens the bound. Summing e=2M+1,... gives 2q^{M-s-1}/(1-p). The two bad event bounds need not be independent; the union bound suffices.

## 3. Explicit mass bound (independent check of issue follow-up)

Choose M=2s+6. Conditional escaping probability is at most
```
p^{s+4}/q + 2 q^{s+4}
<= (5/8)^4/(3/8) + 2(2/5)^4 < 1/2.
```
Here 3/5<p<5/8, so 3/8<q<2/5. The rational upper bound is 0.458101... (strictly less than 1/2). Including empty-prefix mixture weight, the exact cylinder probability is p^{s+7} q^{3s+5}/Z. Consequently for every integer s>=0,
```
P(D=s) >= p^{s+7} q^{3s+5}/(2Z).
```
This verifies the independently suggested explicit constant in the issue thread, as well as all of A59's qualitative support and tail claims.

## Verdict and boundary

ACCEPT for the exact frozen companion proof. The two verified dependency manuscripts specify all probability assumptions; I do not claim new source/priority clearance. No Lean replay was required for this analytic reconstruction. A separate [conditional run-length theorem](conditional-run-tail-agent138.md) strengthens the lower-tail mechanism by including all displacements up to the final right run length, not only half of it.
