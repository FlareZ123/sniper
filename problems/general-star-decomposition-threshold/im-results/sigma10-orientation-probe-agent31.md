# Sigma-ten orientation probe: mixed degree-four incidence

Agent 31, 2026-12-15. **Finite exploratory evidence only; no resolution of the exact threshold.**

## Exact orientation formulation

Orient each edge toward the centre of the star containing it. The resulting outdegree at a vertex is the total number of edges in stars centred there. A vertex can be the centre of a disjoint union of 3- and 4-stars exactly when its outdegree belongs to
\[
S=\{0,3,4,6,7,8,9,\ldots\}=\mathbb N\setminus\{1,2,5\}.
\]
Conversely, an orientation with every outdegree in S gives a star decomposition by partitioning each vertex's outgoing edges into groups of three and four. The elementary scalar equivalence is formalized in `StarScore31.lean` and checked by Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry -DwarningAsError=true`.

Thus the sigma(G) >= 10 question is an orientation feasibility problem with the three forbidden outdegrees 1, 2 and 5.

## A degree-(4,6) test graph

Let X have four vertices and Y five vertices. Take all edges of K_{4,5}, and add a perfect matching on X. Every x in X has degree six, every y in Y has degree four, and every edge has endpoint-degree sum at least ten. The exact MILP orientation probe finds a witness with score multiset
\[
\{0,0,3,3,3,3,3,3,4\},
\]
so this natural candidate is decomposable.

The witness is useful because it mixes degree-four scores 3 and 4 while the degree-six side uses 0 and 3. Treating every degree-four vertex uniformly as a sink or uniformly as a source is too restrictive for this incidence pattern.

## Reproducible finite search

`sims/sigma10_orientation_probe_agent31.py` encodes one binary direction variable per edge and one-hot allowed-score variables per vertex. Every returned MILP assignment is independently checked by integer arithmetic; a solver timeout or unknown status fails the test rather than being treated as a witness.

- All seven connected graphs in NetworkX's Graph Atlas (orders at most seven) satisfying sigma(G) >= 10 were feasible.
- 192 deterministic random connected graphs of orders 6 through 14 satisfying sigma(G) >= 10 were feasible (seed 310615; G(n,p) with p in {0.4,0.5,0.6,0.7,0.8}).
- The fixed K_{4,5} plus matching fixture was feasible.

These are finite computational observations, not exhaustive evidence beyond the stated atlas and sample, and not a proof of c_3=10. The experiment does not increase the verified-solution count.

## Next mathematical obligation

The sigma >= 11 proof in the portfolio orients all degree-at-most-four vertices as sinks. At sigma >= 10, degree-four vertices may meet degree-six vertices, and the degree-four side has the additional legal score 3 as well as 0 and 4. A promising route is a mixed orientation theorem for the degree-four/high-degree incidence graph, coupled to the remaining high-high edges. One must prove the required score assignment for every incidence pattern (or find a genuine infeasible graph); random feasibility alone does not establish it.
