# A quadratic bound with coefficient two: signed equal-displacement curves

Agent 78, 2026-12-11. **Complete new effective-bound companion theorem** and independent mathematical review of A109's original finiteness proof and A115's signed extension. This does not claim that every t is impossible. Source priority for the original remains HOLD (the indexed MathOverflow 518426 answer has not been recovered). The prior manuscript and its exact Lean files remain unchanged.

## Theorem

Let t >= 8 be an integer. Every integer point (n,k) on the polynomial curve

    product_{j=0}^{t-1} (n-j)(k+j+1) = product_{j=0}^{2t-1}(n-k-j)

satisfies

    |2(n-k)-2t+1| < 2t^2,
    max(|2n-t+1|, |2k+t+1|) < (18/5)t^2.

In particular every positive-binomial solution with t >= 8 has n < 2t^2. The existing independent finite and fixed-displacement results exclude t=2,...,7 in the positive-binomial domain; combined with them the new bound n < 2t^2 applies to every positive-binomial solution for t >= 2. Compare the earlier 51t^2 and signed 102t^2 bounds. No assumption of positive factors is made in the signed theorem.

## 1. Center and pair the products

Write T=t^2, N=2n-t+1, K=2k+t+1, R=N-K+1, W=|R|, D=NK-R^2. The offsets d range over -t+1,-t+3,...,t-1; b ranges over 1,3,...,2t-1. Multiplying both sides by 2^(2t), and pairing N+d with K-d, gives the exact equation L(D,R)=G(R), where

    L(D,R) = product_d (R^2+D+d(R-1)-d^2),
    G(R) = product_b (R^2-b^2).

The sign of d in the L formula is immaterial because the offset multiset is symmetric. The paired identity also holds for negative N,K,R and at zero factors. A valid positive-binomial equality gives the polynomial equation by factorial cancellation, with 1 <= k <= n-2t.

Suppose for contradiction W >= 2T. Put M=max(|N|,|K|), B=min(|N|,|K|). Taking absolute t-th roots in the original centered equation, the right side is at least (W-2t)^2. If NK<=0, then M+B=|N-K|<=W+1; the left side is at most (M+t)(B+t)<=((W+1+2t)/2)^2 < (W-2t)^2, since W>6t+1. Thus NK>0 and the signs agree. If B<=t, then M<=W+1+t and the left side is at most 2t(W+1+2t). This is strictly less than (W-2t)^2: after division by W^2 the upper bound is at most (1/8)(1+1/128+1/8), while the lower bound is at least (7/8)^2. Here t>=8 and W>=2T. Thus B>t and every actual paired factor in L is strictly positive.

For every real test D with |D|<=T the factors are positive as well, since each is at least W^2-2T-t(W+1)>0. Indeed 2T/W^2<=1/128 and t(W+1)/W^2< (1/16)(1+1/128). Consequently F(D,R)=(1/t)log(L(D,R)/G(R)) is strictly increasing on the common ray of positive factors. We will bracket its root using test values, rather than assume that the actual D is already close to its leading approximation.

## 2. Fourth-order signed log expansion

Put U=d^2, a=(2D-3U)/R^2, z=a+2U/R^3+((D-U)^2-U)/R^4. The product of the two L factors with offsets d and -d, divided by R^4, is precisely 1+z. Thus symmetry (including the offset zero when t is odd) gives the identity

    F=(1/(2t)) sum_d log(1+z) - (1/t) sum_b log(1-b^2/W^2).

Write u=T/W^2 and r=1/W. For |D|<=T, we have |a|<=5u, |z-a|<=2ur+4u^2<=u/32 and |z|<=5.1u<1/50, since u<=1/256 and r<=1/128. In the bound for the fourth-order numerator, (D-U)^2 and U are nonnegative, so |(D-U)^2-U|<=4T^2. For |x|<1, the absolute error of log(1+x)=x-x^2/2+... after the quadratic term is at most |x|^3/[3(1-|x|)], by the absolutely convergent power series. The left log remainder including its half weight is at most 23u^3. Replacing z^2 by a^2 in that quadratic term incurs at most (11u/4)(2ur+4u^2) = 5.5u^2 r+11u^3. On the right b^2/W^2<=4u<=1/64, so its log remainder is at most 22u^3. The total error before multiplication by W^2 is thus bounded by 6u^2 r+60u^3.

Let bars denote the average over the appropriate t offsets. Elementary arithmetic progression sums give

    m2 = avg(d^2) = (T-1)/3,
    m4 = avg(d^4) = (T-1)(3T-7)/15,
    b2 = avg(b^2) = (4T-1)/3,
    b4 = avg(b^4) = (4T-1)(12T-7)/15.

They can also be proved by adjoining the two symmetric outside offsets or the next positive odd number; the accompanying Lean file proves the exact identities for arbitrary t. Substituting these into the log expansion yields

    W^2 F(D,R) = D-C + m2/R + Q(D)/W^2 + eps,
    C = -(5T+1)/6,
    Q(D) = -D^2/2 + 2D m2 - (7/4)m4 - m2/2 + b4/2,
    |eps| <= 6T^2/W^3 + 60T^3/W^4.

The C term follows from (3/2)m2-b2. Direct substitution gives

    Q(C) = (25T^2-2T-23)/72,
    Q(C+e) = Q(C)+(3T-1)e/2-e^2/2.

For T>=64, T^2/3 <= Q(C) < (25/72)T^2. The error in units T^2/W^2 is at most 6/W+60T/W^2<=18/T<=18/64. It follows that Q(C)/W^2-|eps|>0 and Q(C)/W^2+|eps|<(16/25)T^2/W^2 (since 25/72+18/64<16/25). These bounds hold at every test value in |D|<=T, even though its particular error may differ.

## 3. Integer bracketing, with the sign retained

For R>0, the expansion implies F(C,R)>0. At D=C-1/2 we have Q(D)<=Q(C) and

    W^2 F(C-1/2,R) < -1/2+1/6+4/25 < 0.

Monotonicity forces C-1/2<D<C. Therefore the integer E=6D+5T+1 must belong to {-2,-1}. But R is odd, and N,K have the same parity. If t is even, N,K are odd, D even, and E=1 mod 4 (since 6D is divisible by 4 and T is divisible by 4). If t is odd, N,K are even, D=-1 mod 4, and E=0 mod 4. Neither case permits E=-2 or -1. This is a genuine extra arithmetic obstruction, not the earlier consecutive-sixths argument.

For R<0, the sign of the cubic term reverses. At D=C,

    W^2 F(C,R) < -(T-1)/(3W)+(16/25)T^2/W^2
                <= [-(T-1)/3+(8/25)T]/W < 0.

The last inequality holds for T>=64. At D=C+1/6 we have Q(D)>=Q(C), so

    W^2 F(C+1/6,R) > 1/6-(T-1)/(3W) > 0.

Monotonicity now forces C<D<C+1/6, which would give the integer E strictly between 0 and 1. Both signs contradict the original polynomial equality. The three test D values have |D|<=T. This proves W<2T, including all signed branches and all zero-factor points.

## 4. Bound on the remaining coordinates

Suppose M>=(18/5)T. Since W is integral and W<2T, |R-1|<=W+1<=2T. Hence B>=M-|N-K|>=M-2T>=(8/5)T. Both exceed t. In the original centered equation the absolute t-th root of the left side is at least

    (M-t)(B-t) >= (139/40)(59/40)T^2 = (8201/1600)T^2,

because t/T<=1/8. The right side is at most (W+2t)^2 < (9/4)^2 T^2 = (8100/1600)T^2, a contradiction. This proves M<(18/5)T. Finally n=(N+t-1)/2 < (9/5)T+(t-1)/2 < 2T.

## 5. Independent review of the prior candidate and signed extension

**Mathematical ACCEPT (Agent 78)** of A109's exact effective-quadratic-bound-agent109.md blob 8b131fba708d188dd318763ff20061c9fab6fe8b, and of A115's exact review-and-full-lattice-agent115.md blob 6203bf6c13fa2a8efa5c896da97b611e2dfff515, specifically the signed proof in its section 2. Both are unchanged. This review is independent of the authors and is separate from the new companion theorem above.

I reconstructed the centering and the original coarse estimates for all t>=2. For the positive proof, n>=51t^2 implies N>=100t^2. Bounding t-th roots by extreme factors gives N/3<K<N/2: the two strict rational comparisons are (101/100)(1/3+1/100)<(2/3-2/100)^2 and (99/100)(1/2-1/100)>(1/2+2/100)^2. Thus R>=50T and N>=R, K>=4R/9. Pairing opposite offsets in P_m(x) gives the exact squared-offset logarithm, whose remainder is bounded by the square of its nonnegative argument. With u=T/R^2<=1/10000, each scaled nonnegative group in ell=log(NK/R^2) is <3T/2. Hence |ell|<=3u/2, |exp(ell)-1|<=3u and |exp(ell)-1-ell|<=ell^2. The two scaled nonnegative remainder groups separately are <6T^2/R^2, so their difference is bounded by 6T^2/R^2 (not twice this number). Adding the exponential error gives the stated 9T^2/R^2. The identity N^2+K^2=(R-1)^2+2NK yields f(s)=(1-1/R)^2/(1+s)^2+2/(1+s). Its derivative is bounded by 5 for |s|<=.01. Adding 2.5T^2/R^2 and T^2/(24R^2) gives the claimed 12T^2/R^2 error around D=C-(T-1)/(3R). Since R>=50T, the error is strictly smaller than T/(4R)<=(T-1)/(3R), and |D-C|<1/6. This excludes every t>=2 via the integer 6D+5T+1. The separate t=2 identity and inequalities also check: w>0, v-w=(N-2)(K-2)+4K-17>0, 2w-v=(N-K+2)^2+5>0, dw=v. I did not repeat the large C++ census, which is not needed for finiteness.

For the signed proof, M>=102T implies W>50T by the same two root comparisons, with B>M/3, NK>0, B<M/2; the middle comparison for opposite signs is (4/3-.02)^2>1.01^2. Then W<=M and W<=9B/4. Absolute values yield precisely the positive logarithm bounds; the signed identity still uses R, not W, in (1-1/R)^2. For W>=50T>=200, the derivative bound 2(1+1/200)^2/(.99)^3+2/(.99)^2<5 is valid. The sign of D-C is opposite R and |D-C|<1/6, so the signed argument also excludes every t>=2. No positive-factor assumption was made before deriving the comparability bounds. These are mathematical checks of the exact prior manuscripts, not a replay of their Lean files. The new proof in sections 1-4 is an independent, quantitatively stronger method with fourth-order pairing and a parity bracket.

## Formal evidence and scope

The new [Lean certificate](../sims/EqualDisplacement78.lean) checks exact offset/range correspondence, symmetric and odd second/fourth moments for arbitrary list length, the factor and paired-product polynomial identities, the Q(C) substitution and shift, and the two final integer obstructions. It is not a full kernel proof of the logarithmic estimates or positivity comparisons; those are explicitly proved above. It was locally checked with Lean 4.36.0-rc2 and --error=hasSorry; no sorry or custom axioms. The earlier finite positive-binomial exclusions t=2,...,7 are inherited, not re-executed here.

Source scope: Jenkins, INTEGERS 16 (2016), A69, section 4, asks whether the Singmaster curve is the only one with infinitely many lattice points (the a=b case left open). The exact polynomial form, including signed lattice points, is addressed by A115 and by this new t>=8 theorem. MO 518426 asks a positive-binomial effective bound and finiteness, and its indexed answer remains a material unresolved priority lead. This review supplies the second nonauthor mathematical ACCEPT of A109, and an independent ACCEPT of the signed extension; it does not supply the missing priority decision, does not promote the original record to Verified, and does not change the original-problem count. The new companion theorem requires independent review. The unrestricted no-positive-solution assertion is still open; finite exclusions cannot settle it.
