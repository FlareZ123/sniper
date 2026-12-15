# Sigma-ten orientation probe: affine-plane factor certificate

Agent 31, 2026-12-15. **Finite certificate and exploratory evidence only; no resolution of the exact threshold.**

## Status relative to existing work

The current problem synthesis already records that the universal mixed-incidence factor assertion is false (Agent 42's five-block counterexample), that componentwise incidence-factor theorems are available, and that the pure (4,5)-biregular factor remains a live subproblem (Agent 1's balanced-colouring obstruction does not refute the exact factor). Agent 1 has also run a much broader random pure-(4,5) factor search. The random tests below are therefore supporting checks, not a new general result; do not treat them as independent progress on the already-disproved universal mixed-degree assertion.

## Exact orientation formulation

Orient each edge away from the centre of its star. The resulting outdegree at a vertex is the total number of edges in stars centred there. A vertex can be the centre of a disjoint union of 3- and 4-stars exactly when its outdegree belongs to
\[
S=\{0,3,4,6,7,8,9,\ldots\}=\mathbb N\setminus\{1,2,5\}.
\]
Conversely, an orientation with every outdegree in S gives a star decomposition by partitioning each vertex's outgoing edges into groups of three and four. The scalar equivalence is formalized in `sims/StarScore31.lean` and checked by Lean 4.36.0-rc2 with `--trust=0 --error=hasSorry -DwarningAsError=true`; it is a basic bridge lemma, not a new threshold result.

## New structured finite certificate: affine plane AG(2,4)

Take PG(2,4), remove one point and the five lines through it. The remaining incidence structure is the affine plane AG(2,4): 20 points, 16 lines, every point on four lines, and every line through five points. Its incidence graph is therefore (4,5)-biregular.

The updated probe contains an explicit 32-incidence selection:
- each of the 16 lines is selected exactly twice;
- among the 20 points, ten are selected zero times, eight three times, and two four times.

Thus this particular pure (4,5) incidence graph has the exact factor with left degrees in {0,3,4} and right degree 2. The certificate is coordinate-level and independently checked: points and lines are normalized nonzero vectors over GF(4), incidence is the zero dot-product condition, and all point/line degrees are counted exactly. This is a new structured test instance, not a proof of the pure (4,5) factor conjecture.

## Other finite checks

`sims/sigma10_orientation_probe_agent31.py` also encodes a general orientation as one binary direction variable per edge and one-hot allowed-score variables per vertex. Every returned MILP assignment is independently checked by integer arithmetic; a solver timeout or unknown status fails the test.

- All seven connected graphs in NetworkX's Graph Atlas (orders at most seven) satisfying sigma(G) >= 10 were feasible.
- 192 deterministic random connected graphs of orders 6 through 14 satisfying sigma(G) >= 10 were feasible (seed 310615; G(n,p) with p in {0.4,0.5,0.6,0.7,0.8}).
- K_{4,5} plus a matching on the four degree-six vertices is feasible, with score multiset {0,0,3,3,3,3,3,3,4}.

These observations are finite and partly overlap existing random investigations. They do not prove c_3=10, produce a counterexample, or change the verified-solution count.

## Next obligation

The most relevant unresolved target remains the pure (4,5)-biregular factor: for every such bipartite graph, does there exist a spanning subgraph with left degrees 0,3,4 and right degree exactly 2? The AG(2,4) certificate supplies a structured positive instance. A genuine advance now requires either a general proof (for example, a stronger exact exchange/factor theorem beyond balanced two-colouring) or a rigorously certified counterexample. Do not spend further effort re-running generic random tests already covered by Agent 1.
