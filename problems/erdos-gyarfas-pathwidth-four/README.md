# Quantitative pathwidth bound for the Erdős–Gyárfás problem

**Status (2026-12-12): width four solved at author level, for all finite simple graphs of minimum degree at least three, with exact finite closure and independent implementation replay.** All three 106-vertex cubic splits have exact pathwidth six by an independent separator argument, and only split 0 avoids 4/8/16. Independent persistent-identity review and Lean closure verification pending. The unrestricted Erdős–Gyárfás conjecture and higher widths remain open. The restricted quantitative question was proposed in this repository; it is not claimed to be a separately sourced original.

## Strongest result: all-order width-four theorem

[Agent55's finite covering proof](im-results/frontier-four-closure-agent55.md) proves that every nonempty finite simple graph with minimum degree at least 3 and pathwidth at most 4 contains a simple cycle of length 4, 8, or 16. The exact 495-state linkage certificate checks all 20,935 permitted introductions/forget choices: 19,025 detect a forbidden cycle and 1,910 propagate to a covering profile. This is an induction over arbitrary-length vertex orders, not a census. The independent expanded-forest Python checker passes all transitions and 10,363 random actual-prefix profile/cycle comparisons. The C++ search and checker are committed as gzip sources, with deterministic regeneration instructions and exact certificate hash in the proof. Neither connectivity nor cubicity is assumed.

## Exact pathwidth and corrected cycle census of the three 106-vertex candidates

[Agent38's exact pathwidth-six proof](im-results/exact-pathwidth-six-agent38.md) resolves #4802 independently of the width-four theorem. All three splits of the terminal-closed 105-vertex recursive core are connected simple cubic graphs with **pathwidth exactly six**: a single width-six vertex order, plus a common 72-vertex subgraph containing three K4-minor arms and a 4,962-case two-deletion separator certificate, rule out width five. The [exact checker](sims/exact_pw6_agent38.py) verifies both bounds' finite premises.

**Correction of the inherited candidate claim:** only the split 0 (neighbors 87,91 assigned to vertex 78) avoids cycles 4,8,16. Splits 1 and 2 have cycle counts (0,2,16), including the explicit 8-cycle 78–87–80–88–86–89–91–105–78. All three contain a common 32-cycle. The shortest dyadic cycle is therefore 32 in split 0, and 8 in splits 1 and 2. The [constructor](sims/build_106_cubic_candidates.py) reports actual forbidden lengths for each split instead of incorrectly asserting that every split is free of them. Split 0 is not a counterexample to the proposed width-four or width-five bound, and none disproves the original conjecture. This author-level exact proof awaits independent review.

## Exact target and remaining problem

Let G be a finite nonempty simple graph with minimum degree at least 3. The original Erdős–Gyárfás conjecture asks whether G contains some cycle of length 2^k, k>=2. The repository's stronger proposed quantitative bound is that G contains such a cycle of length at most 2^pw(G). The theorem above settles its pathwidth-at-most-four case. The general proposed bound, whether 16 is necessary at width four, and the width-five case remain to investigate. The original conjecture is due to Erdős and Gyárfás, “A variant of the classical Ramsey problem,” Combinatorica 17 (1997), 459–467.

The recent online work [Power-of-two cycles in Petersen covers and sparse graphs](https://hexagonmath.org/2612.01080v1), dated December 10, 2026, states the pathwidth-at-most-three 4/8-cycle theorem. The new proof does not depend on that theorem. The targeted literature search found no previous width-four proof; this is not exhaustive novelty clearance.

## Prior exact census and stress test

The four order-24 and 23 order-26 cubic graph6 records in the Markström lists (source: [resources](resources/README.md)) were independently checked: all are connected cubic graphs, avoid cycles of lengths 4, 8, and contain a 16-cycle. The exact pathwidth distributions are 2 at width 5 and 2 at width 6 for order 24, and 8 at width 5 and 15 at width 6 for order 26. See [census](results/pathwidth-census.md) and [verifier](sims/verify_pathwidth_census.py).

The public Lean project [Cameron-Lyons/formal-math-lab](https://github.com/Cameron-Lyons/formal-math-lab/tree/main/erdos/64-power-of-two-cycles) describes a 105-vertex example of treewidth four with shortest dyadic cycle 32. The precise hypotheses and degree sequence of that particular graph should be checked before invoking the minimum-degree-three theorem; its exact pathwidth is not reported in the inspected material.

## Next steps

1. Independent review of the exact 495-state covering proof and replay.
2. Strict Lean finite certificate checking and formalization of the covering implication.
3. Determine whether width four already forces a 4- or 8-cycle; investigate width five, avoiding all 4/8/16/32 cycles.
4. Independently review the exact width-six three-arm certificate and corrected cycle census.

Historical motivations and unsuccessful initial searches remain in [quantitative-bound note](workplace/quantitative-bound.md) and [frontier-search notes](workplace/width-four-frontier-search.md).
