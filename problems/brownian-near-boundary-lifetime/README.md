# Brownian lifetime near a boundary at fixed distance

**Status: active; uniform high-dimensional asymptotic and limiting slice profile proved at author level. Finite-dimensional exact optimizer remains unresolved. No verified-original increment.**

## Original problem

Hoskins–Steinerberger [arXiv:1912.08376v3](https://arxiv.org/abs/1912.08376), §1.4, printed pp.5–6, explicitly ask which convex domains of fixed volume maximize the expected lifetime of Brownian motion starting within distance ε of the boundary. With generator Δ, this lifetime equals torsion u (−Δu=1, zero boundary values). Normalize volume one and let M_n(s) be the supremum of u(x)/s over convex Ω and points with d(x,∂Ω)≤s>0. Define M_n(0)=C_n, the [separate zero-distance gradient problem](../subharmonic-hermite-hadamard-volume/README.md).

## Strongest result

[A64 uniform-distance manuscript](im-results/uniform-distance-asymptotics-agent64.md), blob `4a56816197884246da6058dc6b940a25c118e9de`, proves for t₀=1/(4πe), E_s(t)=erf(s/(2√t))/s for s>0 and E₀(t)=1/√(πt), F_s(T)=∫₀ᵀE_s, c_s=2t₀E_s(t₀),

M_n(s)=F_s(t₀)+[t₀E_s(t₀)(log n+log π)+t₀²E_s′(t₀)+c_s∫ A_s log A_s]/n+o(1/n)

uniformly on every compact distance interval [0,S]. For s>0, A_s(z)=√e[exp(−πe(z−s)²)−exp(−πe(z+s)²)]/erf(√(πe)s), z>0; A₀(z)=2πe z exp(−πe z²). This probability density describes limiting horizontal slice volumes of all o(1/n)-near-maximizers (normalized objective), locally uniformly and in L1 after alignment. Actual distances from the boundary tend to the allowed distances. The leading optimal unnormalized lifetime at fixed s is ∫₀ᵗ⁰ erf(s/(2√t)) dt, the mean minimum of t₀ and a one-dimensional half-line exit time.

The explicit convex superlevel of the normalized half-space Green kernel K=G_H(se_n,·)/s (Poisson at zero) of volume one, threshold λ_n(s), realizes exactly U_n(s)−λ_n(s), where U_n is the relaxed integral supremum. Uniformly, nλ_n→c_s and M_n=U_n−c_s/n+o(1/n). Proof uses convex Green superlevels (classical Lewis), horizontal rearrangement, limiting marginal kernels, inverse-gamma heat-cylinder reference, entropy correction, and harmonic boundary-loss estimate. No numerical premise.

## Remaining obligations

Independent mathematical reviews and scoped priority, especially latest van den Berg–Bucur–Nahon arXiv:2610.08408 (only abstract accessible), are pending. The theorem is new claimed asymptotic progress, not an exact fixed-dimensional shape solution. At s=0 it reproduces the separate A64 third-term gradient result, not a second count for the same statement. Next extend to distance parameters growing with n, sharpen finite-n bounds or determine exact optimal shapes.

[Partial catalog](../../results/partial-results.md#entry-brownian-near-boundary-lifetime-agent64).
