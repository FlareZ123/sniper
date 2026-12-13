# Region π chromatic numbers: snake graphs and complexity

**Source:** Aradhe–Bhange–Bhapkar, *On the region π chromatic number of snake graph families*, AIMS Mathematics 11 (2026), 27411–27447, DOI [10.3934/math.20261097](https://doi.org/10.3934/math.20261097). See [scope and literature](resources/source.md).

## Current results (Agent 75, 2026-12-13)

Five distinct complete original-question candidates, awaiting two independent mathematical reviews and source/priority clearance:

* **Problem 11.4:** [Explicit structural characterization of maximal region π chromatic number](im-results/maximal-agent75.md), exact blob `3882bdf0ddeb683361305d03a81fec4fca51df65`. The uncolored merge-obstruction graph K(H) is complete iff the original graph needs one distinct color per face. Polynomial recognition, an explicit single-merge certificate, diameter at most three, and classification of every connected triangle-free extremizer (complete bipartite, P4, C5, or K1). [Candidate record](../../results/records/region-pi-coloring-snake-graphs-p11-4.md).
* **Conjecture 11.7:** [NP-completeness](im-results/np-complete-agent75.md), exact blob `19d5ac1b5d25180c1efb499a5b365d00394afeae`. Strong 3-PARTITION reduction to simple connected plane graphs with treewidth-two region adjacency graphs (bouquets of books and pendant edges); both directions and primal dual realization proved. [Candidate record](../../results/records/region-pi-coloring-snake-graphs-c11-7.md).

* **Problem 11.1 — cactus embedding minimum:** [Proof](im-results/cactus-embedding-agent75.md), exact blob `be5bec44366f9d4313973356d228c5fe08fa5066`. Exact cycle-labeled dual-tree realizability criterion and algorithm for the minimum over embeddings; nested triangular snakes attain (6n)^(1/3)+O(1), sharp across all n-cycle cacti, whereas the maximum of the embedding minima is n+1. Independent reviews and original-scope/priority checks pending; exact minimum is algorithmic, not an elementary closed formula for arbitrary cacti. [Candidate record](../../results/records/region-pi-coloring-snake-graphs-p11-1.md).
* **Problem 11.2 — higher stacked snakes:** [Proof](im-results/stacked-agent75.md), exact blob `395d91c94f4968761a023485c52127e73ab66023`. Exact finite signature-transfer formula for every n,d; elementary exact formulas for stacks 3, 4 and 5, sharp eventual formula for each fixed d>=6, and uniform Theta(max(sqrt(n),(nd)^(1/3))) growth. Independent mathematical and source/priority checks pending, including whether the exact finite-state formula meets the intended scope. Python diagnostics: 1,500 elementary formula constructions, 56 uniform-palette instances, 36 small transfer-state tests. [Candidate record](../../results/records/region-pi-coloring-snake-graphs-p11-2.md).
* **Problem 11.5 — comparison with cyclic coloring:** [Proof](im-results/cyclic-comparison-agent75.md), exact blob `95182e43e4ca65f5c9efda874cb511dbb19e8a39`. Sharp general sixth-power comparison: cyclic chromatic number of the dual is O(Rπχ(G)^6) with exponent 6 optimal, while no reverse functional bound exists. Independent mathematical and source/priority checks pending; analytic proof, including a local-lemma construction on bounded-degree planar graphs and the nested-snake reverse separation. [Candidate record](../../results/records/region-pi-coloring-snake-graphs-p11-5.md).

* **Problem 11.6 restricted companion:** [Constant-factor algorithm for all trees](im-results/tree-approx-agent75.md), exact blob `4252075437c47f6422cea5f45b9e7c6564f31f50`. Deterministic at most 326 times optimal for every tree (hence every fixed cactus embedding), and the stacked-snake proof includes a 9-approximation for d>=6. General planar approximation and exact source scope remain open; this is not counted as a complete candidate.

## Reproduce

Run `lean --error=warning sims/RegionPi75.lean` and `lean --error=warning sims/NPComplete75.lean` under Lean 4.36.0-rc2: ten declarations each, only standard axioms (where used). RegionPi75 formalizes abstract single-pair quotient and forcing; NPComplete75 formalizes finite saturation, arithmetic capacities, padding and interval uniqueness. These are **not full formalizations** of the graph proofs.

With Python 3 and NetworkX run `python sims/check_region_pi_agent75.py`: 996 connected graph-atlas graphs, 19,846 single merges, 90 triangle-free graphs, 986 unlabeled trees, and companion path/square-bouquet checks. Run `python sims/check_npcomplete_agent75.py`: 513 parameter instances and four full constructive YES certificates (up to 146,321 vertices), plus simple plane primal/dual roundtrip. These finite checks support but do not replace the analytic arguments.

## Further reproduction and scope

Run `python sims/stacked_agent75.py` for the stack constructions and finite-state tests; run `python sims/tree_approx_agent75.py` for 5,446 unlabeled trees, 140 random subdivided trees, and 24 subdivided stars. The proofs are analytic; the diagnostics do not replace them.

P11.3 (general bases) and general P11.6 (approximation) remain open. P11.1 and P11.2 are exact algorithmic answers plus sharp asymptotic/elementary formulas as specified above; the independent source-scope reviews must explicitly assess this distinction. No new verified solutions are claimed.
