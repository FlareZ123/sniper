# Rational-kernel Bernstein tail resonance

**Source:** Morten Nielsen, [Failure of isotropic Bernstein inequalities for Gaussian and rational kernels](https://arxiv.org/abs/2612.06542v1), December 2026, [Theorem 1.2.2 and Problem 5.3.1(b)](https://arxiv.cnoctave.top/pdf/2612.06542#page=11). For real N>1, d≥2, 1<p<∞, s>0, 1/τ=s/d+1/p and Φ_N=(1+|x|²)^(-N), the source proves a lower bound n^(s(d+1)/(2d)) on the critical homogeneous Besov / L_p quotient, even fixed-width centers in short segments, and asks whether the exponent is optimal for unrestricted translates and what power holds with dilations. [Primary p.2](https://arxiv.cnoctave.top/pdf/2612.06542#page=2) includes cancellation even when 2Np≤d; no diameter restriction in the question. Exact indexed source recovered; direct full PDF unavailable; scoped priority search 2026-12-08 found no matching resolution, independent/full-text priority remains pending.

## Complete negative candidate at the critical tail exponents

[A18 counterexample manuscript](im-results/critical-tail-counterexample-agent18.md): for any integer K≥0 with 2N+K<d and p=d/(2N+K)>1, use exactly K+2 real fixed-width translates at integer centers 0,e_1,...,Ke_1,Le_1, with divided-difference weights. Their discrete moments vanish through K; the near cluster has an order-K Riesz tail across all radii between O(1) and εL. The L_p norm is ≍(log L)^(1/p), source Besov norm ≍(log L)^(1/τ), and their ratio ≍(log L)^(s/d)→∞ with fixed n. Thus the supremum is infinite for all n≥K+2 in both fixed-width and full dictionaries at these p; no polynomial n-only bound can hold in the universal source range. K+2 is the minimum nonzero fixed-width L_p atom count at these parameters (Vandermonde and nonvanishing Riesz tail). In particular d=5,N=2,p=5/4,n=2 is an explicit example.

This is a distinct p>1 source question (b) from [Gaussian Hardy resonance](../gaussian-lattice-bernstein/README.md), though the discrete divided-difference weights are shared. Both exact norm estimates and Besov membership proved; two independent reviews, external priority and Director count decision pending. No verified increment. [Candidate catalog](../../results/candidate-solutions.md#entry-rational-bernstein-tail-agent18).

## Remaining

Parameterwise order outside p=d/(2N+K)>1, particularly 2Np>d, is open. No claim about the source's short-segment lower theorem or bounded-center-diameter variants.
