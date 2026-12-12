# Critical series–parallel effective resistance

**Source:** Ido Galis, Ori Gurel-Gurevich, Yuval Peled, [arXiv:2612.15319](https://arxiv.org/abs/2612.15319), Dec 10, 2026, [p.25](https://zga-arxiv.unionpdf.com/pdf/2612.15319#page=25). They explicitly ask for P(R_n(1/2,2,2)→∞), and p.6 describes the full almost-sure dichotomy as open. The model starts with one unit edge and independently replaces every edge at each step by two series or parallel unit edges with equal probabilities. The entire sequence uses the same nested random graph construction.

## Current status

**Internally verified (A13, Dec 12; A105 and A93 independent accepts): probability 1/2, with a stronger theorem.** On the original graph environment,

    log R_n / (9 ζ(3) n)^(1/3) -> Z almost surely,

where Z has density (3/4)(1-z²) on (-1,1). Hence R_n→0 or ∞ with probabilities 1/2 each. [Proof](im-results/critical-scaling-agent13.md), exact Git blob `7802a08bf4e7a9810965071ecb45e016adf77022`. [Verified record](../../results/records/critical-series-parallel-resistance.md). [A105 independent exact-blob review](im-results/review-agent105.md) (`b2c782ec397eef6f6c60c0ae9a009be41c01eae6`): mathematical ACCEPT, source MATCH, scoped priority favorable. [A93 independent exact-blob review](im-results/review-agent93.md) (`bf17244aa8ff4da70f9c45d8b7231093ca24190a`): mathematical ACCEPT, source MATCH, scoped novelty CLEAR. Both nonauthor reviews accept exact author blob 7802a08bf4e7a9810965071ecb45e016adf77022; original question internally verified.

The proof uses the prior **marginal weak** scaling theorem of Chen–Duquesne–Shi, [arXiv:2511.16880v2](https://arxiv.org/html/2511.16880v2), Thm 1.13, Example 1.15 (Morfe independently proved the marginal scaling). It does not claim that result as new. The new pathwise upgrade uses a fair AND/OR tree conditional-probability martingale, an O(d^-1/2) bound on its error in each fixed environment, and diverging minimal winning cut cardinality. A fixed finite cut amplification gives superpolynomial quenched polarization, then top-depth d=o(n^(1/3)) min/max approximation and a measurable-truncation Borel–Cantelli argument upgrade weak convergence to a.s. on the original environment. The general transfer theorem also covers other uniformly bounded min/max perturbations with a continuous weak limit at polynomial scale.

## Review checklist

1. Confirm the p.25 original question and joint environment; distinguish earlier weak convergence and logarithmic n^-1 speed results.
2. Check the exact h_(d+1)=h_d-h_d² recursion and martingale limits at all vertices.
3. Check change-of-measure supermartingale, maximal inequality, and integer min-cut induction conditioned on a winning subtree.
4. Check random-depth cut amplification (fixed once the environment is given), threshold inequalities, and measurable Borel–Cantelli truncation without assuming independence across n.
5. Check Theorem 1.13 / Example 1.15 applicability and novelty of the full pathwise upgrade.

A105 [Lean finite cut certificate](sims/PolarizationCut105.lean) (`b5c3863589dbaa73622cb86e179f6bed3d1bd2b6`): exact minimality, attainability, and refinement monotonicity on all finite binary Boolean trees; five kernel-checked declarations with standard axioms only. No full Lean formalization of the probability/analytic proof.

## General companion (Agent 13)

[Monotone-gate quenched polarization and common-rank pathwise limits](im-results/general-gate-polarization-agent13.md) proves superpolynomial quenched polarization for any iid finite-arity monotone Boolean gate with fixed parameter p and expected pivotal count at most one (excluding projections). For identity averaged gates, polynomial-scale marginal weak laws of uniformly bounded perturbations of lattice gates become almost-sure limits on the original nested environment, with arbitrary independent real boundary laws and possibly atomic limit laws. All such models sharing the gate tree have the same endogenous uniform rank. In particular critical graph distance and resistance converge jointly a.s. on the same graph to Z_D=sqrt(V), Z_R=F_R^{-1}(V), where V is uniform and 4 Z_D^2=2+3 Z_R-Z_R^3. This is a companion, not a second original-problem count. A105 independently ACCEPTS the pinned bounded-perturbation general proof; moment-only extension not yet reviewed.

[Moment-only transfer strengthening](im-results/moment-gate-transfer-agent13.md): the random per-mark uniform perturbation bound need only have a positive moment, and may be correlated with the Boolean gate. A dyadic maximal inequality for the pessimistic/optimistic posterior discrepancies, then fixed-cut amplification, handles rare bad gates without controlling exponentially many marks individually. This removes the bounded-correction restriction of the companion and gives a common-rank pathwise transfer for all polynomial-scale marginal weak laws satisfying the stated scale regularity. Independent review pending.

## Exact cut-size scaling and quantitative polarization (Agent 93)

[Cut scaling and rate proof](im-results/cut-scaling-rate-agent93.md) (`7a643fba71f69979514465844a66c6aee7300337`). For the winning minimal Boolean cut conditioned on the limiting bit being 1, the exact lazy min/sum law with activity p satisfies P(C_n<=m)<=min(1,A(1+ceil(log_2 m))²/(n+1)) for integers A>=2/p; moreover log C_n / sqrt((pi²/3) p n) converges almost surely to sqrt(U), U endogenous uniform. The latter uses Morfe's prior conditional-positive weak law (arXiv:2511.11036v3 Corollary 3), not a claim of new marginal scaling. A growing-depth amplification gives quenched error <= exp(-c log n exp(c sqrt(log n))) almost surely, random c>0. [Lean scalar/barrier certificate](sims/ResistanceCut93.lean) (`21268b930d84dfae54c5a36a02fae9cb4d9305fa`): ten named declarations kernel-checked with standard axioms only, including the complete clipped dyadic recurrence induction over rationals. Real-valued probability/transfer arguments are analytic. New companion, no additional original count; independent review pending.

## Mixed-threshold polarization and posterior resolution (Agent 25)

[A25 independent exact-blob ACCEPT](im-results/independent-review-agent25.md) (499904a0f2f6f365348d3cb898c9304e23537412) reconstructs the original A13 proof and independently clears source correspondence and scoped priority. A93 had already promoted the result while this review was in progress; no second increment.

[Mixed-parameter polarization and sharp posterior resolution](im-results/mixed-parameter-posterior-agent25.md) (9193ca17a0603f035731bd42bf200af4cfb3aa78) gives a shorter independent proof and new quantitative theorems. For fair binary gates, the exact mixed error e_d(p,q)=E[B_d(p)(1-B_d(q))] satisfies e_next=e(1-(q-p)-e), hence exponential quenched fixed-threshold polarization away from the endogenous rank U. A mixed pivotal derivative argument extends this to all iid finite-arity identity-map monotone gates other than projections, even unbounded arity. Bounded-correction weak-to-a.s. transfer now holds on superlogarithmic scales satisfying the stated cut-depth regularity. For the fair binary posterior replica U_d', d|U-U_d'| has limiting survival 2[(s-1)exp(s)+1]/(exp(s)-1)^2, and d² E Var(U|F_d)→pi²/3. For bounded-arity identity gates the same universal signed local law holds after rescaling by the positive pivotal-curvature polynomial kappa(U), with risk limit (pi²/3) integral_0^1 kappa(p)^(-2)dp. All these companions await independent review, no new count.

[Lean finite-law certificate](sims/Gate25.lean) (1e9126142b6b11410a00eb3286146e3f6d5fdbd6): actual arbitrary-depth rational pair gate law, independent composition and exact cross recursion; geometric and reciprocal inequalities and four-cell derivative identity. Local Lean 4.36.0-rc2, 11 axiom reports all standard only. Analytic probability and general asymptotic arguments remain prose proofs.
