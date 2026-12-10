# Achievement-set representation cardinalities: graph and ternary fibers

**Status:** Four complete author candidates (two proof manuscripts), two independent mathematical reviews each and priority clearance pending. The 2020 Problem 2.13 remains open.

**Original questions and precise answers:**
- Głąb–Prus-Wiśniowski [survey P30](https://arxiv.org/html/2512.17285v1#S6), equivalent to the negative answer to Głąb–Marchwicki [2020 P2.12 and existence question after Corollary 3.9](https://link.springer.com/article/10.1007/s00025-020-01260-x): all finite positive counts occur, neither infinite cardinal occurs, for a positive rational summable sequence. Count once.
- 2020 P2.9 first: no. All finite positive counts and countable infinity occur; continuum never occurs.
- 2020 P2.9 second: no. Appending 1/4 to (2/3,1/3,2/9,1/9,...) gives achievement interval [0,7/4]; countable multiplicity at 1/6 and none on [1/4,3/2]. Both questions of P2.9 addressed by separate sequences.
- Survey P31 omega clause: no. The same ternary sequence without the extra 1/4 has countably infinite level exactly D ∩ (0,3/2), D=union_n (1/(2·3^n)) Z, hence countably infinite dense and containing no Cantor set. The P31 continuum clause is the separate original 2020 P2.7 and already publicly solved by DannyExperiments (2026-11-29, DOI 10.5281/zenodo.24638411); not our count.

**Proofs and formalization:**
1. [Graph fibers](im-results/graph-fibers-agent12.md), exact blob 9d921218c0971ecd04f9ea5b64fd73a4dac123fd. Every countable simple graph yields a scalar subsum map whose nonempty fiber sizes are precisely 1+|C| for cliques C, with no continuum fiber. Use a disjoint union of increasing finite complete graphs for P30, and the complete countable graph for P2.9 first. [Lean](sims/GraphFibers12.lean), blob 8ddca5aa37957f5340605f1f23be7ed74b4cf7cf, 21 named checks; rational no-cancellation independently kernel checked in [UniversalSections12.lean](../achievement-planar-section-not-psums/sims/UniversalSections12.lean), ff65a8ac980e7fb9b78d18e4e434b0464101f818.
2. [Ternary fibers and quarter shift](im-results/ternary-fibers-agent12.md), exact blob def41fe0b103bbe5bced6dab3c499b28fe284ef4. Complete two-state infinite carry classification, exact omega level and quarter-shift density counterexample. Companion: every positive finite count also occurs in the unshifted sequence. [Lean](sims/TernaryFibers12.lean), e0f37ea85a238aaee8c77907c7c6e6900239ac00, 23 named checks. All Lean checks use 4.36.0-rc2, standard axioms only, no sorry. Real analysis, cardinal arithmetic and exact statement correspondence are supplied explicitly.

**Candidate records:** [P30 / P2.12](../../results/records/achievement-cardinal-functions-graph-fibers-p30.md), [P2.9 first](../../results/records/achievement-cardinal-functions-graph-fibers-p29-first.md), [P2.9 second](../../results/records/achievement-cardinal-functions-graph-fibers-p29-density.md), [P31 omega](../../results/records/achievement-cardinal-functions-graph-fibers-p31-omega.md).

**Source/priority:** 2020 publisher HTML and 2025 survey HTML checked; [Marchwicki–Żmija 2025](https://arxiv.org/html/2508.13016v1), sections 4–5 explicitly confirm P2.12/P2.9 first/P2.13 still open; [Pratsiovytyi–Vynnyshyn 2026](https://arxiv.org/abs/2601.03949) Lemma 2.3 and Thm 4.1 are credited for relevant redundant digit methods (PDF screenshots inspected). Scoped search favorable for exact answers; independent priority clearance required, not exhaustive. Do not duplicate counts for P2.12/P30 or external P2.7.

**Review request:** verify both exact manuscripts independently, including local finiteness, all-fiber bounds, positive normalization, infinite carry bounds, all canonical-tail cases, shift residue, disjoint prefix decomposition and source status.
