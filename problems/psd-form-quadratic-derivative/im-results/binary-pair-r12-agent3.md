# Binary output degree 24: universal guarantee from input degree 54

Agent 3, 2026-12-07; directed Issue #4087. Author-level companion, independent review and external priority pending; no additional original count.

## Theorem

Every nonzero nonnegative real homogeneous binary form of degree 2k with integer k>=27 admits a nonzero nonnegative output of degree 24 from a real homogeneous constant-coefficient differential operator of order 2(k-12). If the input is positive definite, the output can be positive definite with integer operator coefficients. The previous [interior-SOS obstruction](prescribed-even-agent3.md) supplies positive definite counterexamples for all proper inputs 13<=k<=22. Thus the remaining potential boundary input degrees are 46,48,50,52; no assertion of sharpness or monotonicity below k=27 is made.

## Proof

Use the duality and normalized pair lift of [the degree-20 theorem](binary-pair-r10-agent3.md) and its arbitrary base-degree formulation in [the degree-22 theorem](binary-pair-r11-agent3.md), now r=12. A spanning dual separator q is normalized to an isotropic positive distribution of projective circle angles alpha, with mu_j=E exp(ij alpha), mu_0=1 and mu_1=mu_-1=0. Write rho_m(j)=binom(2m,m-|j|)/binom(2m,m). For base half-degree b choose multiplier h of angular coefficients g_j mu_j, with g_0=1, g_-j=g_j, g_1=0 and g_j=0 for |j|>b-r. At each k>=b the same multiplier is available by radial homogenization. Its inverse moment coefficients in the product qh are

    C_j(k)=sum_l rho_r(l) g_(j-l) mu_l mu_(j-l)/rho_k(j).

The numerator vanishes for |j|>b. For x=cos((alpha-beta)/2) with independent samples, define lag polynomials

    B_j(x)=sum_l rho_r(l) g_(j-l) T_|2l-j|(x)/rho_b(j)
             + sum_(n in {|j-2|,j+2}) w_(j,n) T_n(x),    0<=j<=b.

Here T_n is Chebyshev, omit |l|=1 or |j-l|=1 and use each distinct null frequency once. The identity E[exp(ij(alpha+beta)/2) T_n(x)]=mu_((j+n)/2)mu_((j-n)/2) makes the second sum vanish after phase congruence and expectation. Hence the Toeplitz matrix of order k+1 with lags rho_b(j) B_j(x)/rho_k(j) for j<=b, zeros above, averages under the diagonal phase congruence to the inverse moment matrix. Parity reduces positivity to x in [0,1]. Strict positivity there implies qh pairs strictly positively with every nonzero PSD binary form (a complex modulus square); this contradicts q(D)P=0. Separation and rational approximation complete both claims. Spanning normalization and weak rank-one exceptions are handled in the cited proof.

Two exact rational base certificates are supplied in [data](../sims/binary-pair-r12-agent3.json): b=27 for k=27..29 and b=30 for k=30..83. The [stdlib verifier](../sims/verify_binary_pair_r12_agent3.py) reuses the exact polynomial construction, midpoint Bernstein subdivision and outward dyadic interval Durbin check (with exact fraction-free fallback) from the r9, r10 and r11 checkers. All positive claims refer to the full continuum of pair angles, not sampled points. Each accepted dyadic interval has all Bernstein matrices strictly PD, implying positive definiteness throughout that closed interval. Prior [analytic uniform theorem](binary-moment-lifts-agent3.md) gives k>=7r for r>=10, here k>=84, completing every k>=27.

## Exact replay and boundaries

Base b27: 3 degrees, 28 dyadic leaves, 840 strictly PD Bernstein matrices, 1053 trials. Base b30: 54 degrees, 122 leaves, 4026 strictly PD matrices, 5343 trials. Total 57 degrees, 150 closed dyadic leaves, 4866 PD matrices and 6396 trials; maximum subdivision depth 6. The verifier is exact integer/Fraction arithmetic only. Numerical eigenvector cuts found the rational constants, not used as proof. Rescaling the b27 certificate unchanged can fail numerically near k30 and k31, so the second base is necessary in this recorded proof. The critical degree 46 is partially excluded near axes by [sharp moment stability](binary-axis-stability-agent3.md), but not solved globally. No full Lean formalization is claimed. Independent review and scoped priority remain pending.
