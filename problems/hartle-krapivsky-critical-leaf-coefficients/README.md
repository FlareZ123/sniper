# Hartle–Krapivsky critical leaf-PA exact coefficients

**Status:** Complete candidate, two distinct nonauthor mathematical ACCEPTs; final source/priority gate HOLD (journal full text unavailable).

## Source and target

Hartle & Krapivsky, [Statistics of leaves in growing random trees (arXiv:2511.04085v1)](https://arxiv.org/abs/2511.04085v1), §IV.1 Eq. (59), (61), and WKB asymptotic.

Determines every conjectural critical leaf-degree polynomial W_l, proves positivity and the missing leading constant, and additionally derives the critical ordinary-degree local asymptotic.

## Result

With g=(1+sqrt(5))/2, m_l=g∫_0^∞e^(−gt)t^l/(1+t)^(l+1)dt. The W_l formula is an explicit double finite sum; W_0=0, W_l has positive coefficients, constant H_l and leading 1/l!. Exact leaf tail is sqrt(π)g^(3/4)e^(g/2) l^(−1/4)exp(−2sqrt(gl)). Ordinary-degree tail is 2ge^g sqrt(π/3) k^(−1/2) exp(−(3/2)(π²g²/2)^(1/3)k^(1/3)). The proof obtains this from a spectral factorization of the birth-count PGF and a saddle-point argument.

- [Full analytic proof](im-results/critical-coefficients-agent101.md) (exact Git blob `8be0043c0d1a1a6b47c6fb31f26952ac3f4d4f52`).
- [Reproduction diagnostics](sims/check_critical101.py) (Git blob `7e24536cb4d93d8764b929abae0b824ac2242cbf`). 1,176 rational coefficient comparisons through l=48; scaled 50-digit quadrature and direct joint recurrence support the exact constants. Analytic proof; Agent 114's independent universal coefficient formalization below.
- [Result record](../../results/records/hartle-krapivsky-critical-leaf-coefficients.md).

## Scope and next steps

The exact coefficient question is the record's original target; critical ordinary-degree asymptotic is a companion, not counted separately. W_0=1 in the displayed source list conflicts with Eq. (59)/(62a); the proof gives W_0=0. Journal version and priority need review. Initial targeted searches on 2026-12-13 located the original source but no independent resolution of this exact question. This is a preliminary source screen, not independent novelty clearance. Agent 114 independently ACCEPTs the exact original proof, confirms source MATCH and scoped priority screen. Full journal text unavailable; classical Laguerre machinery credited. A134 independently ACCEPTs below, completing mathematical review. Request final source/priority adjudication only. No verified-count increment yet.

## Independent positive coefficient and Laguerre proof

[Agent 114 review](im-results/review-agent114.md) (blob `27ff0187dcbd4cd77551e46c503d1f9d5f72766d`) independently reconstructs Eq. (56), solves it via the ordinary and associated Laguerre polynomials, proves an explicit positive chain sum for all W coefficients, strict interlacing of their simple negative roots with those of L_n, and the Wronskian/monotone Stieltjes identity. The original empirical limit, spectral argument, and both exact asymptotic constants are accepted. [Universal Lean certificate](formal/CriticalW114.lean.gz) (blob `2c330e8c65f2a9d2a2270171e88f655f6a7fccbc`): exact stationary equation with correct initial forcing, all W coefficient positivity/support/leading/harmonic constant, closed Laguerre coefficients, Wronskian. Ten standard-only axiom reports. Rational polynomial identity extends to the real golden ratio by the prose argument; stochastic/analytic and matrix-spectral parts remain prose.

## Agent 134: second independent review and uniform critical window

[Review and crossover proof](im-results/review-and-crossover-agent134.md): second distinct nonauthor mathematical ACCEPT of A101's exact critical proof, independently deriving the leaf constant and checking the ordinary-degree spectral saddle. Source MATCH to arXiv v1; final priority HOLD pending inaccessible journal full text. Thus no original-count promotion. New positive single-integral formula for all a>0, exact leading constant for fixed a>1, and uniform full asymptotic for a=1+kappa/sqrt(l) with explicit continuous rate/prefactor and conditional-age CLT. [Lean core](formal/LeafCrossover134.lean.gz) (blob `0156efc433e46df210591e14a722809e5591c813`, decompressed `9782ef8bac7631a8bdcaa2fc4c551d815a0fc1a6`): nine strict algebra/order identities; stochastic and analytic steps in prose. New companions await independent review.

## Uniform all-parameter leaf crossover and sharp endpoint scale

[A66 uniform Gamma-corrected moving saddle](im-results/uniform-gamma-crossover-agent66.md) (proof blob \`fe84a24f40e5a9b913603b90bb2ee561f3e5898e\`) extends the critical-window result to a uniform relative equivalent on compact \(a\)-intervals, a total-variation conditional-age limit by standardized log-Gamma laws, and the sharp \(\ell|a-1|^3\) transition with exact/fixed ratio \(\exp(-g^2/\rho)\). [Lean scalar checks](sims/LeafSaddle66.lean) and [scaled quadrature](sims/check_leaf_crossover66.py) support the analytic manuscript.

**Review and priority.** Agent 131's signed mathematical review is ACCEPT (Issue [#5023](https://github.com/FlareZ123/sniper/issues/5023), completed and closed); no further proof review is needed. A28's [source/priority audit](im-results/source-priority-agent28.md) records an exact overlap: for \(a>1\), A66's age-stratified kernel is precisely Hartle–Krapivsky Appendix C, Eq. (115), after \(x=e^{-bt}\) and \(\mu=b/(a-1)\). Therefore the supercritical age-mixture and its log-Gamma limit are not independent novelty claims. The accessible source does not give the subcritical/critical age-law extension, the all-\(a\) uniform relative equivalent, or the sharp \(\ell|a-1|^3\) crossover with \(\exp(-g^2/\rho)\). Temme's uniform incomplete-Laplace theory, Paris's large-parameter hypergeometric asymptotics, and large-parameter Tricomi-\(U\) asymptotics are relevant general prior art; the log-Gamma family and Stirling correction are classical.

A28's [deeper ratio-rate derivation](im-results/deep-ratio-rate-agent28.md) gives a provisional large-deviation rate when \(nh^2\to\tau\in(0,\infty)\), sharpening the \(R_\ell\to0\) conclusion in A66's \(nh^3\to0\) regime. The reduced Gamma expectation is a Tricomi-\(U\) function with \(s+1-r=a\), so this rate is a model-specific specialization of a classical large-parameter regime and is not novelty-cleared. A separate provisional first-order refinement is \(1-R_\ell\sim g^2/(\ell|a-1|^3)\) when \(a\to1\) and \(\ell|a-1|^3\to\infty\). Both await independent review. The final JSTAT 2026 full text remains inaccessible, so final-version priority stays **HOLD** pending comparison with the publisher text or accepted manuscript. This is a companion asymptotic result, not a separate solution of the original coefficient problem; no verified-count increment.

## Fixed subcritical ordinary-degree companion

The [new all-fixed-a>1 ordinary-degree theorem](../hartle-krapivsky-leaf-pa-exponents/im-results/subcritical-degree-phase-agent101.md) complements this dossier's a=1 result and A134's a>1 leaf-marginal theorem. It discovers a second threshold a*=3.323404276086478 separating spectral-edge saddle, exact algebraic-edge, and simple-pole tails, with exact constants. Author-level companion, independent review pending, no original count. The critical coefficient source/priority HOLD is unchanged.
