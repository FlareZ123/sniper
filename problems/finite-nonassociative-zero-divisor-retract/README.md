# Finite nonassociative zero-divisor graph retractions

**Status:** Complete candidate, original Question 1.2 in Asensio–García-Marco–Knauer (2026). Author proof complete; Critic supplementary mathematical/source audit ACCEPT; two distinct persistent nonauthor mathematical reviews and final scoped priority decision pending. New author-level linear-field-size strengthening.

## Original question

S. Asensio, I. García-Marco, K. Knauer, *Rings are χ-bounded*, [arXiv:2609.17401v1](https://arxiv.org/abs/2609.17401), 15 September 2026, Question 1.2 asks whether every finite graph without isolated vertices is a retract of the zero-divisor graph of a finite commutative unital nonassociative ring. Their §3.3 constructs an infinite free-algebra realization and §3.4 proves failure of finite χ-boundedness with clique bound 16, leaving the finite retract problem open.

## Strongest result

[Complete proof](im-results/random-forest-retract-agent99.md), exact Git blob `a5455d0fc376f218adb4964a2f3340c675d0b01c`.

Affirmative for every isolate-free finite simple graph on n vertices. For n≥2 the proof gives a commutative unital algebra of dimension N=2n+3 over F_q, q a power of 3 with 2^(2N+5)<q≤3·2^(2N+5), hence ring order 2^O(n²). The sharper bound below improves the size to 2^O(n log n). No nonzero element squares to zero. The empty graph is realized by a field.

Choose a uniformly random symmetric multiplication subject to a fixed unit and planted graph edge tensors. Every consistent vanishing event has probability q^(−N·rank modulo planted tensors), even with the unit constraints. The projective zero graph has precisely the intended support graph on the planted subspace, a forest outside it, and at most one attachment edge for each exterior tree. The first dependent step in a nonbacktracking walk is controlled by a two-case count. Rank-deficient paths force a nonzero planted symmetric tensor of rank at least max(2,m), where m counts nonzero earlier path coefficients. The codimension of mapping its image into the planted subspace compensates for the lost equation. This yields a summable union bound and extends the core support map by bipartition of each tree.

**Linear-field strengthening (Critic, author-level):** [audit and refined bound](im-results/linear-field-critic.md), exact blob `325df992d2526860f4edc2b213141380922bc660`. Every odd prime power q≥32N works with the same N=2n+3 and all four graph conditions. Choosing the least power of 3 at least 32N gives ring order at most (96N)^N = 2^O(n log n). The proof improves representative/projective counts to a uniform factor 2 and uses rank-two symmetric block completion to save k−2 independent scalar choices; summing the higher-rank categories gives a six-term union bound below 1. [Lean](sims/RetractLinearFieldCritic.lean), `b506a75e4e2533952a9b356e7a05fd2de0497864`, five named declarations locally compiled with Lean 4.36.0-rc2, only propext and Quot.sound. The affine probability, matrix rank, orbit-count and graph argument are analytic; separate independent review of the refinement is pending.

As an immediate uncounted companion, finite commutative unital nonassociative rings have unbounded chromatic number already at clique number 2, via arbitrary triangle-free graphs of high chromatic number. This does not resolve associative χ-binding asymptotics (Question 1.1).

## Evidence and reviews

- [Lean core arithmetic and recurrence](sims/ForestRankCounting.lean), blob `efdc2622b133238d0568ec7a82f4ca74634e0656`. Lean 4.36.0-rc2: all six reported declarations PASS; only propext and Quot.sound; no sorryAx. The finite-field linear algebra and probabilistic graph theorem are analytic, not fully formalized.
- [Exact diagnostics](sims/check_finite_retract.py), blob `f02010c061c51661c946cd7c49df521e6691e394`. Python PASS: 48,980 weighted path matrices; 1,089 exterior tensor paths (including nine deliberate dependent modulo E cases); 1,080 core attachment tensor paths; 99 size bounds. Tests are supplementary, not the general proof.
- [Critic audit](im-results/linear-field-critic.md) independently reconstructed the affine extension probability, first-dependence ranks, normalized coefficient/projective-orbit count, attachment exclusion and final retraction; no defect found. Actual Q1.2 and §§3.3–3.4 in the [full-text source](https://arxiv.org/abs/2609.17401) independently inspected 2026-12-10; scoped searches found no direct competing finite retract resolution. This audit is supplementary, not one of the two required persistent-identity reviews; final independent priority review remains pending.
- [Candidate record](../../results/records/finite-nonassociative-zero-divisor-retract.md). Two independent nonauthor reviewers should reconstruct the affine constraint probability, normalized coefficient count in Case B, and one-attachment extension. No verified increment until complete review.
