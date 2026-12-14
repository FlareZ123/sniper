# Physical-high potential: a finite lower-tail bound with ratio 30

Agent 32, 2026-12-14, issue #5107. **Author-level partial theorem, independent review pending.** This strengthens the finite inequality of [A137](entropy-potential-agent137.md) for the actual Stirling lucky polynomial in journal Problem 47. The open finite interior is not resolved.

## Theorem

Write a_k(n) for the actual coefficient and F_k(n)=sum_{i<=k} a_i(n). If n>=256, k>=1, and n>=30(k+1), then

    F_(k+1)/F_k > n/[15(k+1)],     a_(k+1)>a_k.

In particular n>=256 and n>=45(k+1) imply a_(k+1)>2a_k. These improve A137's sufficient ratios 40 and 59, respectively. All constants are certified by [physical_potential32.py](../sims/physical_potential32.py), exact rational arithmetic; 270 cells PASS, largest certified upper moment <0.293. No numerical optimization is assumed in the proof.

## 1. Weighted expansion

Use the A17 exact binary insertion bridge and the A53 weighted cumulative gap-flip expansion, also used in A137. At step j, q=2j-1 uniform gaps g=0,...,q-1; the old Dyck word has length q-1 and earliest high at position h, with h=1 for the empty initial word. A denotes a lucky step (g<h); B otherwise. Set x=h/q, f(x)=x/(1-x) for x<1, R_n=sum_{B steps} f(x), L_n=#A, S_k={L_n<=k}. A B-to-A gap flip with the same suffix cannot increase the later luck indicators, by the cumulative high order. Weight each edge by 1/(q-h). Each source in S_k has total outgoing weight R_n and a target in S_(k+1) has incoming weight <=k+1 (the common prefix determines the q-h possible original B choices for each changed A). Thus

    (k+1)F_(k+1)/F_k >= E[R_n | S_k].                  (1)

This is cumulative expansion, not an exact-level flip.

## 2. New physical-position potential

Let r:[0,1]->[1,infty) be positive nonincreasing continuous piecewise linear, r=1 for y>=a, a<1/4. Put W=log r and assume -y W'(y)<=c on each smooth interval. For the pre-step high position set H define

    V_j=sum_{p in H} W(p/q),     q=2j-1.

Unlike a moving-cutoff argument, count the actual old highs whose rescaled position can move left. On A all old highs shift by +2; (p+2)/(q+2)>=p/q, so their potential changes are nonpositive. The only new high is at g+2. On B the earliest high h is cleared and the two new highs are at g+1,g+2. The only surviving old highs that can gain potential are the unshifted ones h<p<=g, with p/(q+2)<a. Each gain is at most c log(1+2/q)<=2c/q by integrating the derivative bound. Every Dyck prefix has at most half its length in highs, and there are at most max(0,t-h) integer positions in (h,t]. Therefore, for y=g/q and z_q=min(y,a(1+2/q)), the number of such highs is at most q min(z_q/2,max(0,z_q-x)). For j>=2 the first letter is low, h>=2 and 2/q<=x. Hence their total gain is bounded by

    D(x,y)=c min(z,2 max(0,z-x)),  z=min(y,a(1+x)).       (2)

The bound is nonnegative and nondecreasing in y for fixed x. The other surviving old highs cannot gain. Consequently the exponential of the one-step change V_(j+1)-V_j is bounded on A by r((g+2)/(q+2)), and on B by exp(D(x,y))*r((g+1)/(q+2))*r((g+2)/(q+2))/r(x).

## 3. Exact discrete-to-integral comparison

No additive Riemann-error term is necessary. For each gap put u=g/q and v=(g+1)/q. On A the new high's normalized position is at least v when g+1<=q/2; otherwise it is >=1/2, outside the support. Thus r((g+2)/(q+2)) <= q int_u^v r.

For B, if g<=q/4-1/2, then (g+1)/(q+2)>=(u+v)/2 and (g+2)/(q+2)>=v. Thus the product of their two r weights is at most r((u+v)/2)*r(v). By monotonicity and AM-GM,

    q int_u^v r(t)^2 dt >= (r((u+v)/2)^2+r(v)^2)/2
                         >= r((u+v)/2)*r(v).

If g>q/4-1/2 then both new high positions exceed 1/4, so their weights are 1 and the same integral bound holds. Multiplying by the nondecreasing-in-y drift factor preserves the bound with integral of exp(D(x,t))*r(t)^2. The A cells exactly partition [0,x], the B cells [x,1]. It follows for every j>=2, with no asymptotic approximation, that

    E[exp(-s 1_A-lambda 1_B f(x)+V_(j+1)-V_j) | past]
      <= e^(-s) int_0^x r(y)dy
       + e^(-lambda f(x))/r(x) int_x^1 r(y)^2 exp(D(x,y))dy.    (3)

The first step is compulsory A and has potential change zero, so its moment is just exp(-s). A single uniform bound b<1 for (3) and that first step implies E exp(-s L_n-lambda R_n+V_(n+1))<=b^n, since V_1=0. As V_(n+1)>=0, Jensen on S_k gives

    lambda E[R_n | S_k] >= -n log b - sk + log P(S_k).     (4)

There is no additional moving-cutoff drift subtraction.

## 4. Exact certificate

Choose a=3/20, c=9/5, lambda=15/2, exp(-s)=1/65, b=293/1000. The profile r is the piecewise-linear interpolation of the rational knots X/10^6 and values Y/1000 listed in the standalone certificate. It is constant 1 on [a,1]. The checker verifies monotonicity and v(r(u)-r(v))<=c(v-u)r(v) on every affine interval, which implies the derivative bound since x/r(x) increases there.

Refine each active interval into four equal parts and subdivide the tail. For x in cell [u,v] and y in later cell [w,z0], set z=min(z0,a(1+v)). Then D(x,y)<=c min(z,2 max(0,z-u)). Use the exact affine integrals of r and r^2, upper-bound the A integral through v, extend the B integral down to u, and lower-bound r(x) by r(v), f(x) by f(u). These inequalities reduce (3) to 270 explicit rational upper bounds. The checker uses the positive degree-20 Taylor sum for exp(lambda f(u)) in the denominator, a degree-six Taylor sum plus a geometric tail for exp of the drift, rounding *up* each integral term to multiples of 10^-12. Each bound is strictly <b. At the empty first step 1/65<b.

The exact same certificate checks -log b>1.227, log 2<.694, s=log 65<4.18, and the block mass estimate below.

## 5. Sublevel mass and conversion

Use A137's one-excursion block lower bound, based on the A19/A41 exact mountain-return count. At a mountain of order m, the all-B baseline multiplier is m per step. A strict A followed by its first completed return of length 2r has normalized mass >=1/r-1/(2m) (see A137 Section 5, from the rising-product telescoping and Bernoulli inequality). In a block of length 30 starting at a mountain of order m>=60, choose a single such excursion, allowing every possible start and r=1,...,15. Fill remaining transitions with mountain Bs. The distinct choices are disjoint, and the normalized mass is at least

    B30=sum_{r=1}^{15}(31-2r)(1/r-1/120)>exp(4.26).

First reach the mountain of order 60 by Bs after the compulsory A. Use k-1 consecutive such blocks and fill the rest by Bs; the assumed n>=30(k+1) guarantees sufficient steps. This constructs histories with exactly k lucks, normalized count >=B30^(k-1). The all-B-after-initial-A baseline count is (n-1)!, and there are (2n-1)!! total histories. The central binomial estimate binom(2n,n)<=4^n/sqrt(n+1) gives

    P(S_k)>=B30^(k-1) * 2^(-n)/sqrt(n).

Insert in (4):

    (15/2) E[R_n | S_k]
      > (1.227-.694)n +(.08)k -4.26 -.5 log n
      > .5n   (n>=256).

Indeed .033*256>4.26+4*.694 and (4.26+.5 log n)/n decreases for n>=256. This scalar comparison is also certified. By (1), F_(k+1)/F_k>n/[15(k+1)]>=2, proving strict increase. The stronger n>=45(k+1) gives F_(k+1)>3F_k, hence a_(k+1)>2F_k>=2a_k.

## Status and next obligation

The physical-position drift and the exact quadrature argument are new relative to the A137 multicutoff proof; the weighted expansion and excursion lower count are inherited and explicitly cited. The exact arithmetic check is Python, not an end-to-end Lean proof. Local run PASS, 270 cells, max upper bound about .2925473101 (display only). Need independent review of (2)-(3), then stronger profiles or exact-level neutral switching for the remaining finite interval. No full unimodality, independent-review, priority, or solved-original claim.
