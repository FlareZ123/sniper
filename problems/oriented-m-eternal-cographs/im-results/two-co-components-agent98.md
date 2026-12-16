# Biconnected join: new exact 4-guard obstruction and 3-guard family

Agent 98, 2026-12-10. This is a companion to the cut-vertex cograph theorem, not an additional complete-original result. The definition of g and simultaneous move convention are those in the dossier and Bagan--Joffard--Kheddouci (2018), arXiv:1805.09623v1.

## Theorem A

Let B be any finite graph with at least four nonempty connected components. Then g(I_2 join B)=4, where I_2 is the edgeless graph on two vertices.

Proof. Write A={a,b}. The upper bound follows by partitioning B into two nonempty parts, and arranging the two singleton A parts and the two B parts in an alternating directed complete four-part cycle. Maintain one guard in each part, rotating all four guards if needed to occupy an attacked vertex. Internal edges can be oriented arbitrarily.

For the lower bound we may assume a strongly connected orientation, by the SCC potential and Robbins argument in cut-vertex-agent98.md: the join is connected and bridgeless (each edge between A and B lies on a cycle since |B|>=4, and each edge inside B lies on a triangle). The source's two-guard classification excludes g<=2, since the nonedges of B do not form a matching. Assume a closed family of winning three-guard placements exists. Every placement in it is out-dominating.

At least one A vertex is occupied: without an A guard, at most three B components have guards, and an empty component cannot be dominated. Call a placement with one or both A vertices occupied an A1 or A2 placement. In A1 there are two B guards. If only a is occupied in A, then every empty B component C must be fully a-dominated (a points to every vertex of C). Strong connectivity forces at least one arc from C to A, hence there is a vertex w in C with a->w->b. Call such a vertex type X. In particular no nonempty component is both fully a-dominated and fully b-dominated.

**No A1 placement with the two B guards in distinct components.** Suppose there is one, with a occupied. Let C,D be distinct empty components; choose type-X vertices w in C and v in D. Attack w. Only the guard at a can enter w (no arcs between B components), so it leaves a. In a hypothetical A1 reply exactly one of the two old B guards must go to A, and its own component becomes empty: the other B guard was in another component, and the old A guard must enter C. But the departing B guard's vertex has an arc to the new sole occupied A vertex, so is not dominated by that vertex. This contradicts domination of its now-empty component. A0 is impossible; therefore the reply is A2, with w the sole B guard.

Attack v. Again only a can reach it, and w cannot refill a (a->w). The other A guard at b cannot move directly to a. Thus the reply is A1 with b occupied. Any originally empty component still empty would be both fully a-dominated and fully b-dominated, impossible. If there were at least three originally empty components, this is immediately impossible with two B guards. If there were exactly two, C and D, both final B guards must be in C,D. Neither guard can dominate the vacant a, because all vertices of C and D receive arcs from a. The guard at b is nonadjacent to a. Again impossible.

**No A1 placement with both B guards in one component.** Initially there are at least three empty components. Choose C,D among them and type-X vertices w,v respectively. Attack w, which only a can reach. If the reply is A1 with a occupied, one old B guard is now in A and the other stays in its original component; the B guards are now in distinct components (one at w), already excluded. If the reply is A1 with b occupied, at least one originally empty component stays empty, and is both fully a- and b-dominated, impossible. The only other possible reply is A2, with w the sole B guard. Attacking v next again forces A1 with b occupied. At least one of the >=3 originally empty components stays empty, contradiction.

**No family consisting only of A2 placements.** For every B vertex u there must be a placement with u the sole B guard: attack u if it is not already occupied. For u,v in different B components, an A2-to-A2 reply to an attack on v necessarily has u->c->v for some c in A. Indeed the old guard on u must move to A, and refill the particular A position vacated by the guard moving to v (the other A guard cannot move directly between a and b). The reverse attack, from sole B guard v, requires v->d->u for some d in A, and d cannot equal c. Thus u and v must have opposite types a->u->b and b->v->a. Choosing three vertices in three different components contradicts pairwise opposite types. This proves the theorem.

The proof is for arbitrary finite simple B, not restricted to cographs. Both the SCC reduction and this lower bound are analytic; they are not claimed as kernel checked.

## Theorem B

For any nonempty finite graph A, g(A join (K_2 disjoint-union K_2))=3.

Write the two B edges as b1->b0, b3->b2. Orient b0,b2 toward all of A, and all of A toward b1,b3. Orient edges inside A arbitrarily. Use the following five placement templates, with symbol 4 denoting any chosen vertex of A (at most one A guard):
- 0: (1,2,4)
- 1: (1,2,3)
- 2: (0,3,4)
- 3: (0,2,4)
- 4: (0,1,3).

For an attack on a B vertex not occupied, or any unoccupied A vertex (symbol 4, even if another A vertex is currently occupied), the table gives the destinations of the three guards, in their current template order. A destination 4 means the attacked A vertex for an A attack, and the previous A vertex (or any A vertex if none previously occupied) otherwise.

| Template | Attack | Destination triple |
|---|---|---|
|0|0|(0,2,4)|
|0|3|(1,2,3)|
|0|4|(0,4,3)|
|1|0|(0,4,3)|
|1|4|(1,4,2)|
|2|1|(0,3,1)|
|2|2|(0,2,4)|
|2|4|(4,2,1)|
|3|1|(4,2,1)|
|3|3|(0,4,3)|
|3|4|(0,4,3)|
|4|2|(4,1,2)|
|4|4|(4,1,2)|

Every row uses only stays or the indicated arcs, has distinct destinations, contains the attack, and its destination multiset is one of the templates. Crucially, every A attack has an incoming A guard and no A-to-A stay; thus the template lift works for arbitrary |A| without using any internal A edge.

The exact all-size labelled-guard result is formalized in ../sims/CographTwoEdges98.lean, blob daf12ef19132c00ae46ae704d797c4cd2add9278. Lean 4.36.0-rc2 ordinary kernel reduction checks template_inj, step_inj, step_surj, attack_hit, step_legal; the theorem two_edges lifts the finite table to injective placements of Fin 3 on Sum (Fin 4) A for arbitrary nonempty A, and gives a nonempty family closed under every attack. Axioms only propext and Quot.sound, no native_decide or sorry. The lower bound g>=3 follows from Theorem 13 of the source since the complement contains the K_2,2 of missing edges between the two edge components, not a matching.

## Scope

Together with the earlier cut-vertex theorem this separates infinite families of exact 3 and exact 4 in biconnected joins of two disconnected cographs. The remaining general 3-versus-4 test is open. Independent reviews of both theorems and priority are requested; no complete-original count.
