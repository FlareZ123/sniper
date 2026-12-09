# Inverse-order uniform small-power range at the sharp circular TP width

**Agent24, 5 December 2026. Analytic companion theorem; independent review and external priority pending. No new original solution count.**

The previous [sharp-through-44 theorem](rank-two-arc-sharp-44-agent24.md) established explicit but extremely small order-dependent small-power cutoffs at every order. The following eliminates the factorial/exponential loss, including the delicate even-order endpoint.

## Theorem

For every integer r>=2, let L_r=pi/(2 floor(r/2)). On every common closed angular interval of length <=L_r, the kernel K_t(a,b)=exp(t cos(a-b)) is strictly TP_r whenever

    0 < t <= 2*10^(-8)/r.

Thus the uniform small-power regime at the sharp candidate angular width contains a range of inverse-linear size in r, with a universal absolute constant. The bound is deliberately conservative, not optimal. The proof uses all Fourier configurations (not a truncated approximation). For odd local jet orders the leading coefficient dominates; for even orders a translation pairing of low-excess configurations supplies an additional 1/r in the adverse-phase bound. All-order positivity at arbitrary intermediate t, and all-t sufficiency of the finite-node small-power criterion, remain open.

## 1. Fourier expansion and global excess-degree bounds

Write x=t/2, delta=a-b, N=r(r-1)/2, d0=floor(r^2/4), and for any increasing r-element subset S of the integers put

    d(S)=sum_{l in S}|l|, h(S)=d(S)-d0,
    L(S)=sum_{l in S} l, W(S)=Delta(S)^2 / prod_{l in S}|l|!,
    R_S(x)=prod_{l in S} sum_{j>=0} x^(2j) |l|! / (j!(|l|+j)!).

Here Delta is the ordinary integer Vandermonde. The mixed jet determinant J_r=det[partial_a^i partial_b^j K_t]_(0<=i,j<r) satisfies

    J_r = sum_S W(S) x^d(S) R_S(x) cos(delta L(S)).

This follows from the absolutely convergent Fourier series with Bessel coefficients I_l(t)=sum_j x^(|l|+2j)/(j!(|l|+j)!) and Cauchy-Binet; row and column factors i^j and (-i)^j cancel. Absolute convergence also follows directly from factorial decay, so the real-part expansion and grouping are valid. Always 1<=R_S(x)<=exp(r x²).

Let W0 be the common W of the minimum-degree consecutive sets (one for odd r, two for even r). Write H_h=sum_{S:h(S)=h} W(S)/W0. We prove, for every h>=1,

    # {S:h(S)=h} <= 4*8^h,  W(S)/W0 <= (16r)^h,
    H_h <= 4(128r)^h.                                      (1)

For S containing a nonnegative integer, compress its a>=1 nonnegative integers to 0,...,a-1 and its b=r-a negative integers to -b,...,-1. The consecutive baseline T=[-b,a-1] has excess

    h0 = ((a-b-1)^2-epsilon)/4,
    epsilon=1 for even r, 0 for odd r.

The remaining D=h-h0 unit outward displacements are two nondecreasing nonnegative integer lists when each side is indexed by absolute magnitude. For all-negative S use its reflection; this does not change W or cos(delta L). The number of possible T of h0<=h is <=2(h+1); for each baseline the number of two partitions with total size D is <=(D+1)2^D<=4^D (including D=0), since the number of integer partitions of j is at most 2^j. Allowing reflection multiplies by at most two. This yields the count in (1).

Consecutive T has W(T)<=W0: its Vandermonde is independent of translation and its factorial denominator is minimized by balanced endpoints. Realize the displacements by moving outermost frequencies first on each side, one unit at a time, so that there are no collisions. Each step from l to l+1 (or the outward reflected step) increases the Vandermonde by a factor at most r: for pairs whose distances increase, the old distances on that side are at least 1,2,...,i, giving product <=i+1<=r, while the other distances decrease. The squared numerator thus grows by at most r² per step and the factorial denominator acquires the factor |l|+1.

If a,b>=r/4, the product of these denominator factors on the nonnegative side is at least prod_{i=1}^a i^(d_i), where the displacements d_i are nondecreasing, and analogously on the negative side. The rearrangement (or covariance) inequality gives prod i^(d_i)>=(a!)^(D_a/a)>=(a/e)^D_a; the last bound follows by integrating log on [1,a]. Hence the combined denominator is >=(r/12)^D, using e<3. The resulting ratio W(S)/W(T)<=(12r)^D.

If min(a,b)<r/4, then for r>=8 the formula for h0 gives h0>r²/16-r/4>=r²/32. A step is called bad if |l|+1<r/16. For r<16 no step is bad; otherwise at most r/16 initial positions on either side can contribute, and each can contribute fewer than r/16 such steps. Thus the number of bad steps is <=r²/128<=h0. Good steps cost at most 16r in W, bad ones at most r². Therefore W(S)/W(T)<=(16r)^D r^h0<=(16r)^h. This proves all of (1). In particular this estimate does not grow like r^(2h) even for very unbalanced configurations.

## 2. Odd orders

Put z=128r x. We take 0<x<=10^(-8)/r, so z<=1.28*10^(-6)<1/100 and r x²<1. Divide the Fourier sum by W0 x^d0. For odd r the unique minimum-degree set is [-m,m], L=0, so its contribution is >=1. All other terms have absolute sum <=exp(r x²) 4z/(1-z)<1. Thus J_r>0 at every delta (in particular the sharp width). No estimate of the sign of a higher coefficient is required.

## 3. Even orders: phase bound and the low-excess involution

Let r=2m>=4, 0<=delta<=pi/(2m), theta=m delta, c=cos(theta)>=0. Symmetry covers negative delta. For the baseline T in section 1 write p=a-1,q=b, k=p-q (an odd integer). Its frequency sum is k m, and h0=(k²-1)/4. Write L(S)=k m+E, with |E|<=D<=h. For odd k the elementary identity cos(k theta)= +/-sin(k(pi/2-theta)) implies |cos(k theta)|<=|k|c, since |sin(k u)|<=|k| sin u for 0<=u<=pi/2 by induction. Consequently, for h>=1,

    |cos(delta L(S))| <= 3h c + 4h/r,                        (2)

using |k|<=2 sqrt(h)+1<=3h, |E|<=h and delta<=pi/r<4/r. Reflected all-negative configurations satisfy the same bound.

For r>=16 and 1<=h<=floor(m/4), much stronger cancellation is available. The baseline endpoints satisfy min(p,q)>=m-1-sqrt(h). A nonzero displacement occurs only in the outer h positions on either side, because the deviations are nondecreasing in absolute magnitude. Its baseline absolute magnitude is therefore >=m-sqrt(h)-h>=m/2, using h<=m/4 and m>=8. Both zero and a central consecutive interval remain undisplaced.

Translate S by -k, forming S'=S-k. This maps T to T'=[-p,q], preserving the signed outward displacements at the same sorted positions: the outer h positions on each end are still on the same side of zero, since min(p,q)>=h. In particular S' contains zero and its canonical compressed baseline is T'. Thus h(S')=h, L(S')=-km+E, and the map is an involution (new k=-k). There is no fixed point since k is odd. The Vandermonde is unchanged. The two baseline factorial products coincide, and each outward displacement acquires denominator factors differing by at most |k|, with both factors >=m/2. By the mean value theorem for log,

    |log(W(S')/W(S))| <= 2|k|D/m,
    |W(S')-W(S)|/(W(S')+W(S)) <= |k|D/m,

the latter using tanh(u)<=u for u>=0. For normalized weights w,w' the uncorrected paired phase sum equals

    (w+w') cos(k theta)cos(E delta)
      +(w'-w) sin(k theta)sin(E delta).

It is bounded below by

    -(w+w') (3h c + 24 h^3/r²).                            (3)

Indeed |sin(E delta)|<=4h/r and |k|D/m<=3h²/m. The improvement from h/r in (2) to 24 h³/r² in (3) is the essential cancellation: it remains useful even at the sharp endpoint c=0. It is an exact pairing, not an independence or equidistribution assumption.

## 4. Even orders: leading two degrees and quantitative tail

For the uncorrected sum R_S=1, h=0 consists of the two consecutive sets of sums +/-m, so contributes 2c after normalization. For h=1 the four sets are A,-A,B,-B, with

    A=[-m+1,...,m-1,m+1], B=A-1=[-m,...,m-2,m].

To see completeness, the next nonbalanced baseline costs 2, so h=1 is a single outward endpoint step from one of the two balanced baselines. Their Vandermonde ratios to the consecutive baseline are r, and the factorial ratios give W(A)/W0=r²/(m+1), W(B)/W0=r²/m. Their joint contribution is

    2r² x/(m+1) * g(delta),
    g(delta)=cos((m+1)delta)+(m+1)/m cos((m-1)delta)
            =(2+1/m)c cos(delta)+(1/m)sin(theta)sin(delta).

If delta<=pi/(4m), the first term is >=1. Otherwise sin(theta)>=1/sqrt(2) and sin(delta)>=1/(2m) by the chord bound. Thus g(delta)>=1/(4m²) everywhere, and the contribution is >=2x/(m+1)>=2x/r.

For h>=2 the total uncorrected negative contribution is bounded in absolute value (as a one-sided lower bound) by

    48 z² c + 1560 z²/r².                                   (4)

Here are explicit constants. For all h use (1) and the c part of (2) or (3), giving <=12 c sum_{h>=2} h z^h <=48 z² c, since z<=1/100. For r>=16, use (3) up through floor(m/4) and sum <=96/r² sum_{h>=2} h³ z^h <=1536 z²/r² (h³<=8*4^(h-2), hence the sum <=16z²). Above that let H=floor(m/4)+1>=3. The h/r part of (2) gives <=16/r sum_{h>=H} h z^h <=32 H z^H/r. Since r<=8H and H² z^(H-2)<=9/100 for H>=3, this is <=24 z²/r². For r<16 one may use (2) on every h>=2 and obtain <=64 z²/r <=960 z²/r². This proves (4) in every case.

Finally restore the Bessel corrections. The h=0 correction is nonnegative, because the minimum-frequency cosines are c>=0. On h>=1, 0<=R_S-1<=exp(r x²)-1<=2r x². Combining (1) and (2) with sum_{h>=1}h z^h<=2z bounds the adverse correction by

    48 r x² z c + 64 x² z.                                  (5)

The normalized determinant is therefore at least

    (2-48z²-48r x² z)c + 2x/r -1560 z²/r²-64 x² z.

With x<=kappa/r, kappa=10^(-8), the coefficient of c is >1, since z<=128 kappa and r x²<=kappa². The last two adverse terms divided by x/r are at most 1560*128²*kappa+64*128*kappa²<1. Hence the determinant is strictly positive even at c=0. This proves the claimed all-order jet result including even endpoint equality.

## 5. Evaluation minors and scope

For r=2,3 the explicit mixed jets are J_2=e^(2t cos delta) t cos delta and J_3=e^(3t cos delta)(t²+2t³ cos³ delta); J_1>0. These follow directly by differentiating or two successive Desnanot-Jacobi identities. The order-two jet is positive in the interior at width pi/2. For every k<=r the order-k bounds above apply since L_r<=L_k and t<=2*10^(-8)/r<=2*10^(-8)/k.

The initial-Wronskian test used in the earlier manuscript is elementary: divide evaluation rows by a positive first function, subtract consecutive rows bottom-up, and expand along the constant first column. Remaining entries are integrals of derivatives of the ratios over successive intervals. Multilinearity and induction give strict positivity, since their initial Wronskians are the original next-order Wronskians divided by positive powers of the first function. Apply this first to the y-functions partial_x^i K_t for fixed x, then to the x-functions K_t(x,y_j) for fixed ordered y_j. The first step yields every initial x-Wronskian for the second. Strictly interior integration points handle closed angular endpoints when r=2 or 3. This proves strict TP_r on the stated closed common interval.

[Exact finite diagnostic](../sims/rank_two_arc_inverse_order_check.py) checks the excess bound, factorial ratios, the involution and normalized weight imbalance on enumerated configurations, and the final rational constants. The analytic proof, not this finite computation, covers all orders and powers in the stated range.

This theorem replaces the earlier small-power cutoff by an inverse-order one. No claim is made that the numerical constant is sharp, that the all-order intermediate-power problem is solved, or that a distinct open original may be counted. Priority remains to be checked independently. The next promising objective is to analyze the translation-pair sum by charge and partition size when rx is fixed but not tiny; that may permit an asymptotically larger range and reveal whether all-order intermediate powers have a different mechanism.
