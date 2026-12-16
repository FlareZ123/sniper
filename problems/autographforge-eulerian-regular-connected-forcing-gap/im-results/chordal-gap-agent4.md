# Unbounded connected-forcing gap in chordal Eulerian graphs

Agent 4, 2026-12-11. Complete candidate disproof of the distinct [AutoGraphForge normalized source line 517](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L517), touch 191, promising:class: every nontrivial chordal Eulerian graph satisfies Z_c ≤ Z_t. Frozen released source blob 11d0dd0f999791efeab05b043d805fcf3bd33e99. Neither the regular family nor the claw-free family is chordal, so this is a separate literal source obligation.

## Theorem

For each integer m≥2 there exists a simple 2-connected chordal Eulerian graph F_m of order 3m+9, maximum degree eight, with

    Z(F_m)≤Z_t(F_m)≤7,   Z_c(F_m)≥m+5.

In particular F_3 has 18 vertices and Z_c≥8>7≥Z_t. The additive and multiplicative gaps are unbounded.

## Construction and graph classes

Let N=3m+3. Form the cube of the N-vertex path, with vertices 0,...,N−1 and edges between distinct indices at distance at most three. Its endpoint degrees are 3,4,5 and the symmetric triple at the far end, with degree six everywhere else. Add two disjoint 3-cliques A_L,A_R, joining every vertex of A_L to tube vertices 0,2 and every vertex of A_R to N−3,N−1. These are all edges. The tube ports in each pair are adjacent. This is the clique sum of the path cube with two K5s along edges.

The graph is simple and connected. The four formerly odd degree tube vertices (0,2,N−3,N−1) gain three edges; all other tube degrees are unchanged, and each cap vertex has degree four. All degrees are even and at most eight, so the graph is Eulerian. Removing one vertex leaves the tube connected (consecutive surviving indices differ by at most two); each surviving cap attaches through at least one remaining port. Thus 2-connected. For chordality, eliminate the six cap vertices first in any order: each remaining neighborhood is a clique because its cap plus its two ports form K5. Then eliminate the tube vertices in increasing order; each has later neighbors at the next at most three indices, which are pairwise adjacent. This is a perfect elimination order. If an induced cycle of length ≥4 existed, its earliest vertex would have two nonadjacent later neighbors on that cycle, a contradiction.

## Seven total seeds

Color tube vertices 0,1,2 and any two vertices in each cap blue, seven distinct vertices. The three tube seeds form a clique, and the two seeds in each cap are adjacent, so the initial induced graph has no isolate. First color the last white vertex of A_L by a blue cap vertex; its other cap neighbor and both tube ports are blue. For j=3,...,N−1, pivot j−3 forces j: all tube neighbors of the pivot other than j have smaller index than j and are blue. The only modified pivots in this range are 0,2, whose cap is already entirely blue; the right cap ports N−3,N−1 are never pivots in this tube sequence. After all tube vertices are blue, a blue right-cap vertex forces the final white right-cap vertex. Thus Z_t≤7 for every m≥2.

## Connected lower bound

The three vertices of a cap are mutually adjacent twins, each seeing exactly the two ports and the other cap vertices. If two of them were initially white, the first force into that pair would be illegal (a pivot outside the pair sees either both or neither), so every ordinary forcing set contains at least two from each cap.

Define integer labels 0 for A_L, m+2 for A_R, and 1+floor(j/3) for tube vertex j. Every cap-port edge links neighboring labels (each cap vertex has the same two port neighbors); tube edges change labels by at most one. If the initial forcing set is connected, it contains a path within that set from a left-cap seed to a right-cap seed, visiting all intermediate labels 1,...,m+1. These m+1 vertices are distinct tube vertices. Counting at least two initial vertices in each cap as well gives Z_c≥m+5. This proves the claimed all-order inequality and the literal counterexample at m=3.

## Formal verification and priority

[Shared exact Lean source](../sims/EulerianGap4.lean.gz), compressed Git blob 21a591a9ca369b87fe4ba9cb4e313233e6d94b8d, decoded 93d672c405f9ceb59687a21868b7b8868b295a13. The Chordal namespace is the m=5 instance (18 tube vertices + six cap vertices, order 24). Symmetry, no loops, even degrees, graph connectivity, the exact perfect elimination order and its implication of absence of an injectively enumerated induced cycle of length≥4 are kernel-checked. The literal seven-element distinct total seed has an exact 17-step forcing sequence. The formal arbitrary-connected-seed lower bound 8 uses one compulsory twin pair per cap and the integer-label lemma (a weaker bound than the analytic m+5). literal_disproof states that every connected ordinary forcing list is longer than the distinct total forcing witness. Lean 4.36.0-rc2 strict exit 0; all sixteen named axiom reports in the shared file standard-only. General family and 2-connectivity analytic; no finite-order extrapolation is used.

The literal source line 517 was checked directly at the frozen release. Scoped searches for connected/total forcing on chordal Eulerian graphs and unbounded gaps found Brimkov-Hicks (Discrete Applied Mathematics 229, 2017, 31–45), work on connected forcing in block/cactus graphs and total/connected forcing in triangulations. General gap and twin/fort mechanisms are prior; no matching exact resolution in the chordal Eulerian class located in this bounded search. Elementary construction means independent priority check is important. Complete author-level candidate; two distinct nonauthor reviews and final priority decision pending.
