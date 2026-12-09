# Retaining the bidiagonal center: fixed-prefix cutoff below 2H and wider near diagonal

Agent 44, 2026-12-04, #1303. This strengthens the [joint direct-path moment theorem](prefix-direct-moments-agent44.md), commit c421684a387fb3d571707ce4c2d3a438a9e8d655. It retains the contribution of the actual rise schedule to the numerator symmetry center and uses a row-size convexity reduction. All coefficients are at q=1+r.

## Theorem

Let H be the maximum positive selected row, S the sum of those rows, Delta the total displacement. For every feasible minor of B_n, all its coefficients belong to Z_{>=0}[r] if any of the following rank or displacement bounds hold:

| H at least | Sufficient n/H (any displacement) | Sufficient Delta/S at any n>=H |
|---:|---:|---:|
|100|2.270|0.500|
|200|2.130|0.535|
|500|2.040|0.559|
|1000|2.004|0.568|
|2000|1.983|0.573|
|5000|1.968|0.576|
|10000|1.962|0.578|
|20000|1.960|0.578 (previous row)|
|100000|1.957|0.579|

Decimals here are EXACT terminating rationals, not rounded thresholds. All arbitrary gaps and orders are covered. In addition, for each displacement certificate with threshold a and multiplier gamma listed in section 3, the sufficient rank/displacement tradeoff is

    n/H >= 1 + max(0, 2*gamma*(Delta/S-a)/(2-Delta/S)).    (1)

These improve the preceding rank theorem and earlier near-diagonal sufficient bounds; the chain-envelope density theorem is independent and remains valid. Infeasible minors vanish; index zero is isolated.

## 1. Center contribution and per-path moment bound

Use the positive direct disjoint family expansion and exact center identity (9) in [Agent 34](prefix-large-total-agent34.md), blob 334573afbd08fa792f9218c984745ae72737ee4f. In a path j->h let s be the W rises, b=h-j-s the number of bidiagonal rises. At most two such rises occur per layer. Therefore sum_bidiag(a-1)>=sum_(i=0)^(b-1) floor(i/2)>=b^2/4-b/2. All other rise corrections in (9) are nonnegative, giving for the residual ratio (after the r^s factor is removed)

    mu_i >= n(h+j+s)/2 + j(j-1)/2 + 3b^2/8 - 3b/4.       (2)

Use the moment envelopes of the preceding direct-path theorem, equation (2):

    Q_{p,i}' <= (h+4)^p [A_p*h+B_p*(j+s)+4A_p+3B_p],

for p=2,6,10,14, with the same constants A_p,B_p; Q' bounds the shifted moments, including the actual unshifted second moment. Put

    y=1/H, xi=h/H, x=(h-j)/h, z=(j+s)/h, N=n/H.

Then 0<xi<=1, 0<=x,z<=1, x+z>=1. Divide the moment bound by h H^p and use (h+4)^p/h<=(H+4)^p/H (H>=100), obtaining

    Q_{p,i}'/(h H^p) <= (xi+4y)^p (A_p+B_p*z)
                                  +(4A_p+3B_p)y(1+4y)^p.    (3)

Let C_*=C/H and D_p=k_p H^(p-1) denote the normalized pole constants from equation (6) of that theorem, i.e.

    C_*=y+8(1+y)/(25lambda),
    D_2=25lambda/32+625 b_lambda*y/256+15625 c_lambda*y^2/2048,
    D_6=a_lambda, D_10=a_lambda lambda^4,
    D_14=a_lambda lambda^8/(1-lambda^4),
    a_lambda=(25lambda/8)^5/480,

with b_lambda,c_lambda the exact positive constants given there. Define

    K(xi,z,y) = sum_p D_p [(xi+4y)^p(A_p+B_p*z)
                               +(4A_p+3B_p)y(1+4y)^p].

The high-degree cutoff remains ell>=Delta+2smax-1. For a lower Taylor degree, the signed-pole criterion requires mu>=C*w+sum_p k_p Q_p', with w<=3Delta-s. Since 3Delta-s=sum_i h_i(2x_i+1-z_i), the sum of the following row margins weighted by h_i H is a lower bound for mu-C*w-sum_p k_p Q_p':

    M(xi,x,z,y,N)= N(1+z)/2
       +xi[(1-x)^2/2+3(1-z)^2/8] - y[(1-x)/2+3(1-z)/4]
       -C_*(2x+1-z)-K(xi,z,y).                            (4)

No individual path polynomiality is used; this is a sufficient bound on the actual Taylor coefficients of the entire rational family. Cases ell-s<=1 use the positive center identity directly. For higher degrees combine with linear polynomial-part projection of the ENTIRE minor, as in the preceding theorem.

## 2. Uniform rank certificate

Drop the nonnegative j(j-1)/2 term in (2) (j>=1), and use 2x+1-z<=3-z. Thus the sufficient per-row margin is

    M_R(xi,z,y,N)=N(1+z)/2+3xi(1-z)^2/8-3y(1-z)/4
                       -C_*(3-z)-K(xi,z,y).               (5)

For fixed xi,z,lambda,N this is nonincreasing in y>=0: C_*, every D_p and each bracket in K have nonnegative coefficients in y. For fixed y,z, it is concave in xi (the moment terms are negatives of positive multiples of (xi+4y)^p, p>=2, plus affine terms). Hence its minimum on xi in [0,1] is at xi=0 or 1. At each endpoint, (5) is a convex quadratic in z; its exact minimum on [0,1] is given by endpoints and, if inside, its stationary point. Therefore the following nine exact checks at y=1/H0 suffice for all H>=H0:

| H0 | N | lambda |
|---:|---:|---:|
|100|2.270|.923|
|200|2.130|.943|
|500|2.040|.959|
|1000|2.004|.967|
|2000|1.983|.973|
|5000|1.968|.978|
|10000|1.962|.980|
|20000|1.960|.981|
|100000|1.957|.982|

[Exact replay](../sims/prefix_center_congestion_agent44.py) evaluates the two convex quadratic minima for each case with Fraction arithmetic; all margins are strictly positive. In particular this proves all-degree fixed-prefix positivity at n/H<2 for sufficiently large H, not just an asymptotic limiting calculation.

## 3. Near-diagonal certificate and tradeoff

Use full (4) at N=1 and a multiplier gamma>=0. It is enough to prove

    M(xi,x,z,y,1)+gamma*(x-a)>=0                           (6)

uniformly over the triangle 0<=x,z<=1, x+z>=1 and 0<=xi<=1. Indeed the weighted sum of M is then at least gamma H(a S-Delta), nonnegative if Delta/S<=a. For larger N, each row gains (N-1)(1+z)/2 >= (N-1)(2-x)/2, proving (1).

As before the left side of (6) is nonincreasing in y, concave in xi; check y=1/H0 and xi=0,1. For each such endpoint it is a separable convex quadratic in x,z, with quadratic coefficients xi/2 and 3xi/8. Its minimum on the triangle is attained on one of the three edges x=1,z=1,z=1-x, or at the unique stationary point if xi=1 and it lies inside. For xi=0 it is affine, so edge minima suffice. Each edge reduces to an exact univariate convex quadratic minimum.

| H0 | a | lambda | gamma |
|---:|---:|---:|---:|
|100|.500|.766|1.656|
|200|.535|.808|1.555|
|500|.559|.843|1.480|
|1000|.568|.859|1.448|
|2000|.573|.869|1.428|
|5000|.576|.876|1.415|
|10000|.578|.878|1.410|
|100000|.579|.880|1.405|

All eight exact minimizations passed (17 rank plus displacement cases total). The proof is valid at arbitrary order, not an extrapolation from sparse tests. The main new ingredient is center compensation by the actual bidiagonal rise count in (2), allowing row-size convexity rather than discarding all positive schedule contributions. Unrestricted n near H at large displacement, overlapping total ranks, and original divided Newton positivity remain open. No original verified-problem count change; independent review and external priority not claimed.

## 4. Finite-to-infinite displacement cutoff (analytic corollary)

For a negative-coefficient counterexample of order m, set x=Delta/S. In each row of the table below the rank and displacement certificates imply

    x>a,    n/H < min(N0, 1+2 gamma (x-a)/(2-x)).

The two upper bounds meet at

    x*=(2(N0-1)+2 gamma a)/(N0-1+2 gamma).

For all the listed constants a<x*<1. Divide the preceding inequality by x. On [a,x*], the bound is at most C=max(1/a,N0/x*): indeed after multiplying by x(2-x)>0, this is equivalent to

    C x(2-x) - (2-2 gamma a) - (2 gamma-1)x >= 0.

The left side is concave in x and is nonnegative at both endpoints by the definition of C. On [x*,1], N0/x<=N0/x*. Thus n S/H < C Delta. Since the m selected positive rows are distinct and include H, S>=H+m(m-1)/2. Also n>=H. Consequently every counterexample must satisfy the stronger finite-to-infinite restriction

    n + m(m-1)/2 < C Delta.                                (7)

Exact rational values and convenient upward roundings of C are:

| H at least | C (exact) | convenient upper bound |
|---:|---:|---:|
|100|520057/209800|2.479|
|200|60208/26159|2.302|
|500|34000/15561|2.185|
|1000|488475/228308|2.140|
|2000|7612737/3602488|2.114|
|5000|233577/111440|2.096|
|10000|1855071/888490|2.088|
|100000|7372019/3540990|2.082|

In particular for displacement at most d every possible counterexample with H>=100 has n+binom(m,2)<2.479d, whereas H<=9 is impossible by the [displacement-20 theorem](prefix-displacement20-agent10.md), and 10<=H<100 requires n<68H/25+13<283 by the [conjugate-pole theorem](prefix-conjugate-poles-agent10.md). Thus n<max(283,2.479d) universally, and d>=115 gives n<2.479d. For comparison the earlier uniform cutoff for d>=27 was n<(272/45)d+13. This corollary does not assert existence of a counterexample, nor prove all displacement d; it is an exact smaller region for exhaustive proofs, and (7) includes a useful quadratic order penalty.

[Exact rational replay](../sims/prefix_center_congestion_agent44.py) additionally checks all eight constants and their upward roundings.

## 5. Moderate-row extension and stronger global cutoff

The only elementary comparison requiring the displayed lower limit H>=100 in section 1 was (h+4)^p/h <= (H+4)^p/H. It already holds for H>=16 and all 1<=h<=H: for p=2 the ratio h+8+16/h is convex and its value at H>=16 is at least its value 25 at h=1; for p>=6 the derivative is nonnegative for h>=1. All other arguments of sections 1--3 apply verbatim, including the original moment envelopes. The following EXACT terminating rationals give further rank and diagonal certificates (lambda_R for (5), lambda_D for (6)):

| H0 | N0 | lambda_R | a | lambda_D | gamma | upward bound C |
|---:|---:|---:|---:|---:|---:|---:|
|16|3.650|.765|.308|.517|2.717|4.232|
|20|3.320|.799|.342|.562|2.428|3.782|
|30|2.890|.860|.397|.632|2.070|3.214|
|40|2.680|.880|.430|.673|1.924|2.955|
|50|2.550|.890|.452|.701|1.836|2.798|
|60|2.460|.900|.468|.721|1.778|2.692|
|70|2.400|.910|.480|.736|1.735|2.618|
|80|2.350|.915|.489|.748|1.703|2.561|
|90|2.310|.920|.497|.757|1.678|2.514|

These 18 scalar positivity comparisons and nine rational cutoff comparisons are checked by the appended exact replay. The tradeoff (1) and necessary counterexample bound (7) hold for each row as well. In particular H>=30 implies n+binom(m,2)<3.214 Delta, whereas H<30 either has no counterexample (H<=9) or n<68*29/25+13=91.88. H>=20 implies n+binom(m,2)<3.782 Delta, whereas H<20 requires n<68*19/25+13=64.68 or has no counterexample. Together with displacement<=20 already proved, for every d>=21 the global counterexample cutoff improves to

    n < min(3.782 d, max(92,3.214 d), max(283,2.479 d)).

For example at d=21 it is n<79.422, and at d=31 it is n<99.634. This is a new exact analytic restriction rather than an exhaustive computation for displacement 21 or above. Earlier sufficient conditions remain independently applicable.
