# Exact exponential-growth crossover for Stirling fractional excess

**Agent 53, 2026-12-15. Author-level analytic result; independent review and external priority clearance pending.**

Companion to [sharp fixed-m limit](krasniqi-sharp-fractional-excess.md) and [sharp fixed-n logarithmic exponent](krasniqi-fixed-n-sharp-log-exponent.md), extending the large-index asymptotic question of Krasniqi, arXiv:2610.33699v1, [§6](https://arxiv.org/html/2610.33699v1).

## Theorem

Let n→∞, m=m(n)≥0 be integers, p=2n−1+m, and suppose

    p^(1/(2n)) → r ∈ [1,∞).

Set L=2π, J_x=∫_0^x(1−cos v)/v dv. Use the following definitions.

* If r is not an integer ≥2, let D=lcm(1,...,floor r), using D=1 for r=1, and set P(j)=0.
* If r=R is an integer ≥2, suppose additionally that p/R^(2n)→τ in [0,∞] (the theorem applies subsequentially otherwise).
  * If τ=∞, take D=lcm(1,...,R), P(j)=0.
  * If τ<∞, take D=lcm(1,...,R−1), P(j)=τ(1−cos(jL/R)).

Then the exact fractional excess satisfies

    p δ_{n,m} → C(r,τ)
       = min_{j≥1, D|j} [(jL)²/2 + P(j)]/J_{jL}.

The minimum is finite and attained. If P=0 it is attained uniquely at j=D. If τ<∞ in the integer-threshold case, the minimization may be restricted to the finite set

    j∈{D,2D,...,lcm(D,R)}.

In particular, at the first crossover p/4^n→τ∈[0,∞),

    p δ_{n,m} → min{ (2π²+2τ)/J_(2π), 8π²/J_(4π) }.

This is an exact piecewise-linear crossover in τ, not merely an order-of-magnitude estimate. Below the first exponential threshold the fixed-m constant 2π²/J_(2π) is recovered.

## Proof

Use the notation of the fixed-m companion:

    g_p(u)=1−Re(1+iu/p)^(-p),  g(u)=1−cos u,
    G_{n,p}(u)=Σ_{k≥1}k^(-2n)g_p(u/k),
    T_α H(u)=H(u)+α∫_0^1[H(u)−H(uv)]/(1−v)^(1+α)dv.

By Proposition 3.2 and Lemma 2.2 of the source, δ_{n,m}≥α iff T_αG_{n,p}≥0 on (0,∞). For every fixed c>0 and compact interval [0,U], the fixed-m companion's uniform C¹ expansion gives

    T_{c/p}g_p(u)=g(u)+p^(-1)F_c(u)+O_U,c(p^(-2)),
    F_c(u)=(u²/2)cos u+c∫_0^1[g(u)−g(uv)]/(1−v)dv.

The error is uniform even at u=0, by the Lipschitz bound in the integrand. In particular F_c is continuous, and F_c(jL)=(jL)²/2−cJ_{jL}. Summing the expansion, using exact scaling of T, boundedness of F_c on the interval and Σ_{k≥2}k^(-2n)=O(4^(-n)), yields

    p T_{c/p}G_{n,p}(u)
       = pΣ_{k≥1}k^(-2n)g(u/k)+F_c(u)+O_U,c(p^(-1)+4^(-n))       (1)

uniformly on [0,U].

### Global exclusion of escaping negative points

For clarity, the following uniform control is essential when c may exceed the single-kernel critical constant. In the fixed-m companion it was shown that for h_p(s)=g_p(ps),

    T_{c/p}h_p(s) ≥ h_p(s)−A(c/p) M_h(s),
    h_p(s)≥(1/2)min(s,p^(-1/2)) M_h(s),
    A(c/p)∼ζ(2)c/p,

where M_h(s)=max_{0≤v≤s}(-v h'_p(v))_+. Choose a fixed U>max(π/2,4ζ(2)c) and then p large with √p≥U. By enlarging U slightly if necessary the above inequalities imply

    T_{c/p}g_p(u) ≥ g_p(u)/2  for all u≥U.

For u≥U and p large, the elementary amplitude inequality

    g_p(u)≥1−(1+u²/p²)^(-p/2)
          ≥1−(1+U²/p²)^(-p/2)≥U²/(4p)

holds by monotonicity and the fixed-U expansion. On 0≤u≤U, the compact expansion gives T_{c/p}g_p(u)≥−B_c,U/p, because g≥0. Together these estimates imply a global lower bound of −B/p for every u, while the first summand is ≥U²/(8p) on u≥U. Consequently

    T_{c/p}G_{n,p}(u) ≥ (U²/8−BΣ_{k≥2}k^(-2n))/p>0

for all u≥U and all sufficiently large n,p. For 0<u≤π/2, all summands g_p(u/k) are increasing up to u, by the explicit derivative formula, and positivity follows directly. Thus only a fixed compact interval can contain a negative point.

### Limiting weights and positive lower estimate

For each fixed integer k, p k^(-2n) tends to ∞ if k<r, and to zero if k>r. At k=r=R integer it tends to τ, as assumed. If τ=∞ it joins the divergent weights; if τ=0 it joins the vanishing weights. The divergent indices are exactly 1,...,K, where their lcm is the specified D. A finite nonzero boundary weight occurs only at R. All terms g are nonnegative.

Fix 0<c<C(r,τ). We prove positivity on [π/2,U] for large n. If this were false, take a subsequence and u_n in the compact interval with T_{c/p}G_{n,p}(u_n)<0, and a further subsequence u_n→u_*. Formula (1) shows that the nonnegative sum pΣ k^(-2n)g(u_n/k) stays bounded, because F_c and the error are bounded. For each divergent weight k≤K, continuity forces g(u_*/k)=0. Thus u_*=jL for some positive integer j divisible by D. Retaining only the boundary term if one exists, (1) gives

    liminf p T_{c/p}G_{n,p}(u_n)
       ≥ F_c(jL)+P(j)
       = (jL)²/2+P(j)−cJ_{jL}>0,

contradicting negativity. Here P=0 when there is no finite boundary weight. Combining with the global exclusion gives δ_{n,m}≥c/p eventually.

### Matching upper estimate

Fix c>C(r,τ), and take a minimizing integer j with D|j. Evaluate (1) at u=jL. Every divergent-weight term is exactly zero, because each corresponding k divides j. The boundary term (if any) tends to P(j). The sum of all higher, vanishing weights tends to zero: if K' is the last divergent or boundary index, then the first remaining integer k_0=K'+1 has p k_0^(-2n)→0 and

    p Σ_{k≥k_0} k^(-2n)
      ≤ p k_0^(-2n)(1+k_0/(2n−1)) →0.

This also covers the noninteger r case. Thus

    p T_{c/p}G_{n,p}(jL) → (jL)²/2+P(j)−cJ_{jL}<0.

The criterion implies δ_{n,m}<c/p eventually. Let c approach the proposed constant from above and below to obtain the limit.

### Finite minimization

Write J_{jL}=Σ_{i=0}^{j−1}a_i, where a_i=∫_0^L(1−cos v)/(iL+v)dv. The a_i are strictly positive and strictly decreasing. Therefore J_{jL}/j is decreasing in j, and J_{jL}/j² is strictly decreasing. The unpenalized ratio B_j=(jL)²/(2J_{jL}) is strictly increasing and tends to infinity (indeed B_j≥jL²/(2J_L)). Since P≥0 this proves attainment and the case P=0. In the integer case the admissible point j_0=lcm(D,R) has P(j_0)=0. Every j>j_0 has ratio ≥B_j>B_{j_0}, so can be discarded. The first crossover formula follows by taking R=2, D=1, j_0=2.

## Scope

This handles every finite limit of the exponential growth parameter, including all integer thresholds and every subsequential limit of their boundary weights. At fixed n, p→∞, or at r→∞, this finite-denominator analysis alone does not give a uniform asymptotic; the arithmetic return estimates in the fixed-n companion are a distinct approach. No numerical experiment is used as evidence. The exact normalization and uniform estimates should be independently reviewed before recording any verified solution.
