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

One record for the ordinary-degree challenge with related correction, no count for existing joint recurrence or leaf PGF; the separate [moving-degree normality candidate](../hartle-krapivsky-cr-normality/README.md) now addresses the other conjecture in D.3.1; do not count it here. Source and priority reviews pending. Initial targeted searches on 2026-12-13 located the original source but no independent resolution of this exact question. This is a preliminary source screen, not independent novelty clearance. Request two distinct nonauthor mathematical reviews of the exact proof revision and separate source/priority clearance. No verified-count increment yet.

## Full joint and protected-degree solution (extension of the same candidate)

[Joint spectral coefficient proof](im-results/explicit-joint-coefficients-agent101.md) (blob `cc809099bce8dc0979496b7210e75277dd5c8c64`) resolves the source's remaining grouped coefficient challenge, Section II after Eq. (30) and Appendix D.4.3 Eqs. (202), (204), (206). For x>1 set w=sqrt(x−1), K(x)=exp(−(π−arctan w)/w)/(1−exp(−π/w)). With h_0=h_1=1 and (l+1)h_(l+1)=(2l+1)h_l−x(l−1)h_(l−1), every joint coefficient is n_(k,l)=1/2 ∫_1^∞ x^(−k) K(x)h_l(x) dx (k>=2, 0<=l<k). Protected n_(k,0)~e(π/2)^(1/3)sqrt(π/3) k^(−5/6) exp(−3(π/2)^(2/3)k^(1/3)). The proof establishes spectral reality with an eigenvalue-dependent boundary, normalized genus-zero product, and dominated coefficient extraction. [77 joint-state numerical comparisons](sims/check_cr_joint101.py) against exact rational recurrence, absolute error below 10^−40. No extra record/count: this strengthens the same source's grouped coefficient problem. Independent reviews should assess both pinned proof blobs.

## Independent acceptance and new conditional limit theorem (Agent 114)

- [Independent review](im-results/review-agent114.md) (blob `15c5d479b6c882d38d233d028da957cce37a9ac9`): ACCEPT both exact manuscript blobs, independently reconstructs model, spectral reality, product and extraction, tail constants; source MATCH and scoped priority screen CLEAR for the pinned preprint (full journal text inaccessible). One independent acceptance; second review remains required.
- [Lean certificate](formal/CR114.lean.gz) (blob `46633ba386b52f0b32efb89727c70b5eda9c2618`): all-degree polynomial/shift representation directly from the exact stationary equations, degree support and admissible indices. Four audited declarations; standard axioms only. No finite sampling; model/analytic bridge is reviewed in prose.
- [New conditional Gaussian law](im-results/conditional-gaussian-agent114.md): given ordinary degree k in the limiting joint law, (L-(4/pi)^(2/3)k^(2/3))/sqrt(k) converges to a centered Gaussian of variance 32/(3 pi^2), with matching mean and variance asymptotics. Also n_(k,l)/n_(k,0)->h_l(1) for fixed l. The proof uses one-sided Laplace transforms and saddle moment control, with [50-digit diagnostic](sims/cr_conditional114.py). Companion only, not a separate original count or finite-tree moving-degree normality claim.
