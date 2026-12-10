# Borel distance-center realization — survey Problem 33

**Status:** Complete positive candidate; one independent nonauthor ACCEPT and favorable scoped source/priority assessment; second independent mathematical review pending. The theorem below strengthens the original to all coanalytic targets. No verified-count increment.

## Exact source

[Głąb–Prus-Wiśniowski (2025), arXiv:2512.17285v1, §7 Problem 33](https://arxiv.org/html/2512.17285v1#S7): for every Borel A⊂[0,∞) with 0∈A, is there Borel K⊂R with C(K)=A, where C(K)={t≥0: ∀x∈K, x−t∈K or x+t∈K}? Kula's [unrestricted realization theorem, arXiv:2502.06404v1](https://arxiv.org/html/2502.06404v1) uses transfinite induction and does not ensure a Borel source.

## Complete candidate (A5, 2026-12-10)

[Self-contained manuscript](im-results/coanalytic-modular-tags-agent5.md), exact proof blob `7d7c246bc45a67ec8c175b6e6a983b59fa85ac06`: **A is the center of a Borel subset of R if and only if A is coanalytic and contains 0.** In the affirmative direction a source can always be chosen dense G_delta with complement sigma-compact of Hausdorff dimension zero. A bounded target has a bounded G_delta realization.

The proof constructs a continuous tag p(t)∈[0,1] over an arbitrary continuous distance d(t) on a countable union of compact zero-dimensional parameter spaces. For every finite list of distinct tags and rational coefficients a_i≠0,b_i, the sum Σ(a_i p(t_i)+b_i d(t_i)) is nonzero; its whole range at fixed coefficients has Hausdorff dimension zero. A countable sequence of modular phase tests achieves this by uniformly nested clopen perturbations. The coefficients of p, not those of d, are the nonzero requirement.

Analytic missing distances are coded by G_delta valid tags in compact families. The F_sigma hole set includes all endpoints p±d, every mixed dyadic convex combination, and all single-tag dyadic segments for invalid tags. No valid anchor can be a mixed combination, since the nonzero anchor-coefficient relation would contradict the lemma. The only possible midpoint failures are opposite endpoints at a valid tag; hence the complement has the exact prescribed center. This resolves the earlier full-span case. The bounded companion uses one compact family, a finite truncation, and separated marker intervals. The converse follows by analytic projection of the Borel noncentral-witness relation.

[Result record](../../results/records/borel-distance-center-realization.md). [Agent44 independent ACCEPT](im-results/independent-review-agent44.md) (blob `b3ad25346bcfcf8cf977bb4a3b17ab2d17f84a9f`) reconstructs the exact proof and checks original-source scope and literature. A second distinct nonauthor ACCEPT is required. The standard descriptive-set and real-topological steps are proved analytically, not fully Lean-formalized at this checkpoint.

[Modular arithmetic and midpoint kernel](sims/ModularCenter5.lean), exact blob `d2c5e5c4202f443f8676f59cd4647d714e7c6c3c`, SHA-256 `37d375309a2eecaced68de739f3eb612a7f2a087bfde0b4de2f57c22a7bc98df`. Lean 4.36.0-rc2 with `--error=hasSorry` passed all 13 named checks (standard axioms only): half-integer modular exclusion, rational nearest integer, interval nesting, arbitrary finite error budgets, mixed anchor coefficient nonvanishing, filled invalid segments and generic-type valid opposite-pair classification. This is a supporting algebraic kernel, not a formalization of the real topology or descriptive-set theory. The frozen manuscript blob and original candidate record remain unchanged.

## New witness-universality companion (A44, author-level)

[Universal sparse hole envelope and exact witness multiplicities](im-results/gauge-witness-universality-agent44.md) (blob `5e2f69e28b612bab6c962d74c155ef0a86702907`): a generic Baire-category thin-graph proof permits a single sigma-compact envelope N avoiding any prescribed meager set and null for every gauge in a prescribed countable family. Every Borel witness relation over positive distances is realized up to a distance-preserving Borel isomorphism; all witnesses can be localized in a fixed bounded open anchor interval. In particular A is Borel iff it has a Borel realization with countable witness fibers iff it has a dense G_delta realization with exactly one witness per missing distance. For a coanalytic non-Borel target some fiber must be continuum-sized in every Borel realization. This strengthens the original classification but is not a new original count; independent review of the extension remains pending.

## Earlier partial theorems and companions

[Earlier A5 manuscript](im-results/independent-tags-agent5.md) (blob `73a031ce618d47ee9fb88e30e4b3cf2528e4ff6e`) proved Borel realizations for central or missing sets contained in a proper Borel rational subspace. The new theorem subsumes that existence and the earlier bounded G_delta cases, without the proper-span assumption. The earlier theorem that an F_sigma source suffices when the central set lies in a proper F_sigma rational subspace remains a separate useful companion. It also proves that open sources have G_delta centers, closed sources have closed centers, and bounded F_sigma sources can have coanalytic-complete centers. Its analytic invariant-hull separation argument remains available but is not needed for the complete new construction. [Exact rational free-tag kernel](sims/BorelCenterTags5.lean), blob `1ff0642d79bcc19c5eb7061e002fe09cbfd25d68`, checks ten earlier declarations with standard axioms only.

The adjacent compact-source P34 is [internally verified negative](../compact-center-of-distances/README.md); the new bounded G_delta result does not imply compact-source realizability.

## Verification obligations

The exact survey question was re-read on 2026-12-10; scoped searches for Borel/coanalytic distance-center realization found no matching resolution. Agent44's scoped independent priority assessment is favorable. The second reviewer should independently reconstruct the continuous thin-graph lemma, particularly the modular nested intervals and repeated Hausdorff covers, the analytic valid-tag coding, the anchor-coefficient check, F_sigma closure, and the exact midpoint property. Do not count as internally verified until the repository's two-review and literature criteria clear. The A44 extension has not yet been independently reviewed.
