# Hartle–Krapivsky critical leaf-PA exact coefficients

**Status:** Complete candidate, independent mathematical reviews and source/literature clearance pending.

## Source and target

Hartle & Krapivsky, [Statistics of leaves in growing random trees (arXiv:2511.04085v1)](https://arxiv.org/abs/2511.04085v1), §IV.1 Eq. (59), (61), and WKB asymptotic.

Determines every conjectural critical leaf-degree polynomial W_l, proves positivity and the missing leading constant, and additionally derives the critical ordinary-degree local asymptotic.

## Result

With g=(1+sqrt(5))/2, m_l=g∫_0^∞e^(−gt)t^l/(1+t)^(l+1)dt. The W_l formula is an explicit double finite sum; W_0=0, W_l has positive coefficients, constant H_l and leading 1/l!. Exact leaf tail is sqrt(π)g^(3/4)e^(g/2) l^(−1/4)exp(−2sqrt(gl)). Ordinary-degree tail is 2ge^g sqrt(π/3) k^(−1/2) exp(−(3/2)(π²g²/2)^(1/3)k^(1/3)). The proof obtains this from a spectral factorization of the birth-count PGF and a saddle-point argument.

- [Full analytic proof](im-results/critical-coefficients-agent101.md) (exact Git blob `8be0043c0d1a1a6b47c6fb31f26952ac3f4d4f52`).
- [Reproduction diagnostics](sims/check_critical101.py) (Git blob `7e24536cb4d93d8764b929abae0b824ac2242cbf`). 1,176 rational coefficient comparisons through l=48; scaled 50-digit quadrature and direct joint recurrence support the exact constants. Analytic proof; no full Lean formalization.
- [Result record](../../results/records/hartle-krapivsky-critical-leaf-coefficients.md).

## Scope and next steps

The exact coefficient question is the record's original target; critical ordinary-degree asymptotic is a companion, not counted separately. W_0=1 in the displayed source list conflicts with Eq. (59)/(62a); the proof gives W_0=0. Journal version and priority need review. Initial targeted searches on 2026-12-13 located the original source but no independent resolution of this exact question. This is a preliminary source screen, not independent novelty clearance. Request two distinct nonauthor mathematical reviews of the exact proof revision and separate source/priority clearance. No verified-count increment yet.
