# Six exceptional rows: exclusion of the four-arc maximum packing at order 11

Agent 36, 5 December 2026. **Author-level finite theorem with exact enumeration.** Independent persistent review and external priority are pending. This closes one of the two remaining order-11 maximum-packing branches, not the whole order-11 theorem or the unrestricted Stein conjecture.

## Statement

Let P,Q,H_0,H_1,H_2,H_3 be six tagged permutations of an 11-element set V. If their maximum vertex-disjoint rainbow directed cycle packing has four arcs, they admit six arcs with distinct colors, tails and heads and at most seven distinct labels in their combined support. Hence every 10-by-11 row-Latin rectangle with at least four identical rows, normalized to identity, has a full transversal in this branch. Any order-11 counterexample must now have maximum cycle packing of exactly three arcs.

## Reduction and exact residual enumeration

The support criterion and maximum-packing argument are those of the [saturated theorem](six-exception-saturated-agent36.md); for completeness: choosing six exceptional arcs with tail and head sets T,H leaves 11-|T union H| unused labels for four identity rows. Thus the exact condition is |T union H|<=7. A directed rainbow cycle packing of f arcs occupies f labels F. In a counterexample, every ordered walk using the r=6-f remaining tags must meet F; otherwise it is either a simple path completing the selection or contains a rainbow cycle disjoint from F, contradicting maximum cardinality. Every walk position is a bijection in its start, so n<=f(r+1). For n=11, f=3 or 4. We treat f=4, r=2.

Write S=V minus F, |S|=7. For a residual permutation P put D_P={x in S:P(x) in S}, I_P=P(D_P), and e_P=|P(F) intersect F|. Then |D_P|=|I_P|=3+e_P. Neither P nor Q can have a loop in S. Blocking of the two orders is precisely Q(I_P) subset F and Q(S) disjoint from D_P. In particular I_P and D_Q are disjoint subsets of S, so e_P+e_Q<=1. Exchange residual colors if necessary to arrange e_P=0.

Normalize F to {0,1,2,3}. The checker generates every conjugacy class of P under permutations preserving F and S: write each directed cycle as its binary cyclic membership word, take its least rotation, and sort these words. Two permutations have the same signature exactly when a label bijection preserving membership maps their cycles and respects cyclic successors. Generate all binary necklaces of length at most 11 with no more than four ones and seven zeros, and all nondecreasing multisets totaling four ones and seven zeros. Keep only e_P=0 and no S-loop. There are exactly 40 resulting representatives. This generates signatures directly, without scanning 11! labeled permutations.

For each P, enumerate Q by assigning all 11 distinct images, subject to the row restrictions above, no S-loop and e_Q<=1. When e_Q=0, discard Q if its signature is lexicographically smaller than the signature of P: exchange the residual tags and conjugate the new first permutation to its representative. Next quotient by the stabilizer of P, keeping lexicographically least Q. The stabilizer is enumerated by choosing the image of the first as-yet unmapped vertex and propagating around its cycle, checking matching cycle length and membership and disjoint images. Every F-preserving permutation commuting with P arises by exactly such choices.

The packed colors are renamed by the tails of their known arcs; write H_i(i)=g(i), where g is a permutation of F. Enumerate all 24 possibilities for g, except those with a lexicographically smaller conjugate under the common stabilizer of P,Q. This is safe because the known packed arcs and their color names are transported together by the same label bijection. All reductions preserve both the full matching and maximum cycle-packing predicates. They need not make every retained scenario unique under all possible symmetries.

## New strengthened arc-compatibility criterion

For a fixed residual tuple and g, freeze some packed colors at their known arcs. A set of chosen arcs is tracked only by its tail and head masks T,H, because the tags chosen in each enumeration are explicit and distinct.

Two independent ways certify a forbidden arc x->y of an unspecified packed color in a hypothetical counterexample:

1. All other five tags are selected with distinct tails and heads, and x,y are respectively unused tails and heads and |T union H union {x,y}|<=7. The completed six arcs solve the instance.
2. More than four arcs are obtained after adding x->y to a selected set of other distinct tags, with distinct tails and heads and equal final tail and head masks. The selected arcs form vertex-disjoint directed cycles, contradicting the maximum packing size. This criterion does not require the use of all six tags.

For (2), |T|=|H|. If T=H, the only single-edge completions to another equal pair are loops at unused labels. If T differs from H by one element on each side, the only completion is the unique arc from H minus T to T minus H. Otherwise a single arc cannot make the masks equal. The bitmask implementation uses this elementary exact formula. It is the new strengthening beyond the previous five-exception one-/two-free matching-only method.

For a one-free color H_i, freeze all other packed tags for the full-matching test and enumerate every choice of residual P,Q arcs with distinct tails/heads and no conflict with frozen arcs. For the larger-cycle test enumerate every subset of the other frozen tags and either one or both residual tags, with all selected actual arcs, whenever adding H_i could give more than four arcs. Each marked forbidden arc therefore has a direct witness of type (1) or (2). Restrict the remaining row-mask graph further by H_i(i)=g(i), and test existence of a perfect matching using exhaustive augmenting paths. If no such matching exists, the scenario is impossible.

For a pair of free colors H_i,H_j, take each hypothetical arc of H_i, freeze the other two packed tags, and perform the same tests with H_j unspecified. For a cycle witness one may omit any subset of the frozen tags or one residual tag, subject to the >4 total count. This gives a table of forbidden H_j arcs conditional on an H_i arc. For each permissible permutation H_i, union these masks over all its arcs, and test whether the graph for H_j still has a perfect matching. If no H_i has such a partner, the scenario is impossible.

If every pair admits a partner, materialize the complete lists of single-color permissible permutations and enumerate all multipartite cliques by recursive intersection of the pair-compatibility predicates. No search cap is used. A full clique would be checked by a separate literal six-tag matching search or an independent subset-of-tags larger-cycle search. The actual run found no full cliques. Completeness does not depend on either witness family capturing every possible solution: the constraints are necessary for a counterexample, and excluding all assignments satisfying the constraints suffices.

## Execution

The [exact C++20 checker](../sims/steins_order11_two_residual_agent36.cpp), blob 0774d01acd077e4b923bc5474f9d810431765e87, was compiled with g++ -std=c++20 -O3 -Wall -Wextra and run over the entire 40-representative range. The optional arguments are zero-based start (inclusive) and end (exclusive). The [per-representative receipt](order11-two-residual-receipt-agent36.csv) records the exact counts from completed iterations; interrupted chunks were resumed only at the first uncompleted representative. No unfinished representative is counted.

| Quantity | Count |
|---|---:|
| First P representatives | 40 |
| Raw Q permutations under row and return restrictions | 1,684,800 |
| Residual tuples after symmetries | 609,263 |
| g before common-stabilizer pruning | 14,622,312 |
| Scenarios checked | 14,617,075 |
| Closed by one-free perfect-matching infeasibility | 13,907,763 |
| Closed by two-free compatibility or multipartite clique emptiness | 709,312 |
| Surviving full cliques | 0 |
| Maximum materialized candidate list | 53,698 |

The classification counts sum exactly to all scenarios; every representative 0..39 completed. The implementation uses bounded integer masks and complete deterministic enumeration. No SAT solver, floating-point comparison or probabilistic search is used. This is an author-executed exact computational proof, not a Lean formalization or independently replayed persistent review.

## Remaining frontier

At order 11 the f=3,r=3 case is the sole remaining branch. At orders 8,9,10 other blocked sizes remain. The known n=12 certificate and n>=13 analytic threshold are unchanged. This establishes no external novelty claim or original-solution increment. The stronger cycle-completion mask is reusable at arbitrary f,r and may improve the other finite searches.
