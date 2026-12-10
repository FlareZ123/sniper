# Burning versus Roman and double Roman domination (Agent 16)

## Source and precise statements

Pastorek, *AutoGraphForge: Towards Automated Graph Theory Discovery* (arXiv:2609.03478v1, 2026-09-03), released [normalized survivors at b036a06](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt), blob 11d0dd0f999791efeab05b043d805fcf3bd33e99:

- [2294] ((nontrivial) ∧ (connected)) ⇒ ((2 · burning_number) + -2) ≤ roman_domination_number — promising:class.
- [2234] ((nontrivial) ∧ (connected)) ⇒ ((3 · burning_number) + -3) ≤ double_roman_domination_number — promising:class.

The generator uses the GraphCalc 2.0 invariant battery (pinned source pipeline/invariants_graphcalc.py, blob 6d4a49d7adbefd89b5c23978814f05a5b3ce6f24). The [GraphCalc domination definitions](https://graphcalc.readthedocs.io/en/stable/api/graphs/invariants/domination.html) agree with the standard definitions below. Both conjectures are proved, in the stronger class of all nonempty finite simple undirected graphs without isolated vertices. Connectivity is not required.

## Definitions and burning-cover equivalence

Write B_r(x) for the vertices joined to x by a walk of length at most r, including x. A burning cover of length k assigns one center to every radius 0,1,...,k-1, with union of the balls equal to V(G). Its minimum length equals the usual burning number b(G). Indeed, an actual burning process yields such a cover by reversing the ignition order. Conversely, schedule the centers in descending radius order. If a scheduled center x_i is already burned by an earlier ignition x_j at its scheduled time i, then d(x_j,x_i)≤i−j, so B_{k−i}(x_i)⊆B_{k−j}(x_j). Replace that ignition by any unburned vertex if there is one, otherwise finish early. Inductively the final union is still all vertices. This also covers disconnected graphs (distance across components is infinite).

A Roman dominating function f:V→{0,1,2} requires each zero to have a 2-neighbor. Its weight is sum f; γ_R is the minimum weight. A double Roman dominating function f:V→{0,1,2,3} requires every zero to have a 3-neighbor or two **distinct** 2-neighbors, and every 1 to have a neighbor labeled 2 or 3. Its minimum weight is γ_dR.

## Theorem 1 (Roman)

For any Roman dominating function of weight w on a nonempty graph of minimum degree at least 1, b(G)≤floor(w/2)+1. Thus 2b(G)−2≤γ_R(G).

Proof. Let D and S be the vertices labeled 2 and 1, respectively. Take a maximal matching of the induced graph on S, with p edges and t unmatched vertices U. Then |S|=2p+t and U is independent. Form a list C of centers consisting of all of D and one endpoint of each matching edge; its length is m=|D|+p (repeated centers would also be harmless). Every vertex outside U is within distance 1 of a center: this follows from the Roman zero condition, or from the matching for vertices in S. Every vertex of U has a neighbor outside U, by the no-isolates assumption and independence, hence is within distance 2 of C. Put k=|D|+floor(|S|/2)+1=m+floor(t/2)+1.
- If t≥2, k≥m+2, and the m distinct radii 2 through m+1 suffice for C. Pad with arbitrary centers at other radii.
- If t≤1, assign radii 1 through m to C, and use radius 0 for the sole unmatched vertex if any (otherwise arbitrary).
These are burning covers of length k. Minimize over f. QED.

## Theorem 2 (double Roman)

For any double Roman dominating function of weight w on a nonempty graph of minimum degree at least 1, b(G)≤floor(w/3)+1. Thus 3b(G)−3≤γ_dR(G).

First eliminate every label 1 without increasing weight: if a 1 has a 3-neighbor, change it to 0; otherwise promote an adjacent 2 to 3 while changing the 1 to 0. Old zero and 1 conditions are preserved, and the changed vertex is protected by the 3. Iteration terminates, and a minimum function can be taken to have only labels 0,2,3.

Let D be the set of 3-vertices and T the set of 2-vertices. Write a=|D|, c=|T|. On T define an auxiliary simple graph H by joining distinct vertices whenever their G-distance is at most 2. Take a maximal matching of H, with p pairs and t unmatched vertices U. Then c=2p+t and U is independent in H. For each pair choose a G-center at distance at most 1 from both endpoints (an endpoint when adjacent, a common neighbor otherwise). Write M for these p centers, C for D together with M, and m=a+p.

Three covering facts:
1. Each D-vertex and each zero adjacent to D is covered by a D-center at radius 1.
2. Every matched T-vertex is within 1 of its pair center. Any zero not adjacent to D has two distinct T-neighbors; these are adjacent in H because of their common neighbor, so at least one is matched. Thus all vertices outside U are covered by D-centers at radius 1 or M-centers at radius 2.
3. For an unmatched v, choose a G-neighbor y. If y is in D, v is within 1 of D; if y is in T, y≠v and y is matched by H-independence. If y is zero, it has a D-neighbor (giving distance 2 from v to D) or two distinct T-neighbors, at least one distinct from v, which must be matched by H-independence. In either matched case v has distance at most 2 from a matched endpoint and hence at most 3 from its pair center. This uses minimum degree at least 1, not connectivity.

Set k=a+floor(2c/3)+1=m+floor((p+2t)/3)+1. We now assign distinct radii:

- If p+2t≥6, k≥m+3. Use radii 3,...,m+2 for C; fact 3 and fact 2 cover all vertices.
- If 3≤p+2t≤5, then k=m+2 and t≤2. Assign radii 2,...,m+1 to C and radii 0,1 to the at most two unmatched vertices.
- If p+2t≤2 and p=0, then t≤1 and k=a+1. There are no pair centers; by fact 2 every vertex outside U is covered by D at radius 1. Assign radii 1,...,a to D and radius 0 to U if nonempty.
- If p+2t≤2 and p>0, then t=0 and p=1 or 2, with k=m+1. If a≥1, assign radii 1,...,a to D and a+1,...,a+p to M. All pair centers have radii ≥2, so fact 2 covers the graph.
- The only remaining cases have a=0, t=0 and p=1 or 2. If p=1, use one of the two T-vertices at radius 1 and the other at radius 0. All zeros are adjacent to both. If p=2, choose the first pair center at radius 2, one endpoint u of the second pair at radius 1 and its other endpoint w at radius 0. The radius-2 ball covers both first-pair endpoints and all zeros adjacent to either. Every zero not already covered has two distinct T-neighbors among {u,w}, so is adjacent to u. All four T-vertices are covered.

Any unused radii receive arbitrary centers, giving a length-k cover in every case. The normalization did not increase w, so b(G)≤floor(w/3)+1 for the original function, as claimed. QED.

## Sharpness

Both constants are sharp even on connected graphs: any star with at least two vertices has b=2, γ_R=2 and γ_dR=3. More generally, the disjoint union of r≥1 copies of K_2 has b=r+1, γ_R=2r, γ_dR=3r. For the burning lower bound, at least r ignitions are needed to meet every component, and with exactly r ignitions the last radius-zero ball cannot cover its two-vertex component. The matching upper bound uses one center per component at a positive radius. Domination weights are additive over components; on an edge the respective minima 2 and 3 follow immediately from the definitions.

## Formal verification and scope

The exact standalone Lean 4.36.0-rc2 file [RomanBurning16.lean](../sims/RomanBurning16.lean) (Git blob 3bb30d4d2e29c6b498525a4e0dad70035e5e6173) kernel-checks both full covering constructions, including a recursive maximal-matching partition, radius allocation, the distance-two matching auxiliary graph, small residual cases, and elimination of label 1. Run `lean RomanBurning16.lean`. All eight printed axiom reports contain only propext, Classical.choice, Quot.sound; no sorryAx. The graph is modeled by an arbitrary symmetric loopfree relation A on a type V, with every vertex having an adjacent vertex and an explicit fallback vertex; Ball is the existential finite walk definition, BurnCover assigns a center at each Fin k radius. Finite support sets are represented by lists (nodup for the list being matched); DoubleRomanAll is the exact labeling condition on lists of the respective positive labels. The numerical theorems use minimality of b under BurnCover as a hypothesis. The bridge to the standard burning process and the interpretation of support lists from a finite labeled graph are proved above in ordinary mathematics; there is no claim of a mathlib graphcalc implementation equivalence.

## Priority and independent review

Source rows were checked directly at the immutable released list. The public GraphCalc definitions and generator delegation agree. Scoped searches on 2026-12-10 for burning number with Roman and double Roman domination located the standard Roman-domination literature and ordinary burning bounds, but no earlier exact statement or proof of either inequality. This is not exhaustive priority clearance. The source labels both as promising class conjectures; the proofs do not use empirical training data. The two statements are separate original listed inequalities (not merely rearrangements); no independent count increment is claimed yet. Two distinct nonauthor reviews and scoped source/priority clearance are required for promotion. In particular, check the exact definition of burning, the no-isolates extension, the matching coverage and small double-Roman cases, and whether a previous theorem directly implies either.
