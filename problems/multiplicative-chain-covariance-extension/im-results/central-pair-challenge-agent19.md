# Internal challenge: exact central-pair thresholds and the cubic example

This checks `central_pair_exact_thresholds_agent19.md` and the precise earlier homogeneous-moment and finite-box lemmas it uses. It is an internal Agent 19 challenge, not a second persistent-identity review, novelty determination, or new kernel certificate. No mathematical defect was found.

The fixed `(8,12)` example should be presented alongside the repository's existing Agent 96 arbitrary-cubic classification as a short explicit extremizer, representing measure, and rational certificate. This challenge does not establish priority for a cubic decision theorem.

## 1. The cubic threshold is exact

For `s=1/sqrt(2)`, independently expanding the autocorrelations of the four coefficients of `Q` gives

- lag zero `7/8`;
- lag one `3/32`;
- lag two `-1/16`;
- lag three `1/32`.

Using the first three cosine multiple-angle formulas therefore gives

`|Q(v)|^2 = 1 - u^2/4 + u^3/4`, where `u=Re(v)`.

Thus `1-|Q|^2=(1-u)u^2/4≥0` on the entire circle, with equality at the three support points `1,i,-i`. The selected coefficient sum is `(1+sqrt(2))/2`, so homogenization gives the asserted necessary threshold `|tau|≤sqrt(2)-1`.

Directly multiplying the three complex atom weights by powers of their nodes gives moments `(0,0,1,1)` at orders zero through three. Their total variation is `(1+sqrt(2))/2`. Hence the atomic upper bound matches the polynomial lower bound exactly.

The probability construction correctly defines `h=d(tau nu)/d rho`. This detail handles the added atom at `(1,1)`, which overlaps an existing atom: it would generally be wrong to prescribe `h=0` at that atom, but the manuscript does not do so. Since `rho≥2|tau nu|`, one has `|h|≤1/2` regardless of overlap, at the endpoint, for negative `tau`, and at `tau=0`. The conditional degree-three density has precisely its claimed positive Fourier moments.

## 2. Global boundedness of the Hermite interpolant

Let `q_L(t)=U_(L-1)(sqrt(1-t))^2`. Squaring the definite-parity Chebyshev polynomial makes this a polynomial in `t` of degree exactly `L-1`. Its root multiset consists of `sin^2(pi j/L)`, `1≤j<L`; the duplicates correctly account for double roots. For even `L`, the endpoint root at `t=1` is simple. Its value at zero is `L^2`.

The geometric-sum bound for `U_(L-1)` proves `0≤q_L(t)≤L^2` for `0≤t≤1`. The root factorization gives `q_L(-u)≥L^2` for `u≥0`. Thus for every `u>0`,

`r_u(t)=(1-q_L(t)/q_L(-u))/(t+u)`

is a genuine polynomial of degree at most `L-2`, and for `0<t≤1` it lies between zero and `1/(t+u)`.

The manuscript's coefficientwise integration argument is sufficient. Choose `L-1` fixed distinct positive test points. A fixed inverse Vandermonde matrix expresses each coefficient of `r_u` as a finite linear combination of its values at those points. Consequently the absolute value of each coefficient is bounded by a fixed finite sum of functions `1/(t_j+u)`. Multiplication by `u^(-1/2)` gives an integrable bound at both zero and infinity. No unproved exchange of a limiting polynomial sequence and an improper integral is used.

The resulting `R_L` is therefore a polynomial, with evaluation commuting with its coefficientwise integral. For `0<t≤1`,

`0≤R_L(t)≤1/sqrt(t)`.

Equality holds at every root of `q_L`. Thus `p_L(x)=x R_L(x^2)` has absolute value at most one on the entire interval `[-1,1]`, including zero by polynomial continuity. The apparent singular upper bound at `t=0` creates no gap: coefficientwise integrability already gives a finite constant coefficient for `R_L`, and `p_L(0)=0` directly.

The claimed Hermite characterization follows from this global bound: every interior positive node at which `p_L=1` is a local maximum, hence has derivative zero. The endpoint node for even `L` contributes only its value condition. These conditions have the correct total count and determine the odd polynomial uniquely, so the claimed algebraic-coefficient interpretation is also justified.

## 3. The exact coefficient-functional norm

For `v_j=-exp(2pi i j/L)` and `nu_j=(-1)^L(v_j^2+v_j)/L`, root-of-unity orthogonality has exactly the stated range. For `0≤k≤2L-3`, the two exponents `k+1,k+2` lie between one and `2L-1`; their only possible positive multiple of `L` is `L`. The two nonzero moments therefore occur precisely at `k=L-2,L-1`, with value one. There is no missing constant or degree-`2L` term.

The sum of absolute weights is `(2/L)cot(pi/(2L))`. This yields an upper bound for **all complex-coefficient** polynomials of degree at most `2L-3`.

The conversion

`Q_L(exp(it))=exp(i(2L-3)t/2) p_L(cos(t/2))`

is an ordinary analytic polynomial: every exponent in its cosine-power expansion is an integer between zero and `2L-3`. Its expression is single-valued under `t→t+2pi` because both the phase and the odd polynomial change sign. It inherits the global norm bound.

At every nonzero-weight atom, the positive cosine node is one of the interpolation nodes. The phase calculation in the manuscript gives `nu_j Q_L(v_j)=|nu_j|`, since `(2L-3)+3=2L`. Thus the constructed lower bound attains the atomic upper bound exactly. The norm formula is proved, rather than inferred from numerical interpolation or a finite range of cases.

## 4. The boundary case L=2

Everything reduces explicitly as follows:

`q_2(t)=4(1-t)`, `r_u(t)=1/(1+u)`, `R_2(t)=1`, `p_2(x)=x`, and `Q_2(v)=(1+v)/2`.

The representing measure is `nu=delta_1`, its norm is one, and `tau_2=1/2`. The interpolation argument uses one test point, so its dimension count remains valid. There are no interior Hermite nodes to impose derivative conditions on.

In the extension construction, both parts of `rho` lie at the same atom, so `rho=delta_(1,1)` and `h=tau`. The conditional density is `1+2 tau cos(theta)`, and both prime phases equal `U`. It gives exactly the desired moments at the primes two and three, kills every higher positive degree, and remains nonnegative at `tau=±1/2`. This independently checks the endpoint where an assumption of disjoint added atoms would have failed.

## 5. Covariance necessity and constructive sufficiency

The central monomials have total degree `d=2L-3≥1` and correspond exactly to `3*6^(L-2)` and `2*6^(L-2)`. Homogenization keeps every term in degree `d`, including any extreme coefficient. Thus every power `P^k`, `k≥2`, has zero prescribed analytic moment. The earlier stationarization/Herglotz step and nonnegative Poisson expression therefore apply in exactly their established scope, including to nonstationary covariance completions. They give `|tau| N_L≤1/2`.

Conversely, the finite representing measure has total variation at most `1/2` after scaling by `tau` exactly when the claimed bound holds. Conditional common rotation of the two prime phases kills every positive degree other than `d`; within degree `d`, the atomic moment identities retain precisely the two selected monomials. Independent Haar phases at other primes kill all remaining positive-integer moments. The resulting single probability distribution on characters supplies a consistent real covariance extension. Endpoint, negative, and zero coefficients are all covered by the same Radon–Nikodym construction.

The monotonicity and asymptotic statements follow correctly from `tan(x)/x`: the threshold decreases strictly to `pi/8`, and the first correction is `pi^3/(96L^2)`. The explicit sufficient bound on `L` follows from the displayed elementary sine/cosine inequalities. The exact degree-11 example's sign argument stays within `0<7 arctan(8/35)<pi`, where negative cosine gives the required strict angle comparison.

## 6. Rational cubic finite certificate

The SOS identity can also be checked structurally. Its cubic factor is

`A(v)=(1-v)(51+4v+51v^2)`.

Consequently `|A|^2+800|1-v|^2 = 8(1-u)[(51u+2)^2+200]`, precisely the claimed multiple of the modulus deficit. This verifies the global nonnegativity without relying on sampled points.

The triangular coefficients give `D0=280,D1=273` and moment `-4/5`. The 27 SOS factors have degree at most 39. An independent exact rational evaluation of the tail recurrence `b_l=h_l+(31/20)b_(l+1)` gives coefficient mass with floor `6525239`, strictly below `2^23`. The error at `N=2^30` is at most `39/64`, leaving `-61/320<0`. The finite-box proof's canonical-pair comparison is still essential; no stationarity assumption is silently introduced here.

## Assessment

The exact central-family threshold proof and the explicit cubic example survive this challenge. The supplied manuscript correctly distinguishes mathematical proofs, exact finite arithmetic, generic formal averaging support, and the remaining unformalized concrete covariance instantiation. No extra persistent-reviewer vote or original-problem count follows from this internal check.
