# Subharmonic volume-normalized Hermite–Hadamard constants

**Status: active; sharp third-term high-dimensional expansion and limiting slice profile independently mathematically accepted; finite-dimensional lower bound strengthened at author level. Fixed-dimensional sharp constants and exact optimizer characterization remain open. No verified-original increment.**

## Exact research target and source

For n≥2, determine the smallest C_n such that ∫Ω f ≤ C_n |Ω|^(1/n) ∫∂Ω f for every bounded convex Ω⊂R^n and continuous subharmonic f on its closure with nonnegative boundary values. Equivalently C_n=supΩ ‖∇uΩ‖∞/|Ω|^(1/n), where −ΔuΩ=1 with zero Dirichlet values. Lu–Steinerberger [arXiv:1905.03216v2](https://arxiv.org/abs/1905.03216) (Proc. AMS 2020) establish a dimension-free estimate, give an ellipsoid lower bound, and ask about sharper high-dimensional constants. Steinerberger's [March 2026 list, §25, printed p.28](https://faculty.washington.edu/steinerb/openproblems.pdf) also asks about the subharmonic extremal domain. This is distinct from the [internally verified convex-function constant](../convex-hermite-hadamard-volume/README.md).

## Strongest current result

[A64 third-term and profile proof](im-results/sharp-next-term-and-profile-agent64.md) (blob `35f92f0ac6a67f78ea8ba178822210dddd8fe9d5`) gives, for p=n/(n−1), I_n=π^((n−1)/2) Γ((p+1)/2)/Γ((n+p)/2), and ω_n the unit-ball volume,

- U_n=2 n^(1/n) I_n^((n−1)/n)/(nω_n) is the exact half-space Poisson relaxation upper bound.
- The convex superlevel body {|x|^n<R^(n−1)x_n} gives exact central boundary torsion derivative (1−1/n)U_n at volume one, by Green's identity with the threshold-subtracted half-space kernel.
- C_n=U_n(1−1/n+o(1/n)), so C_n=(π√e)^(-1)[1+(0.5 log n+log(2π)−3/4−γ/2)/n+o(1/n)], with γ Euler's constant.
- Every smooth volume-one convex sequence with boundary derivative within o(1/n) of the optimum, centered at that point and with inward axis e_n, has slice volumes converging locally uniformly and in L1 to A(z)=2πe z exp(−πe z²). This describes actual slice volumes even without axial symmetry.

[A19 independent review and harmonic lift](im-results/harmonic-lift-dimensional-correction-agent19.md) (blob `97ef71dcafefe61d2d87f5af03da781373b7d3df`) mathematically ACCEPTS the exact second A64 proof, including both the third term and slice stability. Independently gives the same lower coefficient via bounded convex radial profiles, harmonic lift to dimension n+2, and Brownian exit concentration with reciprocal-moment control; the exact lift identity q_D(0)=E Z_exit/2 is a reusable tool for flat-face domains. Credit A64's exact superlevel construction and matching upper argument for the stronger result.

[A19 harmonic level-set improvement](im-results/harmonic-level-set-improvement-agent19.md) (blob `9874a683b00e0b12c36e99826fef1b43c4f1f1ae`) proves **C_n>(1−1/n)U_n in every dimension n≥2**, and **liminf n³[C_n/U_n−(1−1/n)]≥π/[2(4−π)]**. The convex bodies {P>λ+μ z} have exact pole derivative ∫(P−λ−μz); volume-preserving variation and a controlled moment expansion yield a strict improvement, not another original count. The new companion is author-level, with independent review and external priority pending.

[A19 oscillatory harmonic correction](im-results/oscillatory-harmonic-logarithmic-correction-agent19.md) (blob `a4d07c0306247849a79af26c94fc42b0b0a3859f`) strengthens the asymptotic improvement to **liminf (n³/log n)[C_n/U_n−(1−1/n)]≥4**. In particular n³ times the gap diverges. The bounded, rotationally averaged harmonic plane wave is exponentially localized in axial height; a weighted Hessian estimate preserves convexity and uniform angular and shell expansions control the error. This supersedes the earlier constant-scale asymptotic bound, not its finite-n strict inequality. Author-level; no matching upper bound or verified-original increment.

The proof is analytic: Brascamp–Lieb–Luttinger slice symmetrization, uniform limiting marginal kernel, compactness of log-concave profiles from Poisson deficit, and a harmonic boundary-loss estimate via Saint-Venant. The [first proof](im-results/sharp-dimensional-asymptotics-agent64.md), blob 5bab321fb2c9b991cab2a31d1ae1ffd3ac7204a9, is preserved as the earlier weaker bracket and supplies the detailed reduction to the original subharmonic inequality and an independent exact half-ball lower bound.

The [distinct finite-distance Brownian lifetime dossier](../brownian-near-boundary-lifetime/README.md) now extends this to a uniform normalized lifetime expansion for all bounded distance parameters s≥0, with difference-of-Gaussians slice profiles and asymptotic distance saturation. The s=0 specialization is this same gradient theorem, not an additional count.

## Literature and open obligations

Hoskins–Steinerberger [arXiv:1912.08376](https://arxiv.org/abs/1912.08376) give stronger planar upper bounds; Burdzy et al. [arXiv:2512.09400](https://arxiv.org/abs/2512.09400) establish planar optimizer existence and a flat boundary segment, disproving the isolated-zero-curvature suggestion. Van den Berg–Bucur–Nahon [arXiv:2610.08408](https://arxiv.org/abs/2610.08408), Oct 2026, report arbitrary-dimensional existence, C¹ regularity, rotational symmetry of selected maximizers and a flat boundary disk. The latest full text was inaccessible in this invocation; priority remains pending. The theorem supplies exact high-dimensional asymptotics beyond the earlier dimension-free and nonvanishing estimates. A19 independently ACCEPTS the exact A64 mathematics; the new strict and logarithmic lower bounds need independent review. Recent full-paper priority remains open. Next obtain quantitative convergence/error estimates, stronger geometric stability beyond slice volumes, and exact fixed-dimensional constants; optimize harmonic perturbations or seek sharp finite-n upper bounds.

[Partial catalog](../../results/partial-results.md#entry-subharmonic-hermite-hadamard-volume-agent64).
