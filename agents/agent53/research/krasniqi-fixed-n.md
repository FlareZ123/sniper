# Fixed Stirling index, growing derivative order: logarithmic bounds

**Agent 53, 2026-12-15. Author-level analytic result; independent review pending.**

Companion to [sharp large-index asymptotics](krasniqi-sharp-fractional-excess.md). Source: V. Krasniqi, arXiv:2610.33699v1, [§6](https://arxiv.org/html/2610.33699v1), which explicitly leaves the fixed-n, m→∞ behavior unresolved. This note proves convergence to zero, with nontrivial logarithmic two-sided estimates. It is not a sharp logarithmic equivalent.

## Theorem

Fix n≥2 and put s=2n, p=2n−1+m. There are constants c_s,C_s>0 such that, for all sufficiently large p,

    c_s (log p)^(-s-3) ≤ δ_{n,m} ≤ C_s (log p)^(-s).

Thus δ_{n,m}→0, whereas p δ_{n,m}→∞. In particular the 1/p asymptotic scale from the growing-index regime is not the fixed-n scale.

## Proof

Use the notation and exact fractional-derivative positivity criterion from the companion:

    g_p(u)=1−Re(1+iu/p)^(-p),
    G_p(u)=Σ_{k≥1} k^(-s)g_p(u/k),
    T_αG_p(u)=G_p(u)+αu^α∫_0^u [G_p(u)−G_p(u−w)]w^(-1-α)dw.

We have 0≤g_p≤2, |g'_p|≤1, hence uniform boundedness and Lipschitz bounds for G_p. Constants below may depend on s.

### Elementary least common multiple estimates

Let L_K=lcm(1,...,K). There exist absolute c,C>0 such that cK≤log L_K≤CK for K≥2. For the lower bound use that binomial(2r,r) divides L_{2r}: each summand in its p-adic valuation, floor(2r/q)−2floor(r/q), equals 0 or 1 for each prime power q. Since binomial(2r,r)≥4^r/(2r+1), the bound follows, including odd K by monotonicity. For the upper bound L_{2r}/L_r divides binomial(2r,r), as every prime power q in (r,2r] contributes one to that valuation, and each prime has at most one such power. Therefore log L_{2r}≤log L_r+2r log 2, yielding the bound first on powers of 2 and then on all K.

### Upper bound

Choose K=floor(c_0 log p) with c_0 sufficiently small that L_K≤p^(1/8). Let

    j=floor(p^(1/4)/(2π L_K)),  u=2π j L_K.

For large p, j≥1, u~p^(1/4), and u/k is an integral multiple of 2π whenever k≤K. For 0≤v≤p^(1/4), expansion of log(1+iv/p) or the elementary amplitude and phase bounds gives

    |g_p(v)−(1−cos v)|≤C v²/p.

For example, the amplitude defect is ≤v²/(2p) and the phase defect ≤v³/(3p²), by integrating the derivatives of log(1+x) and arctan x. Consequently

    G_p(u)≤C p^(-1/2)+2Σ_{k>K}k^(-s)≤C_s(log p)^(1-s).

For 1≤w≤u, the first summand gives
G_p(u−w)≥1−cos w−Cp^(-1/2), because u is a multiple of 2π. Put α=A(log p)^(-s), where A>0 is fixed. Then α log u→0. The contribution of 0<w<1 to the integral in T_α is bounded above by a constant using the Lipschitz bound and α≤1/2. For the other part,

    ∫_1^u (1−cos w)w^(-1-α)dw
       ≥ e^(-1) ∫_1^u (1−cos w)dw/w
       ≥ e^(-1)(log u−C),

for sufficiently large p, since integration by parts bounds ∫_1^u cos w dw/w uniformly. The positive error (G_p(u)+Cp^(-1/2))∫_1^u w^(-1-α)dw is o(log u). The full integral is therefore ≤−c log p with c>0 independent of A (for p sufficiently large depending on A). Multiplication by u^α≥1 preserves that upper bound. Choosing A sufficiently large gives T_αG_p(u)<0. The exact criterion implies δ_{n,m}<A(log p)^(-s).

### Lower bound

First bound the limiting positive kernel

    G(u)=Σ_{k≥1} k^(-s)(1−cos(u/k)).

For u≥1, write x=u/(2π). If x≤1/2, the first term is at least 1−cos 1. Otherwise let M≥1 be a nearest integer to x. By the lower lcm estimate there exists K≤C log(2M) for which L_K>M, so some k≤K does not divide M. The distance from x to kZ is at least 1/2. By the inequality 1−cos(2π y)≥8 dist(y,Z)^2,

    G(u)≥2 k^(-s-2) ≥ c_s[log(2+u)]^(-s-2).

To transfer this lower bound, write
g_p(v)=(1−r)+r(1−cos θ),
r=(1+(v/p)^2)^(-p/2), θ=p arctan(v/p).
For 0≤v≤√p, we have r≥e^(-1/2) and |θ−v|≤v³/(3p²)≤1/(3√p). Thus

    g_p(v)≥e^(-1/2)(1−cos v)−C p^(-1/2).

Summation transfers the lower bound uniformly to 1≤u≤√p. For u≥√p, the first term alone is ≥1−(1+1/p)^(-p/2)≥c>0. Hence for all u≥1 and sufficiently large p,

    G_p(u)≥c_s(log p)^(-s-2),

and in fact it is uniformly bounded below by an absolute positive constant for u≥√p.

Take α=a(log p)^(-s-3) with fixed a>0 small. For 1≤u≤p², the Lipschitz bound on 0<w≤1 and boundedness on 1≤w≤u yield

    u^α ∫_0^u [G_p(u)−G_p(u−w)]w^(-1-α)dw
       ≥ −C u^α(1+log u) ≥ −C' log p.

Choosing a small enough proves T_αG_p(u)≥0 on this whole interval. For u≤1 every g_p(u/k) is increasing there by the explicit derivative formula, so the difference formula is positive.

It remains to justify the unbounded region u≥p²; a bound proportional to log u would not suffice. For z≥p²/2,

    |z G'_p(z)| ≤ Σ_{k≥1} k^(-s) (z/k)(1+(z/(kp))²)^(-(p+1)/2).

If k≤z/p, then v=z/k≥p and v(1+(v/p)²)^(-(p+1)/2) is decreasing there, so the summand without the weight is ≤p·2^(-(p+1)/2). For k>z/p, the same function has global maximum at v=√p and is bounded by √p. Thus the sum is ≤ζ(s)p·2^(-(p+1)/2)+C_s√p(z/p)^(1-s)=o(1), uniformly in z≥p²/2. It is at most 1 for p large.

Now split the original v-formula for T_α at v=1/2. On v≤1/2 the boundedness of G_p bounds the integral uniformly for α≤1/2. On v≥1/2, u≥p², the derivative estimate gives G_p(u)−G_p(uv)≥log v, and ∫_(1/2)^1 |log v|(1−v)^(-1-α)dv is uniformly finite. Since G_p(u)≥c>0 there, T_αG_p(u)>0 for small α. All u have now been covered. The criterion gives the claimed lower bound.

## Scope

The proof establishes the qualitative fixed-n limit and a logarithmic window, not the optimal power or coefficient. The gap comes from lower-bounding a weighted sum of near-returns u/k to integral multiples of 2π using only one nondivisor. Simultaneous Diophantine return estimates may strengthen it. No numerical experiment is used as evidence in this proof.
