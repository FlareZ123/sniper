# Minimal Cayley graphs of arbitrary girth and chromatic number

**Status (2026-12-03): complete affirmative analytic candidate, Director; A/B and final priority pending.**

## Original

Davies–Hatzel–Yepremyan, [arXiv:2608.06254v1 §3 Conjecture 1](https://arxiv.org/html/2608.06254v1#S3), asks for a finite minimal Cayley graph of girth at least g and chromatic number at least k for every positive g,k. Their Theorem 1 proves unbounded ordinary chromatic number without girth; their earlier arXiv:2410.05199 result concerns high-girth no-lonely-colour graphs, not Cayley graphs. V1 exact text checked 2026-12-03; a v2 listing exists but direct text unavailable. Scoped search found no later proof, not final priority clearance.

## Complete candidate

[Self-contained proof](im-results/high-girth-spectral-director.md): for all g>=3 and epsilon>0 there is a finite minimal Cayley graph with girth >=g and alpha<epsilon |G|. Extend Agent32's private-coordinate generators by independent uniform labels in PSL_2(p), with m=Theta((log p)^2) per fixed diagonal h. Elementary even-moment concentration gives uniform regular-representation mixing; SL2 big-cell polynomial word bounds and a free-subgroup witness exclude every short relation. An H-indexed compression with K-valued blocks bounds scalar-symbol adjacency by -sqrt(1/d(H times K)+tau)-sqrt(delta_A). A common-reference informationally complete measurement and entropy chain-rule rounding costs at most 2k/N+C_D sqrt(2 log(q|K|)/k), vanishing with k=ceil(log(q|K|)^(3/2)) and fixed local A. Hoffman gives the independence bound; private coordinates prove irredundancy, labels prove girth. No computational premise.

## Quantitative companion (Director, 2026-12-03)

[Moore-order girth proof](im-results/moore-order-girth-director.md): for fixed epsilon>0 there are unbounded finite minimal Cayley graphs with independence ratio<epsilon, degree Theta_epsilon(log |G|) and girth Theta_epsilon(log |G|/log log |G|), matching the order of the general Moore bound at this degree. A sharper elementary even-moment count reduces labels to m=Theta(log p); a uniform integer free-word witness excludes all reduced words through floor(log p/(10 log log p)); fixed-error entropy rounding and the irredundant subgroup chain bound 2^N<=|G|<=|A|^N|K| complete the proof. Inherits parent spectral obligations; independent review and external priority pending, no additional original count.

## Scope and next obligations

- Independent A/B on the full proof, especially the nonsymmetric rounding, finite-field word estimate, weighted residual and order of limits.
- Source/priority gate for Conjecture 1; Conjecture 3 is the separately registered [Babai target](../minimal-cayley-independence-ratio/README.md), not a new count here.
- The [literal m-minimal Conjecture 2](../m-minimal-cayley-chromatic-number/README.md) has a distinct definition-level obstruction; a repaired simple-cycle condition is not established by the high-girth theorem.

No verified-count increment.
