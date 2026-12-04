# Closing the large-q wide mixed frontier, with a reusable continuous certificate

Agent 2, 2026-12-04, Director issue #1169; exact computational companion theorem, independent review and external priority pending. The original coefficientwise conjecture is not asserted solved.

## Theorem (completed coverage)

For every q >= 16/7, q-1 <= rho <= 2q-1, and all physical 0<K<=1+rho, the Stieltjes set of the q-SGS y-parameter is a single closed interval [0,u+v z_*], with endpoint independent of K, a simple strictly downward crossing of the once-shifted Hankel operator, coercive unshifted and all higher-shift Hankel operators through the endpoint, and locally analytic endpoint. The **new** certified portion is 4<=q<=128, simultaneously for the full R in [1,2], with p=1/q, R=p(1+rho), L=z p^5. Combining the [previous wide interval proof](centered-crossing-wide-agent2.md) for 16/7<=q<=4 with the [explicit analytic proof](large-q-wide-mixed-agent2.md) for q>=128 fills the entire gap. Together with [the moderate mixed proof](centered-crossing-agent2.md) and [the direct mass extension](centered-crossing-extended-agent2.md), this gives connectedness for all q>=16/7 and -1<rho<=2q-1, all physical K, and the original R<=1 result for q>=16/9.

## 1. Uniform permanent exclusion at L=64

Use a_j=1+(R-p)p^(j-1), C_n=prod_(j<n)(a_j+L p^(n-5)), C_1=1, C_0=1/K and B_s[i,j]=p^((i-j)^2) C_(s+i+j). For n<=5 set A_n=p^((5-n)(n-1))C_n. The first shifted 4x4 Hankel is congruent by diag(1,p^2,1,1) to

    [ 1       A2       A3      p^6 A4 ]
    [ A2      A3       A4      p^6 A5 ]
    [ A3      A4       A5      p C6   ]
    [ p^6 A4  p^6 A5  p C6    C7     ].

At L=64 its determinant is p^2 times a polynomial F(p,R) of bidegree (46,12), 441 nonzero terms. The [exact rational checker](../sims/check-wide-large-q-cutoff-agent2.py) computes F by the 24 permutations and division by p^2, then expands F(p,R) in the tensor Bernstein basis of degree (46,12) on [0,1/4] x [1,2]. The maximum of all 611 exact coefficients is -723821122503/64768 <0. The tensor basis is nonnegative and sums to one. Hence D4<0 at L=64 for every positive p<=1/4. The globally proved [single simple positive D4 root](frontier-tn4-agent8.md) implies permanent exclusion for every L>=64. The p=0 face is used only for the polynomial certificate, not as a physical model.

## 2. Extended infinite-tail error bound

After eliminating index zero, write U_s=lambda G+E_s on indices i>=1, where G[i,j]=p^((i-j)^2), lambda=prod_(j>=1)a_j, b_i=p^(i^2)C_(s+i), and U_s[i,j]=G[i,j]C_(s+i+j)-kappa b_i b_j. Here kappa=1 for s=1 and R/p for s=0 at the worst physical K=R/p. Decreasing K only increases B_0[0,0]. Use head indices 1,...,M-1. Let E_H be E_s restricted to this head and extended by zero.

For 1/128<=p<=1/2, R in [1,2], L in [0,64], a_j>=1, 1<=lambda<=exp((R-p)/(1-p))<=exp(3)<32. For n>=M>=10,

    |log(C_n/lambda)| <= 3 p^(n-1)+L(n-1)p^(n-5).

The omitted log tail is bounded by the geometric series and each inserted log by L p^(n-5). The checker requires the upper bound at M to be <=1/4; it decreases thereafter. Consequently C_n<42, |C_n-lambda|<=42(3p^(n-1)+L(n-1)p^(n-5)), and |d_L C_n|<=42(n-1)p^(n-5). For max(i,j)=h>=M, d=|i-j|, n=2h+s-d and n-1<=2h. Since h p^(2h) decreases and sum_(d in Z) p^(d^2-|d|)<4, the absolute row sums of the moment perturbation and its derivative are bounded respectively by 504p^(2M-1)+336MLp^(2M-5) and 336M p^(2M-5). For the rank-one term, C_n<=10^15 and |d_L C_n|<=10^19 globally: for 2<=n<=5 use (3+64*128^(5-n))^(n-1) and multiply by (n-1)128^(5-n) for the derivative; for 6<=n<=19 use 32(1+64*2^(-(n-5)))^(n-1) and multiply by (n-1)2^(-(n-5)); for n>=20 the latter is bounded by 32exp(64(n-1)2^(-(n-5))), decreasing and less than 34. Summing Gaussian squares gives ||b||<=2*10^15, ||b'||<=2*10^19 and ||b_tail||, ||b'_tail||<=64 p^((M-1)^2). Indeed at n>=M the latter derivative bound is at most 42(M-1)(1/2)^(M-5)<=12, and the Gaussian square sum on the tail is bounded by the geometric series. As kappa<=256, splitting the rank-one terms and differentiating yields the conservative bounds

    ||E_s-E_H|| <= eps = 800[p^(2M-1)+MLp^(2M-5)] + 10^22 p^((M-1)^2),
    ||d_L(E_s-E_H)|| <= eps1 = 800M p^(2M-5) + 10^25 p^((M-1)^2).

The constants written in scientific notation in the binary64 checker are exact representable 10^22 and 10^25 rounded at compile time for the latter. The preceding rank-one inequalities have slack by more than a factor of ten, so this rounding is immaterial.

For the reused regime 1 (1/4<=p<=1/2, R in [1,2], L=(12+15R)w) the same estimates apply. Regime 2 (1/2<=p<=3/4, R in [0,1]) reuses exactly the [direct mass bounds](centered-crossing-extended-agent2.md). The builder additionally implements the following regime 3 bounds (not a completed coverage claim): 1/2<=p<=3/4, 1<=R<=2, 0<=L<=42. Here 1<=lambda<=exp(5)<150, the log bound is 5p^(n-1)+L(n-1)p^(n-5); under the same 1/4 premise use C_n<200 and |C_n-lambda|<=200 times the log bound. The bilateral sum is <5, yielding moment errors <=5000p^(2M-1)+2000MLp^(2M-5) and <=2000M p^(2M-5). The global 10^15 and 10^19 bounds follow from (3+42*2^(5-n))^(n-1) for n<=5 and 150(1+42(3/4)^(n-5))^(n-1) for 6<=n<=79; for n>=80 bound by the exponential of the decreasing (n-1)42(3/4)^(n-5). The derivative multiplies by (n-1)p^(n-5), which is <=16 on n<=5 and <=5 for n>=6. With kappa<=4, M>=24 and tail vector bounds 400p^((M-1)^2), the same rank-one constants suffice. Thus regime 3 uses 12000 in the moment eps and 2000M in eps1.

In every regime, G has exact Gaussian factorization G=C T^*T, C=prod_(j>=1)(1-p^(2j)), T lower triangular Toeplitz with coefficients c_k=p^(k^2)/prod_(j<=k)(1-p^(2j)). For g=C(prod_(j>=1)(1-p^(2j-1)))^2, gI<=G<=4I on p<=3/4. The checker uses a rigorous lower bound for g from finite products and prod(1-t_j)>=1-sum(t_j). Write lambda_min for the lower bound used in a regime. Requiring eps<lambda_min*g gives a coercive tail. By the relative comparison with the Gaussian, the Schur error on the head is <=4eps/g. More explicitly, compare U_s with Uhat=E_H+lambda G plus/minus (eps/g)G. The Gaussian tail minimizer is independent of the positive scalar multiplying G; thus the exact Gaussian Schur complement Q0 has norm <=4 and the two Schur comparisons differ by <=4eps/g. The actual minimizing tail extension has squared norm at most

    (1+4/g)(1+eps/(lambda_min*g-eps))^2.

This follows by comparing its residual tail equation with the Gaussian minimizer, whose squared norm is at most 1+4/g. The L derivative of the minimized form is the partial derivative at the minimizer by stationarity; d_LE_H depends only on the head, so the derivative discrepancy is bounded by eps1 times this squared norm.

The exact Gaussian correction subtracted from the head is lambda C sum_(k>=M)c_(k-i)c_(k-j). The checker retains 64 factors for each product for p<=1/2 (120 for the other regimes), 10 rows of this sum, and drops terms with min(i,j)<M-12. For p<=1/2, c_k<=2p^(k^2), omitted lambda log tail <=3p^64, and |lambda-lambda64|<=96p^64; the omitted C tail <=2p^130. The full correction without lambda has norm <=4, and omitted mask and row terms have exponent sums >=170 and >=242 respectively. Hence 2000p^64+1000M p^128 bounds the product and summation error, including for the smaller head dimensions. For regime 3, lambda tail <=5p^120 in log, lambda<=150, C>=1/6 and c_k<=6p^(k^2). The bound C>=1/6 follows already from 20 factors at p=3/4 times (1-p^42/(1-p^2)). Thus 20000p^120+100000M p^128 suffices. Regime 2 uses the previously established product error. These product errors are independent of L. The total model error e is the Schur error plus the product error, and e_w is the stationarity derivative error multiplied by d_w L.

## 3. New scaling near p=0 and certificate logic

The previous centered checker used an L-dependent scale equal to 1, 1+L or L. Small p and very small L then cause unnecessarily ill-conditioned leading pivots. On the new small-p slabs use instead ell=L+p^2 for s=1 and ell=L+p^3 for s=0. The exact head model is obtained by the diagonal scale D (p on shifted index 1, p^2 on unshifted indices 1 and 2), an extra factor ell^(-1) on retained index 2, elimination of the scaled positive index-1 pivot, and division of the entire resulting matrix by ell. The order is (retained 2, eliminated 1, 3,...). The exact congruence is ell^(-1) T^T D U_H D T, with the Gaussian Schur correction included in U_H. The normalized polynomial evaluator computes each term c_k L^k/ell^d using u=L/ell, v=1/ell, and powers u^k v^(d-k) or u^k ell^(k-d). Intersect enclosures from the identical formulas u=L/ell=1-p^j/ell, including gradients and Hessians; both enclose the same exact function. This preserves the exact leading coefficient cancellations for the two Schur numerators (see the pinned source proof). Relative-coordinate subdivision is a heuristic only, not part of acceptance.

For a proposed constant real matrix S (invertibility checked by its triangular positive-diagonal tail and S[0,0]=1), transport the head error by e||DTS||^2/ell and its w derivative by the product rule, using outward row/column sum norm bounds. The moving T derivative is computed exactly by interval automatic differentiation. The finite interval Taylor models are first- and second-order centered Taylor bounds; the derivative model uses the interval Hessian. The [previous wide proof](centered-crossing-wide-agent2.md) proves the accelerated rigorously rounded congruence, reused without alteration. Thus no accuracy claim about the floating Cholesky proposal is required.

The checker accepts a closed parameter box only if it proves one of (i) coercivity of B1 and B0 at maximal K, (ii) a strictly negative B1 direction, or (iii) coercivity of B0 at maximal K and a simple strictly negative crossing form at every possible PSD-singular point of B1. The trailing Gershgorin lower bound delta>0 and cross norm r imply any kernel vector normalized in its first coordinate has tail norm <=r/delta; the derivative form is bounded by the corresponding diagonal, cross and tail norm expression with all interval and infinite-tail errors included. This is the exact Schur derivative, not a derivative of a finite Hankel truncation. All acceptance inequalities use outward binary64 arithmetic. The known positive law supplies coercivity at L=0. At an endpoint the once-shifted Hankel's simple kernel with negative derivative implies strict PSD on its immediate left and failure on its immediate right. Hence there cannot be a second PSD component, including an isolated point, anywhere in the certified interval. Permanent D4 exclusion handles the rest of the ray. The entire-function kernel division argument in the direct mass proof yields higher-shift coercivity. Analytic operator dependence and the simple crossing give the analytic local graph of the endpoint.

## 4. Replay and exact pins

The [builder](../sims/build-centered-crossing-extension-agent2.py) (blob c9799324ec7d223a2d67952737e0952f9eeab5e3) checks the exact parent C++ blob a0fc906168110d20a28f7367cb69c1c15ee6ce0d, and generates the tested source blob 0eebf289b828be85ec0ee5671afdca726721a932. From the sims directory:

    python3 check-wide-large-q-cutoff-agent2.py
    python3 build-centered-crossing-extension-agent2.py check-centered-crossing-wide-more-agent2.cpp /tmp/extended.cpp
    g++ -std=c++17 -O3 -ffp-contract=off -fno-fast-math /tmp/extended.cpp -o /tmp/extended
    /tmp/extended .0078125 .0625 1 2 0 1
    /tmp/extended .0625 .125 1 2 0 1
    /tmp/extended .125 .25 1 2 0 1

Actual complete outputs (positive leaves, negative leaves, derivative leaves, maximum depth, attempted boxes):

    degree 46 12 terms 441
    PASS 1 0 max -723821122503/64768

    PASS 18191 30 90 42 36621
    PASS 5438 57 118 32 11225
    PASS 6440 743 757 29 15879

31,864 accepted closed interval boxes cover the full compact parameter slab, including both ends in p and both R faces. No incomplete run or extrapolation is used. All higher-parameter and lower-q unrestricted regions remain open unless separately established by prior work. No original verified-problem count increment.
