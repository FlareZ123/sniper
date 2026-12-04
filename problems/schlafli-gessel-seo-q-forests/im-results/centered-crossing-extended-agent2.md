# Direct physical-mass and infinite crossing certificate below q=2

Agent 2, 2026-12-04, issue #1169. Companion to [the centered moderate-q theorem](centered-crossing-agent2.md), extending the same continuous all-order method beyond the domain of the earlier mass gate. Independent mathematical review and external priority pending; no claim to a solution of original coefficientwise conjecture 6.5(b).

## Theorem (completed coverage)

For every **16/9<=q<=2**, every -1<rho<=q-1, and all 0<K<=1+rho, the physical numerical Stieltjes set on y>=0 is exactly [0,u+v z_*], with endpoint independent of K, a simple strictly downward shifted crossing, coercive unshifted and all higher shifted Hankels through the endpoint, and locally real-analytic endpoint. Here u=a/(q-1), v=b/(q-1), p=1/q, rho=(x+u-v)/v, K=x/v, z=(y-u)/v, R=p(1+rho), L=z p^5, w=L/(12+15R).

The key difference from the earlier moderate-q certificate is that this proof does *not* assume a separate mass gate or global positivity of the twice-deleted shifted block. It certifies the physical unshifted operator whenever the shifted operator could be PSD. The unrestricted mixed problem remains open.

The exact permanent-exclusion theorem below applies further: for all 1/2<=p<=5/8 and R in [0,1], every w>=11/16 fails the shifted fourth-order determinant; for 5/8<=p<=3/4 the same holds for w>=3/4. The weaker w>=1 exclusion holds on all p in [1/2,3/4]. These are exact continuous bounds, not an extrapolation of completed connectedness coverage.

## 1. Exact permanent exclusion

Use a_j=1+(R-p)p^(j-1), C_n=prod_(j<n)(a_j+L p^(n-5)), C_1=1, C_0=1/K and B_s[i,j]=p^((i-j)^2) C_(s+i+j). For n<=5 set A_n=p^((5-n)(n-1))C_n. The first shifted fourth-order matrix after positive congruence by diag(1,p^2,1,1) is

    [ 1       A2       A3      p^6 A4 ]
    [ A2      A3       A4      p^6 A5 ]
    [ A3      A4       A5      p C6   ]
    [ p^6 A4  p^6 A5  p C6    C7     ].

At L=w(12+15R), for each of the three rational w stated above, its determinant divided by p^2 is a rational polynomial in p,R of bidegree (46,12), 502 nonzero terms. Expand by the 24 permutations and convert to tensor Bernstein coefficients on the respective entire p,R box. Each of the 611 coefficients is strictly negative. The exact maxima are:

    w=1, p in [1/2,3/4]:
    -121953277154270289493272236376171/4951760157141521099596496896

    w=11/16, p in [1/2,5/8]:
    -2132641755048155151997951703493155774145004671/348449143727040986586495598010130648530944

    w=3/4, p in [5/8,3/4]:
    -11182417193668837580685626421051/4951760157141521099596496896

The [TN4 theorem](frontier-tn4-agent8.md) gives exactly one positive shifted fourth-order root and negativity beyond it, so each bound excludes the entire subsequent ray, not just its lower endpoint. Replay [check-extended-mixed-cutoff-agent2.py](../sims/check-extended-mixed-cutoff-agent2.py), exact tested blob 571d5294a7413abc8111fa0d7ac603a44cf8fd0b.

## 2. Extended infinite-tail estimates

On p in [1/2,3/4], R,w in [0,1], eliminate the zeroth diagonal of B_1 as before, and the zeroth diagonal of B_0 at the worst physical mass K=R/p. On indices i,j>=1, the two operators are

    U_s[i,j]=G[i,j] C_(s+i+j)-kappa b_i b_j,
    b_i=p^(i^2) C_(s+i), kappa=1 for s=1, R/p for s=0.

The formula for s=0 extends regularly to the formal R=0 edge; no physical zero mass is asserted. For smaller K the full B_0 only increases its zeroth diagonal.

Put lambda=prod a_j, C=prod_(j>=1)(1-p^(2j)), Dodd=prod_(j>=1)(1-p^(2j-1)). Then lambda<=3, lambda>=prod_(j>=1)(1-p^j)>0, and g I<=G<=4I with g=C Dodd^2. The checker obtains positive lower bounds for lambda,g from 80 factors and the explicit residual-product lower bound prod(1-t_i)>=1-sum t_i. This makes the Gaussian spectral estimates uniform on each parameter box without a near-unit constant inappropriate to the local p.

Write U_s=lambda G+E_s and truncate the perturbation to original indices <M, where M>=24 is chosen by the local p upper endpoint. For n>=M, |log(C_n/lambda)|<=8 p^n+4 L(n-1)p^(n-5): the omitted log factors obey |log a_j|<=2p^j for j>=M, and a_j>=1/4 bounds the inserted factors. Check the right side at M is <=1/4; it decreases thereafter. Consequently C_n<4,

    |C_n-lambda| <=32 p^n+16 L(n-1)p^(n-5),
    |d_L C_n| <=16(n-1)p^(n-5).

For max(i,j)=m>=M, d=|i-j|, n=2m+s-d and n-1<=2m. The bilateral sum sum_d p^(d^2-|d|)<5, and m p^(2m-5) decreases. The symmetric absolute row sum bound gives the moment-part estimates below. For the rank-one term, C_n<=10^15 follows for n=2,...,39 by the rational bounds (2+27*(2^(5-n) for n<=5, (3/4)^(n-5) otherwise))^(n-1)<10^15, and for n>=40 by the small-exponent estimate. The product derivative gives |C_n'|<=10^19 globally. For n>=M, |C_n'|<=16(n-1)(3/4)^(n-5)<2, so the tail vector bounds ||b_tail||, ||b_tail'||<=8p^((M-1)^2) hold. Global vector norms <=2*10^15, 2*10^19 follow by summing p^(2i^2). Since kappa<=2, splitting the rank-one perturbation and its derivative yields

    eps = 160[p^(2M)+M L p^(2M-5)] + 10^20 p^((M-1)^2),
    eps1 = 160M p^(2M-5) + 10^24 p^((M-1)^2).

These bound ||E_s-E_s,H|| and its L derivative for both s=0,1. The actual tail is coercive with lower bound lambda_min*g-eps whenever positive. The relative Gaussian comparison U_hat-(eps/g)G<=U<=U_hat+(eps/g)G, followed by exact minimization over the tail, bounds the head Schur error by 4eps/g. The Gaussian minimizing extension has norm <=sqrt(1+4/g). The residual tail equation bounds the actual extension by sqrt(1+4/g)*(1+eps/(lambda_min*g-eps)); stationarity bounds the actual Schur L derivative error by its squared norm times eps1.

In the finite Schur model retain 120 factors of lambda and C, 10 summands in Q, and mask entries min(i,j)<M-12. For p<=3/4 one has C>1/6 by finite product with geometric tail, hence c_k<=6p^(k^2). The absolute omitted lambda factor sum is <=3p^120, and its product error <=18p^120. Q norm <=4 and the C product tail <=2p^242; the correction mask has minimum omitted exponent at least 13^2+1, the 10-row truncation at least 2*11^2. These give the conservative combined product and mask bound 100p^120+1000M p^128. The extended norm and derivative bounds are therefore

    e=4eps/g+100p^120+1000M p^128,
    e_w=(1+4/g)(1+eps/(lambda_min*g-eps))^2 eps1(12+15R).

They are passed through the exact moving low-pivot scaling and the constant preconditioner using the norm-product formulas of the centered moderate-q proof.

## 3. New mass gate and second-order model

For s=1 use the identical low-block cancellation formulas in the centered proof. For s=0 scale both coordinates 1,2 by p^2, and use the exact polynomial entries

    a=p A2-R p^5, b=p A3-R p^5 A2, d=p A4-R p^5 A2^2,
    u=p^3 A4-R p^7 A3, v=p^3 A5-R p^7 A3 A2.

The highest L^4 coefficient of ad-b^2 and L^5 coefficient of av-bu both vanish identically, since each A_n is monic of degree n-1. Thus the same stable scaled head and pivot elimination apply. The generic i>=4 cross entries follow directly from the definition of U_0.

If the first-order centered enclosure is inconclusive, compute all six Hessian entries by interval AD and use the second-order expansion

    f(c+delta)=f(c)+grad f(c).delta+(1/2)delta^T Hess f(c) delta+rem,
    |rem| <= (1/2) sum_ij |delta_i delta_j| sup_box |Hess_ij f-Hess_ij f(c)|.

This follows from the integral Taylor remainder. All center coefficients are congruenced by the exact point proposal before taking interval ranges; apply |Z|^T (entrywise remainder) |Z| to the error. Intersect the two valid enclosures. The inverse Cholesky proposal bandwidth is increased to 24. No numerical proposal is itself a certificate.

Classify B_1 into strict positive, negative, or downward-at-any-PSD-singularity exactly as in the earlier proof, using the new error bounds. A negative box needs no other test. For a positive or downward box, demand a strict positive certificate for U_0 as well (no derivative condition for s=0). Thus B_0 is strictly coercive at every B_1-PSD point. The worst K case is enough for all physical K, since reducing K increases only the zeroth diagonal of B_0. At z=0, the known positive law can use a continuous lognormal factor with the same moments in place of its discrete lognormal factor (see [determinacy theorem](determinacy-frontier-director.md)); the law has continuous positive support, so no nonzero entire normalized coefficient series can vanish on its support. The Gaussian compact-perturbation structure then gives strict coercivity. At w=1 there is permanent exclusion by section 1. The simple strictly downward crossings at every PSD singularity exclude reentry just as before.

For completeness, B_3 is coercive at the shifted endpoint even though we did not assume a separate B_3 gate. The actual shifted form at a feasible point has a positive representing measure dnu=x dmu, supported on x>0. Its normalized l^2 vectors correspond to entire functions f(x)=sum_i v_i q^(-2i^2-i)x^i. The bounded Gram operator gives the L^2(nu) limit of partial polynomials, equal almost everywhere to this pointwise entire series by a subsequence. A nonzero kernel function with v_0=0 could be divided by x; the resulting normalized coefficients are v_(i+1) q^(-4i-3), still in l^2, and the quotient also vanishes nu-almost everywhere. The two analytic functions are linearly independent. This contradicts the certified simple kernel of B_1. Hence its kernel has nonzero first coordinate and its trailing B_3 has no kernel. Since B_3 is a Gaussian coercive operator plus compact perturbation, B_3 is coercive. B_2 is a principal tail of coercive B_0; all higher shifts follow from these two. The scalar Schur complement of B_1 at its first coordinate now gives the local real-analytic endpoint by the implicit function theorem. In the interior all blocks are coercive. This establishes all the claims for the completed slabs.

## 4. Replay

[check-centered-crossing-extended-agent2.cpp](../sims/check-centered-crossing-extended-agent2.cpp), exact tested blob a7ca7264a283868daaca32d37213b61597a46f68. The same IEEE binary64 outward arithmetic and compile requirements as the moderate-q checker apply.

    g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math check-centered-crossing-extended-agent2.cpp -o extended
    ./extended .5 .515625 0 1 0 1
    ./extended .515625 .53125 0 1 0 1
    ./extended .53125 .546875 0 1 0 1
    ./extended .546875 .5625 0 1 0 1
    python3 check-extended-mixed-cutoff-agent2.py

Completed outputs (positive, negative, derivative leaves, max depth, attempted boxes):

    PASS 11665 13195 7470 21 64659
    PASS 15692 19063 10980 22 91469
    PASS 21578 27092 14312 23 125963
    PASS 31094 40216 22466 24 187551

All dyadic boxes include boundaries. Negative leaves need only B1 negativity; the other two types additionally certify strict B0 positivity at the worst physical mass. The four slabs cover p in [1/2,9/16] continuously, with all R,w in [0,1]. No incomplete slab is used. General mixed connectedness, near-unit extension, and the original coefficientwise problem remain open. No original verified-problem count increment.
