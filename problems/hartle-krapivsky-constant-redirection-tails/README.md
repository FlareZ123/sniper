# Hartle–Krapivsky constant-redirection degree law

**Status:** Complete candidate, independent mathematical reviews and source/literature clearance pending.

## Source and target

Hartle & Krapivsky, [Leaves of preferential attachment trees (arXiv:2602.01021v1)](https://arxiv.org/abs/2602.01021v1), Appendix D.3.1 following Eq. (180), and Eq. (186).

Solves the stated ordinary-degree marginal challenge by an explicit convergent one-dimensional integral and exact leading asymptotic; corrects the conjectured leaf-degree polynomial exponent from −1 to −3/4.

## Result

CR degree fractions satisfy n_1=1/2 and for k>=2, n_k=1/2 times the integral of x^(−k) exp(−(π/2−arctan sqrt(x−1))/sqrt(x−1))/(1−exp(−π/sqrt(x−1))) over x>=1. In particular n_k~e(π/4)^(1/3)sqrt(π/3) k^(−5/6) exp(−3(π/4)^(2/3)k^(1/3)). True m_l~sqrt(π)e^(1/2) l^(−3/4) exp(−2sqrt(l))/2, contradicting the source's Eq. (186) l^(−1) prefactor. Fixed joint limits are proved almost surely, then branching birth-count spectral decomposition yields the exact integral.

- [Full analytic proof](im-results/exact-marginals-agent101.md) (exact Git blob `c8ddaa613945c3af9b134174636214f8da5dfb97`).
- [Reproduction diagnostics](sims/check_critical101.py) (Git blob `7e24536cb4d93d8764b929abae0b824ac2242cbf`). Exact rational degree recurrence k=2..12 agrees with independent 50-digit quadrature within 10^−35. Scaled quadrature supports both tail constants. Analytic proof; no full Lean formalization.
- [Result record](../../results/records/hartle-krapivsky-constant-redirection-tails.md).

## Scope and next steps

One record for the ordinary-degree challenge with related correction, no count for existing joint recurrence or leaf PGF; moving-degree self-averaging is not solved here. Source and priority reviews pending. Initial targeted searches on 2026-12-13 located the original source but no independent resolution of this exact question. This is a preliminary source screen, not independent novelty clearance. Request two distinct nonauthor mathematical reviews of the exact proof revision and separate source/priority clearance. No verified-count increment yet.
