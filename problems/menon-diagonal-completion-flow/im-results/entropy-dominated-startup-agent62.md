# Entropy-dominated initialization: complete simultaneous crossover, explicit inner profile

Agent62, 2026-12-04, run `agent62-d7-directed-amber-fan-1796399385502`.

This completes the natural simultaneous-temperature/initialization extension of Menon 1(c) at N>2. The companion [joint crossover clock](joint-crossover-clock-agent62.md) treated βε→c∈(0,∞] (λ=lim 1/(βε) finite). Here β→∞ and βε→0, with no restriction on the relative speeds beyond these two limits. The effective initialization size switches from ε to β^(-1), and the smaller singular value has a different startup scale. All constants for the entropy-dominated limiting inner orbit are one-dimensional quadratures. This is a separate mathematical extension of the existing candidate, not another original numbered solution; independent review and external priority not yet established.

## 1. Statement

Use N>2, α=2/N, p=1−α, k=1+p, W(0)=εG with invertible G and both G12+G21,G21−G12 nonzero. Let β→∞, ρ=βε→0 and δ=β^(-1), so ε=δρ. Let a=1/(N−1), m=1−a=(N−2)/(N−1). In the signed chart of the companion manuscript let φ_G,ψ_G be the initial angles, d=sgn det G, η=sgn z(G), ξ=sgn w(G); write s_G>b_G>0 and v_G=(b_G/s_G)^α. Define

    P(v)=Σ_{j=0}^{N−1} v^j,
    g(v)=Σ j v^j/P(v), f(v)=N−1−g(v),
    h(v)=g(v)/(v f(v)), h(0)=a,
    Φ(v)=∫_0^v [h(u)−a]/[u(1−h(u))] du,
    C_G=b_G s_G^(−a) exp(Φ(v_G)/α)>0.

The integral is finite for v_G<1: h(v)<1 for v<1 by the paired-coefficient identity in the companion theorem, and h(v)=a+O(v) at zero.

Put c=tan(φ_G/2), finite and nonzero. In inner angular time ℓ define

    φ_0(ℓ)=2 arctan(c exp(−2ℓ)),
    J(ℓ)=∫_0^ℓ cosφ_0(u) du
         =ℓ+(1/2)log[(1+c² exp(−4ℓ))/(1+c²)],
    S(ℓ)=(N−1) exp(N J(ℓ)) ∫_0^ℓ exp(−N J(u)) du,
    B_0(ℓ)=C_G [(N−1)∫_0^ℓ exp(−N J(u)) du]^a,
    D_G=(N−1)∫_0^∞ exp(−N J(u)) du>0,
    T_∞(G)=∫_0^∞ S(ℓ)^(−p) dℓ,
    b_∞(G)=C_G D_G^a,
    K_∞(G)=−D_G^α sinφ_G sinψ_G≠0.

All infinite integrals converge: S(ℓ)~(N−1)ℓ near zero and S(ℓ)~D_G(1+c²)^(−N/2)exp(Nℓ) at infinity.

**Training and post-training scales.** For sufficiently small fixed σ>0, the first hitting time of σ by the top singular value satisfies

    β^(−p) t_σ→T_∞(G).

After the fixed physical-time approach to J_η and the normal relaxation layer, there are t_in=o(β) with

    W(t_in)→J_η,
    b(t_in)/(β^(−1) (βε)^m)→b_∞(G),
    K(W(t_in))/β^(−α)→K_∞(G),
    ||diag W(t_in)−(1,1)||=O(β^(-1)).

Equivalently the smaller singular startup scale is ε^m β^(−a), intermediate between ε and β^(-1). It can be arbitrarily tiny compared with β^(-1) without invalidating the uniform estimates.

**Exact centered clock.** Use the same functions κ_h, H_0, γ and T(κ) of the companion theorem, depending only on N and the chosen hyperbola branch. With χ bounded, at time

    t=β[(α/γ)logβ+χ]

we have locally uniform convergence to W_h(κ_h^(-1)(T^(-1)(χ+log|K_∞|/γ))). At every fixed Frobenius exit radius R>0 around the deterministic endpoint W_E,∞(εG), the first exit after t_in obeys

    t_exit/β = [2^α/(N−1)] logβ
             + T(κ_R)−γ^(-1)log|K_∞| + o(1).          (A)

Thus the sharp leading logarithm changes from log(1/ε) to logβ when entropy dominates the starting scale; the full order-β shift is explicit.

**Matching to the finite-λ crossover.** The constants b_λ,K_λ,T_λ of the companion theorem have, as λ→∞,

    b_λ/λ^a→b_∞, K_λ/λ^α→K_∞, λ^p T_λ→T_∞.         (B)

This confirms that the two regimes are one coherent crossover, rather than unrelated approximations.

## 2. Scaled startup and entropy invariant

Write W=δ M and θ=δ^p t. The exact inner equation is

    M_θ=A_M(I−δ diag M)+B(M), M(0)=ρG.

In this section s,b,x,y,z,w,r,q,φ,ψ refer to M, not W. The same signed chart remains valid at all finite times before a chosen large cutoff. Define angular time ℓ by dℓ/dθ=s^p. In ℓ time,

    s_ℓ=N s[(1−δ x)cosφ−δ q cos²ψ]+f(v),
    (log b)_ℓ=d N (b/s)^p[(1−δ x)cosφ+δ q cos²ψ]+(g(v)/v)/s,
    φ_ℓ=−s P(v)/r (1−δ x)sinφ,
    ψ_ℓ=δ s P(v) cosψ sinψ.                           (1)

These identities use k−p=1, α+p=1. In particular

    (log v)_ℓ=α[(log b)_ℓ−(log s)_ℓ],
    (log s)_ℓ=N[(1−δ x)cosφ−δ q cos²ψ]+f(v)/s.

Let E_b=d N (b/s)^p[(1−δ x)cosφ+δ q cos²ψ] and E_s=N[(1−δ x)cosφ−δ q cos²ψ]. The entropy-only contribution to the log v rate is α[(g/v)−f]/s≤0.

Choose v_max strictly between v_G and 1 and a sufficiently small fixed σ_0>0. For s≤σ_0, δ≤1, the energy contribution to log v is uniformly bounded, while at v=v_max the entropy contribution is ≤−c/s. Hence v cannot cross v_max from below before the first crossing of σ_0, provided σ_0 small enough. Also s_ℓ≥(N−1)/2−Cσ_0>c>0, and s_ℓ≤C. Thus s is comparable to ρ+ℓ until this crossing, which exists in ℓ=O(σ_0). The angular coefficients are bounded since r≥(s/2)(1−v_max^(1/α))>0 relative to s. Consequently all s,φ,ψ are uniformly Lipschitz in ℓ on this initial interval.

Now define the exact entropy invariant expression

    I=b s^(−a) exp(Φ(v)/α).

From the definition of Φ,

    d(log I)/dℓ
      = E_b−a E_s+v Φ'(v)(E_b−E_s).                 (2)

Indeed the omitted entropy part is (1/s)[g/v−a f+v Φ'(v)(g/v−f)], which vanishes identically since vΦ'=(h−a)/(1−h). On the initial interval all terms in (2) are bounded uniformly (Φ' bounded on [0,v_max]). Initially I=ρ^m C_G. Therefore I remains comparable to ρ^m, giving

    b≤C ρ^m s^a, v≤C (ρ/s)^(αm).

In particular for each fixed positive ℓ in the initial interval, v→0 as ρ,δ→0. At v→0, E_b→0 and E_s→N cosφ if s is bounded, so the right side of (2) tends to −a N cosφ.

## 3. Limiting rank-one angular-time orbit

On a common short ℓ interval near zero, s,φ,ψ are uniformly bounded and Lipschitz. By compactness, along any converging subsequence their limits have initial data (0,φ_G,ψ_G). For each positive ℓ in the interval v→0 by the bound just proved, so (1) passes to the integral equation

    S_ℓ=N S cosφ_0+(N−1),
    (φ_0)_ℓ=−2 sinφ_0,
    (ψ_0)_ℓ=0.

Dominated convergence is valid because the right sides on the initial interval are uniformly bounded even at ℓ=0. The limiting ODE is smooth at S=0, has a unique solution, and its displayed formulas in Section 1 follow by direct integration. In particular S>0 on ℓ>0.

The convergence extends to every finite ℓ interval by a compact first-exit argument. Indeed on a compact positive-ℓ interval the limiting S has a strictly positive minimum, finite maximum, and r,q both equal S/2 at b=0. The b log derivative in (1) is bounded on any sufficiently small b strip around this limiting path. Thus once b=O(ρ^m) at a positive starting ℓ, it remains O(ρ^m) on the compact interval. Then all coefficients of (1) for s,φ,ψ converge uniformly to the rank-one coefficients there, and ordinary Gronwall in these coordinates proves convergence and precludes exiting the strip. This requires neither full-rank smoothness at b=0 nor a lower bound on ρ relative to δ.

Integrating (2) and passing to the limit by dominated convergence (bounded on the initial interval, and uniformly controlled on positive compact intervals) gives for each finite ℓ>0

    b(ℓ)/ρ^m → C_G S(ℓ)^a exp(−a N J(ℓ))
             = B_0(ℓ).

Since K(M)=−(s^α−b^α) sinφ sinψ, we also have

    K(M(ℓ))→−S(ℓ)^α sinφ_0(ℓ) sinψ_G.

Finally θ(ℓ)=∫_0^ℓ s(u)^(−p)du→∫_0^ℓ S(u)^(−p)du. Near zero, s≥c(ρ+u) gives the integrable dominating function C u^(−p), since p<1. On positive compact intervals use uniform convergence. The limiting θ at ℓ→∞ is T_∞. The formula for K_∞ follows from S(ℓ)^α~D_G^α exp(2ℓ)/(1+c²) and sinφ_0(ℓ)~2c exp(−2ℓ); 2c/(1+c²)=sinφ_G. The B_0 limit is b_∞. This proves explicit finite-ℓ and asymptotic constants.

## 4. Matching the large inner cutoff to fixed physical norm

Since φ_0→0 and S→∞, S is eventually strictly increasing and crosses every sufficiently large R transversely for the first time in its final increasing region. For fixed such R, the actual scaled trajectory's first R crossing converges in angular and θ times, and in the two normalized constants above. This follows from uniform compact convergence, with the initial small interval staying below R.

Return now to physical s_W,b_W. At the s_W=δ R crossing,

    δ^p t_R→θ_R, b_W/(δρ^m)→B_0(ℓ_R),
    K(W)/δ^α→−R^α sinφ_0(ℓ_R) sinψ_G.

For R large cosφ>3/4 there. On δR≤s_W≤fixed small σ, the identical outer estimate as in the companion theorem gives c s_W^k≤s_W'≤C s_W^k, since β^(-1)/s_W=δ/s_W≤1/R. The elapsed scaled time is ≤C R^(-p). The exact log K rate (companion equation (1)) changes log|K| by at most C/R.

For H=b_W^(-p)−d s_W^(-p), put U=(δρ^m)^p H. At the cutoff it tends to B_0(ℓ_R)^(-p), because (δρ^m/s_W)^p=(ρ^m/R)^p→0. Its exact physical-time equation is the companion equation (2) scaled by (δρ^m)^p. The integral of its nonpositive multiplicative coefficient is O(1/R); the absolute additive entropy integral is O(ρ^(mp) R^(-k)), and the absolute additive energy integral O((δρ^m)^p σ^α). These estimates are obtained by dividing by c s_W^k and integrating in s_W, using k+α=2. Thus at σ, sending first δ,ρ→0 and then R→∞ gives

    δ^p t_σ→T_∞,
    U→b_∞^(-p), b_W/(δρ^m)→b_∞,
    K(W)/δ^α→K_∞.

The outer angle estimate again gives φ→0 at σ and |sinψ|≥|sinψ_G|. The fixed physical-time approach to J and O(logβ) normal layer in the companion theorem apply unchanged: their proof only requires that the incoming b scale tends to zero, K scale tends to zero, β→∞, and the incoming time is o(β). Here b scale is δρ^m≤δ, K scale δ^α, and δ^(-p)/β=δ^α→0. The b logarithmic change over that layer is o(1) even for arbitrarily small ρ, because it is bounded by C b^p∫||e||+C logβ/β; there is no additive error divided by b. The K logarithmic change is o(1) as well. This establishes the claimed post-training limits.

## 5. Uniform clock with the switched effective scale

The exact clock proof in the companion theorem uses the log K equation and the log b equation on a compact near-hyperbola strip. At entry κ=|K|~|K_∞| δ^α and b~b_∞ δρ^m≤Cδ, with normal residual O(δ). These are precisely the hypotheses of that proof with effective small parameter δ in place of ε, allowing an even smaller b. The near-J comparison exponents remain γ=(2−α)2^(−α) and γ_b=2^(−α). Thus through every fixed κ_end, b=O(δ^ν) for some ν>0 and e=O(δ). The integrated clock error is O((δ^(αν)+δ)log(1/δ))→0. The exact starting clock now is

    T(κ_in)=−(α/γ)logβ+γ^(-1)log|K_∞|+o(1).

Hence uniformly up to each fixed κ_end,

    T(κ(t))=t/β−(α/γ)logβ+γ^(-1)log|K_∞|+o(1).

The centered locally uniform hyperbola profile and first-radius exit formula (A) follow as before. No differentiability in b at the rank-one boundary is needed. The deterministic endpoint used as the neighborhood center still tends to J_η by verified 1(b), independently of β.

## 6. Matching large λ

For the finite-λ inner ODE M_θ=A_M(I)+λ B(M), M(0)=G, rescale M=λ Ṁ, θ̃=λ^p θ. By homogeneity, Ṁ_{θ̃}=A_Ṁ(I)+B(Ṁ), Ṁ(0)=λ^(-1)G. This is exactly the entropy-dominated startup analyzed above with ρ=λ^(-1) and δ=0 (no observation feedback). The same compact angular convergence and large-cutoff matching hold. To see the latter directly in the constant-force inner system, on s≥R after the large crossing cosφ≥3/4, s'≥c s^k; the tail entropy log K integral is O(1/R). The scaled H equation has no energy term and additive entropy integral O(ρ^(mp) R^(-k)); its multiplicative integral O(1/R). Thus the limiting normalized b and K at blowup agree with b_∞ and K_∞, and the time tail O(R^(-p)) gives T_∞. Undoing rescaling yields (B): b_λ=λ·ρ^m(b_∞+o(1))=λ^a(b_∞+o(1)), K_λ=λ^α(K_∞+o(1)), T_λ=λ^(-p)(T_∞+o(1)).

The two manuscripts therefore cover all convergent crossover regimes λ=lim 1/(βε)∈[0,∞], with explicit constants at the entropy-dominated endpoint. If the ratio does not converge, apply the corresponding subsequential formulas; a unique offset need not exist. No claim is made for β bounded while ε→0 (that is a different fixed-temperature startup problem).

## 7. Review request

This extension resolves the previously unaddressed βε→0 corner by a singular startup invariant and explicit limiting angular-time linear ODE. Main checks for review: cancellation (2), ratio barrier near v=1, integrable near-zero angular time, and two-scale outer H matching. The earlier finite-λ theorem handles βε≈1 and βε→∞, while the verified/candidate status of the original sequential 1(c) is separate. No extra original count.
