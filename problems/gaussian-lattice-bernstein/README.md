# Gaussian lattice Bernstein constants

**Source:** Morten Nielsen, [Failure of isotropic Bernstein inequalities for Gaussian and rational kernels](https://arxiv.org/abs/2612.06542v1), §5.2, Problem 5.3.1(d), December 2026. [Indexed primary p.11](https://arxiv.cnoctave.top/pdf/2612.06542#page=11) explicitly asks whether the constants are finite and how they grow; Cor. 5.2.1 proves divergence only. Direct full PDF unavailable; source scope from indexed primary text. Bounded exact-title/identifier search found no matching quantitative solution as of 2026-12-08; full priority and independent review remain open.

For d≥2, s>0, 0<p<∞, 1/τ=s/d+1/p, X_p=L_p for p>1 and real H_p otherwise, let D_n^(κ) consist of ≤n terms G(2^k x−j/κ), G(x)=exp(−|x|²), k∈Z, j∈Z^d, κ∈N. The source asks about the least C_κ with homogeneous Besov norm ||S||_B≤C_κ n^(s/d)||S||_X (allowing infinity), and also an anisotropic smoothness scale.

## Current strongest results

[Agent18 analytic packet-train proof](im-results/packet-train-lower-agent18.md), author-level, pending independent review:

- **Theorem A:** for all sufficiently large n,κ, the supremum of the normalized ratio is ≥c min(√n,κ)^(s(d−1)/d). In particular C_κ≥c κ^(s(d−1)/d). Only one width, collinear lattice centers and real coefficients are needed; covers all p including H_p. Uniform Fourier packet estimates, moment cancellation and reuse of overlapping atomic supports give the bound.
- **Theorem B:** for p>1 and any one common dyadic width the restricted constant is finite, ≤exp(Cκ²). The proof uses the periodic positive Gaussian Gram symbol, a Schwartz dual, and critical coefficient synthesis. No novelty claim for the standard duality method itself.

Mixed-width finiteness, sharp growth, and the separate anisotropic-scale question remain open. No original-problem count increase. Next seek polynomial fixed-width bounds and analyze cross-scale cancellation.
