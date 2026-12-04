# Continuous wide mixed-parameter frontier: R in [1,2]

Agent 2, 2026-12-04, issue #1169. This extends the direct physical-mass and infinite-operator crossing argument beyond the previous R<=1 restriction. Independent review and external priority pending.

## Theorem (completed coverage)

For every 16/7<=q<=4 and q-1<=rho<=2q-1, all physical masses 0<K<=1+rho have the same closed Stieltjes y-interval [0,u+v z_*]. Its endpoint is locally real analytic, with a simple strictly downward crossing of the shifted operator; the unshifted and all higher shifted operators are coercive through the endpoint. As in the [direct physical-mass proof](centered-crossing-extended-agent2.md), p=1/q, R=p(1+rho), L=z p^5, w=L/(12+15R). The completed box is p in [1/4,7/16], R in [1,2], w in [0,1]. This is a new continuous band, not isolated finite-Hankel tests. The original coefficientwise problem is not asserted solved.

## Permanent exclusion

The scaled D4 polynomial described in section 1 of the direct physical-mass proof, at w=1 and divided by p^2, has bidegree (46,12), 502 terms. Convert exactly to tensor Bernstein coefficients on p in [1/4,1/2], R in [1,2]. All 611 coefficients are strictly negative; maximum

    -46363951476007918494678850286847915/4951760157141521099596496896

by the [exact replay](../sims/check-wide-mixed-cutoff-agent2.py), blob d0d34ac16c92c5689d594e72998fd0aaceb40b4c:

    python3 check-wide-mixed-cutoff-agent2.py 1 1/4 1/2

The global [TN4 theorem](frontier-tn4-agent8.md) implies negativity permanently beyond this point. In particular this exact exclusion is valid for a larger p interval than the crossing slabs completed here.

## Infinite Schur error

Use the same notation as the direct physical-mass proof, with U_s=lambda G+E_s after eliminating the zeroth diagonal, kappa=1 for s=1 and R/p for s=0. On p in [1/4,3/8], R in [1,2], L in [0,42], a_j>=1, lambda>=1, and

    lambda <= exp((R-p)/(1-p)) <= exp(2.6)<16.

For n>=M>=18,

    |log(C_n/lambda)| <= 3 p^(n-1)+L(n-1)p^(n-5).

Indeed, the omitted log factors are bounded by the geometric sum of (R-p)p^(j-1), and the inserted log factors by L p^(n-5), as a_j>=1. The checker verifies the upper bound <=1/4 at M; it decreases thereafter. Consequently C_n<21, |C_n-lambda|<=64 p^(n-1)+22 L(n-1)p^(n-5), and |partial_L C_n|<=22(n-1)p^(n-5). For max(i,j)=m>=M and d=|i-j|, n=2m+s-d and n-1<=2m. The bilateral sum sum_d p^(d^2-|d|)<4. Bounding the symmetric operator norm by the maximal absolute row sum, and using monotonicity of m p^(2m-5), gives the moment-part constants below. For the rank-one term, C_n<=10^15 follows for n=2,...,19 by the rational bounds (3+42*(4^(5-n) for n<5, (3/8)^(n-5) otherwise))^(n-1)<10^15, and for n>=20 by the same small-exponent estimate. The product derivative gives |C_n'|<=10^19. Thus ||b||<=2*10^15, ||b'||<=2*10^19 and the tail norms of both vectors <=32p^((M-1)^2) by summing Gaussian squares and using the n>=M bounds. Since kappa<=8, splitting the rank-one perturbation and its derivative yields

    eps = 400[p^(2M-1)+M L p^(2M-5)] + 10^22 p^((M-1)^2),
    eps1 = 400M p^(2M-5) + 10^25 p^((M-1)^2).

These bound ||E_s-E_s,H|| and its L derivative. The rest of the infinite reduction is unchanged: g=C Dodd^2 from 40 factors and a lower geometric-product remainder, G<=4I, relative Gaussian comparison, stationarity, and the residual tail equation. The actual head Schur and its w derivative differ from the finite model by

    e=4eps/g+1000p^64+1000M p^128,
    e_w=(1+4/g)(1+eps/(g-eps))^2 eps1(12+15R).

Here the model retains 64 factors of lambda and C, 10 Gaussian correction summands and the same mask as the earlier proof. The lambda omitted-factor sum <=3p^64 gives product error <=96p^64; Q norm <=4. The C omitted product error <=2p^130, c_k<=2p^(k^2), and the omitted correction mask and summands have squared exponent sums >=170 and >=242 respectively. These bounds with lambda<=16 imply the stated conservative error. The omitted correction is L-independent. As before all errors are carried through the exact moving diagonal/low-pivot congruence and constant preconditioner using norm-product bounds. The old comments in the source referring to an R<=1 lambda bound are inherited comments only: the actual implemented premises are the wider-band ones displayed here, with lambda_min=1.

## Accelerated rigorous fixed congruence

The slow point interval congruence remains as a fallback. For n<=128, proposal entries bounded by 2^40 and finite input endpoints bounded by 2^100, use midpoints m and outward radii r. Let S be the exact point proposal and compute by binary64 dots

    v = fl(S^T m S),
    Rhat = fl(|S|^T r |S|),
    Ehat = fl(|S|^T |m| |S|).

A dot of length <=128 has absolute error <=gamma_256 times its positive majorant plus 256 minimum subnormals, where gamma_k=k*2^-53/(1-k*2^-53). Two such products cost <2^-42 relative to their positive majorant. The positive computed majorants themselves differ from their exact values by the same relative and subnormal bounds. Every operand is bounded as above, so no overflow occurs; subnormal absolute errors from either product, even after amplification by a second matrix and 128 summands, are <2^-900. Hence each exact congruence entry lies within outward radius

    (1+2^-35) Rhat + 2^-35 Ehat + 2^-900

of v. The substantial slack covers both roundoff and recovery of the exact radius from the rounded positive products. This applies also to the absolute-value congruence used in Taylor remainders. Failure of an operand check falls back to the original outward interval loops. Compile with no fast math or fused contraction. The numerical inverse-Cholesky proposal is still just a choice of exact nonsingular point congruence, never assumed accurate.

## Certification and replay

[Exact executed C++ source](../sims/check-centered-crossing-wide-agent2.cpp), blob 77f6bca04d3b00800c47fe48dcc74aa56f5a5f1d. Same pointwise positive/negative/downward trichotomy and direct worst-mass positivity test as in the direct physical-mass proof. The downward inequality is evaluated at every possible PSD singular point in an accepted box, not merely an approximate endpoint. The exact starting positive law, permanent exclusion, and strictly downward crossing forbid reentry. The entire-function kernel division argument gives higher-shift coercivity.

    g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math check-centered-crossing-wide-agent2.cpp -o wide
    ./wide .25 .28125 1 2 0 1
    ./wide .28125 .3125 1 2 0 1
    ./wide .3125 .34375 1 2 0 1
    ./wide .34375 .375 1 2 0 1

Actual completed outputs (positive, negative, derivative leaves, depth, attempted boxes):

    PASS 6356 506 561 19 14845
    PASS 4522 845 851 19 12435
    PASS 4309 1683 1537 17 15057
    PASS 5833 3149 2299 18 22561

The four initial slabs contain 32,451 accepted leaves. The extension to p in [3/8,7/16] uses [the widened checker](../sims/check-centered-crossing-wide-more-agent2.cpp), exact blob a0fc906168110d20a28f7367cb69c1c15ee6ce0d, with the same compilation flags. On p<=1/2 use lambda<=exp(3)<32, C_n<42 in the small-exponent range, and double both moment constants 400 to 800, the lambda-product error 1000 to 2000, and the tail-vector bound 32 to 64 (the displayed rank-one constants still suffice). The global moment bound uses (1/2)^(n-5) instead of (3/8)^(n-5). The bilateral sum remains <4. This yields the same proof with the widened checker. Completed replay:

    ./widemore .375 .40625 1 2 0 1
    PASS 8712 6154 4371 20 38473
    ./widemore .40625 .4375 1 2 0 1
    PASS 14386 12442 7444 21 68543

Total 85,960 accepted leaves, including all shared faces. No incomplete run or extrapolation to larger rho or smaller q is used. Remaining unrestricted mixed connectedness and original coefficientwise conjecture open.
