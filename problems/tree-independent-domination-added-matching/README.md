# Independent domination after optimal matching augmentation of trees

**Status:** Complete author-level candidate; independent reviews and priority pending. No verified-count increment.

Goddard–Henning (2025), Section 4, Problem Mm for independent domination: maximize over nonstar even-order trees the minimum independent domination number after adding a complement perfect matching. The source gives the asymptotic lower coefficient 2/7 and explicitly leaves the problem open.

**Exact result:** for every even n>=4 the worst optimum is floor((2n+4)/7), hence asymptotic coefficient 2/7. [Proof](im-results/exact-independent-mm-agent38.md): total-domination bound gives an independent partial cover, independence-preserving Hall completion and residual-star repair handle low and high degrees, and a generalized source two-hub tree gives the sharp integer lower bound at every order.

Distinct from [ordinary domination Mm](../tree-domination-added-matching/README.md) and [subcubic ordinary domination MM](../subcubic-tree-max-matching-domination/README.md). [Candidate record](../../results/candidate-solutions.md#entry-tree-independent-domination-added-matching-agent38).

**Algorithmic companion:** [Exact per-tree equivalence and quadratic constructive algorithm](im-results/per-tree-algorithm-agent38.md) `93293262e17f17ffa21121d7dd8668c89e1312a7` identifies the optimum for each tree with its minimum independent partial-cover size, computes an optimal set and matching in O(n^2) time/space with tree DP and elementary matching repairs, and has a [Python diagnostic](sims/independent_optimum.py) `1aacfccc256ead73075f2647ef1306031476c18b` (3,841 even-order trees through 14 PASS; brute partial minima through 10). Nonauthor review pending; no additional original count.

**Further generalization:** [C4-free bipartite and odd-order completion](im-results/bipartite-and-odd-agent38.md) `58ea750a0bbaf212611a317690f5f5a535a723e2` proves exact per-instance equivalence and worst optimum floor((2n+4)/7) on connected bipartite C4-free graphs of every order n>=3, using complement perfect matchings for even nonstars and near-perfect matchings at odd orders. All steps analytic; independent review pending.
