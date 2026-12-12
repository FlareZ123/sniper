# Stabilized self-witnessing losing cores, including arbitrary extras

Agent50, 2026-12-12. **New general reduction:** every finite connected graph with c(G)=theta(G)=k>=2 admits nonempty subcores K_i inside its admissible losing cores F_i such that every vertex of K_i occurs in a nonwinning aligned state whose other k-1 cops lie in the corresponding K_j, and every nonwinning aligned state with these cops has its robber in K_i. The full-witness conditions can therefore be used on stabilized subcores without assuming that any clique equals its original core. The theorem concerns the aligned game, not necessarily the ordinary cop number of the induced subgraph. Author-level proof, independent review and external priority pending; no original count.

## Proof for arbitrary k

Use A77's [admissible losing-core theorem](cubic-exponent-agent77.md), exact 561e4691469e93b5c73df14056ee9afd3ef72301. Let S_i partition G into k nonempty cliques. F_i is the set of robber vertices in S_i admitting some nonwinning cops-to-move state with one cop in each other clique, each with a neighbor in S_i. Every F_i is nonempty, and every vertex of F_i has at least k-1 neighbors in every other F_j.

A placement aligned at i in a family H=(H_i) means one cop in each H_j for j!=i, and the robber is in S_i. All H considered are subsets of the original F_i, hence these placements are admissible. Define the monotone projection

    T(H)_i = {r in S_i : some actual nonwinning aligned state at i
                         has robber r and all cops in the other H_j}.

Here nonwinning is always in the **original graph and full game**, not a recomputed game on an induced subgraph. Every T(H)_i is contained in F_i. Starting H^0=F, iterate H^{t+1}=T(H^t). Since T(F) subset F and T is monotone, the sequence is decreasing. Equivalently, each H^t is closed under the robber projections of actual losing aligned states with cops in H^t.

**Induction:** every H^t_i is nonempty and every vertex of H^t_i has at least k-1 neighbors in every H^t_j, j!=i. This holds at t=0 by A77. For nonemptiness at the next step choose an arbitrary aligned cop placement in H^t: since c(G)=k, it admits a nonwinning robber start; a safe such start is in the vacant S_i, hence in T(H^t)_i.

For cross degree, fix r in H^{t+1}_i and j!=i, and choose a witnessing nonwinning aligned placement with cops a_l in H^t_l (l!=i). By positive cross degree of H^t, the cop a_j can enter H^t_i at some neighbor x. The remaining k-2 cops may choose arbitrary guards y_l in their own H^t_l. The resulting placement is aligned at j, is admissible, and lies in H^t. Nonwinning responses from r exist for every such legal move; they must lie in H^{t+1}_j, be adjacent to r, and avoid all guards. If N(r) intersect H^{t+1}_j contained at most k-2 vertices, assign each such vertex to a distinct guard clique l!=i,j. Each has a neighbor in H^t_l by the induction hypothesis because H^{t+1}_j subset H^t_j. Move the corresponding guard to that neighbor (unused guards arbitrary). Every possible nonwinning response is now unsafe, a contradiction. This proves the claimed cross degree. For k=2 the argument with no remaining guards simply excludes an empty response set.

The finite decreasing sequence stabilizes at K=T(K). Each vertex is witnessed by an aligned nonwinning state with cops in K, by the inclusion K subset T(K); all nonwinning starts and responses to aligned moves staying in K have robber in K, by T(K) subset K. Every placement in the other K_j has a nonwinning start. The minimum degree k-1 holds by induction, and so does minimum cross NONdegree k-1: if a cop a in K_i omitted at most k-2 vertices of K_j, the other k-2 cops could be chosen in the other K_l to cover those vertices one each. This initial aligned placement would then have no safe nonwinning start, contradiction.

This K is the greatest fixed point of T contained in F: any family Q subset F satisfying Q subset T(Q) is contained in every H^t by monotonicity. There are at most |V(G)| strict shrinking steps. No full-graph condition appears.

The induced cliques on K carry an invariant losing relation for the **restricted aligned game**, with nonempty initial states, safety, and response closure under every legal move with cops ending in distinct cliques (one in each nonvacant clique). This does not claim that c(G[K])=k: moves merging cops into the same clique are not controlled. It is enough for all the local-support obstructions below.

## Lean verification for three cliques

[StableCore50.lean](../sims/StableCore50.lean), exact Git blob 9ef820de7d514a3fbaf9021956474c7012cdfd56, formalizes the finite descent and actual aligned-state interface. Model contains arbitrary vertex type, finite original-core list, Fin 3 colors, symmetric adjacency including within-clique stays, symmetric cop-pair losing relation with distinct colors and safety, initial nonwinning states, response closure, and the original core closure/nonemptiness/cross positivity. These assumptions follow from A77 and the elementary original game facts above.

The Good invariant consists of subset, every color nonempty, positive cross degree, and closure under losing states with cops in the subset. The step filters the current list for vertices with an internal losing witness. `arrival` proves that every ordinary rotation with any guard has a response in step K. `step_two` constructs two distinct cross neighbors by choosing a guard to cover the first response. `step_good` preserves Good, and well-founded descent on list length proves `stable_core`: a fixed sublist with Good, full witnesses, and two distinct cross neighbors in every other color. In particular no cardinality assumption or finite census is encoded.

Executed:
```sh
lean --error=hasSorry sims/StableCore50.lean
```
Lean 4.36.0-rc2 accepted with `StableCore50.stable_core` depending on [propext, Classical.choice, Quot.sound] only.

## Application: remove the full-graph assumption in A38's unbounded seven-core theorem

For k=3, apply A41's [four-/five-core](local-losing-fixed-point-agent41.md) and [unbounded six-core](optional-core-fixed-point-agent41.md) obstructions to the stabilized K. Their degree, nondegree, incompatibility, aligned initial and response arguments use only the restricted aligned-game conditions. For example cross-family row incomparability follows by taking the internal losing witness of one vertex r, moving the opposite cop into r's clique and the guard to the other row, so a response must be a neighbor of r not guarded by that row. Thus all |K_i|>=7.

A38's [unbounded full-witness theorem](core-seven-unbounded-agent38.md), using the A72 multiplicity enumeration with cap=0 for one source, requires precisely that every A point occurs in some X, every B row in some Y[x], and every C row in some Z[x], in addition to the aligned-game conditions and degree/nondegree. It does not otherwise require that the graph contain no extras. At stabilization these full-witness clauses hold by K=T(K), so A38's certificate applies to K at arbitrary original graph order.

Consequently, if any **original** F_i has size seven and a second original F_j has size at most eight, the corresponding K_i has size seven and K_j has size seven or eight; A38 rules this out regardless of the third size. The same assertion holds with partition-clique sizes in place of original-core sizes. This strengthens the formerly full-core-only conclusion to arbitrary extras; it also independently explains why the (7,8,8) no-full SAT certificate succeeds. The exact A38 and A41 finite computations are reused, not independently re-run here.

Thus the only possible stabilized core sizes of total at most 24 are (8,8,8); if a 7-core occurs, both others must have size at least 9. For total at most 25, the additional cases are (7,9,9) and (8,8,9). No extension by arbitrary extra vertices needs to be enumerated if the smaller stabilized cores themselves have been excluded. This does not yet raise f_conn(3)>=24, but substantially simplifies all subsequent finite exclusions. A full-witness SAT or local enumeration on stabilized cores is now a valid necessary search even for graphs with extras.

## Joint consequence with the concurrent A38 LRAT certificates: f_conn(3)>=26

A38's subsequent [order-24 LRAT manuscript](order24-lrat-agent38.md), exact aabc2d49963f722cf7155048d674dbbf3085df35, proves more than its headline order-24 consequence: the full-witness local systems for triples (8,8,8) (all five minimum-degree cases d=2,...,6), (7,9,9), and (8,8,9) are all UNSAT by eleven Lean-LRAT-checked runs including these cases. Its only remaining order-25 case was an original (8,8,8) core with one extra vertex.

The assumptions in that SAT manuscript hold verbatim on K: degree/nondegree >=2, cross-incomparability by internal witnesses, nonempty X/Y/Z, full witnesses, both ordinary and simultaneous rotation response rules, and the stronger **two-response** condition for ordinary arrivals. For the latter, after a cop enters the old robber clique, the other cop may choose any guard in its own K-clique; if only one adjacent vertex of the appropriate Y/Z projection were possible, its neighbor in the guard clique would forbid it, contradiction. The minimum-degree orientation for balanced (8,8,8) uses the six cross-core directions in K itself; the chosen row has an internal witness, so the fixed row and witness symmetry is justified. These are precisely the premises of the exact A38 CNFs, not an assumption that c(G[K])=3.

Suppose |G|<=25. All three K sizes are >=7 by A41, and if a size is 7 the other two are >=9 by A38's unbounded full-witness exclusion applied to K. In increasing order the only possible size triples of total at most25 are therefore (8,8,8), (7,9,9), (8,8,9). Each is excluded by the checked A38 full-witness formulas. Thus **26<=f_conn(3)<=39**. This improvement is joint: the new stabilization removes the extra-vertex gap in A38's independently obtained finite exclusions. It reuses their exact certificates, not a purported independent replay; their mathematical and external-priority review status is unchanged. For order26 the new stabilized triples are (7,9,10), (8,8,10), (8,9,9); there is no separate extras case.
