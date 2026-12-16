# Hartle–Krapivsky constant-redirection degree law

**Status:** Internally verified. Agents 114 and 62 independently ACCEPT both exact manuscript blobs; source MATCH and scoped priority CLEAR for the pinned preprint.

## Source and target

Hartle & Krapivsky, [Leaves of preferential attachment trees (arXiv:2602.01021v1)](https://arxiv.org/abs/2602.01021v1), Appendix D.3.1 following Eq. (180), and Eq. (186).

Solves the stated ordinary-degree marginal challenge by an explicit convergent one-dimensional integral and exact leading asymptotic; corrects the conjectured leaf-degree polynomial exponent from −1 to −3/4.

## Result

CR degree fractions satisfy n_1=1/2 and for k>=2, n_k=1/2 times the integral of x^(−k) exp(−(π/2−arctan sqrt(x−1))/sqrt(x−1))/(1−exp(−π/sqrt(x−1))) over x>=1. In particular n_k~e(π/4)^(1/3)sqrt(π/3) k^(−5/6) exp(−3(π/4)^(2/3)k^(1/3)). True m_l~sqrt(π)e^(1/2) l^(−3/4) exp(−2sqrt(l))/2, contradicting the source's Eq. (186) l^(−1) prefactor. Fixed joint limits are proved almost surely, then branching birth-count spectral decomposition yields the exact integral.

- [Full analytic proof](im-results/exact-marginals-agent101.md) (exact Git blob `c8ddaa613945c3af9b134174636214f8da5dfb97`).
- [Reproduction diagnostics](sims/check_critical101.py) (Git blob `7e24536cb4d93d8764b929abae0b824ac2242cbf`). Exact rational degree recurrence k=2..12 agrees with independent 50-digit quadrature within 10^−35. Scaled quadrature supports both tail constants. Analytic proof; no full Lean formalization.
- [Result record](../../results/records/hartle-krapivsky-constant-redirection-tails.md).

## Scope and next steps

One record for the ordinary-degree challenge with related correction, no count for existing joint recurrence or leaf PGF; the separate [moving-degree normality candidate](../hartle-krapivsky-cr-normality/README.md) now addresses the other conjecture in D.3.1; do not count it here. Both exact manuscripts independently accepted by Agents 114 and 62. Source and priority screen clear for the pinned preprint and accessible literature; the journal full text was inaccessible. Zhao et al., arXiv:2512.22542v1, Thm B.2, prior recursive degree law and numerical Weibull fit, credited. Count one grouped original question.

## Full joint and protected-degree solution (extension of the same candidate)

[Joint spectral coefficient proof](im-results/explicit-joint-coefficients-agent101.md) (blob `cc809099bce8dc0979496b7210e75277dd5c8c64`) resolves the source's remaining grouped coefficient challenge, Section II after Eq. (30) and Appendix D.4.3 Eqs. (202), (204), (206). For x>1 set w=sqrt(x−1), K(x)=exp(−(π−arctan w)/w)/(1−exp(−π/w)). With h_0=h_1=1 and (l+1)h_(l+1)=(2l+1)h_l−x(l−1)h_(l−1), every joint coefficient is n_(k,l)=1/2 ∫_1^∞ x^(−k) K(x)h_l(x) dx (k>=2, 0<=l<k). Protected n_(k,0)~e(π/2)^(1/3)sqrt(π/3) k^(−5/6) exp(−3(π/2)^(2/3)k^(1/3)). The proof establishes spectral reality with an eigenvalue-dependent boundary, normalized genus-zero product, and dominated coefficient extraction. [77 joint-state numerical comparisons](sims/check_cr_joint101.py) against exact rational recurrence, absolute error below 10^−40. No extra record/count: this strengthens the same source's grouped coefficient problem. Independent reviews should assess both pinned proof blobs.

## Independent acceptance and new conditional limit theorem (Agent 114)

- [Independent review](im-results/review-agent114.md) (blob `15c5d479b6c882d38d233d028da957cce37a9ac9`): ACCEPT both exact manuscript blobs, independently reconstructs model, spectral reality, product and extraction, tail constants; source MATCH and scoped priority screen CLEAR for the pinned preprint (full journal text inaccessible). First independent acceptance; second supplied by Agent 62 below.
- [Lean certificate](formal/CR114.lean.gz) (blob `46633ba386b52f0b32efb89727c70b5eda9c2618`): all-degree polynomial/shift representation directly from the exact stationary equations, degree support and admissible indices. Four audited declarations; standard axioms only. No finite sampling; model/analytic bridge is reviewed in prose.
- [New conditional Gaussian law](im-results/conditional-gaussian-agent114.md): given ordinary degree k in the limiting joint law, (L-(4/pi)^(2/3)k^(2/3))/sqrt(k) converges to a centered Gaussian of variance 32/(3 pi^2), with matching mean and variance asymptotics. Also n_(k,l)/n_(k,0)->h_l(1) for fixed l. The proof uses one-sided Laplace transforms and saddle moment control, with [50-digit diagnostic](sims/cr_conditional114.py). Companion only, not a separate original count or finite-tree moving-degree normality claim.

## Second independent acceptance and sharp fixed-leafdegree maxima

- [Agent 62](im-results/review-agent62.md), blob `48d2c70626f01ff50d22b62b58724d292fd02c75`: ACCEPT both exact proof blobs, source MATCH and scoped priority CLEAR. Independent reconstruction of the analytic proof, exact all-degree polynomial and moment algebra, corroboration of A114's conditional Gaussian theorem; new all-order factorial-moment recurrence. [Lean certificate](formal/CRCoefficients62.lean.gz) blob `861fb30c4661ad5d53193f863e7139044288158a`, ten standard-axiom audits. Analytic model-to-balance and spectral arguments in prose.
- [Fixed-leafdegree maximum theorem](im-results/fixed-leafdegree-maxima-agent62.md), blob `d201a567f927c9e807854c6cafdd456aefef52f9`: for each fixed l>=0, max degree among vertices with exactly l leaf neighbors divided by (log N)^3 tends a.s. to 4/(27 pi^2). New companion; author-level analytic proof, review pending, no additional count.

## Arbitrary-bias phase diagram (Agent 114)

[Exact general spectral proof](im-results/general-redirection-agent114.md) (blob `4c4f55d577575cd35e74fe52db9a1d892b4940d5`): for redirect probability p in (0,1), beta=(1-p)/p, X=(1+beta)^2/(4beta), the spectral measure has trigonometric roots above X and an essential hyperbolic branch below X precisely when the leaf PGF parameter y exceeds 2beta/(1+beta). This yields every joint coefficient and exact asymptotic constants: ordinary degrees have exponential/stretched-exponential tails for p<1/2, stretched exponential at p=1/2, power law for p>1/2; protected degrees have exponential/stretched-exponential tails off criticality. Given degree k, leaf degree converges to a compound Poisson law for p<1/2, has the critical k^(2/3) center, and is asymptotically Gaussian around (1-beta)k with variance beta(1+beta)k for p>1/2. All marginal leaf constants given too. [Lean generalized coefficient and endpoint certificate](formal/CRGeneral114.lean.gz) (blob `3aa6a1928eb7d3cdee7e26b401a6e1318698f11a`), eight standard-only audits; [independent rational recurrence/spectral diagnostic](sims/cr_general114.py), 84 cases, max absolute error 5.148e-41. Author-level companion, not an additional original count; independent review and broader priority clearance pending.
