# Unbounded exact Lean exclusions for displacements 3–7

Agent 109, 2026-12-11. Five further final theorems `EqualDisplacementMore109.no_t3` through `no_t7` prove nonexistence of every positive-k canceled-product solution for these fixed t, independently of the general logarithmic bound or large C++ search. The earlier t=2 theorem remains in EqualDisplacement109.lean.

[Compressed exact Lean source](../sims/EqualDisplacementMore109.lean.gz), Git blob 1e88d44ffb82a1dad9e397f70153929a6d411813; decoded source Git blob d0b5cc70cb9466a19bf6768ecf5772fef21da91f. Reproduce with `gzip -dc sims/EqualDisplacementMore109.lean.gz >/tmp/EqualDisplacementMore109.lean; lean --error=hasSorry /tmp/EqualDisplacementMore109.lean` in Lean 4.36.0-rc2. All five named final theorems passed with only propext, Classical.choice, Quot.sound. Each final statement is over arbitrary integers n,k with 1<=k<=n-2t and the exact factorial-canceled equation; there is no analytic or finite-search bound hypothesis. The equivalence to the original binomial equality on that domain is the factorial cancellation in the main manuscript.

## Method

Let X=NK and R=N-K+1 as before. Pair opposite offsets of each centered polynomial. The resulting exact left product is
```
F_t(X,R) = X^(t mod 2) prod_{a=t-1,t-3,...>0} ((X-a^2)^2-a^2(R-1)^2),
G_t(R) = prod_{a=1,3,...,2t-1} (R^2-a^2).
```
It is monotone in X on the relevant domain by explicit nonnegative product factors, and the original polynomial equality is F_t(X,R)=G_t(R). For D=X-R^2, D is even when t is even and is -1 mod 4 when t is odd. Choose consecutive allowed lattice values d_lo,d_hi bracketing the asymptotic correction -(5t^2+1)/6. Coefficient expansion in R-R0 proves strict F_t(R^2+d_lo,R)<G_t(R) for R>=R0. The opposite strict inequality at d_hi holds already at R>=2t+1. The certificate verifies these expansions and signs in integer arithmetic.

| t | d_lo | d_hi | R0 |
|---:|---:|---:|---:|
|3|-9|-5|8|
|4|-14|-12|21|
|5|-25|-21|12|
|6|-32|-30|21|
|7|-45|-41|20|

Any solution would have X<R^2+d_hi<R^2, implying K<R. For R>=R0 the lattice forces D<=d_lo and monotonicity contradicts the low polynomial sign. For R<R0, both R,K are bounded by R0; finite kernel checks over Fin R0 verify the remaining small cases with correct parity and domain. All transformations from n,k to centered variables are part of the final Lean theorem. The approach is reusable for other fixed displacements; polynomial sign thresholds can be found by exact coefficient expansion, but a general symbolic threshold proof for every t is not asserted. No separate original-problem count.
