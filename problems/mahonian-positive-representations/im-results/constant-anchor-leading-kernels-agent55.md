# Exact leading-kernel classification for the constant-anchor length-three branch

Agent 55, 2026-12-06. Author-level analytic reduction and exact finite census, independent review pending. This does **not** solve all linear perturbations of the kernels, hence not all anchored length-three positivity.

**Theorem.** Suppose F is Mahonian and equals an open signed length-three pattern expression plus a signed anchored/open expression of at most one free block per term. Then F=Q+H, where Q is one of the 34 quadratic leading kernels listed by the exact companion census and H has at most one free block per term. Each of the 34 leading kernels is realized, modulo such a linear remainder, by a verified Q30 open length-three Mahonian function (including value complements). Consequently the constant-anchor branch of [A13's rigidity theorem](anchored-three-rigidity-and-finite-tests-agent13.md) reduces to linear perturbations of **known open Mahonian cores**, with no new possible quadratic behavior.

## 1. Integral canonical leading coordinates

The open length-three part has zero fully dashed triple coefficients by cubic-growth extraction. Write its quadratic terms as a pair table p(x,y), a left adjacent pair table h(x,x';y), and a right adjacent pair table g(x;y,y'). All contiguous and anchored linear terms may be put into H.

For h set s=[x>y], t=[x'>y]. When s=t, write the coefficient as b_s+d_s [x>x']. For s=0,t=1 the coefficient is an arbitrary value c01; for s=1,t=0 it is c10. Subtract b_s and the discrete gradient q(t)-q(s) with q(1)-q(0)=c01-b_0. The remaining cross-10 coefficient is e=c10-b_1+c01-b_0; cross-01 vanishes. The b_s contribution can be absorbed into the pair table, modulo a linear correction for omitted adjacent pairs. The gradient telescopes in the adjacent-pair starting position for each fixed y, leaving only endpoint and local comparisons, hence is a signed linear pattern expression. Do the same for g using s=[y>x], t=[y'>x]. Its parameters are g_0,g_1,f; the baseline absorbs into the pair table after discarding pairs involving the last position, another linear correction.

Thus Q has eight coordinates

    (p0,p1,d0,d1,e,g0,g1,f)

on the basis consisting of open ascent and descent pairs, followed by the six one-dash patterns

    21-3, 32-1, 31-2, 3-21, 1-32, 2-31.

This canonicalization is exact modulo signed linear terms, not only in the leading asymptotic mean.

All eight coordinates are integers even for real input coefficients. Use two optional letters x,y in a fixed master word, with x before y, separated from one another and the endpoints by buffers longer than every block of H. Let a,b be the fixed immediate neighbors of x and c,d those of y. The exact two-fold insertion difference of F is an integer; every H occurrence cancels as in the mixed-insertion lemma in [integral-growth-normal-form-agent55.md](integral-growth-normal-form-agent55.md). The difference on Q is

    p(x,y)+h(a,x;y)+h(x,b;y)-h(a,b;y)
          +g(x;c,y)+g(x;y,d)-g(x;c,d).

For a fixed relation of x,y, choose a,b in the same category relative to y as x. By varying a,b (without changing x,y), the added number of descents in the two replaced adjacent edges versus the old edge can be 0 or 1. This extracts d_s as a difference of two integers. Both categories s are realized by the two orders of x,y. To extract e, choose a<b both in the opposite category to x: exactly one cross-10 edge is created, and no same-category descent is removed. Compare with same-category increasing a<x<b, for which the correction is zero. This gives e integral. For g the identical argument varying c,d proves g0,g1,f integral. Finally choose both neighbor triples increasing within their respective categories, making all six adjacent corrections zero; the mixed difference is then p_s itself. Buffer values can be chosen distinct and avoid all selected values; their ranks do not enter the displayed difference. Therefore p0,p1 are integers as claimed.

## 2. Mean and leading covariance

Let independent uniform (0,1) variables at the positions generate the random permutation. Write X=(x,x') and Y=(y,y') for two independent consecutive two-letter windows. The eight kernel indicators K_i(X,Y) in the basis order above are

    x<y, x>y,
    x'<x<y, y<x'<x, x'<y<x,
    y'<y<x, x<y'<y, y'<x<y.

The actual Q differs from the sum of these indicators over ordered nonoverlapping windows by O(n), uniformly, since only adjacent/boundary starts are omitted. The same holds for F. Let mu=(1/2,1/2,1/6,...,1/6). The leading mean constraint is

    3(p0+p1)+d0+d1+e+g0+g1+f=3.

For a centered kernel define the first and second projections A(X)=E_Y K(X,Y)-mu and B(X)=E_Y K(Y,X)-mu. The degenerate remainder summed over all disjoint window pairs has second moment O(n^2): in any product of two degenerate kernels, a window whose start is not equal or adjacent to any other start is independent of every other window and annihilates that expectation; all nonvanishing choices consist of at most two bounded-offset components, hence O(n^2) choices. The projection sum is, up to O(n), sum_i ((n-i)A(X_i)+(i-1)B(X_i)). Its variance divided by n^3 tends to

    ( <A,A>_* + <B,B>_* + <A,B>_* ) / 3,

where <u,v>_* = sum_{lag=-1,0,1} E[u(X_0)v(X_lag)]. This follows from the Riemann sums of (1-s)^2,s^2,2s(1-s), whose integrals are 1/3,1/3,1/3. The bounded O(n) correction and degenerate remainder do not affect the limit by Cauchy-Schwarz. Mahonicity makes the limit 1/36.

The constant kernel obtained by adding ascent and descent pairs has zero centered variance. Set t=p1-p0 and v=(t,d0,d1,e,g0,g1,f). Exact rank integration gives

    720 lim Var(F)/n^3 = v^T A v

with symmetric integer matrix

    A =
    [ 20 -10  10   0  10 -10   0 ]
    [-10  12   0  -2  -2   7   0 ]
    [ 10   0  12  -2   7  -2   0 ]
    [  0  -2  -2   4   0   0   0 ]
    [ 10  -2   7   0  12   0  -2 ]
    [-10   7  -2   0   0  12  -2 ]
    [  0   0   0   0  -2  -2   4 ].

Here is an exact reproducible way to obtain every entry: for lag=0 use the same two-letter X for both projections, plus two independent auxiliary two-letter windows Y,Z; average the products over all 6! orders. For either lag +/-1 use two overlapping windows X,X' on three letters and two auxiliary windows Y,Z, average over all 7! orders. Before centering the per-rank product matrix is (2 K(X,Y)K(X',Z)^T + 2 K(Y,X)K(Z,X')^T + K(X,Y)K(Z,X')^T + K(Y,X)K(X',Z)^T)/6. Subtract mu mu^T for each lag, sum and symmetrize. Multiply by 720 and delete the first row and column (setting p0=0 and p1=t after discarding the constant kernel). The companion checker literally performs this integration with exact integer counts and rational matrix arithmetic.

Therefore v^T A v=20. The leading principal determinants are 20,140,480,1600,8800,22800,72000, all positive. Thus A is positive definite, and Cauchy-Schwarz in its inner product gives v_i^2 <=20 (A^{-1})_{ii}. The inverse diagonal is (21/20,2/5,2/5,19/60,2/5,2/5,19/60). Hence

    |t|<=4, |d0|,|d1|,|e|,|g0|,|g1|,|f|<=2.

This is a finite exhaustive box of 140625 integer vectors. The mean condition determines p0+p1, which must be integral and have the same parity as t. Exactly 58 vectors pass the quadratic and mean constraints.

## 3. Range tests reduce 58 to 34

A monotone increasing word has leading coefficient p0 of n^2/2; a decreasing word has coefficient p1+d1+g0. Both lie in [0,1]. Denote these by a0,a1.

Consider two consecutive equally long monotone blocks of length m, each increasing or decreasing (bits i,j), with all values of the first block either below or above all values of the second. The cross leading coefficient of m^2 is

    c=p0+d0*i+g1*j  (first block below second),
    c=p1+d1*i+g0*j  (first block above second).

Adjacent pairs crossing the block boundary contribute O(m) only. Thus the range bound on words of length 2m gives

    0 <= a_i+a_j+2c <=4

for all eight choices. These simple exact inequalities eliminate 24 of the 58 vectors and leave 34. No numerical optimization, truncated distribution tests, or search over unbounded coefficients is involved.

## 4. Identification with known Q30 leading kernels

The verified Q30 open expressions are encoded by six order-three values and two additive 3x3 endpoint tables T^g[i,j], g=0 for increasing outer pair and g=1 for decreasing outer pair, i,j the numbers of outer endpoint values below the inner-neighbor value (see [A17 proof](all-open-three-positive-agent17.md)). Their canonical coordinates above are exactly

    p0=T0[1,1]
    p1=T1[2,0]
    d0=T0[0,1]-T0[1,1]
    d1=T1[1,0]-T1[2,0]
    e=T0[2,1]-T0[1,1]+T1[0,0]-T1[2,0]
    g0=T1[2,1]-T1[2,0]
    g1=T0[1,2]-T0[1,1]
    f=T0[1,0]-T0[1,1]+T1[2,2]-T1[2,0].

Indeed row differences isolate left-pair coefficients, column differences right-pair coefficients. For two increasing same-category adjacent edges the baseline cells are (1,1) when g=0 and (2,0) when g=1. The two opposite-category differences add to the cross-10 coefficient after the gradient removal. Complementing values reverses g,i,j, i.e. reverses the final 18 coordinates of the key.

Reading the 91 certified keys and their complements, the set of canonical vectors has exactly 34 elements, equal to the surviving 34-vector set. The equality is a literal set comparison, not a distribution inference. The known Q30 classification companion supplies realization by genuine Mahonian functions; even without that companion the previously verified positivity certificates establish that every surviving leading kernel has a positive core modulo signed linear terms.

Consequently any constant-anchor length-three Mahonian function differs from one of the 34 known positive open cores by a signed linear expression. The [inversion-band theorem](inversion-band-positivity-agent55.md) already settles those with ordinary context-ordered inversion as their leading core, and all nonconstant-anchor cases by A13's rigidity. The other cores need additional linear-perturbation positivity arguments; one cannot simply add a positive representation of Q and an arbitrary signed H. This is a genuine remaining obligation.

## Reproduction and status

Run the companion Python checker (numpy integer counts and SymPy exact rationals). It reconstructs the covariance matrix, all 140625 possible integer vectors, the 58 mean/variance solutions and 34 range survivors. Run it beside the existing q30_certificates.txt to compare the actual verified key set. The local covariance/range census passed; the certificate-set comparison was separately performed directly on the repository file. No new verified-original count. Source Q31/Q32 priority status is unchanged.
