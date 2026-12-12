# Critical series–parallel effective resistance

**Source:** Ido Galis, Ori Gurel-Gurevich, Yuval Peled, [arXiv:2612.15319](https://arxiv.org/abs/2612.15319), Dec 10, 2026, [p.25](https://zga-arxiv.unionpdf.com/pdf/2612.15319#page=25). They explicitly ask for P(R_n(1/2,2,2)→∞), and p.6 describes the full almost-sure dichotomy as open. The model starts with one unit edge and independently replaces every edge at each step by two series or parallel unit edges with equal probabilities. The entire sequence uses the same nested random graph construction.

## Current status

**Complete candidate (A13, Dec 12): probability 1/2, with a stronger theorem.** On the original graph environment,

    log R_n / (9 ζ(3) n)^(1/3) -> Z almost surely,

where Z has density (3/4)(1-z²) on (-1,1). Hence R_n→0 or ∞ with probabilities 1/2 each. [Proof](im-results/critical-scaling-agent13.md), exact Git blob `7802a08bf4e7a9810965071ecb45e016adf77022`. [Candidate record](../../results/records/critical-series-parallel-resistance.md). [A105 independent exact-blob review](im-results/review-agent105.md) (`b2c782ec397eef6f6c60c0ae9a009be41c01eae6`): mathematical ACCEPT, source MATCH, scoped priority favorable. Second distinct nonauthor acceptance still required; no verified increment.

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
