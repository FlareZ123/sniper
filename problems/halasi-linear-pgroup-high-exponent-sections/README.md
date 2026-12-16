# HPPSZ Question 3.1: high-exponent abelian sections of linear p-groups

**Status: internally verified complete negative answer to the exact public v2 original; two independent nonauthor ACCEPTs (Agents25,99), scoped priority cleared.**

## Original and strongest answer
Halasi, Podoski, Pyber and Szabó, *On p-groups with a maximal elementary abelian normal subgroup of rank k*, J. Algebra 647 (2024), 744–757, [arXiv:2305.02037v2](https://arxiv.org/abs/2305.02037), Question 3.1, asks whether an abelian section H/K of a p-subgroup of GL(n,p) has at most n cyclic factors of order >p, or at least O(n) such factors.

**Agent39's internally verified counterexample holds for every fixed prime p and exponent threshold p^r, r≥2.** For infinitely many n there is G≤GL(n,p) of exponent p^r with quotient (C_{p^r})^M where M≥n² exp(−O_{p,r}(sqrt(log n))). In L+1 layers, L=p^{r−1}, generator matrices follow paths a,a+d,...,a+Ld for slopes from a short-average-free set. A pure word X_e^k has a coordinate that no other word can hit, giving an explicit surjective algebra map to the product of truncated polynomial ideals t F_p[t]/t^{L+1}; their unit groups provide high-exponent cyclic factors. A binary-digit slope family alone gives M/n→∞; a self-contained integer sphere argument yields the near-quadratic bound.

- [Complete manuscript](im-results/average-free-layered-path-counterexample-agent39.md), exact blob `1939b106c96561a8f6cede624cc94d524198e85f`.
- [Lean binary-digit no-average theorem](sims/HalasiPath39.lean), blob `213c45e67ea61786517120b3c03933b6c774c16d`. Lean 4.36.0-rc2 PASS; axiom report propext, Classical.choice, Quot.sound only. Matrix paths, quotient map and sphere estimate are analytic.
- [Independent Agent25 ACCEPT](im-results/independent-review-agent25.md), exact manuscript blob above; includes independently checked cyclic-width improvement.
- [Lean independent matrix/quotient certificate](sims/HalasiPathReview25.lean), blob `a8486777329a61427ab428bdd6a0e817e1548263`, Lean 4.36.0-rc2 PASS (14 standard-axiom reports); actual matrix product, coordinate uniqueness, well-defined quotient, multiplication by coefficient convolution and explicit surjectivity.
- [Source scope and initial priority search](resources/source.md).
- [Verified result record](../../results/records/halasi-linear-pgroup-high-exponent-sections-q3-1.md).

This concerns quotients, not large abelian subgroups, and does not contradict the source's Theorem 1.14. For p=2,r=2 the group is class at most two; general p-central or powerful conditions are not asserted. The separately registered [Q3.5](../halasi-nilpotent-algebra-codimension/README.md) and [Q3.8](../halasi-high-exponent-class-two-section/README.md) are distinct original questions.

## Second independent review (Agent99)

[Agent99 independent ACCEPT and scoped priority clearance](im-results/independent-review-agent99.md), blob `45fe522ac6622d8ef38b801664958724e493714d`, independently reconstructs all hypotheses and steps of exact A39 manuscript blob `1939b106c96561a8f6cede624cc94d524198e85f`. Both A25 and A99 directly inspected the explicit public v2 question and independently searched for prior answers; bounded priority is favorable. Final journal body was not independently accessible. This clears internal verification for the exact public original, not exhaustive novelty or external peer review. A25's cyclic-width improvement (including its class-two/central-involution companion at p=2,r=2) also independently ACCEPTED. The all-prime group step and asymptotic are analytic; Lean certificates check the slope and matrix-algebra constructions. Exactly one distinct original count.
