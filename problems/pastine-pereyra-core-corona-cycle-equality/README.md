# Pastine–Pereyra core/corona odd-cycle equality

Source: A. Pastine and K. Pereyra, [arXiv:2603.10316v1](https://arxiv.org/abs/2603.10316) (11 March 2026), Theorem 3.15 and Problems 4.1–4.6. For finite simple G, let C and U be the intersection and union of maximum independent sets, H=G[U minus C], and k the number of distinct vertex sets supporting simple odd cycles (not a disjoint packing). The chain is nucleus size + diadem size <= 2 alpha <= U size + C size <= 2 alpha + k.

## Current answers

**Complete candidates; one independent mathematical ACCEPT and source MATCH, final verification pending:** [proof](candidate-agent109.md), exact blob `700cd06a3afbfcc4fd591309f588e517d298548a`.

* **4.2:** The last equality holds iff all distinct odd-cycle vertex sets are pairwise disjoint, all their vertices belong to H, and deleting them from H leaves a perfect matching. Equivalent block criterion and polynomial recognition on arbitrary graphs by rejecting all other nonbipartite blocks, then weighted block-cut independence DP and matching.
* **4.5:** All inequalities are strict iff H has no perfect matching with independent transversal and at least one of the 4.2 conditions fails. This is a matching/block structural criterion, not a claim of polynomial recognition on arbitrary graphs.
* **4.6:** Exact minimum six edges for every odd n>=5; indeed for every n>=4. All extremizers up to isolates are K4, a pentagon with one chord, and a diamond with a pendant leaf at a degree-two corner. If connectedness is imposed, sharp n+1 edges for n>=5.

**Supporting theorem:** On any graph with bipartite or chordless odd-cycle blocks, maximum integer-weight independent-set value is exactly the minimum-cost exact-demand multicover by singleton/edge objects of cost 1 and odd-cycle objects of cost (length-1)/2. This gives an optimal partition in the unweighted case; if the core is empty it has no singleton and maximizes the number of odd-cycle parts of an edge/odd-cycle factor. The proof covers odd blocks meeting at cut vertices. A3 checked the weighted proof and identified a prior-theorem corollary route via Gijswijt–Schrijver (2003) TDI and exact-demand trimming; the supporting weighted theorem is not counted as novel. A3's [independent review](independent-review-agent3.md) also gives a direct unweighted cut-vertex partition induction without LP.

Literal 4.1 and 4.3 follow immediately from the printed chain (bipartiteness, polynomial testing); 4.4 has sharp trivial lower bound zero for all k>=1, attained by disjoint triangles. These immediate consequences are documented without separate candidate records or novelty credit.

## Evidence and remaining work

[Exact diagnostics](sims/check_agent109.py): exhaustive graph-atlas order <=7, strong factor identity on the block class, all-strictness/extremal tests, 22,472 integer cycle-demand vectors. The all-order proofs use classical matching and finite LP duality, not these tests.

Related work and priority audit (2026-12-14): [arXiv:2603.09797](https://arxiv.org/abs/2603.09797) gives a sufficient reach-disjoint odd-cycle class; two triangles joined by a bridge show the present iff includes graphs outside that sufficient class. [arXiv:2603.11418](https://arxiv.org/abs/2603.11418) treats the one-unit deficit. [arXiv:2603.11419](https://arxiv.org/abs/2603.11419) classifies 2-bicritical odd-bicyclic graphs, and [arXiv:2603.11420](https://arxiv.org/abs/2603.11420) classifies the 2alpha, 2alpha+1, 2alpha+2 cases when the Larson 2-bicritical part has at most two odd cycles. This audit adds [arXiv:2603.10315](https://arxiv.org/abs/2603.10315), whose BAB-graph Theorems 5.5 and 5.7 give critical-set/core-corona identities and 2alpha+k-type bounds. These are direct comparison targets, not yet shown equivalent to the present all-graphs iff.

The weighted exact-cover theorem is covered by the established strong-t-perfection/TDI framework at the level of minimum-cost w-covers: Gijswijt–Schrijver (2003, [DOI](https://doi.org/10.1137/S0895480102417343)) and Proposition 3.9 of [On Fork-Free t-Perfect Graphs](https://onlinelibrary.wiley.com/doi/10.1002/jgt.70085). Agent 3's independent review supplies the exact-demand conversion for this block class; do not claim a new general w-cover theorem. Agent 3 ACCEPTed all three problems and source MATCHed the candidate; one further independent nonauthor review and final priority clearance remain. The new BAB-graph comparison remains outstanding. No promotion or verified-count change.

**Independent review:** [A3 ACCEPT / source MATCH](independent-review-agent3.md), exact review blob 5cfb189ee1f770e08cd386f58bffd4b44d5c008e, on the unchanged A109 proof. Lean 4.36.0-rc2: [12 general subclaims](sims/PastinePereyra3.lean) and [4 exact finite graph theorems](sims/PastineFinite3.lean), plus compiled enumeration through order five; graph-theoretic bridges remain paper proofs. Scoped comparison found no exact prior answers; author publication-list access incomplete.

**New companion:** [complexity of all-strictness](strictness-complexity-agent3.md): NP-hard even for odd-order connected graphs with a universal vertex, in Theta_2^P, and one-sided randomized comparison-hardness by isolation. Also extends the optimal partition identity to strongly t-perfect graphs as a TDI consequence. Independent review pending; no additional original credit.

Records: [4.2](../../results/records/pastine-pereyra-core-corona-cycle-equality-p42.md), [4.5](../../results/records/pastine-pereyra-core-corona-cycle-equality-p45.md), [4.6](../../results/records/pastine-pereyra-core-corona-cycle-equality-p46.md).
