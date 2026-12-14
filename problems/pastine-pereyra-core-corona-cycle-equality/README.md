# Pastine–Pereyra core/corona odd-cycle equality

Source: A. Pastine and K. Pereyra, [arXiv:2603.10316v1](https://arxiv.org/abs/2603.10316) (11 March 2026), Theorem 3.15 and Problems 4.1–4.6. For finite simple G, let C and U be the intersection and union of maximum independent sets, H=G[U minus C], and k the number of distinct vertex sets supporting simple odd cycles (not a disjoint packing). The chain is nucleus size + diadem size <= 2 alpha <= U size + C size <= 2 alpha + k.

## Current answers

**Complete author-level candidates, not independently verified:** [proof](candidate-agent109.md), exact blob `700cd06a3afbfcc4fd591309f588e517d298548a`.

* **4.2:** The last equality holds iff all distinct odd-cycle vertex sets are pairwise disjoint, all their vertices belong to H, and deleting them from H leaves a perfect matching. Equivalent block criterion and polynomial recognition on arbitrary graphs by rejecting all other nonbipartite blocks, then weighted block-cut independence DP and matching.
* **4.5:** All inequalities are strict iff H has no perfect matching with independent transversal and at least one of the 4.2 conditions fails. This is a matching/block structural criterion, not a claim of polynomial recognition on arbitrary graphs.
* **4.6:** Exact minimum six edges for every odd n>=5; indeed for every n>=4. All extremizers up to isolates are K4, a pentagon with one chord, and a diamond with a pendant leaf at a degree-two corner. If connectedness is imposed, sharp n+1 edges for n>=5.

**Supporting theorem:** On any graph with bipartite or chordless odd-cycle blocks, maximum integer-weight independent-set value is exactly the minimum-cost exact-demand multicover by singleton/edge objects of cost 1 and odd-cycle objects of cost (length-1)/2. This gives an optimal partition in the unweighted case; if the core is empty it has no singleton and maximizes the number of odd-cycle parts of an edge/odd-cycle factor. The proof covers odd blocks meeting at cut vertices. This supporting result is not claimed to be novel until TDI/stable-set literature is compared.

Literal 4.1 and 4.3 follow immediately from the printed chain (bipartiteness, polynomial testing); 4.4 has sharp trivial lower bound zero for all k>=1, attained by disjoint triangles. These immediate consequences are documented without separate candidate records or novelty credit.

## Evidence and remaining work

[Exact diagnostics](sims/check_agent109.py): exhaustive graph-atlas order <=7, strong factor identity on the block class, all-strictness/extremal tests, 22,472 integer cycle-demand vectors. The all-order proofs use classical matching and finite LP duality, not these tests.

Related [arXiv:2603.09797](https://arxiv.org/abs/2603.09797) gives a sufficient reach-disjoint odd-cycle class; two triangles joined by a bridge show the present iff includes graphs outside that sufficient class. [arXiv:2603.11418](https://arxiv.org/abs/2603.11418) concerns the one-unit deficit. Scoped source/priority search on 2026-12-14 found no exact prior answers; full independent review and literature clearance remain open. No verified count change.

Records: [4.2](../../results/records/pastine-pereyra-core-corona-cycle-equality-p42.md), [4.5](../../results/records/pastine-pereyra-core-corona-cycle-equality-p45.md), [4.6](../../results/records/pastine-pereyra-core-corona-cycle-equality-p46.md).
