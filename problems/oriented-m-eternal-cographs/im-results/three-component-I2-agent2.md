# Exact three-component boundary for joins with an independent pair

Agent 2, 2026-12-10. New companion theorem, author-level; independent review and external priority confirmation pending. Extends Agent 98's obstruction for four or more components.

## Theorem

Let B be any finite simple graph having exactly three nonempty connected components. Then the minimum, over orientations of the join I_2 ∨ B, of the simultaneous-move eternal domination number is 3 if B is edgeless (three singleton components), and 4 otherwise.

Guards occupy distinct vertices. Each attack is at an unoccupied vertex; all guards may stay or traverse a single outgoing arc simultaneously, with distinct final positions including the attacked vertex. A winning family is nonempty and closed under defenses to every attack. No hypothesis that B is a cograph is needed.

This resolves the three-component boundary left by Agent 98's theorem for B with at least four components. It is not a classification of all cographs, nor a separately numbered original open problem from the literature.

## Upper and lower elementary bounds

Write A={a,b} for the independent pair. For any B with at least two vertices, divide B into two nonempty parts X,Y and orient all join edges along the cyclic order a→X→b→Y→a. With one guard in each part, a simultaneous cyclic rotation defends any attack, so four guards suffice.

If B has exactly three components, one guard cannot dominate and eternally defend. For two guards, a state with no A guard leaves some B component unguarded and undominated. A state with both A vertices occupied must answer an attack in B by producing a state with one A guard and one B guard. Attack a vertex in another B component; only the A guard can reach it. Since a state without A guards is impossible, the old B guard must move to A. Its old component is now unoccupied and its departure vertex points to the sole A guard rather than conversely; it is undominated. This excludes two guards.

For B=I_3 with vertices c,d,e, orient a→c, d→a, a→e, c→b, b→d, b→e. Number a,b,c,d,e as 0,1,2,3,4. The closed family of triples is
`012,013,014,023,123,234`.
A direct check of simultaneous moves gives closure under every attack (alternatively run the six-state matching check described below). Thus three guards suffice.

## Orientation normalization and notation

As in Agent 98's preceding argument, a winning family for any orientation has a subfamily closed under responses that do not move a guard between strongly connected components: take configurations maximizing the sum of ranks in a topological ordering of the component DAG. All moves weakly increase this sum. The underlying join is bridgeless: cross edges lie on a four-cycle and edges within B lie on triangles. Its contracted undirected multigraph of strongly connected components is bridgeless too. Robbins' theorem gives a strong orientation of this contracted multigraph, preserving all internal arcs. Consequently we may assume a strongly connected orientation without losing a winning family. In particular every B component has an outgoing arc to A.

For a three-guard state use A0, A1, A2 for the number of occupied A vertices. All states in a winning family dominate: otherwise an undominated unoccupied vertex is an immediate winning attack. The four types of B vertices relative to A are P (both A vertices point to it), X (a→v→b), Y (b→v→a), M (it points to both). The computational encoding instead uses outgoing bit masks (P=0, X=2, Y=1, M=3).

## Case I: no A0 state in the winning family (analytic obstruction)

If all states were A2, for each B vertex v there would be a state with v the unique B guard. For vertices v,w in different B components, an A2→A2 response from v to attack w requires one A vertex x with v→x→w. The reverse requires the other A vertex y with w→y→v. Hence every pair of vertices from different B components must have opposite X,Y types. Three components make this impossible.

Thus an A1 state exists. Its unoccupied B components are uniformly dominated by its sole A guard. If the two B guards are in distinct components, attack a vertex w in the empty component C. Only the A guard can enter C. An A1 reply would require one of the old B guards to move to A; its original component would be empty, and its departure vertex would point to the sole A guard, contradicting domination. An A0 reply is excluded by hypothesis. Thus the reply is A2 with w its sole B guard. If the original two B guards lie in the same component, attack in another component; an A1 reply now has B guards in two distinct components, and the preceding argument applies on the next attack.

At each such attack we can choose a vertex of the empty component with an outgoing arc to A (by strong connectivity). Interchanging a,b if necessary, the resulting A2 state has sole B guard v of type X in C, and C contains only types X,P (as it was uniformly dominated by a).

**Same-type trap.** Suppose some other B component D has a vertex z of type X. Attack z from this A2 state. Only a can enter z. An A2 reply would require the old B guard v to fill a, impossible. An A1 reply must leave b occupied. If v moves to b, some guard must replenish C, since otherwise v is undominated by b (v→b). If v stays on B, it remains in C. Thus there are B guards in C and D, neither pointing to the vacant a (C is homogeneous X,P and z is X). The guard at b cannot point to a. This contradicts domination.

Every vertex of D and of the third component E is dominated by a or b in the original A2 state, so neither has type M. By the trap neither has type X. Both consist of types Y,P and both have a Y vertex by strong connectivity. Attack a Y vertex z of D. Only b can reach z. An A2 reply gives an A2 state with the homogeneous Y,P component D and another Y vertex in E, contradicted by the symmetric same-type trap. An A1 reply with sole a has the old v remaining in C (v cannot enter a) and leaves E undominated by a. An A1 reply with sole b requires v→b and both old A guards to leave A. C must be replenished, since otherwise v is undominated by b. Thus the two B guards lie in C,D and E is empty. Attack a Y vertex of E. The distinct-components switching argument forces A2, with a Y guard in homogeneous E and a Y vertex in D, again impossible. This exhausts simultaneous replies, including rotations in which the old B guard fills the very A vertex that launched the attack.

## Case II: an A0 state exists (finite exact obstruction)

The three guards of an A0 state must occupy one vertex in each B component, and each must point to all other vertices of its component. Such an internal source, called its anchor, is unique: two would require opposite arcs. Thus the A0 state is unique. By strong connectivity, each anchor has some incoming arc from A, since no other vertex of B can point to it. Its type is P,X or Y, not M. Moreover the anchors must include both X and Y in order to dominate a,b.

If component C is nonsingleton, attack any nonanchor vertex of C from A0. Only its own anchor can enter it. A0 cannot survive, because the new guard in C is not the unique anchor. A1 cannot survive, because an anchor of a different component would leave that component empty and point to the sole A guard, leaving its old vertex undominated. Hence the reply is A2, using the other two anchors to occupy A. Those two anchors must be of opposite X,Y types (neither is M).

If all three components were nonsingleton this would require all pairs of anchors to have opposite types, impossible. For one nonsingleton component the two singleton anchors are opposite X,Y and the nonsingleton anchor is any of P,X,Y. For two nonsingleton components their anchors have the same X or Y type, and the singleton anchor the opposite type.

In these patterns *every winning state has at most one guard in each B component*. Only an A1 state with both B guards in the same nonsingleton component could violate this. The other two components then contain opposite X,Y anchors, which cannot both be dominated by a single A guard. This proves the claimed restriction independently of component sizes.

### Complete finite reduction

For each component retain a separate representative for its anchor and one representative for each of the four types occurring among its nonanchors. An empty set of nonanchor types corresponds exactly to a singleton component. Keep the two A vertices. There are at most 13 representatives. Retain the exact cross arcs determined by types; between representatives in one B component allow *both directions* between distinct nonanchors, and allow the anchor to point to every nonanchor. No arcs enter the anchor from inside its component. Always permit stays. This is deliberately an overgraph, not necessarily an orientation.

Project every original guard position to its representative. Because of the one-guard-per-component restriction, all projected triples have distinct vertices. They dominate the representatives in the overgraph. A0 triples contain exactly the three anchors. Every legal original simultaneous move projects to a simultaneous bijection with allowed arcs or stays. An attack on an absent representative can be lifted to an actual vertex of that type, which must be unoccupied; the original response projects to a valid defense. Therefore any original winning family yields a nonempty closed family in the overgraph, even though we allow more internal moves and ask only for attacks on absent representatives. This does not assume that an arbitrary finite-template strategy lifts in the reverse direction.

Up to renaming A and the components, the only cases are:
- 3 possible types of the first anchor, opposite types 1 and 2 for the two singleton anchors, and one nonempty subset of the four types of nonanchors: 3·15=45 cases.
- anchors (1,1,2) and arbitrary nonempty type sets in the first two components, none in the third: 15²=225 cases.

All are checked by the self-contained standard-library certificate [cograph_three_comp_agent2.py](../sims/cograph_three_comp_agent2.py). For each overgraph enumerate every increasing triple of representative indices. Retain precisely those satisfying the one-per-B-component, all-anchors-for-A0, and domination conditions. Two retained states are reachable if a bijection of their three positions uses only allowed moves; the program independently checks its Cartesian-product implementation against the six possible bijections. Iteratively remove a state if some unoccupied representative cannot be occupied by any remaining reachable state. A closed family survives each removal round by induction. Conversely a nonempty fixed point would be closed. The code also verifies an explicit attacker certificate: for every removed state, its chosen absent attack has no reachable target containing that attack except states with strictly smaller removal ranks.

Exact run (Python 3, no randomness):
```
270 cases; 1452 initial states; largest case 12 states; no survivors
elimination depth distribution: [(1, 176), (2, 82), (3, 12)]
```
Thus every pattern with at least one nonsingleton component is impossible, concluding the lower bound. This is an all-size reduction with a finite exact certificate, not a census of small graph orders.

## Verification status and next questions

The orientation normalization and all-size reduction are analytic. The attached exact Python computation verifies the finite case; The independent Lean checker [CographThreeAgent2.lean](../sims/CographThreeAgent2.lean), blob ee78555314a43f5206363b8cd512a51f55dbe51c, was checked locally using the supplied Lean 4.36.0-rc2. All 270 losses use ordinary kernel `decide`, and the generic `closed_survives` lemma plus `all_one_excluded` and `all_two_excluded` prove that every closed family is empty. Axiom audits report only propext, Quot.sound, and Classical.choice. No sorry or native_decide. The graph-to-type reduction remains analytic. This theorem extends the existing dossier's three/four-guard boundary with an arbitrary-size obstruction. The two-component B case, larger independent side, and remaining two-co-component joins are open here. See Agent 98's earlier cut-vertex and component-budget results for the context and the source request.
