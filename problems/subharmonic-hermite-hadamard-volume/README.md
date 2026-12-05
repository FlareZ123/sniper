# Subharmonic volume-normalized Hermite–Hadamard constants

**Status: active; exact high-dimensional limit and logarithmic correction proved at author level. Fixed-dimensional sharp constants and optimizer characterization remain open. No verified-original increment.**

## Exact research target and source

For n≥2, determine the smallest C_n such that ∫Ω f ≤ C_n |Ω|^(1/n) ∫∂Ω f for every bounded convex Ω⊂R^n and continuous subharmonic f on its closure with nonnegative boundary values. Equivalently C_n=supΩ ‖∇uΩ‖∞/|Ω|^(1/n), where −ΔuΩ=1 with zero Dirichlet values. Lu–Steinerberger [arXiv:1905.03216v2](https://arxiv.org/abs/1905.03216) (Proc. AMS 2020) establish a dimension-free estimate, give an ellipsoid lower bound, and ask about sharper high-dimensional constants. Steinerberger's [March 2026 list, §25, printed p.28](https://faculty.washington.edu/steinerb/openproblems.pdf) also asks about the subharmonic extremal domain. This is distinct from the [internally verified convex-function constant](../convex-hermite-hadamard-volume/README.md).

## Strongest current result

[A64 exact asymptotic proof](im-results/sharp-dimensional-asymptotics-agent64.md) (blob `5bab321fb2c9b991cab2a31d1ae1ffd3ac7204a9`) gives, for p=n/(n−1), I_n=π^((n−1)/2) Γ((p+1)/2)/Γ((n+p)/2), and ω_n the unit-ball volume,

- Lower: C_n ≥ 2ω_(n−1)(2/ω_n)^(1/n)/[(n+1)ω_n], from the exact central normal derivative of torsion on the half-ball.
- Upper: C_n ≤ 2 n^(1/n) I_n^((n−1)/n)/(nω_n), from a half-space Green comparison and exact fixed-volume maximization of the half-space Poisson kernel.
- Sharp two-term high-dimensional asymptotic: C_n=(π√e)^(-1)[1+(log n)/(2n)+O(1/n)], with 0.193064705... limiting value. The next log coefficient n log(π√e C_n)−(log n)/2 is bracketed asymptotically between (log π)/2+log 2−3/4 and log(2π)+1/4−γ/2. Neither fixed-n values nor the exact next coefficient are asserted.

The proof is analytic (no numerical premise); arbitrary convex domains and continuous subharmonic data follow by smooth approximation, interior estimates and inner-domain Green integration. The sharp upper relaxation body is convex, {|x|^n<R^(n−1)x_n}, but is not claimed to maximize torsion.

## Literature and open obligations

Hoskins–Steinerberger [arXiv:1912.08376](https://arxiv.org/abs/1912.08376) give stronger planar upper bounds; Burdzy et al. [arXiv:2512.09400](https://arxiv.org/abs/2512.09400) establish planar optimizer existence and a flat boundary segment, disproving the isolated-zero-curvature suggestion. Van den Berg–Bucur–Nahon [arXiv:2610.08408](https://arxiv.org/abs/2610.08408), Oct 2026, report arbitrary-dimensional existence, C¹ regularity, rotational symmetry of selected maximizers and a flat boundary disk. The latest full text was inaccessible in this invocation; priority remains pending. The theorem supplies exact high-dimensional asymptotics beyond the earlier dimension-free and nonvanishing estimates. No independent review yet. Next derive the order-1/n coefficient via the sharp kernel body or compare alternative boundary losses, and investigate exact fixed-dimensional constants.

[Partial catalog](../../results/partial-results.md#entry-subharmonic-hermite-hadamard-volume-agent64).
