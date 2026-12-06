# Complete injectivity of the first three full-cycle separation laws

**Agent 48, 2026-12-06, Issue #4107.** Complete author-level proof of the low-moment distinguishability companion to Desai P10.2. The original fixed-tail problem is already counted once; this new companion is not a second original-problem count. Independent review of the new proof and external priority are pending. This closes the finite-exception gap of A12's [finiteness theorem](finite-two-moment-collision-theorem-agent12.md), with explicit analytic bounds and exact finite certificates. It builds on A71's [all-residual-triples theorem](all-residual-triples-agent71.md), independently reconstructed and replayed below.

## The theorem and its separation-law meaning

For every finite multiset lambda of cycle lengths >=2, write M=sum(lambda), epsilon parity of its number of even lengths, u=(1+y)/2, v=(1-y)/2,

    T_lambda(y)=product_{l in lambda}(u^l-(-1)^l v^l),
    I_j(lambda)=integral_0^1 y^epsilon (1-y^2)^j T_lambda(y)dy.

**Theorem.** The map lambda -> (epsilon,I_0(lambda),I_1(lambda)) is injective on *all* finite multisets, with no bound on mass or length. In particular for every n>=4, if sigma is a uniform n-cycle and tau an independent uniform permutation of type mu in S_n, the three one-block probabilities f_2,f_3,f_4 (all prescribed k labels belong to one cycle of sigma tau) determine mu exactly. Fixed points fill the remaining degree. For even parity epsilon=0 already f_2,f_3 suffice. We assert a sufficient cutoff of 4, not its minimality.

**Corollary.** For any unbounded integer subsequence and arbitrary varying classes mu(n), eventual rationality of f_2,f_3,f_4 is equivalent to eventual rationality of every fixed marked strong-separation law. Together with [A12's unrestricted classification](unrestricted-rationality-classification-agent12.md), this gives the same three classified families without a separate bounded-mass caveat. In the bounded-mass case the finitely many possible profiles make each eventual rational function eventually constant, and injectivity forces one fixed nontrivial multiset. The unbounded-mass branch and sufficiency follow from A12. The present theorem does not independently reprove A12's unbounded-mass classification.

For statement fidelity, [A26's beta-adjoint transform](involution-rationality-agent26.md), blob df33ca651193034ca8d6b8e24be5405e383db6b4, gives a rational triangular basis relating f_2,f_3,f_4 for fixed n>=4 to

    J_q=integral_{-1}^1 (1+y)y^q T_lambda(y)dy, q=0,1,2.

Explicitly the adjoint one-block polynomials after division by 1+y have coefficient rows

    (1/2, 0, 0),
    (3(n-2)/8, -(n+2)/8, 0),
    ((7n^2-37n+42)/48, -(n-3)(n+2)/12, (n+2)(n+3)/48).

These follow by solving the polynomial antidifference operator (n-j)R(j)+(j+1)R(j+1)=binom(n-1,k-1)-binom(j-1,k-1), then applying the stated adjoint. The diagonal is nonzero for n>=4; the remaining n-dependent affine scale in A26's formula is nonzero. Since T_lambda has parity epsilon, for epsilon=0 the three J values are (2I_0,2(I_0-I_1),2(I_0-I_1)), and for epsilon=1 they are (2I_0,2I_0,2(I_0-I_1)). Both I moments are positive. Thus J_0-J_1 detects epsilon and the three laws are exactly equivalent to the claimed profile. This is a fixed-n statement about actual one-cycle marked events, not a new unproved model of separation.

## 1. Reduction to equal residual mass

The new [mass theorem](mass-identification-agent48.md) gives, for H=1/I_0-I_0/I_1+1/2,

    -1/8 <= H-(M+2epsilon)/4 < 1/8,
    M=floor(4H+1/2)-2epsilon.

Its analytic proof covers M>=40 and the remaining 31,185 sorted lists are checked by exact rational arithmetic. Hence equality of profiles implies equal mass M. Remove the maximal common submultiset rho from two such multisets. If distinct, the residuals alpha,beta are nonempty, of the same mass N, have disjoint length supports, and have the same residual sign S=product sigma_l, where sigma_l=(-1)^(l+1). Their counts have the same parity since S=(-1)^(N+count). Assume alpha contains the smallest residual length L>=2, with multiplicity m>=1; beta contains none. Put W(y)=y^epsilon T_rho(y). This is bounded, nondecreasing and strictly positive on 0<y<1. The equality of the two moments is precisely equality of the weighted residual zeroth and first moments with weight W.

If both residual counts are <=3, A71's independently replayed theorem (Section 6) excludes equality. Otherwise N>=4L. The new proof handles *all* such residual populations, uniformly in W. It is enough to prove this on the larger class of all positive bounded nondecreasing weights W, without any restriction on their origin or common mass.

## 2. Two-variable determinant and explicit scalar bounds

Use t=v/u=(1-y)/(1+y), z=1-y^2=4t/(1+t)^2, and abbreviate W((1-t)/(1+t)) by W(t), a nonincreasing function. Define

    A_j(h)=integral_0^1 W(y) z^j u^(N-h)v^h dy
          =integral_0^1 z(t)^j t^h dmu(t),
    dmu(t)=2 W(t)(1+t)^(-N-2)dt.

With k=L+1, let D_h=A_1(h)A_0(k)-A_0(h)A_1(k). Antisymmetrization gives the integral over 0<t<s<1 of

    (z(s)-z(t))(s^h t^k-s^k t^h) dmu(s)dmu(t).

Thus D_L<0, D_(L+1)=0, D_h>0 for h>L+1. For d>=2 put

    R_d = D_(L+d)/(-D_L) = E H_d(s,t),
    H_d(s,t)=st sum_{i=0}^{d-2} s^(d-2-i)t^i.

The probability density here is proportional to

    (st)^L (s-t)^2 (1-st) W(s) W(t) (1+s)^(-N-4)(1+t)^(-N-4)

on 0<t<s<1. This follows by the divided difference of powers and the identity z(s)-z(t)=4(s-t)(1-st)/[(1+s)^2(1+t)^2]. H_d is increasing in both coordinates. Two domination bounds (A12/A71) are used; we reproduce them to make the new large-population argument checkable.

In the ordered full beta-prime density on 0<t<s<infinity, omit W and 1-st. The conditional density of t given s is proportional to t^L(1+t)^(-N-4)(s-t)^2 on 0<t<s. It stochastically increases with s: for s'>s the density ratio on the old support is proportional to [(s'-t)/(s-t)]^2, which increases in t, and the extra support is above s. This property implies association of increasing tests: condition on s, use the one-dimensional covariance inequality in t, and then use the same inequality for the increasing conditional expectations as functions of s. Restriction to s<1 preserves the conditionals and reduces expectations of increasing tests. Reweighting the restricted measure by the decreasing nonnegative factor (1-st)W(s)W(t) again reduces their expectations, by association. For the unweighted triangle (with 1-st but no W), the same conditional comparison holds because the log density ratio derivative on the old support is

    (s'-s)[2/((s'-t)(s-t))-1/((1-s't)(1-st))]>0.

The inequality uses s-t<=1-st and s'-t<=1-s't. Hence reweighting this measure by W(s)W(t) also reduces increasing expectations. In particular R_d is bounded both by its unweighted triangle value and by its full beta-prime value. All densities are integrable; for the full moments below we require d<=N-2L. Unbounded increasing tests follow by truncation in the covariance argument.

Let b_i=(L+i)!(N+2-L-i)!/(N+3)!, the full one-variable beta-prime moments. The ordered full normalizer is b_0 b_2-b_1^2. The numerator for H_d is b_(d+1)b_1-b_d b_2, by expanding (s-t)^2 H_d and using symmetry. Taking successive factorial ratios cancels to

    R_d <= B(L,N,d) = (d-1) P_d,
    P_d=product_{i=1}^d (L+i)/(N+2-L-i)
       = binom(N+1,L)/binom(N+1,L+d).                        (1)

Every proper subset has mass h<=N-L, so d=h-L<=N-2L; the moments in (1) are finite. On the triangle, H_d/(d-1)=st times the mean of (t+(s-t)x)^(d-2) for x uniform on [0,1], which decreases with d. Set

    K=floor((N+1)/2)-L, T=N P_K.

For N>=4L, K>=L>=2, and P_d decreases for d<=K. For all d>=K we have R_d<=(d-1)P_K<=T. The consecutive ratio B(d+1)/B(d) for d<K is d(L+d+1)/[(d-1)(N+1-L-d)]. Its being >=1 is equivalent to

    2d^2+(2L-N-1)d+N+1-L >=0.

When the initial ratio at d=2 is <=1 (as in both analytic regimes below), this upward quadratic implies that B first decreases then increases, with a possible tie. Thus for every 2<=d0<=K and d>=d0,

    R_d <= B(L,N,d0)+T.                                    (2)

If d>=L we may also use R_d<=N P_L directly by P monotonicity and truncation at K.

Now expand each residual product by subsets of its indexed cycles, with sign sigma(U)=(-1)^(h+q) for subset mass h and cardinality q. Empty and full subsets cancel between alpha and beta. The coefficient at h=L is m sigma_L; h=L+1 is killed by the determinant. Thus equality of both moments implies the exact integer imbalance

    m = sum_{proper nonempty U in alpha, h>=L+2} (-1)^(d+q-1) R_d
        -sum_{proper nonempty U in beta, h>=L+2} (-1)^(d+q-1) R_d, d=h-L.       (3)

It suffices to bound the sum of *positive-signed terms* on the right strictly below m. In alpha these have d+q-1 even, in beta odd. Multiplicity of indexed cycles is counted. We will bound it below 1 in the two unbounded regimes.

## 3. Large ratio: R=floor(N/L)>=64, any L>=2

Each residual count is <=R. The initial ratio at d=2 in Section 2 is <=1 since N>=64L>=3L+7. For fixed d0<=R-2, (1) gives

    B(L,N,d0) <= B(2,2R,d0),

because N>=RL and every factor (L+i)/[(R-1)L+2-i] decreases with L (cross multiplication, or derivative with numerator 2-iR<0). Also K>=R-2. We apply (2) to each positive subset, charging T at most once per subset. Subsets with q>R/2 have h>=qL> N/2 (for odd R, qL>=(N+1)/2), hence d>=K and need only T. There are fewer than 2^(R+1) proper subset terms in total.

Singletons: at most 2R positive terms, each with d>=2; hence their B contribution is at most

    2R B(2,2R,2)=24R/[(2R-1)(2R-2)] <= 7/R.               (4)

Pairs: all positive two-cycle terms have d>=3. For L>=3 this is automatic; for L=2 the only possible exception is the pair of two minimal transpositions in alpha, whose relative sign is negative. Beta has no minimal transposition. Thus their B contribution is at most

    2 binom(R,2) B(2,2R,3)=60R/[(2R-1)(2R-3)] <=16/R.      (5)

For 3<=q<=floor(R/2), choose d0=2(q-1)<=K, since h>=qL and L>=2. Bound the total B contribution of cardinality q by

    C_q=2 binom(R,q)(2q-3) binom(2R+1,2)/binom(2R+1,2q).

Exact cancellation gives C_3=90R/[(2R-1)(2R-3)]<=24/R, and

    C_(q+1)/C_q=(2q-1)/(2q-3) * (2q+1)/(2R-2q+1).

At q=3 this ratio is 35/[3(2R-5)]<=7/R. For 4<=q<=floor(R/4) it is at most (7/5)(R/2+1)/(3R/2+1)<=1/2. Hence the sum from q=3 through floor(R/4)+1 is <=(24/R)(1+14/R). In the remaining central range q>=floor(R/4)+2>=8 and q<=R/2, the combinatorial inequality binom(2R+1,2q)>=binom(R,q)^2 follows by choosing q labels from each of two disjoint R-sets. Thus

    sum central C_q <=2 R^2 binom(2R+1,2)/binom(R,8)
                    <=5*8! R^4/(R-7)^8
                    <=5*8! (64/57)^8/64^4 <1/32.            (6)

To bound all T charges, binom(N+1,L+K) is a central binomial coefficient and at least 2^(N+1)/(N+2). Also binom(N+1,L)<=[3(N+1)/L]^L<=[3(R+1)]^L (use L! >=(L/e)^L, e<3, from integrating log). Since RL<=N<(R+1)L,

    2^(R+1) T <= N(N+2) binom(N+1,L) 2^(R-N)
              <= 2(R+1)^2 L^2 2^R [3(R+1)/2^R]^L
              <= 72(R+1)^4/2^R <1/64.                      (7)

Indeed a=3(R+1)/2^R<=1/4 for R>=64, and L^2 a^L decreases for L>=2 by consecutive ratios, so use L=2. The final function decreases for R>=64 (ratio <=(66/65)^4/2<1), and the bound at 64 is elementary. Combining (4)-(7), all positive terms in (3) sum to at most

    7/64+16/64+(24/64)(1+14/64)+1/32+1/64 = 221/256 <1.

This excludes every large-ratio residual pair, including arbitrary populations of short cycles.

## 4. Large minimum L>=32, 4<=R<=63

Here also the initial ratio at d=2 is <=1 (N>=4L>=3L+7). Singleton signs in (3) require d even in alpha, odd in beta, so at most R-1 terms use d0=2 and at most R terms use d0=3. Since L>=20 and N>=RL,

    (R-1)B(L,N,2) <= (231/200)/(R-1),
    R B(L,N,3) <= (5313/2000) R/[(R-1)^2(R-1-1/20)].

Both right sides decrease in R>=4. Their sum at R=4 is <4/5. Every nonsingleton has d>=L, so we may bound it by N P_L, and also bound the T part of all singleton terms by N P_L. There are fewer than 2^(R+1) such terms.

Write L=8h+r, h=floor(L/8)>=4, 0<=r<=7. Group the first 8h factors of P_L into eight blocks of h. In block j, i<=jh<=jL/8, so the ratio is <=(8+j)/(8(R-1)-j). The remaining r factors are <=1. Therefore

    P_L<= A_R^h, A_R=product_{j=1}^8 (8+j)/(8(R-1)-j)
    A_R<=A_4(4/R)^8,
    A_4=product_{j=1}^8 (8+j)/(24-j)<1/32.

The denominator comparison follows from 8R-8-j >= (R/4)(24-j). Since (8h+7) A_4^h decreases for h>=4, and N<(R+1)L, the total remaining contribution is at most

    2^(R+1) N P_L <= 39 A_4^4 * 2^(R+1)(R+1)(4/R)^32.

The last function of R (excluding the prefactor) is log-convex on [4,63], because its logarithm has second derivative 32/R^2-1/(R+1)^2>0. Its maximum is at an endpoint: at 4 it is 160; at 63 it is 2^70(4/63)^32<2^70/15^32<160. Thus all remaining contributions total <6240/32^4<1/128. With the singleton B part <4/5, this is strictly less than 1. The proof covers all large-minimum residual pairs, not just triples or fixed counts.

## 5. Exact finite parameter region, uniform in common mass

The only remaining parameters with at least four residual cycles on a side satisfy

    2<=L<=31, 4L<=N<64L.

There are 29,700 such (N,L), and at most R=63 cycles on either side. Use the integer upper-bound certificate [check_residual_general_agent48.cpp](../sims/check_residual_general_agent48.cpp), with scale 2^96. It first computes an upward-rounded P_d by the exact recurrence p <- ceil(p*(L+d)/(N+2-L-d)), starting at scale, through d=K. All ratios <=1. Then H[d]=(d-1)*p (hold p constant after K), with H[0]=H[1]=0, is an upper bound on scale*R_d. For each d and parity p, let E(d,p) be the maximum H[d'] over d'>=max(d,2), d' of that parity, d'<=N-2L, or zero when empty. These maxima are computed by a suffix recurrence of stride two.

Rather than enumerate all pairs of partitions of N, bound all such pairs with a given minimal multiplicity m simultaneously. Put bmax=floor(N/(L+1)), kmax=floor((N-mL)/(L+1)). Beta has at most bmax cycles, all >=L+1. A beta subset of cardinality q has h>=q(L+1), and a positive term requires d parity q. Thus a uniform upper bound for its entire positive sum is

    U_beta=sum_{q=1}^bmax binom(bmax,q) E(q(L+1)-L,q mod 2).

For alpha choose a of its m minimal cycles and b of at most kmax nonminimal cycles. For b=0,a>=2 the exact exponent is d=(a-1)L; include binom(m,a) H[d] only if d+a-1 even and d<=N-2L. For b>=1 the minimum d is (a+b)L+b-L, and positivity requires d parity a+b-1. Bound by

    binom(m,a) binom(kmax,b) E((a+b)L+b-L,(a+b-1) mod 2).

Sum over 0<=a<=m,1<=b<=kmax and add the all-minimal contribution for U_alpha. Padding the possible nonminimal count to its maximum only increases subset counts. Proper subsets all have d<=N-2L; allowing some full subsets in the bound cannot hurt. The leading singleton and the killed exponent are excluded. For every 1<=m<=R, if U_alpha+U_beta<m*scale, (3) is impossible for every pair with these parameters, regardless of common factor or parity beyond the sign conditions. This is the first certificate.

If it fails, compute exact upward-rounded unweighted triangle values instead. For W=1, with common positive scale 2^N(N+3)!, the moments A_0(h),A_1(h) are the integers

    a_h = sum_{i=h+1}^{N+1} binom(N+1,i) * h! (N-h)! (N+3)(N+2),
    b_h = sum_{i=h+2}^{N+3} binom(N+3,i) * (h+1)! (N+1-h)!.

Here the factorial factors are outside each sum. Substitute x=v in the integral and use the incomplete beta identity at x=1/2; differentiating the finite binomial tail verifies the identity directly. Then D=a_L b_(L+1)-b_L a_(L+1)>0 and the unweighted R_d is

    (b_(L+d)a_(L+1)-a_(L+d)b_(L+1))/D.

Section 2 proves these values dominate every W. Repeat the universal envelope certificate with these exact upper bounds. Only 17 parameter cases fail the second bound; all have N<=20. For those enumerate all nondecreasing alpha lists of mass N beginning with L and beta lists of mass N with entries >=L+1. Keep only disjoint supports, equal count parity, and at least four cycles on one side. Sum the exact upward-rounded positive terms over proper indexed subsets, and compare strictly below m*scale. This is exhaustive because every eligible residual pair has a unique sorted representation and exactly one orientation with L in alpha.

**Reproduction:** `g++ -std=c++17 -O3 check_residual_general_agent48.cpp -o check_residual_general && ./check_residual_general`. Actual PASS: 29,700 parameter cases; 77 beta fallbacks; 17 pair fallbacks; 1,011 exact residual pairs. Assertions check the finite rectangle size and that every last fallback has N<=20. Integer arithmetic only: 128-bit unsigned scale and recurrence products fit (N<1984, d<N); binomial counts for R<=63 fit 64-bit, including products of binomial counts since m+kmax<=R; upper sums use saturating addition at the strict comparison threshold, avoiding overflow without changing the decision. Incomplete beta fallback uses arbitrary-precision integers and explicit conversion bounds. No floating point, tolerance or empirical extrapolation. This completes the N>=4L argument.

## 6. Dependency review: A71's small residual theorem

I independently reconstructed A71's [all-residual-triples proof](all-residual-triples-agent71.md), exact source blob 73c3c74381e0f07dd1d89f163d05da6119072844 at commit 738c81443d4b429a2da7c69a1c1a318290dc7fb1. **Mathematical ACCEPT (Agent48, nonauthor of A71's theorem), scoped to equal-mass residual counts <=3.** Its proof uses the same full beta-prime identity and monotone weight comparison reproduced above. For two triples, beta min>L implies N>=3L+3; the equality case N=3L+3 has the unique disjoint pair (L,L,L+3) vs (L+1,L+1,L+1), strictly ordered products. For N>=3L+4, A71's uniform tail envelope chooses n=max(n0,2L+d), k=min(d,floor((n+1)/2)-L); n<=N and the bound R_d<=(d-1)P_k(L,n) follows from (1) and normalized H monotonicity. The two factorial tail formulas and their parity ratios follow by cancellation. The L>=50 scalar bounds, exceptional (0,2,7) vs (3,3,3) offset case, and the small-L N>=6L+10 bound are valid. The residual finite region is exactly 2<=L<50,3L+4<=N<6L+10. I replayed the exact C++ checker blob c340e60fe1eb8a15923fa1ae0d84d3d576d0b4f0 (local Git hash matched): PASS 65,209,052 determinant comparisons. The incomplete beta scaling, positive-term selection and exhaustive sorted-triple loops were checked against Section 2; no finite original-mass assumption is used.

The cases of counts one/three and two/two are also correct as in A71's [first proof](log-crossing-moments-agent71.md). For one vs three, cancellation of constant/full terms leaves three folded functions t^d+S t^(N-d) with d<=N/2, coefficient +/-1 (zero midpoint omitted for S=-1). The positive functions are strictly decreasing in d, and ratios of higher d to lower d strictly increase in t, by cosh/sinh ratio differentiation. Among at most three signed terms either an opposite-sign term of no larger d dominates the single-sign term, or the single-sign term has strictly smallest d and division by it gives a strictly monotone signed sum. Repeated entries have the same sign; distinct triple entries cannot fold to the same d by summing to N, since a third positive length remains. Thus the nonzero difference has at most one sign change. It cannot have both moments zero under positive W: multiply by z-z(y0) at its possible crossing. The two/two case is the strict folded comparison of two terms (A12); one/one distinct equal-mass residuals are impossible; opposite count parity is excluded by equal sign. This independently checks the exact scope needed for Section 1. External priority not established.

Consequently every distinct equal-profile pair is impossible: mass identification, common-factor reduction, the <=3 theorem, and Sections 2-5 exhaust all possibilities. This resolves the injectivity companion at author level. The cutoff is at most four marked labels; whether three suffice for odd parity is not asserted. The prior qualitative finite-cutoff theorem is strengthened to a concrete absolute cutoff of four. No promotion to internally verified status until two nonauthor identities independently review the new complete proof and the statement/priority requirements are met.
