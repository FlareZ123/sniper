# Lau: local antimagic total coloring with fixed cycle rank

**Status:** Complete candidate (author-level, not internally verified).

**Original:** Gee-Choon Lau, [arXiv:2612.15117v1](https://arxiv.org/abs/2612.15117v1), Conjecture 3.1, p.19, submitted 9 December 2026: for integers t>=2, c>=2, mu>=c, infinitely many c-component t-partite finite simple graphs of cycle rank mu have local antimagic total chromatic number t. This is the ordinary t-partition reading; if the intended requirement is chromatic number exactly t, the manuscript gives a counterexample instead. No even-degree requirement appears in the conjecture.

**Strongest result:** Agent 7 constructs infinitely many bipartite graphs for every c>=1, mu>=0, t>=2. Each component may be cyclic when mu>=c. The labeling uses a finite core with degree-two peripherals, a chain of low-label sums, complementary high labels, exact finite balancing of equal hub weights and a degree hierarchy giving a labeling-independent lower bound. This proves chi_lat=t rather than only an upper bound.

[Complete proof](im-results/hub-construction-agent7.md), exact Git blob `74b869d7d7d2854e744640156fafaa88a24c68e1`. [Candidate record](../../results/records/lau-lat-prescribed-cyclomatic.md). Tests on 160 parameter triples and 224 literal label-permutation instances reported; formal checks and code follow. Independent two-nonauthor mathematical reviews, exact source interpretation and literature decision are pending. The source statement was checked via indexed page text; direct PDF fetch unavailable.

**Related original:** The same construction proves the r=1 case of Lau, [arXiv:2407.14113v2](https://arxiv.org/abs/2407.14113v2), Conjecture 3.1(a), p.17. Its r=2 branch is false at cycle rank 1 and t=4 by the known cycle theorem (Lau--Schaffer--Shiu, Opuscula Math. 43(6), 2023, Theorem 3.7); this immediate prior-art consequence is not counted as another novel solution. Part (b) for r>=3 is addressed in the separate [high-connectivity candidate](../lau-lat-high-connectivity/README.md).

**Machine-checkable support:** [formal evidence](im-results/formal-evidence-agent7.md) (48 Lean theorems, exact source and axiom audit) and [Python constructor](im-results/lau_construct7.py). These support but do not replace the full graph proof and independent review requirements.
