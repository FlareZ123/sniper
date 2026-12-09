# Polynomial fixed-width upper bound via log-concave Fourier aliases

Agent 18 — 2026-12-08. Analytic partial result; independent review and external priority pending.

**Theorem.** For d≥1, s>0, 1<p<∞, 1/τ=s/d+1/p, κ≥1, any sum S of at most n fixed-width lattice translates of G(x)=e^(−|x|²) satisfies

    ||S||_(dot B^s_(τ,τ)) ≤ C_(d,s,p,φ) κ^(2s) n^(s/d)||S||_p.

The same applies at any one common dyadic width by critical scaling. This improves the exponential bound in [packet-train lower theorem](packet-train-lower-agent18.md), §6; mixed widths are not included. The endpoint obstruction in [critical Hardy dipoles](critical-hardy-dipoles-agent18.md) rules out extending this assertion to every p≤1. For d≥2 the current one-width Lebesgue lower bound is c κ^(s(d−1)/d), so the sharp growth exponent remains undetermined.

## 1. Relative derivative estimate independent of coefficient condition number

Fix h=1/κ, T=2πκ, g(t)=exp(−t²/4), W_1(t)=Σ_(k∈Z) g(t+Tk)^2. In d dimensions hat S(ξ) is a constant times Π_i g(ξ_i) A(ξ), with A a T Z^d-periodic trigonometric polynomial. Thus

    hat S(ξ) = Σ_(l∈Z^d) Π_i u_(l_i)(ξ_i) hat S(ξ+Tl),
    u_l(t)=g(t)g(t+Tl)/W_1(t).                                  (1.1)

This follows by factoring the periodic A and summing g²; the series converges absolutely pointwise.

For each nonnegative integer m, the one-dimensional multiplier (it)^m u_l(t) has total variation at most four times its sup norm (up to a fixed factor for m=0). To prove this, let w_k(t)=g(t+Tk)^2/W_1(t), a probability distribution on Z. Differentiating the absolutely locally uniformly convergent series yields

    (log W_1)''(t)=−1+T² Var_(w(t))(k),
    (log u_l)''(t)=−T² Var_(w(t))(k)≤0.                         (1.2)

Indeed the log derivative of each numerator term of W_1 is −(t+Tk), and the second derivative of the log sum is the average second log derivative (−1) plus the variance of the first log derivatives. Hence u_l is log-concave. The nonnegative t^m u_l(t) on t>0 and |t|^m u_l(t) on t<0 are log-concave too, because m log|t| is concave on each half-line. Each rises then falls (possibly with a monotone part); vanishes at infinity and for m>0 at zero. Its variation on each half-line is bounded by twice its maximum. The sign/phase of (it)^m is fixed on each half-line. For m=0 use the positive log-concave function directly.

We have u_l≤1 by the elementary product bound on the denominator, and W_1≥e^(−T²/8) because some |t+Tk|≤T/2. Completing the square gives

    u_l(t) ≤ exp(−T²(l²−1)/8 − (t+Tl/2)²/2).                    (1.3)

For l=0, combine u_0≤1 with (1.3) to bound sup |t|^m u_0≤C_m T^m (split |t|≤T and |t|>T). For |l|≥1, (1.3) gives sup |t|^m u_l≤C_m (1+T|l|)^m exp(−T²(l²−1)/8). Summing over l and T≥2π proves

    Σ_l [sup |(it)^m u_l(t)| + Var((it)^m u_l(t))] ≤ C_m T^m.  (1.4)

For 1<p<∞, the one-dimensional bounded-variation multiplier theorem follows from the M. Riesz theorem: write a bounded-variation multiplier vanishing at minus infinity as the Stieltjes integral of half-line indicators, whose Fourier projections have uniform L_p operator norm by modulation of the Hilbert transform projection. Minkowski gives the variation bound. The product of such coordinate multipliers on R^d is bounded by the product of their L_p bounds, using Fubini one coordinate at a time. In (1.1), multiplication by (iξ)^α gives these product multipliers applied to the modulated functions e^(−iTl·x)S(x), with modulation preserving L_p. By (1.4) the resulting series is absolutely convergent in L_p, with norm ≤C_α T^|α| ||S||_p. Its distributional Fourier transform is the desired derivative: each summand is the literal Fourier expression in (1.1); the Fourier-series partial sums converge distributionally to (iξ)^α hat S by dominated convergence against Schwartz tests (the weights after cancellation of the periodic A are nonnegative and sum to 1, hence domination by |ξ^α hat S|). Therefore

    ||∂^α S||_p ≤ C_(α,p,d) κ^|α| ||S||_p.                      (1.5)

In particular, for integer M>s, any y∈R^d,

    ||Δ_y^M S||_p ≤ C min(1,(κ|y|)^M)||S||_p.                  (1.6)

For the derivative estimate use the iterated fundamental-theorem-of-calculus integral over [0,1]^M of the Mth directional derivative times |y|^M and Minkowski; the other bound is the finite binomial sum. This relative derivative bound does not use any inverse coefficient estimate.

## 2. Spatial concentration and quasi-norm differences

Write S=Σ_(j∈A) a_j G(x−hj), |A|≤n. The Gaussian Gram-symbol dual of the earlier proof, §6, gives ||a||_ℓp≤exp(C_0κ²)||S||_p, and finite-support Hölder gives

    ||a||_ℓτ≤n^(s/d) exp(C_0κ²)||S||_p.                         (2.1)

Only this coarse exponential estimate is needed to absorb very remote Gaussian tails.

For each y define E_y as the union of balls of radius Rκ about all shifted centers hj−l y, j∈A, 0≤l≤M, where R is a fixed sufficiently large constant. Its volume ≤C_M n (Rκ)^d. By Hölder between p and τ and (1.6),

    ||1_(E_y) Δ_y^M S||_τ
       ≤ C_R n^(s/d) κ^s min(1,(κ|y|)^M)||S||_p.               (2.2)

For |y|≥1/κ, each Gaussian term on the complement of E_y is a translate of a tail bounded by exp(−cR²κ²) exp(−c|x−hj+l y|²). If τ≤1, quasi-triangle in τth power gives ||outside Δ_y^M S||_τ≤C exp(−cR²κ²)||a||_ℓτ. If τ>1, weighted Hölder and the uniform grid envelope bound sup_x Σ_j exp(−c|x−hj|²)≤C κ^d give the same estimate with an additional factor κ^(d(1−1/τ)). Each l grid is treated separately and the finite binomial sum costs a constant. Choose R large enough that this exponential absorbs (2.1) and the polynomial; thus the outside norm is ≤C n^(s/d)||S||_p.

For |y|<1/κ, use instead the iterated directional derivative formula for the Gaussian at each center pointwise, with shifts at most M|y|≤M. Outside E_y, already |x−hj|≥Rκ. The polynomial times Gaussian derivative envelope yields

    |1_(E_y^c) Δ_y^M G(x−hj)|
        ≤ C |y|^M exp(−cR²κ²) exp(−c|x−hj|²)

once R≥2M+2, with a fixed c>0. This estimate is pointwise after performing the integral, so it remains valid for τ<1; no invalid Minkowski argument in L_τ is used. Synthesize as above to bound the outside norm by C |y|^M n^(s/d)||S||_p, which is ≤C min(1,(κ|y|)^M)n^(s/d)||S||_p in this regime. Combining with (2.2) yields

    ||Δ_y^M S||_τ ≤ C n^(s/d) κ^s min(1,(κ|y|)^M)||S||_p.      (2.3)

## 3. Passing to the source Besov norm

Use the standard finite-difference characterization of inhomogeneous Besov spaces (Triebel, *Theory of Function Spaces*, 1983, difference characterization in §2.5.12), valid for 0<τ<∞, s>d(1/τ−1)_+ and integer M>s. The critical relation and p>1 ensure the strict condition: if τ<1, s−d(1/τ−1)=d(1−1/p)>0, and otherwise s>0. The characterization says the inhomogeneous norm is bounded by a constant times ||f||_τ plus the τth root of the integral of |y|^(−d−sτ)||Δ_y^M f||_τ^τ for |y|≤1. For a Schwartz function the analogous homogeneous upper follows directly by applying it to f(2^a ·), a positive integer, and using the high-frequency part of the inhomogeneous dyadic norm. After division by 2^(a(s−d/τ)), the L_τ term tends to zero as 2^(−as)||f||_τ; the rescaled truncated difference integral is bounded by the full difference integral of f. The high-frequency source LP sum becomes its restriction to ν≥−a up to a fixed shift of index, and monotone convergence completes the passage. All constants are independent of a and of S. This argument also uses the standard equivalence of dyadic cutoff definitions under the source annular support and nonvanishing assumptions.

Insert (2.3) into that difference integral. In polar coordinates,

    ∫_(R^d) |y|^(−d−sτ) min(1,(κ|y|)^M)^τ dy
      = C κ^(sτ) [1/((M−s)τ)+1/(sτ)].

The κ^s factor from the spatial volume in (2.3) and κ^s from this integral give the asserted κ^(2s) upper.

## 4. Further frontier

The sharp p>1 one-width growth remains between κ^(s(d−1)/d) and κ^(2s). The volume bound n κ^d treats all support centers as isolated, whereas the exponential coefficient instability requires dense clusters; a sharper tradeoff between local multiplicity and localization radius could improve the exponent. Cross-scale Fourier coefficients are not governed by a single periodic A, so (1.1) cannot be naively applied to the mixed-width dictionary. The d=1 unrestricted translate order remains unresolved in the Lebesgue range; the Hardy resonance counterexample resolves the universal formulation negatively. The related derivative inequality with √n for arbitrary real centers is classical (T. Erdélyi, *Bernstein-type inequalities for linear combinations of shifted Gaussians*, Thm. 2.3, https://people.tamu.edu/~terdelyi/papers-online/gaussian12.pdf#page=4); it alone does not control the critical reverse-integrability volume. No full-source count increment or novelty assertion for that prior estimate.
