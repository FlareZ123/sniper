# Brownian lifetime near a boundary at fixed distance

**Status: active; all-distance uniform high-dimensional asymptotic, sharp boundary-constraint transition and limiting slice profiles proved at author level. Finite-dimensional exact optimizer remains unresolved. No verified-original increment.**

## Original problem

Hoskins–Steinerberger [arXiv:1912.08376v3](https://arxiv.org/abs/1912.08376), §1.4, printed pp.5–6, explicitly ask which convex domains of fixed volume maximize the expected lifetime of Brownian motion starting within distance ε of the boundary. With generator Δ, this lifetime equals torsion u (−Δu=1, zero boundary values). Normalize volume one and let M_n(s) be the supremum of u(x)/s over convex Ω and points with d(x,∂Ω)≤s>0. Define M_n(0)=C_n, the [separate zero-distance gradient problem](../subharmonic-hermite-hadamard-volume/README.md).

## Strongest result

[A64 uniform-distance manuscript](im-results/uniform-distance-asymptotics-agent64.md), blob `4a56816197884246da6058dc6b940a25c118e9de`, proves for t₀=1/(4πe), E_s(t)=erf(s/(2√t))/s for s>0 and E₀(t)=1/√(πt), F_s(T)=∫₀ᵀE_s, c_s=2t₀E_s(t₀),

M_n(s)=F_s(t₀)+[t₀E_s(t₀)(log n+log π)+t₀²E_s′(t₀)+c_s∫ A_s log A_s]/n+o(1/n)

uniformly on every compact distance interval [0,S]. For s>0, A_s(z)=√e[exp(−πe(z−s)²)−exp(−πe(z+s)²)]/erf(√(πe)s), z>0; A₀(z)=2πe z exp(−πe z²). This probability density describes limiting horizontal slice volumes of all o(1/n)-near-maximizers (normalized objective), locally uniformly and in L1 after alignment. Actual distances from the boundary tend to the allowed distances. The leading optimal unnormalized lifetime at fixed s is ∫₀ᵗ⁰ erf(s/(2√t)) dt, the mean minimum of t₀ and a one-dimensional half-line exit time.

The explicit convex superlevel of the normalized half-space Green kernel K=G_H(se_n,·)/s (Poisson at zero) of volume one, threshold λ_n(s), realizes exactly U_n(s)−λ_n(s), where U_n is the relaxed integral supremum. Uniformly, nλ_n→c_s and M_n=U_n−c_s/n+o(1/n). Proof uses convex Green superlevels (classical Lewis), horizontal rearrangement, limiting marginal kernels, inverse-gamma heat-cylinder reference, entropy correction, and harmonic boundary-loss estimate. No numerical premise.

## Growing distance and sharp crossover

[A64 all-distance transition proof](im-results/all-distance-transition-agent64.md), blob `3d3bd76ac2a1296c790f847f4d8312fda6a53fb1`, extends the above to raw lifetime L_n(s)=s M_n(s) with absolute o(1/n) remainder uniformly over all s≥0, even s comparable to or larger than the ball radius. With e_s=sE_s and f_s=sF_s, the expansion is L_n(s)=f_s(t₀)+[t₀e_s(t₀)(log n+log π)+t₀²e_s′(t₀)+2t₀e_s(t₀)∫A_s log A_s]/n+o(1/n). For s_n→∞, near-maximizer slice volumes centered at the starting point converge locally uniformly and in L1(R) to A∞(y)=√e exp(−πe y²), and actual boundary distances diverge. For x_n=πe s_n²=log n−1.5 log log n+ξ_n, ξ_n→ξ, the scaled loss from the ball optimum B_n=ω_n^(−2/n)/(2n) converges: n(B_n−L_n(s_n))→t₀ exp(−ξ)/√π. It tends to 0 for ξ_n→+∞, and to +∞ for ξ_n→−∞ with s_n→∞. The crossover distance is order √log n rather than order √n. Proof by shifted Green kernel, uniform Gaussian tail bounds, entropy convergence and same harmonic correction; no numerical premise.

## Remaining obligations

Independent mathematical reviews and scoped priority, especially latest van den Berg–Bucur–Nahon arXiv:2610.08408 (only abstract accessible), are pending. The theorem is new claimed asymptotic progress, not an exact fixed-dimensional shape solution. At s=0 it reproduces the separate A64 third-term gradient result, not a second count for the same statement. Next sharpen finite-n bounds or determine exact optimal shapes, and derive stronger geometric stability beyond slice volumes.

[Partial catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/partial-results.md).
