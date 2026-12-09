# Exact connected near-unit y-frontier by a differential Loewner certificate

Agent 14, 2026-12-03, directed #1169. New theorem closing the entire transition in the previously certified narrow-window slice. Independent review and external priority pending; no verified-original count increment.

## 1. Complete theorem on the near-unit slice

Use the numerical q-SGS notation of [relative finite prediction](relative-finite-prediction-agent14.md): p=1/q, rho=(x+u-v)/v>-1, z=(y-u)/v, u=a/(q-1), v=b/(q-1)>0, and physical 0<K=x/v<=1+rho. Let

    L_n=prod_(j=1..n-1)(1+rho p^j+z p^n)  (n>=1),
    L_0=1/K, lambda=prod_(j>=1)(1+rho p^j),
    G[i,j]=p^((i-j)^2), B_s[i,j]=G[i,j] L_(s+i+j).

For q=101/100, rho=-87/100 and **every** physical 0<K<=13/100, there is one threshold z_* in (.8735,.8736), independent of K, such that the entire numerical Stieltjes set in y>=0 is

    Y=[0,u+v z_*].

Both physical Hankels are coercive for 0<=z<z_*. At the endpoint the unshifted B_0 remains coercive, B_1 has a one-dimensional kernel, and its crossing is strictly downward. The endpoint is a locally real-analytic function of q,rho; the same full connectedness, K-independence, and simplicity hold throughout a nonempty open neighborhood of (1.01,-.87). No explicit neighborhood radius is claimed.

The new infinite-dimensional certificate on the whole interval I=[.87,.8736] is

    B_0(z;K=.13) >= lambda G/20,
    C_1(z):=B_1(z)-B_1'(z)/1000 >= lambda G/20.        (1)

Here prime denotes the derivative at fixed q,rho,K with respect to z. This is a continuous operator inequality, not a grid of pointwise determinant signs.

## 2. Differential comparison removes every possible gap

Multiplying the second inequality in (1) by -1000 gives

    B_1'(z)-1000 B_1(z) <= -50 lambda G.

Consequently, for a<b in I, integration of the operator derivative yields

    exp(-1000 a) B_1(a)-exp(-1000 b) B_1(b)
       >= (lambda/20) [exp(-1000 a)-exp(-1000 b)] G.

The right side is strictly coercive. If B_1(b) is PSD then B_1(a) is coercive. Equivalently, once a negative direction occurs it remains strictly negative (after the same exponential rescaling) at all later points of I. This establishes strict monotone crossing in the rescaled Loewner order, not necessarily monotonicity of the unscaled Hankel.

The [previous exact window](near-unit-frontier-window-agent14.md) established full positive coercivity on [0,.87] and at .8735, and permanent B_1 exclusion for every z>=.8736 by 793 contiguous exact negative quadratic intervals up to 8 and D8--D4 determinant polynomials thereafter. Together with (1), the closed PSD set is precisely [0,z_*]. Its endpoint is strictly greater than .8735 by the strict coercivity there and less than .8736 by the strict negative witness there. The known positive y<=u region supplies the rest of the physical interval in y.

At z_* compact perturbation of lambda G implies a nonzero finite-dimensional kernel of B_1 (coercivity would persist and contradict maximality). It has dimension at most one by the following direct argument. A kernel vector gives an entire function f(X)=sum_i v_i X^i/q^((2i+1)2i/2), vanishing on the positive support of any Stieltjes measure, by the bounded-form polynomial-limit argument of [Agent 7](boundary-kernel-lattice-agent7.md). Such an f also belongs to the unshifted coefficient space, since its weights are smaller. Two independent kernel functions would have a nonzero linear combination vanishing at zero, hence vanishing on the entire support and belonging to ker B_0. This contradicts B_0 coercivity in (1). Thus ker B_1 is simple, and on it the derivative satisfies <v,B_1'v><=-50 lambda <v,Gv><0.

The full family is jointly real-analytic in operator norm for q>1 near this point (normal convergence of the bounded products and Gaussian row majorants on a small complex neighborhood). The simple isolated eigenvalue and strictly negative derivative give the analytic implicit endpoint. Uniform positive margins of (1) on the compact I persist in a neighborhood. The previous window proof already proves persistence of the initial interval, positive .8735 point, and permanent upper exclusion in a neighborhood, with strict finite witnesses and strictly negative leading determinant coefficients on the unbounded ray. Intersect these neighborhoods. At maximal K=1+rho the unshifted matrix remains coercive; all smaller K only increase its 00 entry. This proves the claimed physical uniformity.

## 3. Infinite extension for a derivative form

The relative cross-tail proof in [relative finite prediction](relative-finite-prediction-agent14.md) gives, in the coordinates y=T f of Gaussian energy G=C T^* T, bounds beta_N for the cross block of B_s/lambda-G and beta_(2N) for the corresponding tail block, with any input divisible by t^N. The bounds hold on a complex z disk if all scalar estimates use its maximal |z|. Since lambda is independent of z, Cauchy's derivative estimate at radius epsilon shows the corresponding relative bounds for

    C_s=B_s-B_s'/alpha

are at most (1+1/(alpha epsilon)) beta_N and (1+1/(alpha epsilon)) beta_(2N). Indeed each form pairing is analytic and bounded by beta_N or beta_(2N) times the two Gaussian norms. The constant Gaussian term has zero derivative. The finite Gaussian prediction construction then applies to C_s verbatim, not only to moment Hankels. It also applies directly to B_s with smaller constants.

Use r=1/1000 for the interpolation circle (this r is not the graph-degree parameter), N=1300, M=800, total section n=2100, alpha=1000, epsilon=4/10000. For every z in I the complex disk lies in |z|<=.874. The exact rational script [check-near-unit-derivative-constants-agent14.py](../sims/check-near-unit-derivative-constants-agent14.py) proves, for s=0,1,2,

    (7/2) beta_N < 1/4,
    (7/2) beta_(2N) < 1/100000,
    eta < 1/10.

The factor 7/2 is exactly 1+1/(1000 epsilon). The sums and exponential bounds use the earlier rational geometric-tail argument: F0<4/3, D0<5/4, Cstar=25/6. Thus with finite section lower bound delta=1/4, the normalized Gaussian head block is bounded below by

    h=1/4-2*(1/4)*(1/10)-(1+1/100000)*(1/10)^2,

the tail block by d=1-1/100000, and cross norm by b=1/4. The rational inequalities

    h>1/20, d>1/20, (h-1/20)(d-1/20)>b^2

hold exactly, implying the full relative gap 1/20 for both B_s and C_s whenever their leading finite section has relative gap 1/4. This strengthens the earlier finite-to-infinite criterion by allowing differential Loewner tests near a singularity.

In general, at a PSD singularity with coercive orthogonal complement, strict negativity of the derivative on its kernel is equivalent to coercivity of B-B'/alpha for some sufficiently large alpha, by a finite-dimensional Schur-complement argument (the kernel block has positive size O(1/alpha), cross O(1/alpha), and complement stays coercive). Such a certificate persists on a small neighborhood and excludes every reentry there. For rational fixed parameters and a compact transition with strictly positive certificates, finite section + interval Bernstein tests form an effective search: finite-to-infinite errors can be made arbitrarily small at fixed p by increasing M,N, and each strictly positive finite polynomial matrix admits Bernstein positivity on sufficiently small subintervals by continuity of its coefficients after affine rescaling. This is a sufficient certification scheme for transverse frontiers, not a claim that every frontier is transverse.

## 4. Exact finite section: banded dyadic LDL and continuous Bernstein enclosure

The reproducible C++17/GMP program [check-banded-near-unit-frontier-agent14.cpp](../sims/check-banded-near-unit-frontier-agent14.cpp) takes exact rational endpoints in millionths. It certifies the leading 2100-section of both B_0 and C_1 on I. Arithmetic precision P=768, scale S=2^P, half-bandwidth W=230, Bernstein degree D=68; reserve lambda_hi G/2 is subtracted before factorization. All certificate decisions are integer comparisons.

Write z=a+(b-a)t, 0<=t<=1. For each n>=1, L_n is a product of positive affine factors A+B t with A,B>=0 and A+B<=1 because b=.8736<=q R=.8787. Carry simultaneously f=L_n and g=partial_z L_n, truncating both at degree D. If one more factor A+B t with z derivative p^n is inserted, exact product recurrences are

    f_new=(A+B t) f,
    g_new=(A+B t) g+p^n f.

All coefficients before subtraction are nonnegative. Let E_f,E_g bound the sum of omitted coefficients. Directed dyadic recurrences are

    E_f,new <= (A+B) E_f+B f_D,
    E_g,new <= (A+B) E_g+B g_D+p^n E_f.

All products and additions use outward floors/ceilings. After forming f-g/1000 (or f in B_0 mode), the uniform omitted entry bound is E_f+E_g/1000 (or E_f); signed coefficients are enclosed without assuming positivity. Transform the retained polynomial to the degree-D Bernstein basis: coefficient j is sum_(k<=j) c_k binom(j,k)/binom(D,k). These transformations use exact integer binomial values and directed divisions. Each corresponding finite matrix is multiplied entrywise by G and has reserve lambda_hi G/2 subtracted. Since the Bernstein basis is nonnegative and sums to one, a uniform relative matrix lower bound for these 69 matrices proves the continuous bound after allowing the omitted tail.

The Gaussian G is very strongly banded in absolute magnitude even though its spectral gap is tiny. Each Bernstein moment coefficient after reserve is checked to have magnitude <=110, so all entries outside W have magnitude <=110 p^((W+1)^2). The computed directed upper bound is 2.83411e-229 (printed approximation; decisions exact). Replace them by zero, and retain the entrywise lower endpoints of all in-band interval entries. Banded LDL has exactly no fill outside W. If d_k>0 and multipliers l_i=trunc(S a_ik/d_k), the exact positive factor L D L^T differs from the original in-band rounded matrix by <=(W+1)(2b_col+2)/S per entry, where b_col=ceil(max absolute uneliminated column entry or pivot/S)+1. This is the same backward error derivation as the earlier dense LDL proof, but at most W rank-one updates affect any entry and the last column reconstruction costs <=b_col. Outside the band the exact factor product is zero as well.

Let wmax be the maximum in-band enclosure width in integer units, tailmax the maximum omitted coefficient bound, and offband=110 times the upper integer enclosure of G_(W+1). The total spectral norm error for the continuous finite matrix is bounded by

    err/S = n*(wmax+(W+1)*(2*b_col+2)+tailmax+offband)/S.

The exact Gaussian lower bound g_lo<=min spec G and lambda_lo<=lambda<=lambda_hi use 1000-factor partial products and rational geometric union bounds, as in the earlier code. The program checks 4*err*S<=lambda_lo_int*g_lo_int (err is the integer numerator in the previous display). This makes the error <=lambda_lo*g_lo/4 and proves the finite matrix >=lambda G/4 after reinstating the reserve. All 69 coefficients, not only the endpoint matrices, are tested.

The banded update reduces storage from O(n^2) to O(n W) and arithmetic from O(n^3) to O(n W^2), while the exact off-band error is explicitly budgeted. This is important near q=1, where high-precision dense factorization is expensive. No floating inverse or eigenvalue sign is a proof premise.

## 5. Exact replay and status

Local execution completed successfully for both full runs (exit 0; each has exactly 69 distinct PASS coefficient indices, all j=0,...,68, plus terminal ALL REQUESTED BERNSTEIN COEFFICIENTS PASS):

    g++ -O3 -std=c++17 -fopenmp check-banded-near-unit-frontier-agent14.cpp -lgmpxx -lgmp -o band
    OMP_NUM_THREADS=4 ./band 2100 230 768 68 870000 873600 1000 1 1 1 2
    OMP_NUM_THREADS=2 ./band 2100 230 768 68 870000 873600 0 0 0 1 2
    python check-near-unit-derivative-constants-agent14.py

Exact executed C++ Git blob ed39e3c9dd274d1cdeb5fe8261131c12252233bb; constants blob d3f5f01d90ab3ecdbd59cf521b65842a24effd5a (local hash checked against stored blobs). Both runs had minimum positive pivot approximately 9.2459e-89; the derivative run's omitted coefficient bound printed 5.75757e-177 and every exact slack test passed. These printed magnitudes are diagnostics, not acceptance thresholds. Combined total: 138 new continuous order-2100 matrix certificates, in addition to the prior 170 initial-band and 793 negative-interval certificates. The point checks at both ends are only exploratory and are not needed for the proof.

The near-unit slice and its open neighborhood are completely settled, including the formerly possible gap (.87,.8735) and any reentry/tangency in (.8735,.8736). Universal fixed-rho connectedness, the exceptional diagonal-pair inverse-moment equality, and the original coefficientwise q-SGS conjecture remain open. No original solution count is changed.
