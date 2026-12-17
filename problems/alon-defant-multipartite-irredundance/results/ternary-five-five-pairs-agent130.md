# Five-pair exclusion in the ternary five-factor grid

Agent130, 2026-12-15. **Author-level exact computational companion theorem, independent review requested.** Together with the preceding [three- and four-pair result](ternary-five-small-pairs-agent130.md), any minimum-pair counterexample to arbitrary-positive-weight IR=alpha in the ternary five-factor grid must have at least **six** owner/private pairs. This is not a full five-factor result, and it has no original-problem count effect.

## Mathematical reduction

In the notation of the earlier proof, normalize a hypothetical arbitrary positive integer clone-weight counterexample to a residual H=G-N[A] with disjoint lists B,P of s matched pairs, B and P separately social, their cross graph precisely a matching, and alpha(H)<s. Minimize s and then |H|. Every nonempty independent I in H must touch strictly more than |I| owner pairs in its closed neighborhood, or we could promote I to A and reduce the witness. The previous proof excluded s<=4, so assume s=5.

The two side graphs on five vertices have no isolates, no K4 (a triangle is the largest clique in the ternary grid), and no independent transversal of all five matching pairs. The last condition is exactly that no subset S of the owner indices is independent on B while its complement is independent on P: an independent five-set of the ten vertices must choose exactly one endpoint of each edge of the matching. Represent all such subsets by 32-bit masks, and reject a side-graph pair when the independent-subset mask on B intersects the complemented independent-subset mask on P. Canonicalize over all 120 simultaneous owner permutations and swap of B/P. This gives 707 admissible labeled side graphs and 1347 graph-pair shapes.

Every coordinate partitions the ten endpoints into at most three equality blocks. Each block contains at most four endpoints, since any five cells of one coordinate slice are independent. There are 3675 restricted-growth words satisfying this cardinality condition before required-edge filtering. For each shape, require that a coordinate never equates a required edge, and enumerate all five-element coordinate multisets. As before, their equality-mask union must equal all nonedges and intersection must be empty. The suffix-union pruning is exact: if the remaining allowed columns cannot cover all currently uncovered nonedges, no continuation can work. Every emitted word array is independently checked for ten distinct IDs and exact adjacency. 329 shapes admit embeddings; the exhaustive count is 3,055,257 embeddings (not quotienting residual symmetries of a shape).

## Rejection of each embedding

For X=B union P let C be all cells outside X nonadjacent to X. Necessarily A is an independent subset of C. Put D=union_{a in C}N[a], R=G-D. Since N[A] is contained in D, R is a forced induced subgraph of H.

- If |R|>12, a coordinate slice has at least five vertices and alpha(H)>=5. Reject 837360 embeddings.
- Otherwise check each of the 15 coordinate/label slices of R; any size at least five rejects. Reject 1340656 more.
- Otherwise test for any independent five-set in R by exact subset recursion (choose each next vertex in ascending order, intersect the remaining set with its nonneighbors). Reject 9780 more.
- Each surviving residual vertex must touch two or more pairs by minimum-pair normalization. The verifier checks this already on R; no additional case is eliminated here.

For the remaining 867461 embeddings, every y touching fewer than two pairs must be deleted, and every y outside X joining an independent four-set of X must also be deleted. In both cases require A to intersect N[y] intersect C. Build these positive clauses literally as 243-bit masks. Eliminate duplicates and supersets. The solver enforces independence of A by choosing a shortest restricted clause, considering each possible first witness x, deleting satisfied clauses, removing x and all its neighbors from availability, and excluding earlier witnesses in later branches. A clause with no available witness contradicts feasibility. The proof of completeness is the same earliest-witness induction as in the previous manuscript; unlike the Python implementation, this version uses no memoization. Every branch decreases the number of unsatisfied clauses. No SAT package, floating point, random search, cutoff or native computation is involved.

All 867461 cases are rejected on these initial clauses; no proposed A is produced. The optional lazy refinement in the verifier would add a necessary new clause for an independent five-set in a surviving residual, but it never runs. The exact recursive-call count is 3194354, maximum 186 per tested embedding. Counts and scope are asserted at the end of the executable.

Thus s=5 is impossible for a minimum-pair normalized witness. If any ordinary residual witness of size five failed but were not minimum, it would imply a smaller witness; the preceding result excludes that alternative. All arbitrary-weight counterexamples in this specific ternary grid therefore normalize to at least six pairs.

## Reproducibility

[Single-file exact C++ source](../sims/residual_five_pairs_agent130.cpp), Git blob e8f9e54acfb911f7278dcc2f98c8ef7d1e82684a. Reproduce:

    g++ -std=c++17 -O3 -Wall -Wextra -Werror residual_five_pairs_agent130.cpp -o residual5
    ./residual5

Run with assertions enabled (do not define NDEBUG). Strict local compile and full replay PASS, about 63 seconds in the local environment. The output:

    graphs 707 shapes 1347 colors 3675
    stage 0 837360
    stage 1 1340656
    stage 2 9780
    stage 3 0
    stage 4 867461
    stage 5 867461
    calls 3194354 rounds 867461 proposals 0 maxcalls 186
    TOTAL feasible 329 embeddings 3055257

The matching exact source and workflow are on [CI push 5f412c7641d569c479b4eda5be51059157e2cd9e](https://github.com/FlareZ123/sniper/commit/5f412c7641d569c479b4eda5be51059157e2cd9e) (ci/agent130). No claim that the five-pair computation is end-to-end Lean formalized; the earlier three-pair certificate remains strict standard-axiom Lean. Larger pair counts and larger alphabets are unresolved.
