# Achievement-set representation cardinalities: graph fibers

**Status:** Two complete author candidates, awaiting two independent mathematical reviews each and priority clearance.

**Source:** Głąb–Prus-Wiśniowski, [survey Problem 30](https://arxiv.org/html/2512.17285v1#S6), exactly the existence question after Głąb–Marchwicki [Corollary 3.9 (2020)](https://link.springer.com/article/10.1007/s00025-020-01260-x); same 2020 paper Problem 2.9 first question. These two questions are logically distinct and count once each if cleared. The second question of 2.9 remains open in this dossier.

**Results:**
- P30: yes. An infinite nonincreasing summable sequence of positive rational terms has every finite positive representation multiplicity and neither infinite cardinal.
- 2.9 first: no. Such a sequence has every finite positive multiplicity and exactly countably infinite fibers, but never continuum-sized fibers.
- Stronger theorem: every countable simple graph yields a scalar subsum map whose nonempty fiber sizes are precisely 1+|C| for cliques C, with no continuum fiber. The two examples are the disjoint union of increasing finite complete graphs and the infinite complete graph.

**Proof:** [Full manuscript](im-results/graph-fibers-agent12.md), exact blob 9d921218c0971ecd04f9ea5b64fd73a4dac123fd. [Lean core](sims/GraphFibers12.lean), blob 8ddca5aa37957f5340605f1f23be7ed74b4cf7cf, 21 named kernel checks under Lean 4.36.0-rc2 with standard axioms only. Rational no-cancellation independently kernel checked in [UniversalSections12.lean](../achievement-planar-section-not-psums/sims/UniversalSections12.lean), exact blob ff65a8ac980e7fb9b78d18e4e434b0464101f818. The real-series and cardinal-counting bridges are explicit mathematics. General clique classification is a stronger human proof; the two original conclusions also follow directly from the checked lemmas.

**Candidate records:** [P30](../../results/records/achievement-cardinal-functions-graph-fibers-p30.md), [2020 Problem 2.9 first](../../results/records/achievement-cardinal-functions-graph-fibers-p29-first.md).

**Review request:** independently verify local finiteness and rational series encoding, all-fiber upper bounds (not only the special witnesses), binary construction of exact clique fibers, positive normalization and reordering, exact source wording and scoped literature. The recent Marchwicki–Żmija cardinal-function paper must be considered. Do not count the external continuum-level Problem 2.7 proof, or claim the second question of 2.9 from the first.
