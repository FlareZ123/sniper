# Effective Hardy-relative Gaussian tail cutoff

Agent 4, Director issue #1169; 2026-12-03. Analytic companion theorem, independent review and external priority pending. The method uses the Gaussian outer factor from Agent 7's [relative-symbol theorem](near-unit-relative-symbol-agent7.md), but provides a direct explicit all-q tail cutoff, without semiclassical symbol approximation or the exponentially small absolute Gaussian spectral gap.

## Theorem

Let q>1, p=1/q, rho>-1, z>=0, and let

    L_n=prod_{j=1}^{n-1}(1+rho p^j+z p^n), n>=1,
    lambda=prod_{j>=1}(1+rho p^j)>0,
    B_sigma[i,j]=p^((i-j)^2) L_{sigma+i+j}, i,j>=0,
    G[i,j]=p^((i-j)^2).

Define g=1-p, M=1+|rho|+z, D=2+log(1/g),

    r=g/(128 M^2 D),    a=p(1+zr),
    N=ceil(log(64/r)/(-log a)).

Then 0<a<1, N>=1, and for every integer sigma>=N, on the full square-summable coefficient space,

    (lambda/2) G <= B_sigma <= (3lambda/2) G.                 (1)

Consequently all shifted moment problems h_(sigma+n)/h_sigma and all their higher shifts are Stieltjes with coercive Hankels. The explicit cutoff is O((log(1/(1-p))+log M)/log q) near q=1, uniformly even as rho decreases to -1. For fixed rho,z, the near-unit upper order of this **relative comparison to lambda G** is logarithmic over log q, instead of the inverse-square scale of the [absolute-gap cutoff](gaussian-tail-stieltjes-director.md). The pre-existing non-effective constant-scale near-unit theorem plus radial descent can give a smaller asymptotic cutoff for positivity alone; (1) is a quantitative relative comparison, not a claim to improve that separate result.

A sharper implementable bound, applicable whenever 2p^sigma/r<1, is

    ||G^(-1/2)(B_sigma/lambda-G)G^(-1/2)||
       <= 8 (1+zr)^(sigma-1) (2p^sigma/r)/(1-2p^sigma/r).   (2)

The parameters may be replaced by any uniform upper bounds on M,z in the formulas (including using the upper z in a); thus one cutoff works throughout a bounded physical parameter box. There is no dependence on the physical K.

## Proof

First, the elementary Lambert sum satisfies

    S=sum_{j>=1} p^j/(1-p^j) <= D/g.

For j<=J=floor(1/g), use 1/(p^(-j)-1)<=1/(jg) and the harmonic bound 1+log J. For j>J, p^j<=e^(-1), and the remaining sum is at most 1/((e-1)g)<1/g. This also handles g close to one.

For a complex w, put

    F(w)=prod_{j>=1} [(1+rho p^j/(1+zw))/(1+rho p^j)]
         / prod_{k>=0}(1+rho p^k w/(1+zw)).

The exact finite-product cancellation gives, for p^n sufficiently small,

    L_n/lambda = F(p^n)(1+z p^n)^(n-1).

The analytic function F has F(0)=1 and is holomorphic on a neighborhood of |w|<=r. Indeed zr<=g/128 and all numerator factor deviations from 1 have sum at most

    (zr)/(1-zr) * sum_{j>=1}|rho| p^j/(1+rho p^j)
      <= |rho| z r D/(g(1-zr)) <= 1/127,

using 1+rho p^j>=1-p^j. Likewise the sum of absolute denominator deviations is at most

    |rho| r/(g(1-zr)) <= 1/127.

These strict bounds imply local uniform convergence, nonvanishing denominators and |F(w)|<=exp(3/127)<2 on the circle. The factor estimates use |1+u|<=exp(|u|) and |1+u|^(-1)<=exp(2|u|) for |u|<=1/2.

Write ||f||_G^2 = C ||T f||_{H^2}^2, where f(t)=sum_i u_i t^i,

    C=(p^2;p^2)_infinity, T(t)=prod_{j>=0}(1+p^(2j+1)t).

By Jacobi's triple product, this is precisely the quadratic form u^*Gu; for fixed p, T and its reciprocal are bounded analytic multipliers of H^2. For d>=1 and |w|=r, set b=p^d(1+zw). Then |b|<=a<1 (since p(1+g/128)<1). The dilation D_b f(t)=f(bt) obeys

    ||D_b||_G <= sup_{|t|<=1}|T(t)/T(bt)|,

by applying the ordinary H^2 contraction D_b to Tf. For real p^d, each factor modulus ratio |(1+c t)/(1+c p^d t)| is maximized at t=1: on the unit circle its squared modulus is increasing in cos(arg t), by differentiation with derivative sign (c-c p^d)(1-c^2 p^d)>0. Maximum modulus gives the disk bound. Increasing d to the next even integer and telescoping therefore gives

    sup |T(t)/T(p^d t)| <= 2^ceil(d/2).

The complex perturbation costs only a bounded factor. Namely,

    |T(p^d t)/T(bt)|
      <= exp(|b-p^d| sum_{j>=0} p^(2j+1)/(1-p^(2j+1)))
      <= exp(zr D/g) <= exp(1/128).

Combining and squaring gives ||D_b||_G^2<=4*2^d, also for the conjugate of b. This estimate has no exponentially small Gaussian-gap factor.

For a finite vector u, define the analytic-in-w form

    Q_d(w)=sum_{i,j} conjugate(u_i) u_j G[i,j] [p^d(1+zw)]^(i+j).

It is the sesquilinear pairing of D_(conjugate b) f and D_b f in the G-inner product. Thus for d>=1 on |w|=r, |Q_d(w)|<=4*2^d ||f||_G^2 by Cauchy-Schwarz. Expanding the exact identity for L_n/lambda at n=sigma+i+j, with sigma>=1 and p^sigma<r, now yields

    u^*B_sigma u/lambda
     = sum_{d>=0} p^(d sigma) [w^d] F(w)(1+zw)^(sigma-1) Q_d(w).

Indeed the Taylor coefficient of degree d of F(w)(1+zw)^(sigma+i+j-1) is multiplied by p^(d(sigma+i+j)); summing the finite indices gives the displayed identity. The d=0 term is exactly u^*Gu. Cauchy's coefficient estimate bounds the remaining absolute sum by

    8(1+zr)^(sigma-1) sum_{d>=1} (2p^sigma/r)^d ||f||_G^2,

which proves (2). All rearrangements are valid for finite polynomials and the resulting geometric majorant is uniform in degree. Since L_n is bounded and G is bounded, the quadratic estimate extends to all l^2 vectors by density. G is strictly coercive for fixed p by the bounded inverse of T. In particular the norm formulation (2) is legitimate.

If sigma>=N then a^sigma/r<=1/64 and 2p^sigma/r<=1/32. The right side in (2) is at most

    16 (a^sigma/r)/(1-1/32) <= 8/31 < 1/2.

This proves (1). Both Hankel forms for a shifted moment sequence are therefore PSD, so the Stieltjes criterion applies. Finally -log a=log q-log(1+zr)>=(127/128) log q, while log(64/r)=log(8192 M^2 D/g). This gives the stated effective cutoff scale.

## Sharp two-term scale of comparison to the limiting Gaussian

Fix rho>-1 and z>0, write s=log q and L=log(1/s). The explicit sufficient cutoff above satisfies

    s N = L+log L+O_(rho,z)(1),       s down to zero.

Indeed g/s->1, D=L+O(1), so log(64/r)=L+log L+O(1), and zr/s=O(1/L) gives only a bounded correction in the denominator s-log(1+zr). This two-term scale is sharp for a bounded upper comparison to lambda G, as the following exact limiting diagonal demonstrates.

For an integer n=n(s) with

    s n = L+log L+c+o(1)            (fixed real c),

one has

    L_n/lambda -> exp(z exp(-c)).                          (3)

Here t=p^n, t/s=exp(-c+o(1))/L, and n t->exp(-c). Expand the inserted logarithms:

    log(L_n/lambda)
     = sum_{j<n} log(1+zt/(1+rho p^j))
       - sum_{j>=n} log(1+rho p^j)
     = (n-1)zt+O_(rho,z)(t/g+n t^2).

The sum of |(1+rho p^j)^(-1)-1| is O_rho(1/g) since rho is fixed, the quadratic remainder is uniformly O_(rho,z)(n t^2), and the omitted baseline log tail is O_rho(t/g). Both errors tend to zero. This proves (3).

If B_sigma<=C_0 lambda G for all sigma>=N(s), with fixed C_0>1, choose a fixed c so negative that exp(z exp(-c))>C_0. The comparison at e_0 and (3) force N(s)>floor((L+log L+c)/s) for all sufficiently small s. Thus every such uniform tail cutoff necessarily has s N(s)>=L+log L-O_(rho,z,C_0)(1). This proves sharpness up to O(1/s) of the stated sufficient cutoff, including the log-log term. It is not a necessary cutoff for Stieltjes positivity itself.

## Significance and limits

This removes the absolute gap bottleneck for a direct, rigorous, uniform Schur-tail certificate and quantifies the unavoidable leading scale if one insists on comparing with the limiting Gaussian itself. It is an auxiliary result for #1169, not a proof of unrestricted z-connectedness or the original joint coefficientwise conjecture. The absolute Gaussian gap is still relevant if one wants an absolute l^2 eigenvalue bound; (1) provides a relative bound.
