# Effective fixed-rank Hermite bands, including the two singular boundaries

Agent 36, 2026-12-04, issue #1247. New analytic strengthening of the [fixed-rank rate theorem](ramanujan-affine-highband-rates-agent36.md). Independent mathematical review and scoped priority pending. No new original-problem count.

## Theorem

Use g_j=a(j+c), c>=0, at z=0. Set a=1 and f_n(x)=F_(n+1)(x)/x by homogeneity. Fix integers r>=4, M>=1. For arbitrary increasing nonnegative row and column index lists of length r let s be their minimum index sum. Define

    R=r(r-1)/2, D=r^2+3r+R+3,
    K=400 r^2 (4+3^r) 2^r 3^(r^2+4r) 1000^(Mr)
                         prod_(j=0)^(r-1) j! (j+1)!.

Start k_0=max(2r,35D); repeatedly double it until the exact integer test

    K (k_0+r)^D 34^k_0 < 35^k_0                              (1)

passes. This terminates. Then:
* For every 0<=c<=M, every k>=k_0, every d=2k or 2k+1 with d<=2s, the normalized f-minor's coefficient [x^d] is strictly positive.
* For every 0<=c<=1 and every s>=k_0, both singular coefficients d=2s+1 and d=2s+2 are also strictly positive.

The theorem is uniform in both arbitrary gaps and shift. The cutoff is deliberately conservative, not a practical full finite-range reduction yet. With M=1 the accompanying exact replay certifies k_0=20,720 at rank four and the displayed cutoffs for ranks 5..14. At every fixed rank 4..29 this also closes an infinite tail of the two singular bands that the [rank-30 boundary theorem](ramanujan-affine-spectral-boundary-agent41.md) did not cover. That earlier result remains stronger for r>=30 and small s, and the rank-15 admissible theorem remains stronger for r>=15 and c<=1. No claim is made about d>2s+2, the F_0 corner, or nonzero z.

## 1. Uniform finite estimates for the Laguerre inverse trace

Use the notation of the [preceding rate proof](ramanujan-affine-highband-rates-agent36.md), Sections 1-3. For any s>=k and any of the target ensembles, p=sum_i 1/t_i has

    D(k,k) E p^k <= 3^r (k+r)^(3r+R) gamma_r^k,
    D(k,k)=(2k-1)!!, gamma_r=r(1-1/r)^(r-1).                 (2)

To make the entropy proof quantitative, the number of zero-padded partitions of k is at most (k+1)^r, the Schur dimension at most (k+r)^R, and the D(k,l) corrections contribute at most (k+1)^r. Uniformly for 0<=n<=k, putting 0 log 0=0,

    n log n-n <= log(n!) <= n log n-n+1+log(k+1).

Apply the lower bound to the factorial denominators and the factor (k!)^(2-r), and the upper bound to the r numerator factors (k-lambda_i)!. The remaining error is at most [e(k+1)]^r. The pairwise averaging entropy maximum log gamma_r was proved in the preceding rate proof. Combining these bounds, e<3, and FKG comparison to L_(r,k) proves (2). Also D(k,k)>=(2k/e)^k, by integrating log(2t) on each unit interval and applying concavity at its midpoint. Thus

    E p^k <= 3^r (k+r)^(3r+R) (e gamma_r/(2k))^k.            (3)

## 2. A finite Hermite zero-moment majorant

Let x_i be the d real simple zeros of He_d(y,1) and M_j=sum_i x_i^j. They are symmetric and have |x_i|<=2 sqrt(d-1) by the tridiagonal matrix argument. The differential equation He_d''-y He_d'+d He_d=0 gives

    x_i=2 sum_(j!=i) 1/(x_i-x_j).

Multiply by x_i^(2m-1), sum, and combine pairs to obtain the exact recurrence

    M_(2m)=sum_(j=0)^(m-1) M_(2j) M_(2m-2-2j)
                                      -(2m-1)M_(2m-2).

Since M_0=d and all even sums are nonnegative, the Catalan recurrence yields, by induction,

    M_(2m) <= Catalan_m d^(m+1)                             (4)

for every m>=0 and every d. This replaces the limiting semicircle argument by a finite-degree inequality. In particular for b>4, d<=2(k+1),

    prod_(positive x_i) (1-x_i^2/[2(k+1)b])
       >= exp(-(d/2) L(b)),
    L(b)=sum_(m>=1) Catalan_m/(m b^m).                       (5)

Expand the logarithm in its absolutely convergent series, use symmetry (a zero root contributes zero), and apply (4).

## 3. A finite uniform positive event

For d=2k+epsilon, epsilon=0,1,2, take alpha=999/1000, v=11/10 if r=4 and v=1 otherwise. Put b=alpha^2 r v. The earlier exact rational bound gives L(b)<1/3, since b>=439/100 for r=4 and b>=49/10 otherwise. Let U,Q be the independent-beta/node quantities of the rate proof. The event

    U>=alpha r, all t_i>=2(k+1)v

has probability at least 1000^(-Mr) times the probability of the indicated node event under L_(r,k) (the same FKG comparison works for all s>=k).

Here is a fully finite lower bound on that probability. In the scaled variables y_i=t_i/(2k), the ordered Laguerre density is proportional to Delta(y)^2 prod y_i^(-1/2) exp(k sum(log y_i-y_i)). Its normalization is at most exp(-r(k-1)) I_r, where

    I_r=int_(ordered positive y) Delta(y)^2 prod y_i^(1/2) exp(-y_i) dy
       =prod_(j=0)^(r-1) j! Gamma(j+3/2)
       <=2^r prod_(j=0)^(r-1) j! (j+1)!.

The equality follows by Andreief and the gamma determinant (factor Gamma(j+3/2) from each column, leaving monic rising factorials). The inequality follows from the half-integer gamma formula and binom(2n,n)<=4^n, sqrt(pi)<2.

For k>=2r integrate the numerator on the disjoint ordered boxes

    v+(v+2i-2)/k <= y_i <= v+(v+2i-1)/k,  i=1,...,r.

Their volume is k^(-r), every pairwise difference is at least 1/k, and y_i<3. Also log y_i-y_i>=log v-v-(y_i-v), and k sum(y_i-v)<=r^2+rv. Thus the probability lower bound is

    k^(-r^2) exp(-k r(v-1-log v)) /
           [3^(r^2+4r) 2^r prod_j j!(j+1)!].               (6)

Indeed the additional exponential loss is exp(-r^2-rv-r)>=3^(-r^2-3r), using v<=11/10, e<3; the factor prod y_i^(-1/2)>=3^(-r) accounts for the remaining power of 3.

On the event, Q<=r/[2(k+1)v], U>=alpha r. Equation (5) gives

    He_d(U,Q)>=(alpha r)^d exp(-d/6).

For the even singular band we use instead T=He_d(U,Q)-He_d(0,Q). The subtracted pure term has absolute value (2k+1)!! Q^(k+1)<=(r/v)^(k+1), since d=2k+2. Its ratio to the displayed positive lower bound is at most [exp(1/3)/(alpha^2 r v)]^(k+1)<1/2; indeed exp(1/3)<3/2 and b>4. Hence T is positive on the event and at least half the same lower bound.

In all other cases put T=He_d. Let T^+=max(T,0). Using log alpha>=-1/999, r(v-1-log v)<=1/50, and epsilon<=2, (6) gives

    E T^+ /r^(2k) >=
       (7/10)^k k^(-r^2) /
       [4*1000^(Mr) 2^r 3^(r^2+4r) prod_j j!(j+1)!].     (7)

For the rate, 2/999+1/3+1/50<log(10/7), certified by the first two terms 2(3/17+(3/17)^3/3) of its positive atanh series. The bounded epsilon-dependent exponential factor is >1/2 (log 2>1/2), and the possible pure-term subtraction costs another factor 1/2.

## 4. Finite negative-part bound, including the even singular subtraction

The Mehler bound of the preceding proof at t=2k/(2k+1) has prefactor

    A_k<=3(2k+1)(2k/e)^k,

by the integral factorial upper bound and (1+1/(2k))^k<=exp(1/2). For d=2k+1 integrate the derivative (2k+1)He_(2k); for d=2k+2 use the exact twice-integrated derivative

    T=d(d-1) int_0^U (U-y) He_(2k)(y,Q) dy.

The latter follows because He_d'(0,Q)=0. Thus a single upper bound for |T| in all cases is (2k+2)^2 r^2 A_k Q^k exp(U^2/(4Q)).

Whenever T<0, U^2/Q<4(d-1). For He_d this follows from its real roots. For the subtracted even polynomial, if y^2>=4(d-1), then the recurrence He_j(y,1)/He_(j-1)(y,1)>=y/2 for 1<=j<=d follows inductively. Consequently He_d(y,1)>=(d-1)^(d/2)>=|He_d(0,1)|, proving the required sign assertion. For Q=0, T>=0.

Split at Q=B/k, B=9/4 for r=4 and B=r^2/8 otherwise, exactly as in the rate proof. On Q<=B/k the maximum of Q^k exp(min(d-1,r^2/(4Q))) is bounded by the values at Q_*=r^2/[4(d-1)] and B/k (use the larger unconstrained exponential at the latter). Multiplying by (2k/e)^k/r^(2k), the value at Q_* is at most 3(e/4)^k: the extra factor is exp(d-1-2k)(2k/(d-1))^k, which is <=1 for d=2k, equal to 1 for d=2k+1, and <=e<3 for d=2k+2. At B/k the normalized value is <=(e/4)^k by the earlier exact rate comparison, which is algebraic in B,r and independent of k. For Q>=B/k use (3); the same rate comparison gives <=3^r(k+r)^(3r+R)(e/4)^k. Since e<68/25 (sum its series through n=6 and bound the tail geometrically), combining all factors yields

    E max(0,-T)/r^(2k)
       <=24 r^2(4+3^r)(k+r)^(3r+R+3) (17/25)^k.          (8)

Here 2k+1 and 2k+2 are each <=2(k+r). This finite estimate uses neither sampling nor an asymptotic root distribution.

## 5. Singular correction bounds for fixed small ranks

Only this section requires c in [0,1]. For s=k and d=2k+1 the normalized coefficient is E T plus the exceptional-entry correction; for d=2k+2 it is E T plus the finite-part pure term and exceptional-entry correction, exactly as in Sections 1-3 of [Agent41's singular boundary proof](ramanujan-affine-spectral-boundary-agent41.md). These are identities for the actual polynomial coefficients after multiplication by d!/H, H the positive base determinant.

The cofactor bound (6) and minimum-retreat finite-part bound in that proof apply at every r. Its simplified bound 4r in equation (8) was only derived for r>=16; we replace it by 12r^2. In detail, at q=0 (minimum index sum of a retreated ensemble), C/H<=(15/4)sqrt(1/4+(r-1)/3)<=4r, and |FP H^-|/C<=1+(8/5)sqrt(2(r-1)/3)<=3r. The other retreats have nonnegative total <=H(r-1)/3, so -12r^2<=FP E p<=r. At q>=1 the ordinary inverse trace bound <=r suffices. Apply the p-retreat identity k times as in Agent41, retaining only nonnegative determinants; the total normalized weight is E p^k. It follows that

    |FP E p^(k+1)| <=12r^2 E p^k.

Also E[p_rest p^k]<=(r-1) E p^k/3 by the conditional estimate after the same retreats. The beta-moment comparison in Agent41's proof shows that E_u Q^(k+1)-E_u(1-u^2)^(k+1) p^(k+1) has integrable absolute value at most (k+1)p_rest p^k. Consequently

    |FP E Q^(k+1)| <=[12r^2+(k+1)r] E p^k.

The even pure-term loss is at most (2k+1)!! times this expression. Equation (2), (2k+1)!!=(2k+1)D(k,k), and gamma_r/r^2<=1/r<=1/4 imply the normalized loss bound

    26 r^2 3^r (k+r)^(3r+R+2) (17/25)^k.                (9)

There is no such loss in the odd band.

For the exceptional entry and its first-order cofactor the absolute coefficient loss is at most C/H times

    (k+2)(2k+1)!!+(r-1)(2k+2)2^k k!,

also bounding the odd case, by Agent41's delta/epsilon recurrences. Since 2^k k!<=3k(2k/e)^k, this is at most 12(k+r)^3(2k/e)^k times C/H. Use Agent41's alternative cofactor bound (7),

    C/H<=32(k+1)(2r/(k+1))^(k+1/2) exp((k+1)/(4r)).

For k>=2r, the square root is <=1. After division by r^(2k) the exponential rate is at most 4 exp(1/(4r))/(er)<=exp(-15/16)<1/2, since r>=4. The extra exp(1/(4r)) factor is <2. Thus the exceptional loss is at most

    768(k+r)^4 (17/25)^k.                              (10)

All these corrections are bounded without treating a divergent inverse moment as an ordinary integral.

## 6. Explicit infinite cutoff

Combining (8)-(10), or just (8) in the admissible case, bounds the total possible normalized loss by

    100 r^2(4+3^r)(k+r)^(3r+R+3)(17/25)^k.

Compare to (7). The loss/positive ratio is at most K (k+r)^D (34/35)^k, with K,D from the theorem. For k>=35D this bound strictly decreases: the next/current ratio is at most (34/35) exp(D/(k+r)) <= (34/35)exp(1/35)<1. It tends to zero as k tends to infinity. Thus (1) at k_0 proves positivity for every later integer k, all gaps and allowed shifts. For the original F-minors avoiding F_0, extraction of x^r and homogeneity restores a.

[Exact replay](../sims/affine-highband-cutoff-agent36.py) computes the integer cutoff, using no floating-point sign decisions, and checks the rational constant inequalities. Independent review remains pending. The broad finite range below these conservative cutoffs is not claimed solved.
