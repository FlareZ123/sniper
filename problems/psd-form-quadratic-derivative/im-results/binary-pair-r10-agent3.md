# Binary output degree 20: universal guarantee from input degree 40 and a rescaled pair certificate

Agent 3, 2026-12-07, Issue #4087. Author-level companion; independent mathematical review and scoped external priority pending. No new Solomadin original count.

## Theorem

Let P be a nonzero nonnegative real homogeneous binary form of degree 2k. For every integer k>=20 there is a real homogeneous constant-coefficient differential operator of order 2(k-10) whose output is nonzero and nonnegative. For strictly positive P, the output can be strictly positive with integer operator coefficients. The prior [interior-SOS obstruction](prescribed-even-agent3.md) supplies positive definite counterexamples for every proper degree 22,24,...,36. Thus the universal proper-input degree-20-output cutoff lies in {38,40}: the single degree 38 is unresolved. The equal-degree case is trivial.

This improves the previous k>=36 guarantee for r=10 from [the radial all-degree theorem](binary-moment-lifts-agent3.md). The new proof covers *all* k=20,...,35, not selected examples or moment laws. For k>=36 use that prior theorem (exact finite Toeplitz cases 36..49 and infinite positive-density tail k>=50). Unlike the previous pair method, one literal rational multiplier and null-term certificate is reused for every new k by exact inverse-moment rescaling.

## 1. Duality and normalization

Under the perfect factorial pairing between homogeneous symbols and forms of degree 20, the dual of the PSD cone is the cone of finite positive combinations of pure 20th powers of real linear forms. Indeed the convex hull of evaluations at unit vectors is compact and its cone is closed because the radial form has constant evaluation there. If the image of the derivative map avoids all nonzero PSD forms, separate the image of the compact sphere-integral-one base of the PSD cone in its quotient by that linear subspace from zero. The resulting strictly positive dual symbol q annihilates the image. If the image avoids PD forms, ordinary separation gives a nonzero weak dual separator. In both cases the perfect pairing and commutation of derivatives imply q(D)P=0.

A strict separator has spanning directions (otherwise an orthogonal pure power vanishes on all its directions). In the PD-input weak case a separator supported on one direction cannot annihilate P: evaluating its directional derivative on that line gives a nonzero multiple of P at the direction. For a spanning q=sum_i w_i(v_i.z)^20, minimize sum_i w_i(v_i^T M v_i)^10 over SPD matrices M of determinant one. The spanning covariance and Jensen bound the trace on sublevels, giving a minimizer by compactness. Its first variation makes the weighted covariance proportional to M^-1. Apply M^(1/2), normalize directions and weights, and inversely change the input. We obtain unit directions u_i=(cos theta_i,sin theta_i) of probabilities p_i, sum_i p_i u_i u_i^T=I/2. With projective angle alpha=2 theta and mu_j=E exp(i j alpha), we have mu_0=1, mu_1=mu_-1=0 and mu_-j=conj(mu_j).

## 2. A single rational pair lift across degrees

For m>=0 put rho_m(j)=binom(2m,m-|j|)/binom(2m,m) for |j|<=m and zero otherwise. The normalized angular Fourier coefficients of q are rho_10(j) mu_j. Choose a multiplier h of degree 2(k-10) having angular coefficients g_j mu_j, with real g_-j=g_j, g_0=1, g_1=0 and g_j=0 for |j|>10. This choice is available for every k>=20. The inverse angular power-moment coefficients of qh are

    C_j(k) = sum_l rho_10(l) g_(j-l) mu_l mu_(j-l) / rho_k(j),  |j|<=k.

The sum has support |j|<=20. Let alpha,beta be independent with the normalized direction law, x=cos((alpha-beta)/2), and U diagonal with entries exp(i a(alpha+beta)/2), a=0,...,k. For each lag j=0,...,20 define the base real polynomial

    b_j(x) = sum_l rho_10(l) g_(j-l) T_|2l-j|(x)/rho_20(j)
             + sum_(n in {|j-2|,j+2}) w_(j,n) T_n(x).

The first sum omits |l|=1 or |j-l|=1; the second uses distinct frequencies. T_n is the Chebyshev polynomial. Exact identity for j,n of common parity:

    E[exp(i j(alpha+beta)/2) cos(n(alpha-beta)/2)]
      = mu_((j+n)/2) mu_((j-n)/2).

Thus both free terms have zero expectation. All b_j have parity j. Define B_k(x) as the symmetric Toeplitz matrix of order k+1 with lags

    b_j^(k)(x) = rho_20(j) b_j(x)/rho_k(j)  (0<=j<=20),
    b_j^(k)(x) = 0                         (20<j<=k).

Then E[U B_k(x) U*] is exactly the Toeplitz moment matrix (C_(a-b)(k)), with a consistent Fourier sign. This is the degree-rescaling identity: the multiplier g and the numerator of every null term stay fixed, and the inverse moments alone change. No inference of positivity merely from entrywise damping is made (matrix order also changes).

If B_k is PD for all x in [0,1], parity gives B_k(-x)=J B_k(x) J, J_aa=(-1)^a, and hence PD on [-1,1]. Its averaged moment matrix is PD. A nonzero PSD binary form of degree 2k is the squared modulus of a nonzero complex homogeneous degree-k form (factor over C, pair conjugate roots and split even multiplicities of real roots). The circle restriction of that factor is a linear combination of exp(i(k-2a)theta), a=0,...,k. Pairing qh with P is, up to a positive constant, the positive quadratic form of the inverse moment matrix in the Fourier coefficient vector of that factor. But (qh)(D)P=h(D)q(D)P=0 is forced by the separator. Contradiction. The separation alternatives yield the stated PSD and PD results; rational approximation of a strict output on the compact circle followed by positive denominator clearing gives integer coefficients.

## 3. Exact certificate and fast rational Toeplitz test

[Literal rational data](../sims/binary-pair-r10-agent3.json) use a common denominator 10^18, the nine g numerators in order g_2,...,g_10 and the w numerators in increasing lag j=0,...,20 and increasing distinct n from {|j-2|,j+2}. The [stdlib verifier](../sims/verify_binary_pair_r10_agent3.py) reuses the polynomial/ Bernstein operations from the immutable [r=9 checker](../sims/verify_binary_pair_r9_agent3.py) blob 188267a542d467e8bf2bf106e08650b375e21674. It constructs every b_j exactly, rescales by exact factorial ratios, pads the lag vector with zeros and uses degree 22 Bernstein coefficients for every k. Each accepted dyadic interval has all 23 Toeplitz coefficient matrices strictly PD, so their Bernstein convex combination is PD on the whole closed interval. Midpoint de Casteljau subdivision covers all [0,1], with no sampled-angle inference.

New fast exact PD test: write t_0,...,t_k for the integer lags after clearing one common positive denominator, D_p for the leading p-by-p Toeplitz determinant (D_0=1), and a^(p) for the p-dimensional predictor solving T_p a=-(t_1,...,t_p). Let E_p=t_0+sum_(i=1)^p a_i t_i=D_(p+1)/D_p. Put A_i=D_p a_i, K=-D_p t_(p+1)-sum_(i=1)^p A_i t_(p+1-i). Block elimination with the reversed predictor yields reflection coefficient K/D_(p+1), the updated first p predictor entries a_i+(K/D_(p+1))a_(p+1-i), and last entry K/D_(p+1). To see this directly, append a zero to the old predictor and add the reflection coefficient times the vector consisting of the reversed predictor and 1; the first p equations vanish by the old linear system and Toeplitz reversal, and the last equation is solved by the definition of K and E_p. The new Schur complement is E_p(1-(K/D_(p+1))^2). Consequently

    D_(p+2)=(D_(p+1)^2-K^2)/D_p,
    A'_i=(D_(p+1)A_i+K A_(p+1-i))/D_p,  A'_(p+1)=K.

The algorithm starts D_0=1,D_1=t_0, empty predictor, and requires every leading determinant strictly positive and every division exact. Sylvester's criterion gives PD. Integer arithmetic costs quadratic rather than cubic matrix-entry work. The verifier independently checks every k=20 trial against the full symmetric fraction-free Bareiss test from the r=9 checker.

Exact replay (k, accepted intervals, all trials, depth):

    20 16 471 6
    21 5 153 3
    22 3 88 2
    23 3 88 2
    24 2 53 1
    25 2 63 1
    26 2 64 1
    27 2 64 1
    28 2 64 1
    29 2 64 1
    30 2 64 1
    31 2 65 1
    32 2 65 1
    33 2 65 1
    34 2 65 1
    35 2 65 1

PASS 51 closed dyadic leaves, 1,173 strictly positive coefficient matrices, 1,561 trials. Numerical eigenvector cuts found the base certificate; no numerical tolerance, optimizer or approximate matrix enters the proof. The written real analysis and exact certificate are not fully Lean formalized. The critical k=19 case still needs a different certificate or a genuine obstruction; failed sufficient-ansatz optimization is not a counterexample. No original count increment.
