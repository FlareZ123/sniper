# Refined physical-high potential and grouped excursions: finite ratios 24 and 23

Agent 32, 2026-12-14, issue #5107. **Author-level partial theorem, independent review pending.** This strengthens the [physical-high ratio-30 theorem](physical-high-potential-agent32.md), which remains useful at smaller orders. All claims concern the actual Stirling lucky polynomial, not the iid comparator.

## Theorem

For k>=1, a_(k+1)(n)>a_k(n) whenever either

    n>=512,  n>=24(k+1), or
    n>=2048, n>=23(k+1).

Moreover a_(k+1)(n)>2a_k(n) whenever n>=512 and n>=37(k+1), or n>=1024 and n>=36(k+1). The previous n>=256, n>=30(k+1) theorem is retained. The proof uses a sharper exact drift bound and a larger, grouped-excursion lower bound for P(L_n<=k). [Standalone exact certificate](../sims/physical_potential_refined32.py) checks 1,040 and 2,000 profile cells, grouped masses and all scalar conversions. No full P47 solution or count claim.

## 1. Sharpen the drift bound

Use the notation and exact insertion/weighted cumulative expansion of the preceding note. In particular q=2j-1, h earliest high, x=h/q, y=g/q, a<1/4 is the support cutoff for W=log r, and -t W'(t)<=c. Under B, let N be the number of unshifted surviving old highs that can gain potential. The previous argument gives N <= q min(z/2,(z-x)_+), with z=min(y,a(1+x)), since 2/q<=x for j>=2.

Two additional bounds hold. Each counted old high has position h<p<=g and p<a(q+2). The Dyck prefix bound, *excluding the removed first high*, gives N<=a(q+2)/2-1<=aq/2 whenever N>0. Also N<=aq-h+2a. For N>=1 the latter implies (1-2a)N<=aq-h, since 2a<=2aN. When N=0 the desired bound is trivial. Thus

    D_*(x,y)=c min(z,2(z-x)_+,a,2(a-x)_+/(1-2a))

bounds the total positive drift (each gain <=2c/q). In particular the drift is zero when x>=a. The bound is nonnegative and nondecreasing in y. The preceding note's exact discrete AM-GM integral comparison therefore applies without change, now with D_* replacing D. If for all x in [0,1] the bound

    t int_0^x r(y)dy
       + exp(-lambda f(x))/r(x) int_x^1 r(y)^2 exp(D_*(x,y))dy < b

holds, where t=exp(-s), then

    lambda E[R_n | L_n<=k] >= -n log b - sk + log P(L_n<=k).     (1)

The first compulsory A also satisfies the moment bound as long as t<b.

## 2. Grouped complete mountain excursions

For integer L>=1 first build the mountain of order M=2L after the compulsory A. As in A137 Section 5, a strict A followed by its first completed return of length 2u, starting at mountain order m>=M, has normalized count >=w_u=1/u-1/(2M). Normalize by the B-only mountain path count across the same interval. Restrict 1<=u<2M so weights are positive.

Instead of reserving a separate length-L block for each excursion, group r consecutive excursions into a block of length Lr. For a fixed ordered sequence u_1,...,u_r with 2 sum u_i<=Lr, the B-only gaps before, between and after excursions can be distributed in binom(Lr-2 sum u_i+r,r) ways, by stars and bars. All choices produce distinct histories: the strict A times and their first return times recover the excursion intervals. Each weight is at least prod w_(u_i), irrespective of placement or prior excursion lengths. Hence the normalized count of the block, with exactly r lucky steps, is at least

    B_r(L)=sum_(u_1,...,u_r) binom(Lr-2 sum u_i+r,r) prod_i w_(u_i),

with the stated bounds on u_i and B_0=1. Equivalently use coefficients of the r-th power of sum_(u<2M) w_u z^u, weighted by the binomial. This is a finite rational expression; the checker computes it using a common integer denominator and convolution.

Fix a maximum group size d. Suppose log B_d>d alpha and log B_r>r alpha-loss for each 0<=r<d. Given k-1 additional lucky steps, partition them into full groups of d and a remainder r, using L steps per excursion in total. The initial mountain and all groups fit when n>=L(k+1). The grouped lower bound, including any final B-only mountain suffix, is

    P(L_n<=k) >= exp(alpha(k-1)-loss) * 2^(-n)/sqrt(n).        (2)

The baseline is (n-1)!/(2n-1)!!, bounded as in the preceding note. This replaces independent one-excursion blocks by joint placement enumeration, not an independence approximation.

## 3. Exact certificate

Use a=1/5, c=151/100, b=31/100 for two distinct rational piecewise-linear profiles, listed as X/10^8 and Y/10^5 in the checker. The profile parameters are

    L     lambda     exp(-s)     s upper    d     alpha   loss
    24    291/50       1/69      4.235      32    4.937   1.391
    23    29/5         1/64      4.159      64    4.914   1.672

The checker verifies monotonicity and the derivative bound exactly. It refines each affine interval into 16 or 32 subintervals, respectively, and subdivides the tail. For x in cell [u,v] and y in later cell [w,z0], replace z by min(z0,a(1+v)) and x by u in D_*. This is an upper bound by monotonicity of each min component in these variables. Integrate r and r^2 exactly on each cell, bound the A integral through v and the B integral from u, and lower-bound r(x), f(x) by r(v), f(u). The certificate rounds each integral of r^2 *up* to fixed-point denominator 10^12. For the drift exponential, let E_0=10^12, and recursively E_(i+1)=ceil(E_i U/10^12), where U/10^12 is a certified upper bound for exp(10^-5), using Taylor sum with geometric tail. Then E_i/10^12>=exp(i*10^-5) by induction. Round every drift up to the nearest 10^-5 and use this table. The negative exponent uses the reciprocal of the positive degree-24 Taylor sum. All comparisons are exact integer or rational arithmetic; 1,040 and 2,000 cells PASS, max upper bounds about .309404 and .309521 (display only).

The block-mass checker verifies the table's alpha/loss by comparing exp(alpha)^d to B_d and exp(alpha)^r/exp(loss) to B_r, with rigorous Taylor bounds. It also checks -log b>1.171, log2<.694 and the stated s bounds. No optimized floating-point profile is used as evidence; only the checked rational knots and bounds enter the proof.

## 4. Finite coefficient conversion

By (1), (2) and the A53 weighted cumulative expansion,

    lambda(k+1) F_(k+1)/F_k
      > .477 n + (alpha-s0)k - alpha - loss - .5 log n,       (3)

where s0 is the corresponding certified upper bound on s. To show F_(k+1)>J F_k for J=2 or 3, assume n>=L'(k+1) with L'>=L, and set

    delta=.477-(J lambda+s0-alpha)/L'.

Since J lambda+s0-alpha>0, the right side of (3) minus J lambda(k+1) is at least

    delta n + s0 - 2 alpha - loss - .5 log n.

For each of (L',J,N)=(24,2,512),(37,3,512),(36,3,1024) using the first profile and (23,2,2048) using the second, the certificate checks delta>0 and delta*N>2 alpha+loss-s0+.5 log N using log2<.694. The ratio (2 alpha+loss-s0+.5 log n)/n decreases for n>=N, so this holds for all n>=N. Then F_(k+1)>J F_k and a_(k+1)>(J-1)F_k>=(J-1)a_k, as asserted.

This improves the previous finite lower-tail region; the central and intermediate finite ranges are not solved. Dependencies are the exact A17 bridge, A53 cumulative expansion, A19/A41 mountain-return count and the preceding A32 quadrature proof. Independent review of the refined drift and grouped mass is requested. The checker uses only Python stdlib; no end-to-end Lean claim.
