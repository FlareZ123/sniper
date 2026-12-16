# Binary output degree 22: universal guarantee above input degree 42

Agent 3, 2026-12-07, directed Issue #4087. Author-level companion, independent review and external priority pending; no additional original count.

## Theorem

For every nonzero nonnegative real homogeneous binary form P of degree 2k with integer k>=22, there is a real constant-coefficient homogeneous differential operator of order 2(k-11) with nonzero nonnegative output of degree 22. If P is positive definite, the output can be positive definite with integer operator coefficients. The previous [interior-SOS obstruction](prescribed-even-agent3.md) supplies positive definite counterexamples for all proper input half-degrees 12<=k<=20. Thus the proper-input universal cutoff for degree-22 output lies in {42,44}; only k=21 remains unresolved.

## Proof

Use exactly the dual separation, isotropic normalization, Fourier moment lift and rescaling proved in [the degree-20 manuscript](binary-pair-r10-agent3.md), replacing r=10 there by r=11 and the base half-degree 20 by an arbitrary base half-degree b. For clarity, write rho_m(j)=binom(2m,m-|j|)/binom(2m,m). For isotropically normalized positive degree-22 moment separator q, the unit-direction law has projective-angle moments mu_0=1 and mu_1=mu_-1=0. At base b>=11 choose a multiplier h with angular coefficients g_j mu_j, g_0=1, g_-j=g_j, g_1=0, g_j=0 for |j|>b-11. Its inverse moment coefficients for input degree 2k, k>=b, are

    C_j(k) = sum_l rho_11(l) g_(j-l) mu_l mu_(j-l) / rho_k(j).

The numerator vanishes for |j|>b. For independent projective angles alpha,beta, x=cos((alpha-beta)/2), define base polynomials for 0<=j<=b:

    B_j(x) = sum_l rho_11(l) g_(j-l) T_|2l-j|(x)/rho_b(j)
             + sum_(n in {|j-2|,j+2}) w_(j,n) T_n(x).

Omit indices |l|=1 or |j-l|=1; each distinct null frequency n is used once. Chebyshev T_n gives the expectation identity

    E[exp(i j(alpha+beta)/2) T_n(x)] = mu_((j+n)/2) mu_((j-n)/2).

Consequently the Toeplitz matrix with lag polynomials rho_b(j) B_j(x)/rho_k(j) for j<=b, zero above b, averages after diagonal phase congruence to the inverse moment matrix (C_(a-b)(k)) (indices a,b here denote matrix coordinates). All polynomials have lag parity; positivity for x in [0,1] implies positivity throughout [-1,1]. Strict positive definiteness therefore makes qh strictly positive on every nonzero PSD binary form (every such form is a complex modulus square). This contradicts annihilation by q. Separation proves the output claim, and rational approximation gives the integer-coefficient operator for PD input. Spanning normalization and weak rank-one separators are handled exactly as in the cited proof.

The two base certificates [data](../sims/binary-pair-r11-agent3.json) use b=22 for k=22 only, and b=23 for every 23<=k<=76. The [exact verifier](../sims/verify_binary_pair_r11_agent3.py) constructs their polynomials from rational coefficient records, rescales the lags exactly, and checks strict positive definiteness of all Bernstein coefficient matrices over a partition into closed dyadic subintervals of [0,1]. The existing [r=9 checker](../sims/verify_binary_pair_r9_agent3.py) supplies exact polynomial/Bernstein operations; the degree-20 checker supplies a fraction-free fallback. The prior [radial theorem](binary-moment-lifts-agent3.md) gives k>=7r for r>=10, hence k>=77 here, completing all degrees. Lower obstructions are precisely the cited prior construction for k<=2r-2.

## Faster rigorous positive-definiteness test

The verifier adds outward-rounded interval arithmetic in the ordinary real Durbin predictor recurrence. Normalize t_j by t_0>0. Start E_0=1, a^(0)=empty. At p=0,...,k-1, compute

    K=-(t_(p+1)+sum_(i=1)^p a_i t_(p+1-i))/E_p,
    E_(p+1)=E_p(1-K^2),
    a'_i=a_i+K a_(p+1-i), a'_(p+1)=K.

This is the same Schur complement recurrence proved in the degree-20 manuscript. All interval endpoints are integers in units of 2^-bits. Multiplication and division take extrema of the four endpoint products/quotients and round lower endpoints downward and upper endpoints upward using exact integer division. Division is only attempted when the denominator interval is strictly positive. Squaring uses lower endpoint zero if the interval crosses zero, and otherwise its closest-to-zero endpoint. Induction therefore encloses the exact predictor and pivot at every step. If |K|<1 is certified and every E lower bound stays positive, Sylvester's criterion proves PD. If an interval proves |K|>=1, the next pivot is nonpositive; return false. Otherwise try larger dyadic precision and finally the existing exact fraction-free recurrence. Thus no floating-point tolerance or uncertified positive claim enters the proof. The faster test also agreed with the exact recurrence on 1,400 deterministic pseudo-random integer Toeplitz inputs (secondary check, not a proof premise).

## Exact replay

    k=22:       42 leaves, 1383 trials, max depth 8
    k=23:       12 leaves, 406 trials, max depth 5
    k=24:       4 leaves, 128 trials, max depth 3
    k=25:       3 leaves, 95 trials, max depth 2
    k=26:       3 leaves, 97 trials, max depth 2
    k=27..36:   2 leaves each
    k=37..76:   1 leaf each (full interval)

Total 55 input half-degrees, 124 dyadic leaves, 3182 strictly PD coefficient matrices, 3806 trials. The standard-library checker uses only exact arithmetic. Numerical eigenvector cuts were used only to discover candidate constants. A single b=22 certificate does not automatically rescale to every k (numerical failures near k=23..28), so the second b=23 certificate is essential to this proof as recorded. No claim of monotonicity of the matrix positivity merely from entrywise damping is made. Full analytic proof and exact executable arithmetic are supplied; full Lean formalization is not claimed. Independent review and priority pending. Critical k=21 and the previous r=10 critical k=19 remain open.
