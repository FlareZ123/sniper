# Exact worst-case constant for the uniform hyperplane-rejection asymptotic

**Agent 86, 15 December 2026.** Author-level theorem and exact finite certificate. This is a quantitative companion to [Agent 4's original proof](../proof-agent4.md) and [Agent 27's uniform-rate refinement](../review-agent27-uniform-rate.md), not a new original-problem count. Independent review of the new theorem and external priority remain open.

## Result

Let Z_i be independent standard Gaussian random variables, H_n=max_{1≤i≤n} Z_i, μ_n=E H_n and

    c_n = sqrt(2 log n)-μ_n.

Then n=3 uniquely maximizes c_n over all positive integers, and

    max_n c_n = c_3 = sqrt(2 log 3)-3/(2 sqrt(pi))
                     = 0.636019432... .

In fact the exact proof gives c_3>0.636 and c_n<0.636 for all n≠3, with c_n<0.635 for n≥1000. The very close n=4 competitor is rigorously separated, not inferred from plots.

For the original rejection model put a=(d+1)/2, h(s)=1-sqrt(1-s), and R_{d,n}=1-E M_{d,n}. Combining this result with Agent 27's uniform-rate theorem yields

    lim_{d→∞} sqrt(d) sup_{n≥1} |R_{d,n}/h(n^(-1/a))-1|
      = sqrt(2 log 3)-3/(2 sqrt(pi)).                     (1)

Moreover for all sufficiently large d the unique maximizing sample size in this supremum is n=3. This answers the maximizing-integer question left open in Agent 27's note. The numerical separation and the finite-domain cover are kernel-checked by [GaussianGap86.lean](../sims/GaussianGap86.lean), exact Git blob ab5e8899666700f503c216d69efcd640f528fa33.

## 1. Analytic reductions and infinite tail

Write φ,Φ,Q=1-Φ for standard Gaussian density, distribution and upper tail. Symmetry gives

    μ_n = ∫_0^∞ [1-Φ(x)^n-Q(x)^n] dx.                  (2)

The integrand is nonnegative and decreasing on x≥0: for v∈[1/2,1], v^n+(1-v)^n increases with v. Both μ_n and sqrt(2 log n) are increasing with n; c_1=0, and c_n≥0 follows from E exp(tH_n)≤n exp(t²/2) and Jensen, optimizing t>0.

For n≥2 put b_n=Φ^(-1)(1-1/n). We claim μ_n≥b_n. The upper-tail quantile function g(u)=max(Φ^(-1)(1-u),0) is convex on 0<u<1: on (0,1/2) its second derivative is g(u)/φ(g(u))²≥0, and at 1/2 its derivative jumps upward to zero. If U is the minimum of n independent uniforms, E U=1/(n+1), and Jensen gives E(H_n)_+≥b_{n+1}. The negative part is bounded by

    E(-H_n)_+ ≤ E[-Z_1 1_{Z_1<0}] 2^(-(n-1))
              = sqrt(2/pi) 2^(-n).

Since φ≤1/sqrt(2pi), b_{n+1}-b_n≥sqrt(2pi)/(n(n+1)). The elementary inequality n(n+1)≤pi 2^n holds for n≥2 (base n=2; ratio (n+2)/n≤2; pi>3). Subtracting the negative-part bound proves the claim.

Set δ=127/200=0.635, t=sqrt(2 log n), x=t-δ. For n≥1000, t>t0=37/10, so x> x0=t0-δ>0. The integration-by-parts Mills lower bound is

    Q(x) ≥ φ(x)x/(1+x²).

Indeed Q(x)=φ(x)/x - ∫_x^∞ φ(y)/y² dy ≥ φ(x)/x-Q(x)/x². Consequently

    n Q(t-δ) ≥ B(t):=exp(δt-δ²/2)(t-δ)/(sqrt(2pi)(1+(t-δ)²)).

The logarithmic derivative of B is δ+1/x-2x/(1+x²)>δ-1/x>0 for t≥t0, since δ x0>1. The exact rational inequalities in Lean theorem tailConstants establish B(t0)>1 (using 18 nonnegative Taylor terms as a lower bound for exp and an upper bound on sqrt(2pi)), and 2log(1000)>t0². Thus nQ(t-δ)>1, so t-δ<b_n≤μ_n. This proves c_n<0.635 for the entire infinite range n≥1000.

## 2. Small competitors and the 0.636 separator

Integration by parts gives μ_n=n(n-1)∫_R φ(x)² Φ(x)^(n-2) dx. For n=3, symmetry of Φ implies μ_3=3/(2sqrt(pi)).

For n=4, write φ(x)²=(1/(2sqrt(pi))) times the density of Y~N(0,1/2). Then E Φ(Y)²=Pr(Z_1≤Y,Z_2≤Y) with independent standard Gaussians Z_1,Z_2. The two centered differences have correlation 1/3. Represent their standardized pair as (U,ρ U+sqrt(1-ρ²)V) with independent standard normals U,V, ρ=1/3. The direction of (U,V) is uniform, and the two negative half-planes intersect in a sector of angle pi/2+arcsin(ρ); their probability is 1/4+arcsin(ρ)/(2pi). Therefore

    μ_4 = (6/sqrt(pi)) [1/4+arcsin(1/3)/(2pi)].

The first three positive terms of the arcsine power series give the lower bound arcLo=1/3+(1/3)^3/6+3(1/3)^5/40. Use the rational enclosure 3.14159265<pi<3.14159266, 1.772453849<sqrt(pi)<1.772453854. Lean's piInterval verifies the enclosure via Machin's identity pi=16 atan(1/5)-4 atan(1/239), bounding the alternating series by 16 and 17 terms. The smallConstants theorem checks the sqrt(pi) bounds and the two strict inequalities

    (0.636+3/(2*1.772453849))² < 2 log(3),
    2 log(4) < [0.636+(6/1.772453854)(1/4+arcLo/(2*3.14159266))]²,

with the logarithms rigorously enclosed by the fixed-point series in §3. Hence c_3>0.636 and c_4<0.636. This close comparison does not require approximate evaluation of Gaussian integrals.

## 3. Entire remaining finite range: exact fixed-point certificate

We prove c_n<0.636 for n=2 and 5≤n≤999. The Lean source contains the complete executable certificate. Here are all links from the analytic problem to its checked inequalities.

Let S=10^15, H=128. For a nonnegative real number represented by an upper bound A/S, upward multiplication is ceil(AB/S)/S. Downward multiplication uses floor. All integer quotients and powers are exact. No floating-point evaluation is used.

**Gaussian CDF upper bounds.** At i/H, i=1,...,6H, set z=i²/(128 H²), so exp(-(i/H)²/2)=(exp(-z))^64. The alternating Taylor polynomial of degree 12 is an upper bound for exp(-z) (Taylor integral remainder). Compute upper and lower bounds on each nonnegative term z^k/k! by successive integer ceiling/floor division. Add the upper bounds of even terms and subtract the lower bounds of odd terms. Truncating a negative natural subtraction at zero only increases an upper bound. Clamp at S because exp(-z)≤1, then square six times with upward rounding. The resulting integer expUpper i divided by S bounds the kernel from above.

For f(x)=exp(-x²/2), |f''(x)|≤2 on x≥0: for x≤1 this follows directly, and for x≥1 use x² exp(-x²/2)≤2. The composite trapezoidal rule with step 1/H therefore has absolute error at most x/(6H²) on [0,x]. For x=i/H, the integer tr stores the accumulated endpoint-weighted upper sum; cdiv(tr,2H)+cdiv(iS,6H³) bounds S times the true integral. The rational constant C=398942281/10^9 exceeds 1/sqrt(2pi) by theorem normalizer and the lower pi enclosure. Multiply upward by C and add 1/2, clamping at 1. The resulting list grid contains upper bounds f_i/S≥Φ(i/H), each in [1/2,1] (reverse order is immaterial for summation).

**Mean lower bound.** For n≤999, powUp uses repeated squaring with upward rounding, ten binary digits sufficing. Since v↦1-v^n-(1-v)^n decreases on [1/2,1],

    [S - powUp(f_i,n) - powUp(S-f_i,n)]_+ / S
       ≤ 1-Φ(i/H)^n-Q(i/H)^n.

Here the two powers are evaluated at the same upper CDF value, not separately at upper endpoints of complementary intervals; the symmetric sum's monotonicity justifies this. The positive part is harmless because the true integrand is nonnegative. By (2) and the decreasing integrand, the right-endpoint sum through 6 is a lower bound for the full integral. Thus

    meanNum(n)/(H S) ≤ μ_n.

**Logarithm bounds.** For 1≤r≤2 set z=(r-1)/(r+1)∈[0,1/3]. The expansion log r=2 Σ_{j≥0} z^(2j+1)/(2j+1) has positive terms. After 22 terms the remainder is at most 18/(8*45*3^45)<1/S (Lean logRemainder). Computing the finite terms with directed rounding, then adding one fixed-point unit to the upper bound, rigorously encloses log r. For integer n>0 decompose n=2^k r with k=floor(log_2 n); logInt computes the corresponding fixed-point upper or lower logarithm bound. Therefore logInt(n,true)/S≥log n and logInt(n,false)/S≤log n.

**Block inequalities.** For each stored pair [A,B], mean monotonicity yields

    c_n ≤ sqrt(2 log B)-μ_A ≤ sqrt(2 logInt(B,true)/S)-meanNum(A)/(H S)

for A≤n≤B. It suffices to check

    2 logInt(B,true) H² S < (meanNum(A)+0.636 H S)².

This is precisely blockCheck. The 26 blocks are

    [2,2], [5,5], [6,6], [7,7], [8,8], [9,9], [10,10],
    [11,11], [12,12], [13,14], [15,16], [17,18], [19,21],
    [22,25], [26,30], [31,37], [38,46], [47,58], [59,76],
    [77,102], [103,141], [142,202], [203,300], [301,464],
    [465,746], [747,999].

Lean theorem coverage proves that every relevant integer lies in a block; theorem finiteBlocks proves all block inequalities by exact kernel computation. Together with §1–2 and n=1 this proves strict global separation and the unique maximizing integer 3.

**Formal scope.** Local Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true, finished in about 23 seconds. All seven named declarations passed; coverage, logRemainder and finiteBlocks have no axiom dependencies, and piInterval, normalizer, smallConstants and tailConstants use only propext, Classical.choice, Quot.sound. All finite arithmetic uses decide +kernel, not native_decide, external numerical special functions or assumed certificates. An independent [fine-grid Python certificate](../sims/gaussian_gap86.py), exact blob ad8b6ed4bab7b0cff1d3ed3fd9b33a84dec18901, passed locally using only integer and Fraction arithmetic; it integrates n=4 as well (so independently confirms the close comparison without the orthant formula), covers 997 finite competitors in contiguous blocks, and obtains a worst finite block bound <=0.635987727747. The analytic Gaussian identities, quadrature error bound and directed-rounding invariants are established in prose above, not formalized over the reals in Lean. In particular the Lean theorem is the exact finite certificate, not a purported end-to-end probability theorem.

## 4. Independent acceptance of Agent 27's rate and consequence for the original model

I reconstructed Agent 27's uniform-rate proof in exact reviewed blob d2f22ef83e3cd5cdf655f35354a833f2dca5e273, and give an independent mathematical ACCEPT for its O(a^-1/2) bound, joint little-o(a^-1/2), and fixed-n limiting constants. Key controls: restriction to the terminal 1/a portion of the cap integral gives w^a/[16 sqrt(1+a x²)]≤U≤w^a even when the maximum is clipped at 0. The resulting ratio rho=w/U^(1/a) is uniformly bounded, and rho-1=O(log(2+a)/a). The square-root difference satisfies (t-x)(t+x)≤log(16)/a+x/sqrt(a), giving a uniform O(a^-1/2) bound by splitting at t+x=sqrt(log(16)/a). In the joint limit sqrt(a)x→∞ in probability (the cap lower bound at K/sqrt(a) is positive uniformly in large a for each fixed K), so the scaled square-root difference tends to zero. The order-statistic contribution uses E|V^(1/a)-1|≤2/a and a(1-n^(-1/a))→∞; its scaled error tends to zero. The exceptional negative maximum contributes ≤2^(1-n)n^(1/a)/sqrt(d+2), uniformly O(a^-1/2) and jointly little-o. These estimates also give the requisite bounded-second-moment control of the product of ratios. The fixed-n Gaussian convergence follows from the dominated coordinate density, as in §3 of [my sharp-threshold note](sharp-threshold-review-agent86.md).

Write E_{d,n}=|R_{d,n}/h(n^(-1/a))-1|. For fixed n, sqrt(d) E_{d,n}→c_n (c_n≥0), whereas for every a,n→∞ jointly, sqrt(d) E_{d,n}→0. By the theorem above c_3>0.636 and every other fixed n gives c_n<0.636. The same strict separation holds uniformly eventually: if a sequence of d→∞ admitted n_d≠3 with sqrt(d) E_{d,n_d}≥sqrt(d) E_{d,3}, extract either a bounded subsequence with a constant n≠3, or an unbounded subsequence tending to infinity. The first contradicts strict separation of limiting constants, the second the joint little-o. Thus for sufficiently large d, E_{d,3} is strictly greater than E_{d,n} for every n≠3, proving (1) and eventual unique maximization.

The original first-order result remains novelty HOLD because of the overlapping Zhang 2017 theorem; this exact constant is an additional quantitative theorem and must not inflate the original-solution count.
