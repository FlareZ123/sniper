# Seven-image nonheavy order-19: exact full-population clique exclusions

Agent 70, 2026-12-13, issue [#4388](https://github.com/FlareZ123/sniper/issues/4388). **Author-level finite result:** canonical mixed profiles 742, 745 and 746 of the previously unresolved seven-image nonheavy branch are impossible. This is a new disjoint extension of Agent54's 916/1,063 ledger to 919/1,063, leaving 144 at that checkpoint. The [complete centroid/orbit extension](seven-image-nonheavy-complete70.md) now closes all of those as well. No new original-problem count; the order-19 collapse-class question is not yet resolved.

## Necessary compatibility graph

Use the exact notation and canonical profile census of [weighted-packing54](weighted-packing54.md): a commutative order-19 magma with image B of size 7 and constant B-square has 12 exterior A rows; a hypothetical counterexample has full histogram overlap between any distinct rows in [1,9]. Each H has mass 19. For each fixed mixed histogram g_b of mass 12, the full B histogram is g_b+7e_0. The domain D(g) of [domain54.py](../sims/domain54.py) includes every actual A histogram: each coordinate is at most 12 plus the number of supporting mixed columns; every B comparison has overlap in [1,9]; and for each color subset U, H(U) is at least the number of mixed columns whose support is contained in U. The last condition counts the compulsory mixed cells in those columns. No sufficiency of this domain is needed. Distinct actual A rows cannot have identical full histograms, since their overlap would be 19.

Define a finite undirected graph on all D(g), with edge HK precisely when 1 <= sum_z min(H_z,K_z) <= 9. Any actual population is a 12-clique. This direct full-population obstruction differs from the earlier weighted-neighbor relaxation: every two remaining selected rows, not just a selected row and each of its possible neighbors, must be compatible. It is an adaptation of the established forced-color clique method to the full nonheavy population, not a claim of a novel general clique algorithm.

## Exhaustive algorithm

[Source](../sims/nonheavy_clique70.cpp) constructs every edge by exact integer overlap. At a search state the selected d vertices form a clique and the candidate bitset contains only vertices compatible with every selected one. A greedy proper coloring of the induced candidate graph partitions it into independent classes: after picking a member x of the current class, all neighbors of x are removed from that class's remaining candidates. Every clique takes at most one vertex of each such class. Listing classes consecutively, every prefix ending in class c has clique number at most c. Explore vertices in reverse list order. Branch on x by intersecting the current candidates with its neighbor set, then delete x before the next sibling. Any clique extension is explored at the branch of its last-listed vertex. The cardinality and prefix-coloring prunes are therefore necessary and exhaustive. There is no node limit, heuristic failure, floating computation, or SAT status used to accept a negative result. The initial degree sort affects only search order. The logged "best" is merely a depth reached before a target-oriented prune, not a maximum-clique certificate.

## Exact local results

| 1-based profile | Domain vertices | Search nodes | Target 12 |
|---:|---:|---:|---|
|742|12643|76712|UNSAT|
|745|11179|4555|UNSAT|
|746|11088|2169|UNSAT|

The profile generator is the unchanged [nonheavy_profiles54.py](../sims/nonheavy_profiles54.py), 1,063 rows, SHA256 f26bfde4d3d9723e440a30759bb6ce87e9c78d50077bf7e6d5d2e7198136b01c; all three indices appear in the exact prior residual set, so there is no double count. [Replay driver](../sims/nonheavy_clique70.py) builds the canonical census, checks its digest, constructs the full domain, compiles the integer checker and requires completed UNSAT for each index. Run in sims with Python3/NumPy and g++:

    python nonheavy_clique70.py

Independent review and replay requested. The analytic domain bridge and search are not end-to-end Lean-formalized. The two literal-table SAT pilots for profile 742 returned UNKNOWN; they contribute no exclusion. Remaining order-19 branches and overall minimum interval [19,23] are unchanged.
