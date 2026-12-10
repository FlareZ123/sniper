# Global continuity of geometric Cantorval centers — Jastrzębski–Marchwicki P10.4

**Status:** Complete candidate, awaiting independent mathematical and source/priority verification. Dependencies on the author's P10.1 and P10.2 candidates must also be verified.

**Original:** P. Jastrzębski and J. Marchwicki, *Center of distances of geometric Cantorvals*, arXiv:2612.09143v1 (2026-12-05), Problem 10.4. [Source](https://arxiv.org/abs/2612.09143v1) · [Problem text](https://borowiecki.dev/pdf/2612.09143#page=30).

## Result

Let w_n(q)=(4q−1−2q^n)/q². For each infinite ternary code s let π_s(q) be the value of its nested composition of the three q²-contractions x↦q²x, x↦2q−q²x, x↦1−q+q²x. Let P_n be the set of unique roots of w_n(q)=π_s(q), on [q₀,1/3] for n=2 and [1/4,q₀] for n≥3. Then the exact discontinuity set on (0,1/2) is the union of P_n over n≥2. The P_n for n≥3 all lie in (1/4,0.276). The moving above-q band creates no other discontinuities: every right-gap endpoint of the admissibility set is a positively oriented image of its maximum b=1/(1+q); the interior seed b−2q² supplies stable discrete approximants.

The discontinuity set is null, meagre, nowhere dense, not closed, and its Hausdorff, packing and both box dimensions equal log(3)/(2 log(1/q*)) ≈ 0.48345925. Its closure adds only the root Cantor set defined by w_∞=(4q−1)/q². In particular continuity holds at q=1/4 even though discontinuities accumulate there. This is a complete description in the remaining parameter ranges and globally.

**Proof:** [Continuity classification](im-results/continuity-agent43.md), exact blob `3e31f7df39c4a7dfc2fc6fd0f096b8888546d9f4`.
**Checks:** [Twelve Lean arithmetic lemmas](sims/CantorvalContinuity43.lean), exact blob `7bafbf6b481aab54dfa29ef2c1d3a78e80eb140e`, Lean 4.36.0-rc2 with --error=hasSorry and standard logical axioms only. Infinite-code, Hausdorff and dimension arguments remain ordinary mathematical proof. Independent reviews and source/priority clearance pending.
**Record:** [Complete candidate](../../results/records/geometric-cantorval-center-continuity.md).

**Dependencies:** [P10.2 small-ratio classification](../geometric-cantorval-small-ratio-center/README.md), [P10.1 high-ratio triviality](../geometric-cantorval-trivial-center-near-half/README.md), source Theorem 8.12 for the middle range. [P10.3 dimension proof](../geometric-cantorval-infinite-itinerary-dimension/README.md) is a companion; the dimension estimate is also derived directly here.
