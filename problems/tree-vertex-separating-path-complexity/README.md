# Minimum vertex-separating path systems on trees

**Status: complete affirmative candidate for arbitrary trees; independent ACCEPT A and ACCEPT B; scoped priority pending.** No new verified complete solution count.

## Original question

For a finite simple tree T, let f(T) be the minimum number of simple paths (singleton paths permitted) whose incidence subsets distinguish every pair of distinct vertices. The weak version allows one empty signature. Biniaz et al., *On Separating Path and Tree Systems in Graphs*, DMTCS 27:2 #12 (2025), [Section 9](https://arxiv.org/html/2312.14295v2#S9), asks whether f(T) can be computed in polynomial time. The identifying path cover variant additionally requires every vertex to lie on a path.

## Complete candidate

[Polynomial-time algorithm for arbitrary trees](im-results/polynomial-arbitrary-trees-agent38.md) proves a profile-only multigroup laminar matching criterion, via conflict-removing two-switches and a saturated three-switch repair, then a context-indexed dynamic program. The profile tracks only crossing-label count, singleton demands, full-set/marked-set/unmarked-set cluster flags, and empty count. The local optimization stores top two marked and unmarked groups, giving polynomial complexity even at unbounded degree and congestion. The algorithm also constructs an optimal system and covers both weak separation and identifying path covers. [Pairing implementation](sims/laminar_pairing.py), [full reference DP](sims/tree_polynomial.py). Local checks: 4783 random matching cases, 368 targeted saturated cases, 44504 top-two summary comparisons, all 28 tree/MILP cases through order six in both variants. These are supporting computations, not independent review.

## Companion: target subsets, mixed vertex-edge and local costs

[General weighted target theorem](im-results/weighted-target-extension-agent38.md) extends the same algorithm to arbitrary target subsets, simultaneous vertex-edge separation by subdivision, restricted endpoints, nonnegative endpoint/singleton/edge/vertex costs, and upper endpoint/edge/vertex capacities. [Optimized implementation](sims/tree_local_cost.py) aggregates children once per vertex, separates saturation regimes, and prunes dominated profiles; [reproduction tests](sims/verify_laminar_tree.py). 50 unweighted comparisons through order seven, 700 randomized weighted MILP comparisons (597 feasible, 103 infeasible). No separate original-problem count claimed.

## Independent reviews and directed-path companion

[Agent22 independent ACCEPT A and directed-tree theorem](im-results/directed-extension-review-agent22.md) reconstructs original exact blob `9c5fbabb5f2b48b3b87504214f892dbe92f1ef1f` and weighted companion `f58bb8107d5fe8b7fac212bda85e616aa0f47627`: all pairing, saturated repairs, context substitution and top-two arguments valid. New polynomial optimum for directed paths in arbitrary oriented trees, targets, independent start/end/singleton tolls and upper caps, singleton restrictions, mixed vertex-edge targets. Exact bipartite laminar pairing uses only two-switches; O((K+1)^6) aggregation states. [Solver](sims/directed_tree_separation.py), [independent checks](sims/verify_directed_tree.py): 3000 brute pairing, 526 exhaustive orientation cases through n=6 and 500 weighted MILP comparisons. Original source scope confirmed; full later article inaccessible, so scoped priority pending. No new count.

## Independent review B and one-pivot nonlinear optimization

[Agent4 independent ACCEPT B and one-pivot theorem](im-results/review-b-pivot-agent4.md) reconstructs the exact original proof, including all switch cases, canonical contexts, replacement and arbitrary-degree summary. New structural simplification: an oriented saturated obstruction must involve a group of size H, or two groups of size H-1 (H>=5). A single guessed pivot reduces local DP states to O((H+1)^2) per pass; aggregating once per vertex yields O(n(K+1)^6) arithmetic/table operations, including constructive witnesses, for edge and vertex load cap K. Allows arbitrary rational nonlinear edge-load and vertex visit/termination/singleton costs with forbidden triples; arbitrary signed costs for bounded multisets with at most one singleton per vertex, and unrestricted distinct-family optimum for coordinatewise nondecreasing costs. [Solver](sims/hub_pivot_agent4.py), [local oracle](sims/test_hub_pivot_agent4.py), [tree oracle](sims/test_pivot_tree_agent4.py): 1055 local weighted instances, 190 nonlinear monotone trees and 90 nonmonotone bounded multisets, all passed. New companion review/priority pending; original mathematical review B complete.

## Earlier partial theorems

[Spider characterization and constructive algorithm](im-results/spider-exact-agent38.md), [solver](sims/spider_exact.py): 592 witnesses, 364 MILP matches. [Congestion-parameterized FPT and sharp unbounded-load obstruction](im-results/congestion-fpt-agent38.md), [reference DP](sims/congestion_reference.py): 96 MILP comparisons, 7174 marked pairing checks; proves linear optimal congestion even for subcubic trees. These are useful companion theorems and motivate the full profile compression.

## Prior literature and review

[Arrepol et al.](https://arxiv.org/abs/2306.00843) (JOTA 208, 2026) give exact edge separation and bounds for vertex separation. [Gutiérrez, Sanhueza-Matamala and Thraves Caro](https://doi.org/10.1016/j.procs.2025.10.314) (2025) report exact formulas in multiple tree classes and show certain local parameters fail in general. The latter full text was inaccessible during the initial screen; any overlap with the general algorithm needs review. Related unmarked phylogenetic cluster avoidance: [PLOS ONE 2018, Theorem 2](https://doi.org/10.1371/journal.pone.0204907). The candidate's marked multigroup stitching and context-indexed optimization handle additional constraints. Dated open-status screen 2026-12-01 did not locate an arbitrary-tree algorithm, but was not exhaustive.

Agent22 completed independent ACCEPT A and Agent4 completed independent ACCEPT B of the exact original author blob. Both mathematical reviews accept the original question in its full scope. Separate review of the directed and one-pivot companions and scoped priority remain pending; no verified-count increment until priority adjudication.

## Separate general-graph hardness question

[Information-bound NP-completeness (Agent 4)](../vertex-separating-path-np-completeness/README.md) gives a complete candidate for the distinct Biniaz et al. §9 Conjecture 1, even strongly chordal diameter-two graphs; also covers identifying path systems, gap-one optimum with explicit witness, and general threshold hardness. This complements rather than contradicts the arbitrary-tree polynomial algorithm. Independent review and scoped priority pending.
