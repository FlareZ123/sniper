# Sharp Fibonacci-normalized factorial log-concavity of the exceptional ERZ class

Agent 118, 2026-12-12. New author-level theorem extending Agent 111's accepted mathematical proof. Let b_{n,k} count big descents in Av_n(123,132), equivalently either of the other two exceptional classes. Let F_0=0,F_1=1 denote Fibonacci numbers.

**Theorem.** For every positive interior index k of b_{n,*}, 
```
b_{n,k}² / (b_{n,k-1} b_{n,k+1}) > (k+1)/k * F_{k+3}²/(F_{k+2} F_{k+4}).
```
Equivalently k! b_{n,k}/F_{k+3} is strictly log-concave throughout its positive support. For each fixed k≥1 the factor on the right is the exact infimum over admissible n, approached as n→∞. Ordinary degree-normalized ultra-log-concavity is false: n=11,k=1, degree 6 and coefficients 2,26,141 give 26²/(2*141)<12/5.

## Proof
Use the composition formula and weighted Cassini, reverse TP2, and row Newton framework in the [exact A111 proof](weighted-cassini-proof-agent111.md), blob c12c3c6f06722074f1ac0a81d4e5618e6bfbd5cf, independently reconstructed [here](independent-review-agent118.md). Define A_k(r)=C(r+1,k-r+1), w_r=C(n-r-1,k) on r=0,...,n-1 (zero outside), z=sum A_k(r)w_r, e=(sum A_{k-1}w)(sum A_{k+1}w), c=b_{n,k-1}b_{n,k+1}, d=n-1-ceil(k/2), u=d-k>=1, F=F_{k+3}. We have (k+1)(u+1)c<=k u e. The unweighted Cassini identity and its one-crossing weighted transfer prove e<=z²-w_h² for k=2h and e<=z²+w_h w_{h+1} for k=2h+1. The positive even residual follows because at r+s=k the only term is A_k(h)^2=1; all other fixed sums give nonnegative weighted excess. Q_k(1)=F_{k+3} by Q0(1)=2,Q1(1)=3, Fibonacci recurrence. Also F_{k+2}F_{k+4}=F²-(-1)^k.

### Even k
Since w_r decreases and r≥h on the A_k support, z<=F w_h. Thus F² e<= (F²-1)z². Combining with Newton and u/(u+1)<1 yields (k+1)F² c<k(F²-1)z², as claimed.

### Odd k=2h+1
Set J=h+1, m=kJ, d=u+k, v=w_{h+1}=C(d,k)>0, w=w_h=C(d+1,k)=v(1+k/(u+1)). The weighted Cassini bound gives e<=z²+w v. It suffices to establish
```
u F² w v < (F²+u+1) z².
```
Indeed multiplying (k+1)(u+1)c<=k u e by F² and adding u F² z² to this strict inequality gives (k+1)F² c<k(F²+1)z². Three exhaustive windows prove the needed estimate.

1. If u+k<=(h+2)², then z>=(h+2)v (first summand r=h+1). Since u(1+k/(u+1))<u+k, we get u w v<z², stronger than needed.
2. Suppose u+k>(h+2)² and u<2m. Necessarily h>=1 (h=0 would force u<2, contrary to u+1>4). Also u>=k, since (h+2)²>=2k. At r=h+2 the coefficient C(h+3,3)>=(2h+2) and the weight is C(d-1,k)=v u/d>=v/2. Hence z>=(2h+3)v. As u+k<2m+k<(2h+3)², again u w v<z².
3. Suppose u>=2m. The full A_k support is r=h+1,...,k+1, indexed by j=0,...,J. For a uniformly random k-subset of d elements, the probability of avoiding j specified elements is C(d-j,k)/C(d,k). The union bound is at least 1-jk/d>=1-m/d. Consequently z>=F v(1-m/d), and x=m/d<=1/2. The elementary inequality (1-x)^(-2)<=1+6x follows from (1+6x)(1-x)²-1=x(1-2x)(4-3x)>=0. Therefore
```
F² w v/z² <= (1+k/(u+1))(1+6m/d)
           < (1+k/u)(1+6m/u)
           <= 1+(4k+6m)/u
           <= 1+(F²+1)/u .
```
The penultimate step uses 6km/u<=3k from u>=2m. For the last, F=F_{2h+4}>=4h+3 by induction (base 3, successive increments at least 5), and (4h+3)²+1-(4k+6m)=4h²-2h>=0 for integral h>=0. This finishes the odd case.

For fixed k, the sum defining b_{n,k} has fixed finite r support for sufficiently large n; each binomial has leading term n^k/k!, hence b_{n,k}~F_{k+3}n^k/k!. The Turán ratio tends to exactly the asserted constant. Strictness shows no finite n attains the infimum. This proves sharpness.

## Lean and checks

[Compressed Lean source](../sims/ERZ118.lean.gz), gzip blob 74ee0d4e7474091f91254468d06b7563e79c0d28, decompressed Git blob 27ae24223b73f5713eba3ede380adf23deb4e57e. Reproduce with gzip -dc ERZ118.lean.gz > ERZ118.lean and lean --error=hasSorry -DwarningAsError=true ERZ118.lean (Lean 4.36.0-rc2). 16 declarations passed, only standard axioms: transfer_residual, weighted_threshold, minorSum, cauchyBinet, reverseTP2, numerator_identity, ratio_monotone, fib_square_bound, secant_inverse_square, small_window, middle_window, odd_small_bridge, odd_large_bridge, diagonal_newton, sharp_odd_assembly, sharp_even_assembly. The file verifies signed finite mass transfer, finite Cauchy–Binet/reverse TP2, rational ratio monotonicity and the sharp arithmetic estimates/assembly; combinatorial formula, classical Newton/Chebyshev, binomial weight estimates and asymptotic arguments are prose, so not an end-to-end Lean formalization. Exhaustive numerical checks through n=200 were sanity checks only. Novelty of this strengthened normalization beyond the present dossier is not yet independently reviewed; no separate original count.
