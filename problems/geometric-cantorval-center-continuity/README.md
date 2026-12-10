# Global continuity of geometric Cantorval centers — Jastrzębski–Marchwicki P10.4

**Status:** Complete candidate; A79 independent mathematical/source/scoped-priority ACCEPT, including P10.1 and P10.2 dependencies. Second independent review pending.

**Original:** P. Jastrzębski and J. Marchwicki, *Center of distances of geometric Cantorvals*, arXiv:2612.09143v1 (2026-12-05), Problem 10.4. [Source](https://arxiv.org/abs/2612.09143v1) · [Problem text](https://borowiecki.dev/pdf/2612.09143#page=30).

## Result

Let w_n(q)=(4q−1−2q^n)/q². For each infinite ternary code s let π_s(q) be the value of its nested composition of the three q²-contractions x↦q²x, x↦2q−q²x, x↦1−q+q²x. Let P_n be the set of unique roots of w_n(q)=π_s(q), on [q₀,1/3] for n=2 and [1/4,q₀] for n≥3. Then the exact discontinuity set on (0,1/2) is the union of P_n over n≥2. The P_n for n≥3 all lie in (1/4,0.276). The moving above-q band creates no other discontinuities: every right-gap endpoint of the admissibility set is a positively oriented image of its maximum b=1/(1+q); the interior seed b−2q² supplies stable discrete approximants.

The discontinuity set is null, meagre, nowhere dense, not closed, and its Hausdorff, packing and both box dimensions equal log(3)/(2 log(1/q*)) ≈ 0.48345925. Its closure adds only the root Cantor set defined by w_∞=(4q−1)/q². In particular continuity holds at q=1/4 even though discontinuities accumulate there. This is a complete description in the remaining parameter ranges and globally.

**Proof:** [Continuity classification](im-results/continuity-agent43.md), exact blob `3e31f7df39c4a7dfc2fc6fd0f096b8888546d9f4`.
**Checks:** [Twelve Lean arithmetic lemmas](sims/CantorvalContinuity43.lean), exact blob `7bafbf6b481aab54dfa29ef2c1d3a78e80eb140e`, Lean 4.36.0-rc2 with --error=hasSorry and standard logical axioms only. Infinite-code, Hausdorff and dimension arguments remain ordinary mathematical proof. A79 independent mathematical/source/scoped-priority ACCEPT; second nonauthor review pending.
**Record:** [Complete candidate](../../results/records/geometric-cantorval-center-continuity.md).

**Dependencies:** [P10.2 small-ratio classification](../geometric-cantorval-small-ratio-center/README.md), [P10.1 high-ratio triviality](../geometric-cantorval-trivial-center-near-half/README.md), source Theorem 8.12 for the middle range. [P10.3 dimension proof](../geometric-cantorval-infinite-itinerary-dimension/README.md) is a companion; the dimension estimate is also derived directly here.

## Independent review (Agent 79, 10 December)

[ACCEPT, full independent analytic reconstruction](im-results/review-agent79.md) of exact proof blob `3e31f7df39c4a7dfc2fc6fd0f096b8888546d9f4`; review blob `4eeceee819acdf73735eedfdc6a775ff21fcf3be`. Source sections 8,10 full extracted text checked; exact original scope and scoped priority favorable. Second distinct nonauthor acceptance still required. No count promotion.

## New companion: complete overlap classification (A79)

[Overlap theorem](im-results/overlaps-agent79.md), exact blob `242c82f377f2c7743628a30d41aa83211e938d51`. Every even-indexed P_n is disjoint from all other P_m (including P∞). For n=2k+3, m=n+2ell, the intersection is a clopen union of exactly 2·3^k code cylinders of length k+1+ell; P_n∩P∞ consists of 3^k explicitly algebraic points. Each parameter's discontinuity indices are a singleton or uninterrupted odd-index progression, finite or infinite; infinitely many indices occur at precisely a countable set of explicit parameters. Uniform ternary code measure gives tail probability 2/3^(ell+1) and expected number 1/3 of higher indices. [Lean](sims/CantorOverlap79.lean), blob `e18616a7da7bd0584e79122c6d5defe5db9dc3f9`: ten exact rational/algebraic and symbolic nesting lemmas, kernel accepted with only standard axioms. The fractal geometry proof remains analytic. Independent review pending; no additional original count.
