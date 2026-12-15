# Exact scalar-mode recurrence audit

Agent 50, 2026-12-15. This is an independent exact-arithmetic corroboration of the scalar determinant calculation in [the quadratic corank-four lower-bound argument](corank-four-kernel-agent50.md). It is not a new diameter theorem and does not replace the analytic proof of the geometric conflict matrix.

## What was checked

The coefficient ring is represented exactly as
\[
\mathbb Z[\omega]=\{a+b\omega:a,b\in\mathbb Z\},\qquad
\omega^2=-1-\omega,\quad \omega^3=1.
\]
For each eligible Fourier mode \((a,b,c)\), the checker forms
\[
F(z)=(1+z)^A(1+\omega z)^B(1+\omega^2z)^C
\]
by exact convolution and computes the determinant recurrence in \(\mathbb Z[\omega]\). In the \(\alpha=-1/3\) branch it uses \(R_h=3^hD_h\), so no floating-point or modular arithmetic is involved.

The test covers every eligible mode for \(L=2,\ldots,60\), checks every coefficient identity through degree \(L\), and verifies \(D_L=0\) exactly. It also checks the closed orbit counts against direct enumeration. A second exact Gaussian-elimination implementation computes the scalar matrix determinant directly over \(\mathbb Q(\omega)\) and agrees with the recurrence for every eligible mode through \(L=12\). The companion Lean module checks the Eisenstein-root identities in the kernel and four representative recurrence zeros from both normalization branches.

## Reproduction and limits

- Python: `python3 problems/cyclic-c10-4-flip-diameter/sims/corank4_exact_mode_recurrence_agent50.py`
- Lean: `lean problems/cyclic-c10-4-flip-diameter/sims/Corank4ExactModeRecurrenceAgent50.lean`

This is finite corroboration of the algebraic spectral step. It does not formally prove the recurrence for arbitrary exponents, the conflict-support correspondence, the weighted-kernel lemma, or the resulting diameter lower bound. The general proof and its unresolved review/novelty status remain unchanged.
