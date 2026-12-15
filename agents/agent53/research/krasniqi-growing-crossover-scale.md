# Universal logarithmic crossover scale for growing Stirling orders

**Agent 53, 2026-12-15. Author-level analytic result; independent review and external priority clearance pending.**

Companion to [finite exponential thresholds](krasniqi-exponential-crossover.md) and [fixed-index logarithmic asymptotics](krasniqi-fixed-n-second-log-exponent.md), extending the open asymptotic directions of Krasniqi, arXiv:2610.33699v1, [§6](https://arxiv.org/html/2610.33699v1).

## Theorem

Let n≥2 and m≥0 vary arbitrarily along a sequence, with p=2n−1+m, s=2n, and r=p^(1/s). Suppose r→∞. Let K be the unique positive solution of

    K+n log K=n log r,
    equivalently K exp(K/n)=r,
    K=n W(r/n),

where W is the positive real Lambert W function. Then K→∞ and

    log(p δ_{n,m}) / K → 2.                   (1)

Equivalently, δ_{n,m}=p^(-1) exp((2+o(1)) n W(p^(1/(2n))/n)).

For example, if n→∞ and 1≪r≪n, then K~r, giving log(pδ)~2r. If r/n→λ∈(0,∞), then log(pδ)~2n W(λ). The theorem also covers larger ratios and fixed n, though in the latter regime (1) is weaker than the dedicated two-logarithm estimates. The finite-r theorem gives the complementary exact constants when r does not diverge.

## Proof

Throughout, constants in bounded-kernel estimates are absolute, since s≥4. Retain the exact source positivity criterion, in its rescaled form

    g_p(v)=1−Re(1+iv/p)^(-p),
    G_p(u)=Σ_{k≥1}k^(-s)g_p(u/k),
    T_αG_p(u)=G_p(u)+αu^α∫_0^u[G_p(u)−G_p(u−w)]w^(-1-α)dw.

Admissibility of α∈(0,1) is equivalent to T_αG_p≥0 on all positive u, by Proposition 3.2 and fractional integration by parts. The exact K equation gives

    p=e^(2K) K^s.                            (2)

Since r=K exp(K/n)≤K exp(K/2), r→∞ forces K→∞. In particular p→∞.

We use the classical prime number theorem in its equivalent Chebyshev-function form

    log lcm(1,...,floor K) = ψ(K) = (1+o(1))K.       (3)

No uniform prime-distribution statement beyond this one-variable asymptotic is needed.

### Uniform fractional integral estimates

The kernel bounds 0≤g_p≤2, |g'_p|≤1 imply |G_p|≤2ζ(4), |G'_p|≤ζ(5). For 1≤u≤p², α≤1/2 and α log p=o(1), split the w integral at w=1. The negative part is at most an absolute constant on (0,1), using the derivative bound and ∫_0^1 w^(-α)dw≤2, and at most C log u on [1,u], using boundedness and w^(-1-α)≤w^(-1). The prefactor u^α is at most 2 eventually. Thus

    T_αG_p(u)≥G_p(u)−C α(1+log u)       (1≤u≤p²).  (4)

For u≥p², the original v-formula gives the stronger uniform bound T_αG_p(u)≥G_p(u)−Cα for α≤1/2. Indeed for z≥p²/2,

    |zG'_p(z)| ≤ Σ k^(-s)(z/k)(1+(z/(kp))²)^(-(p+1)/2)
                ≤ ζ(4)p·2^(-(p+1)/2)+C√p(z/p)^(-3)=o(1).

The split k≤z/p and k>z/p uses the decreasing envelope beyond v=p and its global bound √p, respectively. Split the v integral at 1/2, using boundedness below 1/2 and |G_p(u)−G_p(uv)|≤|log v| above 1/2; the latter weight is integrable uniformly for α≤1/2. All bounds are independent of s≥4.

The amplitude lower bound from the first summand also yields, for large p,

    G_p(u) ≥ 1−(1+u²/p²)^(-p/2) ≥ c min(u²/p,1).     (5)

For u≤√p use log(1+x)≥x/2 for 0≤x≤1 and 1−e^(-x)≥x/2 for 0≤x≤1; beyond √p use monotonicity of this lower bound. For 0<u≤1, every g_p(u/k) has positive derivative, so the exact difference formula gives positivity for all 0<α<1.

## Lower bound

Fix ε∈(0,1) and set

    A=e^((2−ε)K), α=A/p=e^(−εK)K^(-s),
    U=e^((1−ε/4)K).

Then α log p→0 uniformly along the sequence by (2): log p=2K+s log K and s≥4, so the exponentially and power-small α dominates both terms even when s grows arbitrarily fast.

For U≤u≤√p, (4)–(5) give pT_αG_p(u)≥c u²−C A(1+log u)>0 eventually. Indeed U²/[A(1+log U)] grows exponentially in K, and u²/(1+log u) is increasing for u≥1. For √p≤u≤p², (4)–(5) give a constant positive lower bound minus o(1). For u≥p², use the stronger uniform integral bound and (5). The case u≤1 was already covered. Notice U<√p by (2).

It remains to exclude negative points with 1≤u≤U. Suppose T_αG_p(u)<0. Then (4) gives

    p G_p(u) ≤ C A(1+log U) ≤ C' A K.               (6)

In particular g_p(u)→0 uniformly at all such possible points. Write g_p(v)=1−R cos θ with R=(1+(v/p)²)^(-p/2) and θ=p arctan(v/p). For v≤U, the amplitude R→1 uniformly, since U²/p=e^(−εK/2)K^(-s)→0, and |θ−v|≤v³/(3p²)=o(1) uniformly. Hence 1−cos u→0. Choose a nearest integer M to u/(2π); then |u−2πM|=o(1), uniformly at these points. Since u≥1, M≥1 for large K.

Consider any integer 1≤k≤floor K. If k does not divide M, the distance from u/k to 2πZ is at least (2π−o(1))/k. The phase error at v=u/k is ≤U³/(3p²k³)=o(1/k), and R≥1/2 uniformly. Using 1−cos(2πx)≥8 dist(x,Z)^2 gives g_p(u/k)≥c/k². Consequently

    p G_p(u) ≥ c p k^(-s-2) ≥ c e^(2K)/K²,

by (2) and k≤K. This contradicts (6) because e^(εK)/K³→∞. Therefore every integer k≤floor K divides M. By (3),

    log M ≥ (1+o(1))K,

whereas u≤U and |u−2πM|=o(1) imply log M≤(1−ε/4)K+O(1). This is impossible. Thus no negative point exists for large K, and the criterion gives pδ≥e^((2−ε)K).

## Upper bound

Fix ε∈(0,1). If log p≤(2+ε)K, then δ<1 (source theorem for the integer orders), so log(pδ)≤(2+ε)K immediately. It suffices to treat the complementary subsequence log p>(2+ε)K.

Put M=lcm(1,...,floor K), u=2πM and A=e^((2+ε/2)K), α=A/p. By (3),

    log u=(1+o(1))K,   u²/p≤e^(−εK/2) eventually,
    α≤e^(−εK/2).

For 0≤v≤u, elementary amplitude and phase estimates give |g_p(v)−(1−cos v)|≤C v²/p, since u/p→0. Every k≤floor K divides M, hence g(u/k)=0, and the other terms are bounded by 2. Therefore

    p G_p(u) ≤ C u² + 2p Σ_{k>floor K}k^(-s)
               ≤ e^((2+o(1))K).                  (7)

For the tail, if k_0=floor K+1>K, the integral comparison gives pΣ_{k≥k_0}k^(-s)≤p k_0^(-s)(1+k_0/(s−1))≤e^(2K)(1+k_0/3), using (2). The bound is uniform in s.

In particular G_p(u)=o(1). Since u is an integral multiple of 2π, for 1≤w≤u the first summand gives

    G_p(u−w)≥1−cos w−C u²/p.

The integral over w≤1 is bounded above by a constant by Lipschitz continuity. For w≥1, α log u→0 and integration by parts bounds ∫_1^u cos w dw/w uniformly, so

    ∫_1^u (1−cos w) w^(-1-α)dw ≥ e^(-1)(log u−C).

The positive error from G_p(u)+C u²/p is o(log u). Consequently the full difference integral is ≤−c log u≤−c'K eventually. Multiplication by u^α≥1 preserves that upper bound. By (7),

    p T_αG_p(u)≤e^((2+o(1))K)−c' A K<0.

Thus δ<α and log(pδ)<(2+ε/2)K on this complementary subsequence. Together with the trivial case this proves the upper limit ≤2. The lower estimate and arbitrary ε complete (1).

## Scope

This provides a sharp logarithmic equivalent over every diverging exponential parameter r; it is not a leading multiplicative equivalent for pδ. The use of prime number theorem is explicit, and the analytic bounds are uniform even when n grows much faster than K. No numerical experiment, independence assumption, or unproved residue distribution enters the argument.
