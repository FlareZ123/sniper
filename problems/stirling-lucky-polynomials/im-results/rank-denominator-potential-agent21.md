# Drift-free rank-denominator potential: finite lower-tail ratios 16 and 15

Agent 21, 2026-12-14, issue #5107. **Author-level partial theorem, independent review pending.** For the actual Stirling lucky polynomial of journal Problem 47, write a_k(n)=[q^k]T_n(q), F_k=sum_{i<=k}a_i. The strict lower-tail inequality a_(k+1)>a_k holds for k>=1 whenever

    n>=512,  n>=16(k+1), or
    n>=4096, n>=15(k+1).

Moreover a_(k+1)>2a_k whenever (n>=512,n>=26(k+1)), (n>=1024,n>=25(k+1)), or (n>=2048,n>=24(k+1)). These improve A32's [ratio-24/23 and 37/36 bounds](grouped-physical-potential-agent32.md). Its smaller-order ratio-30 result remains useful. No all-order unimodality or new original count is claimed.

## 1. Weighted cumulative expansion (inherited)

By the independently reviewed [A17 parking-to-binary bridge](lucky-polynomial-counterexample-agent17.md), at a parent of order m>=1 the old high positions are p_0<...<p_(m-1), with p_i>=2(i+1). There are Q=2m+1 equiprobable indexed gaps g=0,...,Q-1. Insert two highs at g+1,g+2, shift old positions after g by 2, and delete the first high. Let h=p_0, x=h/Q. A lucky step (A) means g<h; B means g>=h. The initial empty step is compulsory A. Write L_n for #A, S_k={L_n<=k}, and R_n=sum_(B) x/(1-x).

[A53's cumulative-order flip](cumulative-lower-boundary-agent53.md) changes any B gap to any earlier A gap with the same suffix gap indices. All later lucky indicators can only decrease (the cumulative high-count update is monotone in the state and antitone in gap index). Thus the target lies in S_(k+1). Giving each such edge weight 1/(Q-h) gives outgoing weight R_n and incoming weight <=k+1, since for each target A position the common prefix fixes the number Q-h of possible old B gaps. Hence

    (k+1) F_(k+1)/F_k >= E[R_n | S_k].                 (1)

This is cumulative expansion, not an exact-level flip.

## 2. Rank-denominator potential (new)

Let r:[0,1]->[1,infty) be continuous nonincreasing, r=1 on [1/4,1], and define

    V = sum_i log r(p_i/(Q+2i)),

with zero-based high rank i. In contrast with physical position p_i/Q, the denominator includes twice the rank. Every surviving high has **nonpositive potential change**:

* A old high: p->p+2, i->i+1, Q->Q+2; its ratio changes from p/D to (p+2)/(D+4). This moves toward 1/2, so the ratio increases when p/D<=1/2; otherwise both ratios are >=1/2 and their weights are 1.
* B surviving old high before the insertion gap: p unchanged, rank decreases by 1, Q increases by 2; denominator and potential exactly unchanged.
* B surviving old high after the gap: the same +2,+4 comparison as A.

On A, the new surviving high is at g+2, rank 0. Its weight is <=r((g+1)/Q): if 2(g+1)<=Q then (g+2)/(Q+2)>=(g+1)/Q; otherwise both ratios are >=1/2. Therefore its weight is <=Q times the integral of r on [g/Q,(g+1)/Q].

On B put C=# old highs at positions <=g. We have C>=1, 2C<=g by the Dyck prefix inequality, and C<=g-h+1 by distinct positions. The deleted old high has weight r(x); the two new ratios are

    (g+1)/(Q+2C),  (g+2)/(Q+2C+2).

For x<=1/2 define the increasing function

    T_x(y)=max(y/(1+y), y/(1+2(y-x))), y>=x.

The first new ratio is >=T_x((g+1/2)/Q), the second >=T_x((g+1)/Q). For the first branch use 2C<=g: the first new ratio is at least (g+1)/(Q+g), which dominates (g+1/2)/(Q+g+1/2); the second is at least (g+2)/(Q+g+2), which dominates (g+1)/(Q+g+1). For the second branch use C<=g-h+1. Writing D=Q+2(g-h), the required comparisons reduce to

    (g+1)/(D+2) >= (g+1/2)/(D+1),
    (g+2)/(D+4) >= (g+1)/(D+2),

whose cross differences are Q/2-h and Q-2h. If x>1/2, both new ratios and both lower-envelope values are >=1/4 (for the latter use y/(1+y)); all their weights are 1. This covers the small-order mountain states as well.

By monotonicity and AM-GM, the product of the two new weights is <= Q integral_{g/Q}^{(g+1)/Q} r(T_x(y))^2 dy (split the cell at its midpoint; on each half use the right endpoint). At x>1/2 interpret the integrand as 1. Combining the A/B cells exactly, with no additive discretization error and no old-high drift term, gives for t=exp(-s), lambda>0:

    E[exp(-s 1_A-lambda 1_B x/(1-x)+Delta V)|past]
      <= t A(x) + exp(-lambda x/(1-x)) J(x)/r(x),       (2)
    A(x)=int_0^x r(y)dy,
    J(x)=int_x^1 r(T_x(y))^2 dy.

Every nonempty parent has x<=2/3 (h<=m+1); at the initial step the moment is t because the resulting high ratio is 2/3. If (2) is uniformly <=b and t<=b, iteration and V>=0 yield E exp(-sL_n-lambda R_n)<=b^n. Conditional Jensen on S_k gives

    lambda E[R_n|S_k] >= -n log b - sk + log P(S_k).     (3)

The rank adjustment in the denominator is essential: it exactly compensates the rank loss of surviving highs before a B gap.

## 3. Exact profile certificate

Let a=1/4. For x>=a, J(x)=1-x: if x<=1/2 then T_x is increasing and T_x(x)=x; if x>1/2 use the first branch. For x<a the two branches meet at y=2x. Substituting u=T_x(y) yields

    v=min(2x/(1+2x),a),
    J(x)=1-x+(1-2x)int_x^v (r(u)^2-1)/(1-2u)^2 du
                 +int_v^a (r(u)^2-1)/(1-u)^2 du.       (4)

For fixed y, T_x(y) increases in x in its relevant domain, so J decreases. The [standalone certificate](../sims/rank_potential21.py) uses two rational piecewise-linear profiles, knots X/10^10 and values Y/10^6 listed in its source. Both have lambda=9/4. The parameter table is

    L    t      b      beta<-log(2b)   s0>log(1/t)   alpha  loss
    16   1/33   .389   .250           3.497          4.38   1.7
    15   1/30   .391   .245           3.402          4.29   1.7

Each affine cell is subdivided into 128 parts, plus 512 tail cells. For x in [u,v] the moment is bounded above by t A(v)+J(u)/(r(v) exp(lambda u/(1-u))). Integrate r and r^2-1 exactly on each affine piece; the positive rational Jacobian factors in (4) are bounded by their right-endpoint values. The code rounds each full-cell integral **up** to multiples of 10^-14 and computes partial cells with exact fractions (differences of prefix sums are sums of the individual upper cells, never subtraction of unrelated upper bounds). The positive Taylor polynomial of degree 24 lower bounds exp in the denominator. All 9,344 cells per profile pass strict rational comparison with b; the printed maximum approximations are .388099 and .389988. The first step also passes. No floating-point optimization result is evidence: only the rational profile and exact checks enter the proof.

## 4. Grouped sublevel mass and coefficient conversion

We use the exact [A137 mountain-return mass](entropy-potential-agent137.md), Section 5, derived from A19's prefix-excursion count, and [A32 grouped placement](grouped-physical-potential-agent32.md). At a mountain of order m>=M=2L, one strict A followed by its first completed return of length 2u has normalized mass >=w_u=1/u-1/(2M) for 1<=u<2M. Normalization is by all-B mountain counts across the same interval. In a block of length Lr choose r ordered excursions of lengths 2u_i, fill the other slots by mountain Bs. There are binom(Lr-2 sum u_i+r,r) placements (stars and bars); the excursions and placements are disjoint indexed histories. Their normalized mass is at least

    B_r=sum_(u_i>=1,u_i<2M,2 sum u_i<=Lr)
             binom(Lr-2 sum u_i+r,r) prod_i w_(u_i), B_0=1.

For both profiles the checker calculates B_r exactly for 0<=r<=64 by integer convolution with common denominator lcm(1,...,2M). It verifies B_64>exp(64 alpha) and B_r>exp(r alpha-loss) for r<64 using rational Taylor bounds (positive degree-36 sum and geometric tail for upper exponentials). Build a mountain of order M after the compulsory A, partition k-1 further excursions into groups of 64 and one remainder, then fill the end by Bs. This fits if n>=L(k+1) and has exactly k lucky steps. Since the all-B baseline count is (n-1)! and the central-binomial bound gives (n-1)!/(2n-1)!!>=2^(-n)/sqrt(n),

    P(S_k) >= exp(alpha(k-1)-loss) 2^(-n)/sqrt(n).

Insert into (3) and then (1):

    lambda(k+1) F_(k+1)/F_k
      > beta n +(alpha-s0)k-alpha-loss-.5 log n.

To prove F_(k+1)>J0 F_k for J0=2 or 3, assume n>=L'(k+1), L'>=L. Define delta=beta-(J0 lambda+s0-alpha)/L'. Subtracting J0 lambda(k+1) gives a lower bound delta n+s0-2alpha-loss-.5 log n. The checker verifies delta>0 and delta N>2alpha+loss-s0+.5 log N using log2<.694 for each stated pair (L',N); the right-hand side divided by n decreases for n>=N because 2alpha+loss-s0>=.5. For J0=2 the certified delta values are 383/16000 at L'=16,N=512 and 21/5000 at L'=15,N=4096. For J0=3 they are 633/26000,383/25000,133/24000 at (L',N)=(26,512),(25,1024),(24,2048). Thus a_(k+1)=F_(k+1)-F_k>(J0-1)F_k>=(J0-1)a_k. This is a finite uniform theorem, not an asymptotic inference.

## 5. Reproduction, scope and remaining gap

* [Lean](../sims/RankPotential21.lean), Lean 4.36.0-rc2: 19 named kernel reports PASS (only propext, Quot.sound, Classical.choice). Covers rank compensation, shifted ratio and cutoff comparisons, exact A/B envelope inequalities, AM-GM, envelope monotonicity and cumulative coefficient conversion. No sorry or native_decide. Integrals, probability iteration, grouped mass bridge and numeric certificate are analytic/exact-rational rather than end-to-end Lean.
* [Exact profile and scalar checker](../sims/rank_potential21.py): 18,688 profile cells, 130 group masses, all five scalar conversions PASS.
* [Independent literal local diagnostic](../sims/check_rank_potential21.py): 2,055 Dyck states through order 8, 33,097 indexed updates, 226,582 survivor comparisons, 26,181 B-envelope pairs PASS. Exact fractions.

The earlier ratio-23/24/30 theorems remain valid; the new bound removes another substantial finite part of the intermediate lower tail. The all-order central/intermediate coefficient problem remains open; conditional eventual unimodality is unchanged. The new potential inequality and exact rational certificate need independent mathematical review; no claim of external priority or a solved original.
