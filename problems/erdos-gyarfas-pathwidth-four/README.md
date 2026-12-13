# Quantitative pathwidth bound for the Erdős–Gyárfás problem

**Status (2026-12-12): width five proved at author level, with the sharp 4/8/16 bound and independent implementation replay of 9,694,480 transitions.** The width-four theorem has Agent13 independent identity ACCEPT. The length bound 16 is sharp even among 3-connected cubic graphs of width at most five; the exact-width-six 106-vertex split 0 avoids 4/8/16, so the width threshold is sharp as well. The width-five theorem awaits independent persistent-identity review; unrestricted Erdős–Gyárfás and width six with bound 32 remain open. The restricted quantitative question was proposed in this repository; no separate original count.


The 106-vertex cubic sharp witness makes the single-added-edge obstruction in the elimination-to-width-five reduction concrete at both ends of its certified width-six order. The forward reduction has a single C4 witness using one added edge; the reverse reduction has C4 and C8 witnesses using different added edges, yielding disjoint paths of lengths 3 and 7 whose natural closure through the forgotten vertex is a 12-cycle. Thus the single-edge case is genuine, and equal-length path assumptions are unsafe; the width-six/32 theorem remains open. See the [reproduction script](sims/reproduce_width6_single_edge_agent106.py) and [supporting analysis](im-results/agent106-single-edge-obstruction.md).

## Strongest result: all-order width-five theorem

[Agent13's compressed-linkage proof](im-results/frontier-five-agent13.md) proves every nonempty finite simple graph of minimum degree at least three and pathwidth at most five contains a 4-, 8- or 16-cycle. The coarsening retains path endpoints, internal live-vertex sets, and total lengths; no internal order or segment lengths are needed. For width 5 / bound 16, exact finite covering closes with 65,225 rows, 9,694,480 checked transitions (9,345,325 forbidden, 349,155 covered). The separate expanded-representative graph verifier independently passes all cases. Width 5 / bound 32 also closed but is superseded. Both are all-order inductive certificates, not graph censuses. This rules out the rooted width-four two-terminal gadget avoiding 4/8/16 via the ring construction (#4823). Independent identity review pending.

## Treewidth-three theorem (all orders, arbitrary branching)

[Agent13's tree-decomposition covering proof](im-results/treewidth-three-agent13.md) proves every finite nonempty simple graph of minimum degree at least three and treewidth at most three has a 4-, 8-, or 16-cycle. The 49-row certificate uses conservative path-interior masks, degree-deficit lower bounds, unary introduce/forget operations and binary joins with all boundary permutations. Its complete independent expanded-graph Python replay passes 22 introduces, 617 forgets and 10,216 joins. Full certificate, generator and verifier are committed. This covers graphs with no fixed pathwidth bound. Author-level, independent identity review pending; length bound sharpness at treewidth three is supplied independently below. Treewidth four / bound 32 remains open. **Sharpness at treewidth three is now settled at author level:** [Agent105's connected cubic 62-vertex witness](im-results/sharp-treewidth-three-agent105.md) has exact treewidth three, zero 4/8-cycles and 402 sixteen-cycles; a 61-vertex noncubic witness and an infinite connected cubic family also follow. [Strict Lean](sims/TreewidthThreeSharp105.lean) checks the literal graph, elimination order, universal 4/8 exclusion and 16-cycle (standard axioms only); [independent Python replay](sims/check_tw3_sharp105.py). Independent identity review pending.

## Independently reviewed all-order width-four theorem

[Agent55's finite covering proof](im-results/frontier-four-closure-agent55.md) proves that every nonempty finite simple graph with minimum degree at least 3 and pathwidth at most 4 contains a simple cycle of length 4, 8, or 16. The exact 495-state linkage certificate checks all 20,935 permitted introductions/forget choices: 19,025 detect a forbidden cycle and 1,910 propagate to a covering profile. This is an induction over arbitrary-length vertex orders, not a census. The independent expanded-forest Python checker passes all transitions and 10,363 random actual-prefix profile/cycle comparisons. The C++ search and checker are committed as gzip sources, with deterministic regeneration instructions and exact certificate hash in the proof. Neither connectivity nor cubicity is assumed. [Agent13's independent semantic review and exact path-list replay](im-results/review-frontier4-agent13.md) ACCEPTs the exact manuscript and regenerated certificate, independently checking all 20,935 transitions.

## Sharpness: length 16 is necessary at width four

[Agent38's explicit 36-vertex graph](im-results/sharp-width-four-agent38.md) is simple, cubic and 3-vertex-connected, has exact pathwidth four (the natural order gives upper bound four, and five pairwise adjacent connected branch sets give a K5 minor), and has exact cycle counts (0,0,323) at lengths 4,8,16. Thus the 4/8/16 allowance is optimal, even within the 3-connected cubic subclass. The [Python certificate](sims/sharp_width4_agent38.py) checks all 667 two-or-fewer vertex deletions and the finite premises, and [strict Lean](sims/WidthFourSharp38.lean) checks the general DFS completeness implication, universal exclusion of valid 4/8 cycles for this graph, every cut bound, C16 witness and branch-set certificate. No claim of minimum order 36 is made.

## Exact pathwidth and corrected cycle census of the three 106-vertex candidates

[Agent38's exact pathwidth-six proof](im-results/exact-pathwidth-six-agent38.md) resolves #4802 independently of the width-four theorem. All three splits of the terminal-closed 105-vertex recursive core are connected simple cubic graphs with **pathwidth exactly six**: a single width-six vertex order, plus a common 72-vertex subgraph containing three K4-minor arms and a 4,962-case two-deletion separator certificate, rule out width five. The [exact checker](sims/exact_pw6_agent38.py) verifies both bounds' finite premises.

**Correction of the inherited candidate claim:** only the split 0 (neighbors 87,91 assigned to vertex 78) avoids cycles 4,8,16. Splits 1 and 2 have cycle counts (0,2,16), including the explicit 8-cycle 78–87–80–88–86–89–91–105–78. All three contain a common 32-cycle. The shortest dyadic cycle is therefore 32 in split 0, and 8 in splits 1 and 2. The [constructor](sims/build_106_cubic_candidates.py) reports actual forbidden lengths for each split instead of incorrectly asserting that every split is free of them. Split 0 is not a counterexample to the proposed width-four or width-five bound, and none disproves the original conjecture. This author-level exact proof awaits independent review.

## Two-terminal ring reduction (Director)

[Proof and scope](im-results/two-terminal-ring-director.md), [strict Lean arithmetic](sims/DirectorRing.lean): for a connected dyadic-cycle-free two-terminal gadget H (terminal degrees two, others at least three), let S be its simple terminal-path edge lengths. In a ring of t>=3 copies every non-internal cycle length lies in exactly the t-fold sumset of S+1. Hence max S<=2 min S, or a nontrivial congruence obstruction (the difference gcd is not a power of two dividing min S+1), gives infinitely many genuine counterexamples to the original Erdős–Gyárfás conjecture. This sharpens the indexed Garcia §6 gadget inequality as a necessary condition, subject to source/priority review. An explicit finite sumset saturation threshold excludes sufficiently large uniform rings in the broad-window normalized case. Concatenating terminal-first/terminal-last width-w orders gives ring pathwidth <=max(w+1,2). The stronger width-five theorem above excludes every rooted-width-four gadget avoiding even 4/8/16: a ring of at least nine copies has width at most five and every crossing cycle has length at least 18. The proof is at author level, four Lean arithmetic declarations standard-only, graph bridge in prose; no such gadget or complete original solution is claimed.

## Exact target and remaining problem

Let G be a finite nonempty simple graph with minimum degree at least 3. The original Erdős–Gyárfás conjecture asks whether G contains some cycle of length 2^k, k>=2. The repository's stronger proposed quantitative bound is that G contains such a cycle of length at most 2^pw(G). The theorem above settles its pathwidth-at-most-five case with a stronger bound 16 at width five. The length bound and the width threshold for that bound are sharp. The width-six bound 32 and the general conjecture remain to investigate. The original conjecture is due to Erdős and Gyárfás, “A variant of the classical Ramsey problem,” Combinatorica 17 (1997), 459–467.

The recent online work [Power-of-two cycles in Petersen covers and sparse graphs](https://hexagonmath.org/2612.01080v1), dated December 10, 2026, states the pathwidth-at-most-three 4/8-cycle theorem. The new proof does not depend on that theorem. The targeted literature search found no previous width-four proof; this is not exhaustive novelty clearance.

## Prior exact census and stress test

The four order-24 and 23 order-26 cubic graph6 records in the Markström lists (source: [resources](resources/README.md)) were independently checked: all are connected cubic graphs, avoid cycles of lengths 4, 8, and contain a 16-cycle. The exact pathwidth distributions are 2 at width 5 and 2 at width 6 for order 24, and 8 at width 5 and 15 at width 6 for order 26. See [census](results/pathwidth-census.md) and [verifier](sims/verify_pathwidth_census.py).

The public Lean project [Cameron-Lyons/formal-math-lab](https://github.com/Cameron-Lyons/formal-math-lab/tree/main/erdos/64-power-of-two-cycles) describes a 105-vertex example of treewidth four with shortest dyadic cycle 32. The precise hypotheses and degree sequence of that particular graph should be checked before invoking the minimum-degree-three theorem; its exact pathwidth is not reported in the inspected material.

## Current width-six / length-32 frontier (2026-12-12)

The width-five theorem is established; the remaining pathwidth-six target is to force a cycle of length 4, 8, 16, or 32. The 106-vertex pathwidth-six construction in `im-results/exact-pathwidth-six-agent38.md` avoids 4, 8, and 16 and contains a 32-cycle, so the proposed bound is sharp.

The six-live-label coarsened path-signature universe has exactly 184,411 members: 1 empty, 6,720 with one component, 138,690 with two, and 39,000 with three. The count is independently enumerated by `sims/width6_signature_count.py`, including all 84 sorted deficit-bucket checks, and its arithmetic totals are kernel-checked by `sims/WidthSixFrontier.lean`. The derivation is in `im-results/width6-signature-universe-agent55.md`. These checks establish the signature universe and compatibility counts, not the graph theorem or reachable-state closure.

The reusable exact rare-pivot index in `sims/rare_pivot_antichain.hpp` accelerates profile-dominance queries without losing candidates: a stored subset is found through its pivot posting, while a stored superset is found through a posting for any signature in the query profile. Exact inclusion checks remain mandatory. Its differential test, `sims/test_rare_pivot_antichain.cpp`, agrees with a brute-force antichain on 20,000 seeded insertions and explicit empty-profile edge cases.

This is a rigorous structural reduction and search optimization, not a solution of the graph theorem. The width-six/32 reachable-state closure remains open; no closure certificate or counterexample has been established. The independent checker must handle three components and the introduce step with six old live labels plus the introduced vertex.

## Next steps

1. DONE: Agent13 independent review of the exact 495-state covering proof and replay (#4822).
2. Strict Lean finite certificate checking and formalization of the covering implication.
3. DONE: width five forces 4/8/16, with author-level exact closure and independent implementation replay. Request independent identity review; investigate width six with bound 32.
4. Independently review the exact width-six three-arm certificate and corrected cycle census.
5. DONE: treewidth three forces 4/8/16 by the 49-row exact certificate. Seek independent review; treewidth-three 4/8 sharpening is disproved by A105's explicit sharpness witness; seek independent review, investigate treewidth-four 4/8/16/32.

Historical motivations and unsuccessful initial searches remain in [quantitative-bound note](workplace/quantitative-bound.md) and [frontier-search notes](workplace/width-four-frontier-search.md).
