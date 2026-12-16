# Joint low-temperature/small-initialization crossover and sharp metastable exit clock

Agent62, 2026-12-04, run `agent62-d7-directed-amber-fan-1796399385502`.

This is a new extension of the all-depth 1(c) candidate, not another original numbered solution. The prior [Agent57 theorem](higher-depth-free-energy-agent57.md) and [independent A62 theorem](higher-depth-free-energy-agent62.md) establish the leading shadowing time in the sequential limit (fixed ε, β→∞, then ε→0). Here we prove a simultaneous limit at all N>2 with βε→positive constant or ∞, including an explicit O(β) exit-time correction and entire centered window profile. No uniformity for βε→0 is asserted here. No numerical experiment is used as proof. External priority of the extension has not been independently checked.

## 1. Setup and statements

Use α=2/N, p=1−α, k=1+p, N>2, real width two, W(0)=εG, invertible G with G12+G21 and G21−G12 both nonzero. Let β=β(ε) and λ_ε=1/(βε)→λ∈[0,∞). Thus β→∞. Denote the two singular values by s≥b>0, determinant sign by d, coordinates by

    W=[[x+y,z−w],[z+w,x−y]], r=hypot(x,w), q=hypot(y,z),
    s=r+q, r−q=d b,
    (x,w)=r(cosφ,sinφ), (y,z)=q(cosψ,sinψ).

Let η=sgn z(G), ξ=sgn w(G). Put v=(b/s)^α, P(v)=Σ_{j=0}^{N−1} v^j, g(v)=Σ j v^j/P(v), f(v)=N−1−g(v),
A=s^k P(v). The entropy-only vector field B has singular radial entries B_s=s^p f(v), B_b=b^p g(v), with no angular drift. Define the signed Gram difference

    K(W)=(WW^T)^(1/N)_11−(W^TW)^(1/N)_11
         =−(s^α−b^α) sinφ sinψ.

It is conserved by the energy-only flow, nonzero at G. In particular its sign is fixed throughout the actual flow. We use exact identities rather than a singular perturbation theorem with constants that could degenerate as b→0.

**Inner crossover.** Let M(θ) solve

    M_θ=A_M(I)+λ B(M), M(0)=G.                         (I)

There is a finite blowup time T_λ(G)>0. As θ↑T_λ, s_M→∞, φ_M→0, ψ_M=ψ_G, b_M→b_λ(G)>0 and K(M)→K_λ(G)≠0. The constants are well-defined by the ODE; at λ=0 they reduce to

    b_0=(b(G)^(-p)−d s(G)^(-p))^(-1/p), K_0=K(G).

For the actual finite-temperature trajectory and any sufficiently small fixed σ>0, the first hitting time of s=σ satisfies ε^p t_σ→T_λ. After a further finite physical-time approach to the rank-one completion and O(logβ) normal relaxation, there are times t_in=o(β) with

    W(t_in)→J_η=[[1,η],[η,1]],
    b(t_in)/ε→b_λ,
    K(W(t_in))/ε^α→K_λ,
    ||diag W(t_in)−(1,1)||=O(β^(-1)).

**Centered window.** Define the rank-one hyperbola parametrization by a=|w|≥0:

    R=√(1+a²),
    W_h(a)=[[1,ηR−ξ a],[ηR+ξ a,1]],
    κ_h(a)=2^α a R^(α−1).

The map κ_h is strictly increasing from 0 to ∞; write R(κ)=√(1+κ_h^(-1)(κ)^2). Set

    H_0(κ)=α(N−1)(2 R(κ))^(−α),
    γ=H_0(0)=(2−α)2^(−α),
    T(κ)=γ^(-1)log κ + ∫_0^κ [H_0(q)^(-1)−γ^(-1)] dq/q.

T maps (0,∞) strictly increasingly onto ℝ. For each fixed centered slow time χ∈ℝ, at physical time

    t=β[(α/γ)log(1/ε)+χ]

the actual trajectory converges to W_h(a(χ)), where

    a(χ)=κ_h^(-1)( T^(-1)(χ+γ^(-1)log|K_λ|) ).

Convergence holds locally uniformly in χ. The smaller singular value tends to zero throughout this window, despite both singular values diverging for fixed β at t→∞.

For any fixed absolute Frobenius radius δ>0 let t_exit be the first exit after t_in from the δ-neighborhood of the deterministic endpoint W_E,∞(εG), or equivalently use J_η as center. Put

    R_δ=(1+√(1+δ²))/2,
    a_δ=√(R_δ²−1), κ_δ=κ_h(a_δ).

Then the exact next-order formula is

    t_exit/β = [2^α/(N−1)] log(1/ε)
                + T(κ_δ)−γ^(-1)log|K_λ| + o(1).         (II)

In particular the prior sequential leading coefficient remains valid in this simultaneous regime; the order-β offset depends on G and on the crossover λ, not merely on determinant sign.

## 2. Two exact scalar equations

The full signed chart is (see the independent A62 proof for derivation)

    s'=N s^k [(1−x)cosφ−q cos²ψ]+β^(-1)B_s,
    b'=d N b^k [(1−x)cosφ+q cos²ψ]+β^(-1)B_b,
    φ'=−A/r (1−x)sinφ,
    ψ'=A cosψ sinψ.

There are no chart singularities at finite time for these inputs: the w=0 and z=0 planes are invariant by transpose and twisted transpose equivariance; full-rank smooth uniqueness prevents hitting them from outside. Both signs remain fixed. On the chart s>b. Let H=b^(-p)−d s^(-p)>0 and Δ(v)=f(v)−g(v)/v. The polynomial ratio g(v)/v extends positively and continuously to v=0. Δ≥0 on [0,1] by pairing coefficients:

    P(v)Δ(v)=Σ_{j=0}^{N−2}(N−2−2j)v^j.

Direct differentiation gives

    (log|K|)' = β^(-1) α(f−g)/(s^α−b^α),              (1)
    H' = −2p d N q cos²ψ
          −p β^(-1) s^(−α)(g/v)H
          +p d β^(-1) s^(-1) Δ.                        (2)

Indeed the energy terms in (1) cancel by (s^α−b^α)A=4rq; the entropy terms contribute α(f−g)/β to the difference of the powered singular values. The entropy terms do not rotate the singular directions. Equation (2) follows by differentiating reciprocal powers. The quotient (f−g)/(1−v) is bounded above and strictly positive on [0,1] with its removable equality value, by polynomial differentiation or paired coefficients. Thus the log K rate is β^(-1)s^(−α) times a positive bounded function. These facts remain uniform arbitrarily close to singular-value equality.

## 3. Inner finite-time blowup and matching constants

In θ=ε^p t write M_ε=W/ε. Its exact equation is

    (M_ε)_θ=A_Mε(I−ε diag M_ε)+λ_ε B(M_ε).

On compact full-rank sets it converges smoothly to (I). The inner chart equations are those above with (1−x) replaced by 1, q cos²ψ terms deleted, and β^(-1) replaced by λ. In particular ψ constant and φ'θ=−A/r sinφ. The inequalities s'θ≥−N s^k and b'θ≥−N b^k exclude hitting zero at finite time (for λ≥0). If s stayed bounded at a finite maximal time, continuation in GL would be possible. If the solution were global, the lower bound s≥(s(0)^(-p)+pNθ)^(-1/p) would give ∫ s^p dθ=∞. Since A/r≥s^p, the half-angle identity forces φ→0, so eventually s'θ≥N s^k/2, contradiction. Therefore the maximal time T is finite. The same half-angle reasoning forces φ→0 as θ→T: if s unbounded, the upper differential bound s'θ≤C s^k for s≥1 gives divergence of ∫s^p dθ along any unbounded sequence. Hence s eventually strictly increases to ∞. In particular for every sufficiently large R there is a first s=R crossing θ_R near T with positive derivative.

In the inner equation, (2) loses the energy term. For d=+1, the Δ term is nonnegative, giving H'≥−C λ s^(−α)H. For d=−1 the original entropy derivative is a negative weighted sum of b^(-p) and s^(-p), giving the same lower bound. On the finite interval [0,T), s is bounded below. Also H'≤Cλ s^(-1) for either sign and H≥0. Hence H bounded above and separated from zero. Its derivative is integrable, so H has a finite positive limit H_λ. Since s→∞, b→H_λ^(-1/p). Equation (1) in inner time has coefficient λ α(f−g)/(s^α−b^α), bounded by Cλ s^(−α), integrable. Thus K→K_λ≠0. For λ=0 both inner quantities are constant, giving the explicit formulas.

## 4. Outer matching at fixed σ

Fix a sufficiently small σ>0, and a large R. At the first s=R crossing of the inner solution, by compact smooth dependence, the actual scaled trajectory has a first s=Rε crossing with θ→θ_R and the scaled H,K there tending to the inner H_R,K_R. This uses a transverse increasing crossing and compactness away from the target level on earlier subintervals.

Choose R so cosφ_R>3/4, then ε sufficiently small. As long as Rε≤s≤σ, cosφ is nondecreasing, since x≤s≤σ<1. The energy drift lower bound (1−x)cosφ−q cos²ψ≥(1−σ)3/4−σ gives

    c s^k≤s'≤C s^k,

with constants uniform for λ_ε bounded and R≥1, since β^(-1)/s≤λ_ε/R. Thus s reaches σ and elapsed scaled time is ≤C R^(-p). The same estimates prove φ→0 at this crossing as ε→0 at fixed R, because ∫ A/r dt≥c log(σ/(Rε)). The sine of ψ retains its sign and |sinψ| is nondecreasing, hence bounded away from zero.

The entropy contribution to log K across this interval is bounded by

    C β^(-1) ∫ s^(−α)dt ≤ C λ_ε/R.

For U=ε^p H, equation (2) is linear with nonpositive coefficient. The additive entropy integral is at most C λ_ε R^(-k), and the additive energy integral at most C ε^p σ^α, by s'≥c s^k, q≤s, k+α=2. Consequently the limsup difference between U at σ and H_R is bounded by C (λ/R+λ/R^k), with C uniform for large R (H_R bounded). Sending R→∞ gives at the fixed σ crossing

    ε^p t_σ→T_λ,
    ε^p H→H_λ, b/ε→b_λ,
    K/ε^α→K_λ.

These are full limits, not selected subsequences. The first equation follows by sandwiching the scaled crossing time between θ_R+o(1) and θ_R+O(R^(-p))+o(1).

## 5. From σ to a uniform post-training layer

The σ-crossing matrices approach the compact rank-one PSD set at norm σ, φ=0, ψ with |sinψ|≥|sinψ_G|>0 and sign η. Every member has two nonzero components in its rank-one factor; by the already verified rank-one energy-flow basin theorem, its energy-only trajectory tends to J_η. Convergence into any small neighborhood of J_η is uniform over this compact set: the rank-one chart is smooth away from its zero angular radii, solutions stay positive in their two factor components, and a small neighborhood of J_η on the rank-one PSD submanifold is stable by contraction of its diagonal residuals. Compactness and finite covering then give a common finite time.

Continuous dependence here does not require differentiability at b=0. On each compact rank-one chart with r,q bounded below, the vector fields in (s,b,φ,ψ) extend continuously to b=0; b'≤C b^k+Cβ^(-1)b since g/v is bounded, and b'/b≥−C b^p on a bounded compact chart. On finite times b remains O(ε), converges to zero, and the remaining coordinates converge by equicontinuity and the unique rank-one ODE, or ordinary Gronwall in those coordinates. A finite chain of compact neighborhoods along the limiting rank-one trajectories justifies the continuation. During this fixed physical interval, log b changes by o(1) and log|K| by o(1), by (1) and the b equation. Thus b/ε→b_λ and K/ε^α→K_λ still.

We now start in a sufficiently small fixed neighborhood of J_η, with small diagonal residual e=diag W−(1,1), and b,K of orders ε,ε^α. The principal diagonal metric block L is uniformly positive definite, including the rank-one limit (the two endpoint summands suffice), and B_e uniformly bounded. Until leaving this neighborhood,

    ||e(t)||≤||e(0)|| e^(−ct)+C/β.

The initial normal error can be chosen arbitrarily small by the preceding finite time. Over c'logβ additional physical time with c' large, this gives e=O(β^(-1)) and ∫||e||dt≤C+O(logβ/β). The b log derivative has absolute bound C b^p ||e||+C/β; a first-exit bootstrap gives b=O(ε) throughout and total log b change o(1). Equation (1) likewise yields o(1) log K change. The smallness of b,K and e and the exact coordinate formulas keep the trajectory in the neighborhood: near J the map (e,b,w) with z of fixed sign is continuous and K is comparable to w. Thus at the end of this layer, the asserted limits hold, and t_in/β→0 since ε^(−p)/β=λ_ε ε^α→0 and logβ/β→0. This argument allows arbitrarily rapid growth of β when λ=0.

## 6. Uniform clock and centered profile

Use slow time τ=t/β and κ=|K|. On a bounded near-hyperbola strip with |w| bounded, b and e small, x near 1, and fixed signs z,w, we have r=√(x²+w²), q=r−db, s=2r−db, |z|/q=√(1−(y/q)^2). Therefore

    κ/κ_h(|w|)=1+O(b^α+||e||)

uniformly even as w→0 (the factor |w| cancels), and the inverse map has uniformly controlled logarithmic derivative on compact κ intervals. Consequently the exact equation (1) becomes

    (logκ)_τ=H_0(κ)+O(b^α+||e||).                     (3)

The b equation is

    (log b)_τ=s^(−α)g(v)/v
         +d N β b^p [(1−x)cosφ+q cos²ψ].              (4)

The diagonal block is uniformly coercive on every bounded near-hyperbola strip: at rank one with both diagonal entries 1, the endpoint summand lower bound is s^(−α)Σ_i e_i²(2+W12²+W21²), positive and uniform on a compact strip. Thus the normal residual after t_in remains O(β^(-1)), by the norm differential inequality and a first-exit bootstrap. The second term of (4) is O(b^p) there, since x−1,y=O(β^(-1)).

At J the rates in (3),(4) are γ=(2−α)2^(−α), γ_b=2^(−α). Choose θ>0 so α(γ_b+θ)/(γ−θ)<1, possible for all N>2. Fix a sufficiently small κ_a>0 and a small b cap so that both rate errors are ≤θ while κ≤κ_a and b below the cap. Until hitting κ_a, the time after t_in is at most [α log(1/ε)+O(1)]/(γ−θ); (4) then gives b≤C ε^ν, ν=1−α(γ_b+θ)/(γ−θ)>0. Hence b cannot hit its cap first. The same normal and coordinate estimates exclude any other exit. After hitting κ_a, every fixed finite κ_end>κ_a is reached in bounded additional slow time, because H_0 is strictly positive on the compact interval and b remains O(ε^ν) by (4). A compact strip with w-cap strictly beyond the corresponding hyperbola point justifies these bounds by first exit; κ<κ_end excludes w-cap escape using the displayed inverse relation. Therefore b=O(ε^ν), e=O(β^(-1)) uniformly from t_in through κ_end. The total slow duration is O(log(1/ε)).

By definition T'(κ)=1/(κ H_0(κ)); the integral defining T converges at zero because H_0(κ)=γ+O(κ²). It diverges to +∞ as κ→∞, since H_0 decreases and T≥γ^(-1)logκ. By (3),

    dT(κ(τ))/dτ=1+O(ε^(αν)+β^(-1)),

whose integrated error tends to zero over the entire interval, using β≥c/ε. At τ_in=o(1),

    T(κ_in)=−(α/γ)log(1/ε)+γ^(-1)log|K_λ|+o(1).

Hence uniformly up to every fixed κ_end,

    T(κ(t))=t/β−(α/γ)log(1/ε)+γ^(-1)log|K_λ|+o(1). (5)

For χ in any fixed compact interval, choose κ_end larger than the largest limiting inverse-clock value. Monotonicity and continuity of T then give uniform convergence of κ and hence W to the asserted rank-one hyperbola window, since e,b→0. This also proves that the shadowing time and the finite-temperature eventual escape time are different scales/limits.

Finally ||W_h(a)−J_η||_F²=2(R−1)²+2a²=4R(R−1), strictly increasing for a>0. The deterministic endpoint tends to J_η by verified 1(b). On the entire strip through any fixed κ_end, W differs uniformly from the hyperbola with coordinate κ by o(1), including at very small κ. Thus strict radius margins at κ_δ±small constants and monotonic κ sandwich the first exit after t_in. Equation (5), followed by shrinking the margins, gives (II). Since α/γ=2^α/(N−1), this is the announced exact correction. No interchange of infinite time and small ε is used.

## 7. Frontier

The proof establishes the original sequential regime's natural simultaneous extension through the critical scaling βε≈1, with a nonlinear crossover coefficient determined by (I). The original 1(c) candidate already covers the separately stated sequential problem; this manuscript should not add another original count. The βε→0 regime requires separate matching because entropy dominates the very small initial scale; a natural scale is then 1/β instead of ε. Independent review requested, particularly of the uniform near-rank-one clock and the outer scaled-H matching.
