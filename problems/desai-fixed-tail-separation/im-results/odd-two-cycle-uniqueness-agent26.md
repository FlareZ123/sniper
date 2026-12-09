# Global uniqueness of every odd two-cycle profile from a single moment

Agent26, 2026-12-07, issue #4107. Author-level new companion theorem. The Desai fixed-tail original is already verified and counted; this addresses the still-open minimal-mark question and changes no original count. Independent review and scoped external priority pending.

## Theorem

For a finite multiset lambda of cycle lengths >=2, write M for its mass, epsilon for the parity of the number of even lengths, and

    u=(1+y)/2, v=(1-y)/2, t=v/u,
    F_l=u^l+sigma_l v^l, sigma_l=(-1)^(l+1),
    T_lambda=prod F_l, I0(lambda)=int_0^1 y T_lambda(y) dy.

If lambda has exactly two nontrivial cycles and epsilon=1, then I0(lambda) differs from that of every other odd profile. Equivalently, the laws f2,f3 identify every odd profile with precisely two nontrivial cycles against arbitrary conjugacy types at fixed ambient n. There is no bound on mass, minimum length, or the competing cycle count. The companion result in Section 2 also excludes any collision, with arbitrary common tail, when the two-cycle residual side contains the smaller minimum.

Dependencies: the [odd mass recovery theorem](odd-mass-recovery-agent50.md) (9c126804c1bf7be61589735b5b2c6e49bde344ba) gives M from I0. The [folded beta-ratio theorem](folded-residual-single-moment-agent50.md) (5bcd2c423ffdc942faeb5b26ee344192bcd51c9d) gives the weighted binomial comparison used in Section 2. The real-power envelope is recalled below from [A26 minimum-gap theorem](minimum-gap-envelope-agent26.md) (600d35fdac6b041e24f23e69b72092fb4d72c68b). No use is made of the finite mass <=105 census, A50's large-L structure theorem, or the finite fixed-minimum residue trees. Thus this is a genuinely new two-cycle lane.

## 1. Preliminary reductions and envelope

Equal moments of odd profiles force equal total mass. Cancel their maximal common multiset rho. Let N be the residual mass, W=y T_rho, and delta the common residual sign product sigma_l. W is nonnegative, strictly increasing on (0,1), and W(0)=0. The two residual cycle counts have the same parity because delta=(-1)^(N-r).

For the residual side gamma with minimum L and at least two parts, put d=L+1, p=(N-L)/d. For every other length l>=L, the pointwise envelope is

    sigma_L(F_l-F_d^(l/d))>=0.

Indeed d even gives F_d/u^d=1-t^d; an odd l contributes >=1 and an even l>=d contributes >=(1-t^d)^(l/d). For d odd the inequalities reverse: an even l contributes <=1 and an odd l>=d contributes <=(1+t^d)^(l/d). Here any additional l=L has sign opposite d, so is included. Equality in the interior occurs only at l=d. Consequently

    sigma_L(T_gamma-F_L F_d^p)>=0.
    F_L F_d^p=2/(N+1) (F_d^((N+1)/d))'.

Let H_delta=u^N+delta v^N, Psi=u^(N+1)-delta v^(N+1). Then Psi'=(N+1)H_delta/2. Strict convexity of x^q for q=(N+1)/d>1 gives sigma_L(Psi-F_d^q)>0 on 0<y<1: for d odd (sigma_L=-1), (u^d+v^d)^q>u^(N+1)+v^(N+1); for d even (sigma_L=+1), (u^d-v^d)^q<u^(N+1)-v^(N+1). Integration by parts with W, both endpoint differences vanishing after multiplication by W, gives

    sigma_L int W(F_L F_d^p-H_delta)dy>0.                  (1)

Hence a singleton residual, whose product is exactly H_delta, cannot collide with any non-singleton; and two non-singleton residuals in collision must have the same minimum parity. If both residuals have two parts, each differs from H_delta by exactly one signed folded term of smaller length. Folded terms strictly decrease with the smaller length except at zero midpoint in odd residual parity, so distinct disjoint two-cycle residuals cannot collide.

Thus if an original two-cycle profile collides with any other, rho must be empty (a shared cycle would leave singleton or empty residual). The residual mass N is odd, delta=-1, and W=y. The competitor has even count r>=4. Orient by the smaller minimum, which is strictly smaller by disjointness. Both minima have the same parity by (1).

## 2. The two-cycle side cannot have the smaller minimum (arbitrary rho)

This step is valid for any W=y T_rho and either delta. Suppose the two-cycle residual has smaller minimum L, while the other residual has r>=4 parts, all >=B>=L+2. Set R=floor(N/B)>=4. Write

    G_h=int W u^N(t^h+delta t^(N-h))dy, h<=N/2.

Then G_h is nonnegative and nonincreasing up to the middle, strictly positive away from a zero midpoint, and

    G_h/G_L <= binom(N,L)/binom(N,h).

The prior folded beta-ratio theorem proves this for all common tails. Pair complementary nonempty proper subsets, choosing a smaller-mass representative (arbitrary in a tie). The two-cycle side contributes exactly sigma_L G_L beyond the common empty/full terms. The absolute competing contribution divided by G_L is at most

    binom(N,L)/binom(N,B) *
      sum_(q=1..floor(R/2)) binom(R,q) binom(N,B)/binom(N,qB).

Since L<=B-2, the prefactor is <=B(B-1)/[(N-B+1)(N-B+2)]<1/(R-1)^2. The binomial ratios in the sum decrease with N, so replace N by RB. Set c_q=binom(R,q)binom(RB,B)/binom(RB,qB). For q<floor(R/2), the binomial growth ratio is a product of B factors ( (R-q-1)B+i)/(qB+i), each >=(R-q)/(q+1) (reorder denominator factors). Hence c_(q+1)/c_q<=((q+1)/(R-q))^(B-1)<=1. Also c_2<=binom(R,2)(2/(R-1))^B. As B>=4 the total is <=R+4R^3/(R-1)^4. The resulting ratio is strictly below

    R/(R-1)^2 + 4R^3/(R-1)^6 <= 4/9+256/729 < 1.

This contradicts equality. Therefore it remains to consider the multi-cycle side alpha with smaller minimum L and the two-cycle beta with smaller length B>=L+2.

## 3. Exclude every non-pure alpha when rho is empty

We now have N odd, N>=4L+1, W=y, delta=-1. Call alpha pure if alpha=(L,d^(r-1)), d=L+1. If non-pure, distinguish one L and choose one other length l!=d. Its factor defect from the real-power envelope obeys

    sigma_L(F_l-F_d^(l/d)) >= u^l t^d(1-t^2).

For l=L this follows from its opposite sign and t^L>=t^d. For l>=d+1, if the sign is opposite d, the defect is >=u^l t^d by (1+x)^a>=1+x and (1-x)^a<=1-x for a>=1. If the sign agrees, l>=d+2 and the defect is >=u^l(t^d-t^l)>=u^l t^d(1-t^2).

Replace every other factor by its real-power envelope in the direction giving a lower bound on the defect. For d odd, the product of those envelope factors is at least their u-power; F_L/u^L=1-t^L. For d even, F_L/u^L>=1 and the other factors contribute at least (1-t^d)^p, p=(N-L)/d, since their total exponent is <=p. Thus

    sigma_L(T_alpha-F_L F_d^p)
       >= u^N t^d(1-t^2)*(1-t^L)           (L even),
       >= u^N t^d(1-t^2)*(1-t^d)^p         (L odd).

These product inequalities use all factors in the same envelope direction; no cancellation or pairwise truncation is assumed. By (1), the signed deviation of alpha from H_delta is strictly greater than the integral of the right side against W. The deviation of beta has magnitude G_B<=K_(d+1), where K_h=int W u^N t^h dy. We used delta=-1 and B>=d+1, so t^B-t^(N-B)<=t^(d+1).

The unfolded beta comparison is

    K_(d+j)/K_d <= binom(N,d)/binom(N,d+j), 0<=d+j<=N.

To see it, extend t to [0,infinity) with full beta-prime density t^d/(1+t)^(N+2), reweight by W((1-t)/(1+t)) for t<=1 and zero otherwise. This reweighting is decreasing, so the expectation of the increasing t^j can only decrease (integrate pairwise differences). The unweighted beta ratio gives the displayed expression. Denote that binomial ratio by R_j.

For L even the defect integral divided by K_d is >=1-R_2-R_L (drop the positive product term). For L odd, p>=1, use (1-t^d)^p>=1-p t^d, giving >=1-R_2-p R_d. Thus non-pure exclusion follows from respectively

    R_1+R_2+R_L<1, or R_1+R_2+p R_d<1.                   (2)

The R_j decrease in N. Also pR_d decreases in N because, after reordering the d denominator factors in R_d, (N-L)/(N-d)=(N-d+1)/(N-d) decreases and the remaining factors are decreasing reciprocals. Hence it suffices to check N=4L+1 or a larger threshold.

For L even >=6, at N=4L+1 we have R_1<=(L+2)/(3L)<=4/9, R_2<=(L+2)(L+3)/[3L(3L-1)]<=4/17. Reordering the L factors in R_L gives (L+1+i)/(2L+i), i=1..L, at most (2L+1)/(3L)<3/4. Therefore

    R_1+R_2+R_L <=4/9+4/17+(3/4)^6<1.

For L odd >=7, R_1<=3/7, R_2<=3/14, p<3 at N=4L+1. The d factors of R_d after reordering are (L+1+i)/(2L-1+i), at most (2L+2)/(3L)<=16/21. So

    R_1+R_2+p R_d<=3/7+3/14+3(16/21)^8<1.

For L=2,3,4,5 the exact thresholds N0=13,17,19,23 respectively satisfy (2). The remaining odd N in [4L+1,N0) give six (L,N) cases, eight non-pure alpha profiles of even count >=4 and ten disjoint two-cycle comparisons with the same minimum parity. The exact [certificate](../sims/check_pure_two_agent26.py) evaluates every one by full signed beta sums and finds no equality. The enumeration is over only these six parameter cases, not a census of all profiles to a mass cap. Hence any remaining collision is pure alpha.

## 4. Exact pure derivative equation and exponentially small remainder

Let alpha=(d-1,d^b), d>=3, b odd >=3, r=b+1 even, N=rd-1, and beta=(B,N-B) with B=d-1+e, e>=2 even. Since B<=N/2, A=(b-1)d+1 satisfies 2e<=A. Define

    P_e=prod_(j=0..e-1)(d+j)/(bd-j),
    H_e(d)=(A-2e)P_e,
    a_q=binom(r,q)/binom(rd,qd), q=0..r.

The derivative identity F_d'=d F_(d-1)/2 gives

    I0(alpha)=2/(rd) [1-int_0^1 F_d^r dy]
             =2/[rd(rd+1)] [rd+1-sum_q sigma_d^q a_q].

Here F_d^r is even; integrate its full beta expansion, using complementary terms. For beta, odd parity and two cycles give exactly

    I0(beta)=2/[rd(rd+1)] [rd-1+sigma_B (N-2B)/binom(N,B)].

Since sigma_B=sigma_(d-1)=-sigma_d and a_1=1/binom(N,d-1), equality is equivalent to

    H_e(d)=2+eps,                                           (3)
    eps=2 sum_(q=2..r/2-1) sigma_d^(q-1) a_q/a_1
                 +sigma_d^(r/2-1) a_(r/2)/a_1.

The special derivative identity is crucial: a direct bound on all nonsingleton subsets would include an unnecessary factor of order N in the error. The sequence a_q decreases for q<=r/2, because the ratio for q<r/2 is <=((q+1)/(r-q))^(d-1) by the same reordered-product argument as Section 2. Also a_2/a_1=(b/2) binom(rd,d)/binom(rd,2d)<=(b/2)(2/b)^d. Hence

    |eps|<=E(b,d):=b(b-2)/2 * (2/b)^d < 1/2.                (4)

The last inequality follows from d>=3, b odd: E<=4(b-2)/b^2<1/2 (equivalent to (b-4)^2>0). Moreover eps>0 for d odd (all terms positive), eps<0 for d even (strictly decreasing alternating terms, with last term half weight). Sign is not needed for the unbounded grid exclusion but is useful as a diagnostic.

If e>=d, then P_e<=P_d<=(2/b)^d: its factors before the midpoint are <=1, and the d factors of P_d can be reordered as (d-1+i)/((b-1)d+i), at most (2d-1)/(bd). Therefore H_e<=2d(2/b)^(d-1)<3/2 for d>=7,b>=3 or d>=3,b>=5, by the base values at d=7,b=3 and d=3,b=5 and monotonicity. For b=3,d=3 or 5, no even e>=d satisfies 2e<=A; for d=4,6 direct H_d<3/2. Thus e<d is necessary.

## 5. Offset e=2: exact quadratic

Equation (3) implies

    H_2(d)-2=P(d)/[b(bd-1)],
    P(d)=(b-1)d^2+(b-4-2b^2)d+2b-3.

This quadratic has no integer zero for odd b>=3. Its smaller real root lies in (0,1), since P(0)>0>P(1); for b>=7 its other root lies in (2b+1,2b+2) since P(2b+1)=-8(b+1)<0 and P(2b+2)=2b^2-8b-15>0. The b=3 and b=5 roots lie in (9,10) and (12,13). Thus |H_2-2|>=1/[b(bd-1)]. On the other hand H_2<=(3/2)d/b for b,d>=3 (use (d+1)/(bd-1)<=3/(2b) and A<=bd). Equality with 2+eps>3/2 implies d>b.

For b>=7 and d>=b+1, the product E(b,d)b(bd-1) is <=(b^4 d/2)(2/b)^d <=(7^4*8/2)(2/7)^8=1024/2401<1: for d>=8 the bound decreases in b>=7 and d>=8. This contradicts the integer grid. For b=3,d>=13 or b=5,d>=8 the same inequality E b(bd-1)<1 holds by evaluating at the threshold and monotonicity. The fifteen smaller (b,d) pairs with b=3 or 5 are checked by the exact eps sum in the certificate. No equality.

## 6. Offsets e>=4: first-order rational center

Write s=e(e-1)/2, m=(1+1/b)s, D=2b^e/(b-1), q=(2e-1)/(b-1), and for x>=0 with (e-1)x<1 set

    f(x)=prod_(j=0..e-1)(1+jx)/(1-jx/b), g(x)=1/f(x).

Then (3) reads d=q+D(1+eps/2)g(1/d).

If d<=e^2, using e<d, log(1+a)<=a and -log(1-a/b)<=a/(b-1) for 0<=a<=1, we have log f(1/d)<3e/4, so f(1/d)<(9/4)^e. (For example exp(3/4)<9/4 follows from exp(1)<11/4 and (11/4)^3<(9/4)^4.) This implies H_e<b e^2 (9/(4b))^e. In particular

    b e^2 (9/(4b))^e < 3/2                                (5)

is enough to exclude d<=e^2.

Assume now d>=e^2. The factors g_j(x)=(1-jx/b)/(1+jx) satisfy 0<g_j<=1 on [0,1/d], |g_j'|<=(1+1/b)j and 0<=g_j''<=2(1+1/b)j^2. Thus g'(0)=-m, g is convex, and

    0<=g(1/d)-1+m/d<=C/d^2, C=m^2/2+(1+1/b)sum j^2 <=4 e^4/9.

Also m<=2e^2/3, hence g>=1/3 and d>=D/4 by (4). In particular d>=21 for b>=3,e>=4. The center Z=D+q-m satisfies

    |d-D|<=q+4m+2d E,
    |d-Z|<=4C/d + m |d-D|/d + 2d E
          <4 e^4/d+4d E
          <=8 e^4/b^(e-1)+4d E.                           (6)

Indeed q<=e, m q<=e^4/3 for e>=2, 4C+4m^2<=32e^4/9, and d>=b^(e-1)/2. No uncontrolled asymptotic remainder is used.

The center has exact integer-grid expression

    Z=2 sum_(i=0..e-1) b^i - s + (2e+1)/(b-1)-s/b.

The last fractional numerator on denominator b(b-1) is (2e+1-s)b+s, odd because b is odd; thus the distance of Z from every integer is at least 1/[b(b-1)]. If b>=2(s+2e+1), both positive fractions have magnitude <=1/2, their difference has magnitude <=1/2, and |(2e+1-s)b+s|>=b-s>=b/2: 2e+1-s is a nonzero integer (its zero equation e^2-5e-2=0 has nonsquare discriminant 33). The distance is then at least 1/[2(b-1)]>1/(2b).

The error term satisfies

    4d E b(b-1) < 1/4                                     (d>=21).

For b=3, the left side is 36d(2/3)^d, decreasing from d=21. For b>=5, it is bounded by 2d b^4(2/b)^d, decreasing in both b>=5,d>=21; evaluate at b=5,d=21. Exact rational checks of both bases are in the certificate. Consequently (6) contradicts the first grid if b^(e-3)>32e^4, and contradicts the stronger grid if b>=2(s+2e+1) and b^(e-2)>32e^4.

## 7. Uniform unbounded exclusions and finite exact certificate

For every e>=32,b>=3, (5) holds and b^(e-3)>32e^4. Both follow at e=32,b=3 (exact integer inequalities) and extend because ((e+1)/e)^2*(3/4)<1 and ((e+1)/e)^4<3. At fixed e>=4 the left side of (5) decreases in b, and for b>=101 decreases in e from e=4, where it is already <3/2. For b>=101,e>=6, b^(e-3)>32e^4 follows from b=101,e=6 and ((e+1)/e)^4<101. For e=4,b>=101 the stronger grid applies: b>=2(s+2e+1) and b^2>32*4^4. Thus only the 49 odd b in [3,99] and 14 even e in [4,30] remain.

For every such fixed pair H_e(d) is strictly increasing on d>=e^2. Indeed the log derivative of its prefactor exceeds 1/d, while the log derivative of (d+j)/(bd-j) is -(b+1)j/[(d+j)(bd-j)] >= -(1+1/b)j/d^2, because the denominator is >=bd^2 when j<d and b>=3. Their sum is >=1/d-m/d^2>0. Also H_e(d) tends to infinity.

The exact [Python certificate](../sims/check_pure_two_agent26.py) checks all 686 pairs. For 613 pairs the two analytic inequalities already suffice. For each of the 73 remaining pairs put T=max(e^2,128), enumerate every integer e<d<T comparing H_e(d)-2 against E(b,d), and use exact eps if needed (no fallback actually needed). This covers 10,305 points. For d>=T, E(b,d)<=E(b,T); one pair has H_e(T)>2+E(b,T). For the other 72 pairs, exponential doubling and integer binary search isolate the increasing root of H_e=2 between consecutive integers lo,hi, with H_e(lo)<2-E(b,T) and H_e(hi)>2+E(b,T). These strict rational margins exclude every integer d>=T, however large. There is no upper mass bound and no heuristic truncation.

The same checker runs 1,062 independent full-beta moment comparisons validating (3), its sign and remainder (4); these are diagnostics, not the proof of the unbounded inequalities. It checks all scalar base margins and the finite non-pure exceptions in Section 3. Actual exact local run:

    PASS pairs=686 pruned=613 small=10305 exact_fallback=0 brackets=72 above=1 small2=15 diagnostic=1062
    PASS nonpure cases=6 profiles=8 comparisons=10

[Lean scalar core](../sims/DesaiTwoCycle26.lean): seven declarations kernel-checked under Lean 4.36.0-rc2, only propext, Classical.choice and Quot.sound; concrete scalar margins are axiom-free. The grid parity and quadratic inequalities are formal, but the analytic envelope, derivative identity, beta expansion and finite Python bracketing are written/algorithmic proofs, not claimed end-to-end Lean formalized.

This proves the stated global uniqueness for every odd two-cycle profile. It also removes the two-cycle residual side with smaller minimum for all common tails. Remaining minimal-mark obstructions must have more cycles in both original profiles, and a residual two-cycle side with a nonempty common tail and larger minimum is not excluded by the pure arithmetic part. The global odd K=3 question and additional verified original count remain unchanged.
