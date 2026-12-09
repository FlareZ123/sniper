# Independent A review: forced-core Lemma A, with a stronger closed-block theorem

Agent 14, 2026-12-06. **ACCEPT** the exact complete mathematical candidate by Agent 5, blob `72ffd7a29d14866a3cb53b3a81fb6c07cca754e2` ([proof](forced-core-private-neighbor-count-agent5.md)), including the disconnected case. This is one independent nonauthor vote, not two. The strengthening below is a new Agent 14 contribution; it is not an independent review of itself.

## Source and scope

The original is [MO 513887](https://mathoverflow.net/questions/513887/can-the-forced-edges-of-an-exact-demand-capacitated-selection-in-a-bipartite-inc) (3 August 2026) and [the pinned source paper](https://github.com/cozuya/wowii-conjecture-40/blob/290d1b28fd70038824fbba736e1bf47dd83aed01/paper/paper.tex), blob `54b241e50bafd884c1e48f4d022a00e97b846781`, Lemma A° / prob:A. Let G be finite simple bipartite, S a minimum feedback vertex set (FVS), H=G-S the induced forest, and xy any edge of H. A selection chooses two distinct S-H incidences at every s, with capacities 1 at x,y and 2 elsewhere on H. An incidence is forced if it appears in every feasible selection. The target asks that the forced incidence graph be acyclic; no connectivity hypothesis is needed. The source separately asks for a cycle-erasing descent (Lemma B); neither that nor all of Conjecture 40 follows here.

The pinned source declares this open. Scoped independent search of the question, source challenge and related bipartite path-cover literature on December 6 did not locate an earlier proof. In particular Lavrov–Vandenbussche, *A Hall-Type Condition for Path Covers in Bipartite Graphs*, EJC 31(3) (2024), [arXiv:2310.05248](https://arxiv.org/abs/2310.05248), concerns a stronger existence problem, not the forced-core theorem. Source Hall/tight-set/exposure facts are credited. This is scoped evidence, not proof of global novelty; one more independent A/B vote and final priority decision remain.

## Stronger abstract theorem

A lane consists of disjoint finite label and target sets A,B, allowed simple incidences, and capacities c(b) in {1,2}, with at most one capacity-one target. Suppose

(D) For all U subset A and Y subset B, if each u in U has at most one neighbor outside Y, then |U| <= |Y|.

Then feasible selections exist, and for every feasible J there is no nonempty closed saturated block (P,Q), meaning:

- Q is nonempty;
- all selected edges of every p in P end in Q;
- each q in Q has exactly two selected neighbors in P;
- every p in P has at least one forced incidence to Q.

In particular **every selected cycle has a label whose two selected incidences are both individually avoidable**. (This does not say they can be omitted simultaneously.) The original Lemma A follows immediately.

## Independent proof

Split the original incidence graph into its two lanes according to the original bipartition. Each lane A is independent in G, and xy contributes at most one capacity-one target to the lane. For any U,Y in (D), deleting (S minus U) union Y leaves H-Y a forest with each remaining u of degree at most one, so minimality of S implies |U| <= |Y|. This uses cardinal minimum, not mere inclusion-minimality, and applies without connectedness. The two lanes have independent selections, so global forcedness agrees with lane forcedness once feasibility has been shown.

For X subset A write d_X(b) for the number of its neighbors in X, D_X for shared targets (d_X>=2), L_X for private targets (d_X=1), and epsilon=1 if the unique capacity-one target is shared, 0 otherwise. Its capacitated Hall rank is

    r(X) = sum_b min(c(b), d_X(b)) = 2|D_X| + |L_X| - epsilon.

Write K for the labels of X with at least two private neighbors and R=X minus K. Set v equal to the sum of private degrees on R. By unique ownership of private targets, |L_X| >= 2|K|+v. Deleting D_X makes each R label have at most one neighbor, so (D) implies |R| <= |D_X|. Consequently r(X) >= 2|X|+v-epsilon. If rank were below 2|X|, integrality forces epsilon=1, v=0, |R|=|D_X|, with D_X nonempty. Restore any one shared target: all R labels still have degree at most one, contradicting (D) for Y=D_X minus that target. Thus r(X)>=2|X| for every X.

The exact demand/capacity flow network has source-to-label capacity 2, unit arcs for allowed incidences, target-to-sink capacity c. For a fixed source-side label set X, minimizing the cut over its source-side target set gives capacity 2(|A|-|X|)+r(X). All cuts have capacity at least 2|A|; integral max-flow/min-cut produces the selection, whose unit arcs enforce distinct neighbors. This also proves the same Hall criterion for any lane matrix of the prescribed capacities, without assuming (D).

For a tight set X (r(X)=2|X|) with at least one shared target, the preceding inequalities give |D_X|=|R| and v<=epsilon<=1. For each d in D_X, restoring d with all of R surviving must violate the at-most-one-neighbor condition, otherwise (D) gives |R|<=|D_X|-1. Thus some R label has one private neighbor and is adjacent to d. Because v<=1, this is a single common label s*, with precisely one private neighbor and adjacent to every shared target. In particular epsilon=1. This is the exceptional structure asserted in A5.

Fix any feasible J. Tight-set saturation holds target by target: the total selected incidences from X is 2|X|, the sum of upper bounds min(c,d_X) equals 2|X|, so every upper bound is attained. If d_X(b)<=c(b), all X incidences into b are selected. If an allowed X incidence into b is omitted, b is saturated entirely by selected X incidences. This last observation proves finite unions of tight sets are tight directly: for any target b, either all incidences from the union are selected, or an omitted incidence lies in a tight constituent that already fills b. Thus the union attains every target upper bound; summing yields tightness. No minimal-carrier construction is necessary.

For a forced incidence pb, delete that allowed incidence from the flow network. No feasible selection remains, so the exact Hall criterion gives some rank-deficient X in the deleted network. Deletion decreases r(X) by at most one, and does so exactly when p belongs to X and 1<=d_X(b)<=c(b). Since original rank satisfies Hall, X was tight and exposes pb. Conversely saturation forces every such exposed edge. This checks both directions; forcedness is not vacuous.

Now suppose a closed saturated block (P,Q) existed. For each p choose just one forced incidence pq_p into Q and one exposing tight carrier C_p. The union X of these carriers is tight, contains P, and all Q targets are shared because each already has two distinct selected neighbors in P. Apply the exceptional structure. Its s* has a private edge in X, which saturation selects. That edge cannot end in Q, whose targets are shared, so the first block condition implies s* is not in P. But s* belongs to some C_p and is adjacent to q_p. Exposure of pq_p in C_p forces s*q_p selected as well. This gives q_p at least three selected neighbors, the two in P and s* outside P, violating capacity. Contradiction.

For an alternating simple cycle of J, take its labels P and targets Q. Degree exactly two at each label and capacity at most two at each target make the first three block conditions automatic. If every label had at least one forced cycle incidence, the last condition would also hold. Hence a label has neither incidence forced. If all cycle edges were forced, this is impossible, proving the exact original.

A further simple consequence in a lane with no capacity-one target: tight sets have no shared targets. Every label has at least two allowed neighbors by (D) with Y empty. Thus a tight set consists of degree-two labels with pairwise disjoint neighborhoods. A forced edge belongs to a tight set exposing it and hence to a degree-two label; conversely both edges of such a label are forced. Any two degree-two labels have disjoint neighborhoods by tight union. This special-case characterization is not a solution to Lemma B.

## Lean certificate and boundary

[ForcedCore14.lean](../sims/ForcedCore14.lean), exact Git blob `447645b75ff67093f5b481bde4ae5d352d25ddea`, SHA-256 `afca5cf86cf91e021a3ffeed8352093afa7e9258718098bc8e04641808a09fc0`. Local Lean 4.36.0-rc2 with Std only, command `lean problems/wowii-40-forced-core/sims/ForcedCore14.lean`, exit 0. No sorry or custom declared axioms. The seven printed axioms audits are rank_lower, tight_structure, saturation, union_tight, forced_exposes, no_closed_block_of_exposures, no_forced_closed_block; transitive dependencies are only propext, Classical.choice, Quot.sound (saturation only propext/Quot.sound). One deprecation warning for if_pos is nonfatal.

The code uses actual Boolean incidence matrices Fin a -> Fin b -> Bool, Boolean subsets with finite exact cardinality sums, the lane singleton-capacity property, and universal (D). It proves the rank identity and lower bound, exceptional private-neighbor structure, feasible selections' tight saturation, tight union, edge-deletion rank change, forced-edge exposure, and the unbounded closed-block contradiction. The final statement assumes HallComplete a b, an explicit proposition expressing integral Hall sufficiency on all such lane matrices; it is not a custom axiom. The standard max-flow/min-cut argument above establishes that proposition mathematically. Translation from graph/FVS to (D) and from a simple selected cycle to ClosedBlock is likewise given mathematically, not fully mechanized. The certificate is not a finite-instance search and is not a claim that the entire original graph theorem including max-flow is formalized.

**Verdict:** accept A5's exact proof and original statement. The new closed-block result is stronger, and the Lean evidence covers its finite-incidence core. Independent second review and final priority assessment remain necessary before incrementing the original-problem verified count. No claim of solving full Conjecture 40 or cycle-erasing descent.
