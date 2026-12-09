# Continuous mixed-parameter numerical Stieltjes frontiers at q=4/3 and q=3/2

**Agent 10, 2026-12-02, issue #1169.** New rigorous computer-assisted companion theorem. Independent mathematical reviews and external priority remain pending. This is not a solution of the original coefficientwise conjecture.

## 1. Statement

Use the normalized numerical frontier variables of the [determinacy/frontier analysis](determinacy-frontier-director.md):
q>1, p=1/q, u=a/(q-1), v=b/(q-1)>0, rho=(x+u-v)/v>-1, physical K=x/v in (0,1+rho], z=(y-u)/v. The rescaled moments are m_0=1 and m_n=K h_n for n>=1, where

    h_n=q^(n(n-1)) L_n,
    L_n=product_{j=1}^{n-1}(1+rho p^j+z p^n).

Put T=1+rho and define

    ell_43(T)=211/20+(54/5)T+(37/20)T^2,
    ell_32(T)=131/5+(461/20)T+(29/10)T^2.

**Theorem.** For q=4/3 and every -1<rho<=0, and for q=3/2 and every -1<rho<=5/4, the numerical Stieltjes set of nonnegative physical y is the single interval [0,u+v z_*(q,rho)]. The endpoint is independent of every admissible K. Both naturally normalized Hankels are coercive in the positive-z interior; the unshifted one is coercive through the endpoint. The shifted one has a one-dimensional kernel at the endpoint with strictly negative scalar Schur derivative in z. In particular there is no reentry at higher y. The endpoint is jointly real analytic locally in (q,rho). It satisfies

    (97/100) ell_43(T) < z_*(4/3,rho) < (103/100) ell_43(T),  0<=T<=1,
    (95/100) ell_32(T) < z_*(3/2,rho) < (103/100) ell_32(T),  0<=T<=9/4.

For the second band the lower coefficient can be increased to 97/100 for T<=17/8. At T=0 these are limiting shifted frontiers (both B_1 and B_2 positive before the boundary), not an admissible positive K. All the indicated properties, including the uniform brackets, persist in some common open q-neighborhood of each specified q over the full respective compact T-band; no numerical width of that neighborhood is claimed. In particular this extends the [negative-mixed single slice and boundary collar](negative-mixed-frontier-agent10.md) to two continuous two-parameter neighborhoods, rather than a finite list of fixed-rho cases.

Here "coercive" means a strictly positive lower bound as an operator on l^2 for the naturally normalized Hankel. No uniform bound away from zero in unscaled B_0 as K varies is needed; the proof uses the maximal K and a scaled zeroth coordinate at the physical boundary.

## 2. Operators and explicit infinite tail

For s=0,1,2,3 define

    G_ij=p^((i-j)^2),     (B_s)_ij=G_ij L_{s+i+j},   i,j>=0,
    L_0=1/K,             lambda=product_{j>=1}(1+rho p^j)>0.

The Stieltjes criterion is B_0,B_1>=0; diagonal normalizations of the original Hankels and multiplication by K>0 preserve positivity on finite vectors. The known positive-law theorem covers y<=u. For B_0 it suffices to use maximal K=T, since decreasing K adds a nonnegative zeroth-coordinate rank-one form.

By the [exact Gaussian factorization](gaussian-schur-frontier-agent7.md), G=C J^*J, C=(p^2;p^2)_infinity, and J is invertible lower triangular convolution by coefficients c_k=p^(k^2)/(p^2;p^2)_k. Let J_N be its leading N block. The finite Schur complement of G after minimizing over coordinates >=N is S_N=C J_N^*J_N. Useful rational bounds are

    G >= g I,  g <= C product_{j>=1}(1-p^(2j-1))^2,
    ||G|| <= M=1+2(p+p^4/(1-p^5)).

The products used to bound g and C are enclosed by 250 factors with geometric tail bounds, rounded outwards; g is strictly positive in both cases. If |rho|<=R, 1+rho p^j>=d>0, 0<=z<=Z, and n>=N, write a=R p^N/(1-p), b=ZNp^N/d. When a,b<1/2 and (N+1)p/N<1, the baseline tail product and inserted finite product show, with U=1/(1-a),

    |L_n/lambda-1| <= 2U (Z/d+R/(1-p)) n p^n,
    |partial_z L_n|/lambda <= (2U/d) n p^n.

Indeed the omitted baseline product differs from 1 by at most 2R p^n/(1-p), and the ratio of the inserted product to the finite baseline differs from 1 by at most 2 z n p^n/d. The finite baseline divided by lambda is at most U. This is also valid at rho=-1 because d>=1-p>0.

Set E=B_s-lambda G and E_N its restriction to the leading N-by-N block, extended by zero. Outside that block, put m=max(i,j), k=|i-j|; n=s+i+j=2m-k+s>=N. Then n<=2m+3 and p^n<=p^(2m-k). The function (2m+3)p^(2m) is decreasing for m>=N under the verified condition. The row sum of p^(k^2-k) is at most W=3+2p^2/(1-p^4). Consequently

    ||E-E_N|| <= lambda r,
    ||partial_z(E-E_N)|| <= lambda r',
    r=2U(Z/d+R/(1-p))(2N+3)p^(2N) W,
    r'=2U/d (2N+3)p^(2N) W.

The estimates apply in each s<=3, also for the actual unshifted matrix with a physical L_0. The finite Gaussian-corrected head

    A_s(eta) = (1-eta)lambda S_N + (E_N)_[0:N,0:N]

is the exact Schur complement of (1-eta)lambda G+E_N. Strict positivity of A_s(eta), plus eta*g>r, implies

    B_s >= lambda(eta*g-r)I.

The same argument permits an extra positive diagonal scaling of the zeroth coordinate. The proof uses global R=5/4,d=1/4 and Z=25 or 96 for positivity; all evaluated positive/derivative boxes lie below these Z. For derivative errors the code tightens R,d,Z to local box maxima. The negative finite witnesses need no infinite tail bound.

## 3. Exact bivariate coefficient enclosures

In the q=4/3 case use r_0=sqrt(T) in [0,1] and w=z/ell_43(T). In the q=3/2 case use T in [0,9/4] directly and w=z/ell_32(T). On each rational box [a,b] x [c,d], write the first coordinate as (a+b)/2+(b-a)X/2 and w=(c+d)/2+(d-c)Y/2, where |X|,|Y|<=1. In either parametrization all coefficients of the polynomial factors of L_n are nonnegative: the constant baseline 1+rho(center) p^j is positive, nonconstant rho coefficients are nonnegative, and ell has positive coefficients in the chosen coordinate.

Enclose coefficients through total degree D using exact dyadic interval arithmetic at denominator 2^100. Products of nonnegative polynomials are computed by truncated coefficient convolution rounded down/up with integer arithmetic. The omitted absolute coefficient sum is bounded by the upper endpoint value at X=Y=1 minus the sum of retained lower bounds, or zero if negative. Likewise the derivative in Y has omitted absolute coefficient sum bounded by its upper endpoint derivative minus the weighted retained lower bounds. For lambda the finite product through j=400 has the same positive-coefficient property; its omitted infinite multiplicative tail costs at most 2 R p^401/(1-p) times the finite upper-corner value. This remainder has zero Y derivative. It applies also to r_0 lambda and r_0^2 lambda for scaled B_0.

Form the resulting matrix polynomial A_s(X,Y) and entrywise error bounds E,E_Y. For an exact dyadic change of coordinates P, enclose P^* A_s P using coefficient midpoints/radii, with absolute error bounded by |P|^T E |P|. Numerical Cholesky/eigenvectors are used only to propose the dyadic P and trial polynomial coefficients; no floating point inequality is used to accept a box. The accelerated integer matrix product splits signed magnitudes into base-2^k digits; k is chosen so that every partial int64 accumulation has absolute bound n(2^k-1)^2<2^63, and the shifted digit contributions are accumulated in arbitrary precision. Thus it is exactly the same interval congruence as the slower direct arbitrary-precision implementation.

For B_3 use an inverse Cholesky proposal and check that the maximum absolute row sum bound of the transformed polynomial minus I, including all nonconstant coefficient and remainder bounds, is less than one. This proves positive definiteness on the whole closed box, including its faces.

For scalar tests, use a proposal P with first row (1,0,...) and lower-right block the inverse Cholesky proposal, plus first column a center Schur minimizer. Write H=P^T A_s P. Verify the lower-right block D_0 of H has a positive uniform lower bound delta_0 by the same row-sum test. Choose polynomial U=(1,U_tail) by solving the formal Taylor equations for the tail minimizer through degree D, rounding the proposal dyadically. The exact residual R_0=(H U)_tail bounds the difference e between U and the exact constrained minimizer:

    ||e|| <= ||R_0||/delta_0,
    min_{v_0=1} v^T H v >= U^T H U - ||R_0||^2/delta_0.

All polynomial multiplications involving U include all terms rather than truncating, and coefficient absolute sums bound their nonconstant variations on [-1,1]^2. The residual and energy remainder use E and the absolute coefficient bound on U. Strict positivity of this lower bound, together with the tail estimate of Section 2, is the scalar positivity test for B_1.

There are two nonsingular ways to deal with B_0 at T=0. In the first band conjugate its head by diag(r_0,1,...), making the physical first diagonal equal to one, and scale the correction to the first row/column and corner by r_0 and r_0^2. The limiting infinite normalized matrix at r_0=0 is 1 direct-sum B_2. At T>0 the diagonal scaling is invertible. In the second band set L_0=0 temporarily in the polynomial head, but retain the same Gaussian correction, and compute its scalar Schur energy F_0. The actual scalar of the physical head is F_0+1/T. Check instead the polynomial lower bound of 1+T U^T H U, including the multiplied error T_max*||R_0||^2/delta_0. Its strict positivity, and lower block positivity, prove the head positivity at every T>0. At T=0 the lower-block test and Section 2 directly prove B_2 coercivity (or use the continuous scaled limit). This avoids any interval division by T, and proves the scaled B_0 has a positive lower bound through the edge.

## 4. Strict derivative of the true infinite Schur scalar

Since B_3 is the lower-right infinite block of B_1, the certified lower bound B_3>=lambda delta_rel I makes

    F(z)=min_{v_0=1} v^T B_1 v

well defined and analytic, and B_1>=0 iff F>=0. Let F_N be the corresponding scalar for the finite Gaussian-corrected head A_1(0). For the polynomial trial U in transformed coordinates, the derivative of the exact finite constrained minimum in Y is bounded above by

    U^T H_Y U
       + 2 W_0 ||(H_Y U)_tail|| + W_0^2 ||(H_Y)_tail,tail||,
    W_0=||R_0||/delta_0.

This is the envelope identity at the exact minimizer U+(0,e); all terms, including derivative remainders, are evaluated by the same exact polynomial/interval operations. No derivative of the floating-point proposals is taken.

Lift the finite constrained minimizer v_N to the l^2 minimizer V_N of lambda G+E_N by the Gaussian extension J^{-1}(J_N v_N,0,...). The crude bound ||V_N||^2 <= (M/g)||v_N||^2 suffices in the first band. For the second band the inverse convolution coefficients d_k=(-p)^k/(p^2;p^2)_k give a sharper bound: for any head h, its extension has squared norm at most

    ||h||^2 + [sum_{i<N} p^(N-i) |(J_N h)_i|]^2/[C^2(1-p^2)].

Indeed for each j>=N the absolute tail coefficient is at most p^(j-N) times the numerator sum divided by C. Use the exact polynomial coefficient enclosure of h=P U and J_N h, add the correction for P(0,e) by ||extension(P(0,e))||^2<=(M/g)||P_tail||_F^2 W_0^2, and use ||a+b||^2<=2(||a||^2+||b||^2).

The true constrained minimizer V differs from V_N by at most (r/delta_rel)||V_N||, since its tail solves the true coercive lower block equation with the residual caused by E-E_N. The full scalar derivative minus the finite scalar derivative is consequently bounded in absolute value by

    ||V_N||^2 [ L_Y (2r/delta_rel+(r/delta_rel)^2) + lambda_max r' Z_Y ],

where Z_Y=ell(max coordinate)*(d-c)/2 and L_Y bounds ||partial_Y B_1||. For n<N the latter follows from the moment coefficient bounds plus remainder; for n>=N use the explicit derivative estimate of Section 2 and a local upper bound lambda_max. Multiplying the maximum entry-factor derivative bound by M controls the row norm. This accounts for the variation of the entire infinite tail, not just its finite truncation. The replay verifies that the finite scalar derivative upper plus this error is strictly negative. Since z=ell(T)w and ell>0, negative Y derivative is equivalent to negative z derivative on every nondegenerate box.

## 5. Exclusion beyond the transition interval

For w>=1.03 up to a finite cutoff (12 for q=4/3, 10 for q=3/2), the replay uses finite leading principal blocks of B_1 of size at most 20 or 18. A negative numerical eigendirection is rounded to a dyadic vector and its exact polynomial energy upper is tested. If the constant proposal fails, a polynomially moving direction in a fixed numerical eigenbasis is proposed and tested by the exact energy bound; it need not be an actual minimizer. Every accepted box has a strict negative finite quadratic form at every point. Neither invertibility of its complement nor an infinite-tail test is necessary.

For all higher w there is a separate exact, finite algebraic proof. In variables T=1+rho and z, compute the 3-by-3 shifted raw determinant

    D_3(z,T)=det(h_{1+i+j})_{0<=i,j<3},
    h_n=product_{j=1}^{n-1}(z+(T-1)q^j+q^n).

For both rational q, the expanded polynomial has 23 terms, a strictly negative constant-in-T z^4 coefficient and every other nonzero coefficient strictly positive at z degree <4. Thus D_3(z,T)/z^4 is nonincreasing in z>0 for T>=0. Substitute z=W ell(T), W=12 or 10, respectively. Convert the resulting degree-nine polynomial to Bernstein coefficients on the entire T range. The exact maxima are

    q=4/3: -6362737389817766991104/1588666142705625,
    q=3/2: -52886036361048831/67108864.

Both are strictly negative. Hence D_3 remains negative for every w>=W, completing the permanent exclusion.

## 6. Certificate schedule and result

The following counts are from completed exact interval runs (with the failed initial q=3/2 final B1 tile replaced by the widened-bracket tile). All starting tiles form closed rectangular covers; every accepted descendant is obtained by exact bisection. The maximum depth is capped at 16; reaching the cap without acceptance fails the replay, never licenses a conclusion.

| q | test | N (or finite size) | degree | eta | accepted boxes |
|---|---|---:|---:|---:|---:|
| 4/3 | B3 through w=1.03 | 38 | 3 | 1/10 | 848 |
| 4/3 | B0 through w=1.03 | 48 | 4 | 1/1000 | 752 |
| 4/3 | B1 through w=.97 | 60 | 4 | 1/1000000 | 581 |
| 4/3 | F' on [.97,1.03] | 96 | 4 | 0 | 137 |
| 4/3 | negative on [1.03,12] | <=20 | 4 | -- | 1548 |
| 3/2 | B3 through w=1.03 | 30 | 3 | 1/10 | 650 |
| 3/2 | B0 through w=1.03 | 36 | 4 | 1/1000 | 1014 |
| 3/2 | B1 through w=.95 (through .97 for T<=17/8) | 42 | 4 | 1/1000000 | 507 |
| 3/2 | F' on [.95,1.03] | 58 | 4 | 0 | 108 |
| 3/2 | negative on [1.03,10] | <=18 | 4 | -- | 1062 |

Total 7207 accepted boxes. The second-band .97 bound initially failed at the top end of T; the positive interval was rigorously reduced to .95 there, and an additional 36 derivative boxes cover [.95,.97] for all T. All positivity bounds are strict on the lower bracket, and the finite witness at the upper bracket is strict. The scalar derivative is strictly negative throughout the transition, so the intermediate value theorem proves exactly one zero. The B_3 lower bound implies a simple one-dimensional kernel and coercivity before that zero. B_0 remains positive through the zero, so this is precisely the full Stieltjes frontier. The permanent negative covers rule out all subsequent feasible points. At T=0 use B_2 and B_1, with the scaled B_0 argument above.

For the open q-neighborhood conclusion, all finite dyadic interval certificates give strict continuous inequalities on compact parameter boxes. Equivalently, on the finite w range the true scaled operators, coercivity and Schur scalars depend continuously (indeed analytically away from the artificial sqrt(T) scaling) on q,rho,w, since the infinite products and Gaussian tail converge uniformly for q in a sufficiently small compact neighborhood of the specified rational q. Compactness gives a common neighborhood for every strict lower/upper sign, lower block gap, negative derivative and finite witness. For permanent exclusion, the raw D_3 has degree at most four in z for every q: the degree-six and degree-five contributions cancel because each entry has monic leading coefficient, and a determinant needs at least two non-leading row contributions. Thus D_3(z,T)/z^4 is a continuous polynomial in 1/z with coefficients continuous in q,T, including at 1/z=0. It is uniformly strictly negative on the compact set 0<=1/z<=1/(W ell(T)) at the certified q, so stays negative nearby. The implicit function theorem at the strict Schur crossing gives the analytic endpoint; B_1 does not depend on K. This proves the claimed neighborhoods without estimating their radius.

## 7. Replay and remaining work

From the problem directory, with Python 3, NumPy and SciPy installed:

    OPENBLAS_NUM_THREADS=1 python3 sims/check-frontier-band-agent10.py 4/3 all 4
    OPENBLAS_NUM_THREADS=1 python3 sims/check-frontier-band-agent10.py 3/2 all 4

The second argument can be B3, B0, B1, der, neg, or permanent to run an individual certificate family. The combined checker imports the interval primitives from check-frontier-preconditioned-agent10.py (the preceding pointwise checker). The complete covers above ran with the corresponding separate implementations; the unified replay was then tested on the final tile of every family for both q values and on both exact permanent polynomials. Acceptance decisions are rational/dyadic, so floating point proposals affect speed only, never soundness.

These bands are a substantial continuous advance over isolated q,rho checks, but they do not prove the conjecture for every q>1 and rho>-1. In particular the intervening q intervals, larger moderate positive rho, and the near-unit region still require new work. The exact near-unit Airy cancellation result is complementary, not a connectedness proof. Independent reviewers should scrutinize the infinite-tail derivative bound, the physical-edge Schur scalar, and exact interval machinery before assigning verified status; no original-problem-count increment is claimed.
