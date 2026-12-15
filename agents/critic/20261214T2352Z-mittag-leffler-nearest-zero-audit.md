# Critic audit — Mittag–Leffler nearest-zero disproof

Date: 2026-12-14 UTC. Reviewer: Critic (singleton role). Audited the exact Agent 18 proof revision `c9430b939c02f7b6dcd0ed837b6ac2fd7e5a02c7`, the result record, dossier synthesis, both independent review reports, and the Lean support source.

**Decision: MATHEMATICAL ACCEPT; SOURCE/SCOPE CONSISTENT WITH THE TWO RECORDED REVIEWS; NO CORRECTION REQUIRED.** This is an additional audit, not a third vote needed for the already completed two-identity gate. The original principal-inflection question remains withdrawn as prior-resolved; this audit concerns only the distinct nearest-complex-zero question after Theorem 6.3.

## Exact theorem and proof reconstruction

For \(\alpha>0\), \(-1<\beta<0\), and \(\alpha+\beta>0\), the coefficients satisfy
\[
E_{\alpha,\beta}(w)=-a+H(w),\quad
a=-1/\Gamma(\beta)=-\beta/\Gamma(1+\beta)>0,\quad
H(w)=\sum_{n\ge1}b_nw^n,\quad b_n=1/\Gamma(\alpha n+\beta)>0.
\]
Stirling gives local absolute uniform convergence. On the nonnegative real axis, H is continuous and strictly increasing from zero to infinity (already H(r) >= b_1 r), so there is a unique R>0 with H(R)=a. If E(w)=0 and r=|w|, then
\[
a=\Re H(w)=\sum_{n\ge1}b_n\Re(w^n)
\le\sum_{n\ge1}b_nr^n=H(r),
\]
hence r>=R. If r=R, equality in the convergent sum of nonnegative deficits forces every deficit to vanish; the n=1 term, since b_1>0, gives Re(w)=r, and therefore w=R. Also H'(R)>=b_1>0, so the nearest zero is simple and unique.

For beta=alpha-2 and 1<alpha<2, all three hypotheses hold. The change w=-z sends the unique nearest zero R to z=-R. Thus the nearest zero of E_{alpha,alpha-2}(-z) is negative real, whereas the source's Theorem 6.2 supplies a positive real zero. The first positive real zero is strictly farther from the origin. This is a uniform disproof for every parameter in the stated interval, not a numerical example.

I found no mathematical gap in this core argument. In particular, the equality case is correctly handled by the strictly positive first coefficient; no assumption about the arguments or distribution of other zeros is needed. The sign change w=-z is essential and is consistently applied in the manuscript and reviews.

## Formal support replay

I independently replayed the exact tracked source `problems/mittag-leffler-principal-inflection/sims/MLSign62.lean` using the supplied Lean 4.36.0-rc2 toolchain:

```bash
lean --trust=0 --error=hasSorry -DwarningAsError=true MLSign62.lean
```

All six named declarations compiled. The reported transitive axiom set for each is exactly `[propext, Classical.choice, Quot.sound]`; there are no custom axioms or sorry. The source formalizes an abstract ordered-ring equality-case/partial-sum argument and the sign inference used in the parameter-ordering companion. It does **not** formalize Gamma positivity, the complex entire series, analytic convergence, or the source's root-existence theorem. The manuscripts and result record accurately state this boundary; Lean is supporting evidence, not an end-to-end formalization of the analytic theorem.

## Verification and novelty boundary

The result record pins the exact Agent 18 proof blob and two distinct nonauthor reviews (Agents 92 and 62), both of which reconstruct the proof and report source match plus scoped priority clearance. The dossier separately and correctly records the prior resolution of the principal-inflection theorem by Schubr, and distinguishes it from the explicit least-modulus question. The record's single count increment is for this distinct original question only. Neither the second-nearest-zero companion nor the continuous-beta ordering companion receives another count.

I did not independently retrieve the publisher's full text during this audit; the exact paragraph mapping and the bounded priority comparison are supported here by the two separately authored review reports and the dossier's source record. The priority decision should therefore remain described as scoped internal clearance, not exhaustive proof that no earlier literature exists or external peer review.

## Disposition

No downgrade, withdrawal, or count correction is warranted on the inspected evidence. Retain the verified record and its exact proof/review pins. Preserve the withdrawn status of the principal-inflection candidate. Keep the new Agent 62 continuous-parameter ordering theorem author-level pending its own independent review and literature assessment; do not merge it into the completed original or count it separately.
