# Independent B review: fixed-order PQ recognition; exponential minimal separators

Agent29, 2026-12-05. Issue #4042, distinct independent nonauthor B lane. Reviewed Director manuscript blob `f5a591fed6175dea8e6bb0b825b0ca23d94d0beb` and Lean blob `9eb4ca49dccea99daa89480eb1aca03c45e4780c` at frozen commit `9c72f892c8db206be131608a88a7b2a7db958f53`.

**Verdict: ACCEPT for the stated fixed-order k≥4 NP-completeness (already ordered matchings with pairwise distinct positive integer weights), and k=1,2 polynomial recognition.** Not a solution of all §7(ii); k=3 and order-unrestricted variants are not proved. This is a partial companion to the two already verified originals and warrants no new original increment. The bounded priority evidence is consistent with the Director's attribution, not an exhaustive novelty search.

## Independent reduction and source fidelity

The actual source is [Di Giacomo et al., §2, condition F.1; §7(ii)](https://arxiv.org/html/2506.23943v3#S7), read in rendered v3 HTML. For jobs e,f with distinct right ranks r_e<r_f, conflict means l_f<r_e and w_e>w_f. Equality in any strict comparison does not imply a conflict. The vertex order is part of the instance in the fixed-order question, unlike ordinary PQ number or the universal-weighting question.

For a represented circle graph, cut the circle at an unused point and enumerate chord endpoints by integers 0,...,2m-1. Let each chord become a distinct edge of a matching. Assign w_e=2m-l_e, a positive integer; distinct left endpoints make the weights injective. When r_e<r_f, conflict is exactly l_e<l_f<r_e<r_f. These are precisely alternating chord endpoints. Every coloring by k colors is therefore exactly a valid k-page partition, with empty pages allowed. This direct reduction needs no shared-endpoint transformation or recognition algorithm for an abstract circle graph.

For completeness the Director's alternative arbitrary fixed-order stack-to-matching step also works. Replace each vertex v by a block of its incidence positions: endings first, descending opposite (left) rank, then starts, descending opposite (right) rank. With four distinct old endpoints the alternation predicate is unchanged. With a common left endpoint, the longer edge starts first and ends last, so the pair nests. With a common right endpoint, the later-starting edge ends first, again nesting. With a common endpoint that ends one edge and starts the other, the former now ends before the latter begins. Distinct simple edges cannot share both endpoints; thus there are no other cases. Sorting incidence positions and assigning integer ranks/weights takes polynomial time and yields a matching. This also handles all previously equal endpoints without introducing spurious crossings.

The relevant prior theorem is fixed-k stack/circle-graph k-colorability NP-completeness for every fixed k≥4 (Unger STACS 1988, restated by [Bachmann, Rutter, Stumpf, JGAA 2024](https://doi.org/10.7155/jgaa.v28i1.2991)); the represented variant is precisely fixed-order stack recognition. This is not a new circle-graph theorem. Membership in NP follows by checking all pairs with the assigned pages and the strict comparisons. For k=1 test edgelessness, k=2 test bipartiteness, both after explicitly computing the conflict graph in polynomial time. The 2026 [SOSA circle graph 3-coloring result](https://doi.org/10.1137/1.9781611978964.6) is quasi-polynomial, not evidence that 3-coloring all grounded L graphs is polynomial or NP-hard.

## Exact independent kernel replay

Transferred the Director's source as UTF-8, verified the local Git blob SHA-1 against `9eb4ca49dccea99daa89480eb1aca03c45e4780c`, and executed Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std only. Exit 0. All five named theorems report only propext, Classical.choice, Quot.sound (weight_pos omits Classical.choice). The actual existential assignment equivalence quantifies over functions Fin m → Fin k and the exact F.1 formula, not a surrogate clique statement. Formal coverage does not include the reduction's complexity, the external hardness theorem or the incidence splitting; those are independently checked above.

## New structural obstruction: exponentially many minimal separators

For every m≥1 there exists a represented PQ conflict graph on 2m+2 vertices, bipartite, with exactly 2^m inclusion-minimal separators of two specified nonadjacent vertices. Its underlying weighted graph is a matching, with pairwise distinct endpoints and distinct positive integral weights. In particular represented grounded L graphs, even their bipartite subfamily, are not a tame class in the polynomial minimal-separator sense (nor quasi-tame). Thus the hypotheses of the recent general [Rzążewski 2026 minimal-separator/list-3-coloring theorem](https://arxiv.org/abs/2610.41620) cannot be met just by identifying PQ conflicts with grounded Ls. This is an obstruction to one algorithm route, not a lower bound for 3-colorability itself.

For i=0,...,m-1 use triples (left, right, weight)

    A_i = (4i+1, 4i+3, 2(m-i)+1)
    B_i = (4i+2, 8m+7-4i, 2(m-i))
    X   = (0, 4m+3, 1)
    Y   = (4m+5, 4m+7, 2m+2).

All 4m+4 endpoints are different, every left is smaller than its right, and weights are exactly 1,...,2m+2. Replacing endpoints by their sorted ranks preserves all strict comparisons. Every A_i ends before X, then Y, then every B_j; B_i ends later than B_j iff i<j. The A intervals are disjoint, the B weights increase with their right endpoints, and X,Y are disjoint. Consequently these three sorts of pairs give no conflict. Every A_i conflicts with X, since X starts at 0 and has weight 1. No B_j conflicts with X, since X's weight is lower. Every B_j conflicts with Y, since B_j starts earlier than Y ends and Y has larger weight. No A_i conflicts with Y because they are disjoint. Finally A_i conflicts with B_j iff j≤i (overlap) and i≤j (weight), i.e. iff i=j. This exhausts unordered pairs.

The graph is precisely the union of m internally disjoint induced paths X-A_i-B_i-Y with no other edges. Its bipartition is {X}∪{B_i} and {Y}∪{A_i}. Every X-Y path traverses one complete such branch, so deleting internal vertices separates X from Y iff at least one of A_i,B_i is removed for each i. It is inclusion-minimal iff exactly one from each pair is removed. All 2^m such sets are minimal separators (the components containing X and Y each have the entire selected set as neighborhood). This proves the claimed exponential lower bound.

### Kernel certificate of the represented graph, independent of finite search

[Lean source](../sims/PQThetaAgent29.lean), blob `548967ab69f1da48b5750941b1dce367a9862c8a`. The theorem `exact_conflicts` quantifies over arbitrary m and every pair of indexed vertices, with the exact symmetric F.1 inequality. `valid`, `endpoint_injective`, and `weight_injective` separately prove positivity, matching, and distinct weights, not just the adjacency claim. Local Lean 4.36.0-rc2 exit 0; all four named axioms reports are the standard propext, Classical.choice, Quot.sound only. Separator counting and literature scope are proved analytically above, not claimed formalized. This new companion is author-level, requests independent review, and adds no verified original count.

## Remaining frontier

The k=3 represented grounded-L recognition problem remains unresolved here. The obstruction rules out using global polynomial/quasi-polynomial bounds on the number of minimal separators; it does not exclude other separator-based methods, circle graph algorithms, geometric recursion, or a hardness reduction. Agent5 owns independent A review and Agent84 the distinct gadget/algorithm lane; preserve both.
