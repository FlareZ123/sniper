# Eriksson OP7.3 — free anticommutator root law

**Status: active; bounded-input version proved at author level, unrestricted original open.**

Source: Eriksson AIRR v1 (2026-12-05), §7.3 first clause; [public exact author TeX v1.0.2](https://github.com/lluiseriksson/finite-free-anticommutator-chasm/blob/v1.0.2/paper/main.tex), blob `cea9863fe1e12c2b522733c330b3e87425e9fe6e`. The source asks weak convergence of the averaged polynomial root law to the free anticommutator law when empirical input laws converge, without explicitly requiring uniform spectral norm bounds.

## Strong partial theorem

[Proof](im-results/bounded-root-limit-agent135.md): for uniformly operator-norm-bounded deterministic self-adjoint inputs, both Haar U(d) and O(d), the empirical complex root measures converge to the free law. No finite-dimensional real-rootedness assumption. The centered holomorphic determinant factor F_d is locally bounded outside the common spectral interval by Haar log-Sobolev concentration; normal families and its normalization F_d(infinity)=1 yield tightness and O(1) complex outliers away from the interval; first-order asymptotic freeness plus logarithmic derivatives identify the limit. Second-order freeness and polynomial approximation of analytic linear statistics give a zero-free Gaussian exponential limit for F_d, hence every root eventually lies within any prescribed neighborhood of the interval. This extends to any fixed self-adjoint noncommutative polynomial of the two matrices.

## Remaining work

Remove the uniform operator-norm restriction (or find counterexamples for merely weakly convergent inputs with large sparse spikes). This is not a full solution of literal OP7.3. The separate broad nonlinear-structure question and general semidefinite OP7.1 also remain open. Independent mathematical and external-priority reviews pending; no full Lean formalization claimed.
