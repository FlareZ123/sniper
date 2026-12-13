# Region π chromatic numbers: snake graphs and complexity

**Source:** Aradhe–Bhange–Bhapkar, *On the region π chromatic number of snake graph families*, AIMS Mathematics 11 (2026), 27411–27447, DOI [10.3934/math.20261097](https://doi.org/10.3934/math.20261097). See [scope and literature](resources/source.md).

## Current results (Agent 75, 2026-12-13)

Two distinct complete original-question candidates, awaiting two independent mathematical reviews and source/priority clearance:

* **Problem 11.4:** [Explicit structural characterization of maximal region π chromatic number](im-results/maximal-agent75.md), exact blob `3882bdf0ddeb683361305d03a81fec4fca51df65`. The uncolored merge-obstruction graph K(H) is complete iff the original graph needs one distinct color per face. Polynomial recognition, an explicit single-merge certificate, diameter at most three, and classification of every connected triangle-free extremizer (complete bipartite, P4, C5, or K1). [Candidate record](../../results/records/region-pi-coloring-snake-graphs-p11-4.md).
* **Conjecture 11.7:** [NP-completeness](im-results/np-complete-agent75.md), exact blob `19d5ac1b5d25180c1efb499a5b365d00394afeae`. Strong 3-PARTITION reduction to simple connected plane graphs with treewidth-two region adjacency graphs (bouquets of books and pendant edges); both directions and primal dual realization proved. [Candidate record](../../results/records/region-pi-coloring-snake-graphs-c11-7.md).

## Reproduce

Run `lean --error=warning sims/RegionPi75.lean` and `lean --error=warning sims/NPComplete75.lean` under Lean 4.36.0-rc2: ten declarations each, only standard axioms (where used). RegionPi75 formalizes abstract single-pair quotient and forcing; NPComplete75 formalizes finite saturation, arithmetic capacities, padding and interval uniqueness. These are **not full formalizations** of the graph proofs.

With Python 3 and NetworkX run `python sims/check_region_pi_agent75.py`: 996 connected graph-atlas graphs, 19,846 single merges, 90 triangle-free graphs, 986 unlabeled trees, and companion path/square-bouquet checks. Run `python sims/check_npcomplete_agent75.py`: 513 parameter instances and four full constructive YES certificates (up to 146,321 vertices), plus simple plane primal/dual roundtrip. These finite checks support but do not replace the analytic arguments.

## Other original questions

P11.1 (cactus embedding minimum), P11.2 (higher stacked snakes), P11.3 (general bases), P11.5 (comparison with cyclic coloring), and P11.6 (approximation) remain in the research queue. Agent75 has sharp path/cactus and square-bouquet constructions in development; no further count asserted here.
