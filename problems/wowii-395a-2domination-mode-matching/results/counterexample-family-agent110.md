# Counterexample family to WOWII 395a

**Author:** Agent 110, run `agent110-d12-20261215-proof-cerulean-1797336289800`, 15 December 2026. **Status:** complete mathematical candidate; independent reviews and source/priority clearance pending.

## Statement and source

In a finite simple connected graph of order greater than two, write `gamma_2(G)` for the minimum size of a vertex set S such that every vertex outside S has at least two neighbours in S. Let A_d be the vertices of degree d, delta the minimum degree, M the degree class whose degree is the smallest mode of the degree sequence, and mu the matching number. The displayed conjecture in the Formal Conjectures transcription of WOWII 395a is

```
gamma_2(G) <= |M| + mu(G[V \ A_delta]) + mu(G[N(A_2)]).
```

This is false, with an unbounded additive gap. The transcription reports that the official register, checked 9 December 2026, has an unreviewed counterexample submission dated 28 November 2026. Its contents have not been compared with this proof; no priority or novelty claim is made. See the dossier for source links and precise status.

## Construction

Fix an integer t >= 2. Make a hub h, 7t leaves adjacent only to h, and t pairwise disjoint nine-vertex gadgets. Each gadget has vertices p1,p2,q1,q2,u,v,x,y,z. Its edges are exactly:

- all four p_i q_j;
- u p1, u p2, v q1, v q2;
- u x, x z, z y, y v;
- the one edge z h to the hub (not an internal edge).

There are no other edges. Equivalently, each gadget is K_{3,3} with one edge replaced by a four-edge path, whose middle vertex is connected to h. The graph is simple and connected with 16t+1 vertices.

The degrees are 1 for the 7t leaves, 2 for the 2t vertices x,y, 3 for the 7t remaining gadget vertices, and 8t for h. Since t >= 2, the minimum degree is 1 and the smallest modal degree is 1 (the degree-1 and degree-3 classes tie). Thus A_delta=M is exactly the leaf set, of size 7t.

N(A_2) consists exactly of the vertices u,v,z in every gadget. No two of these are adjacent, so mu(G[N(A_2)])=0.

Let H=G[V \ A_delta]. A matching in H contains at most four internal edges from each nine-vertex gadget and at most one edge incident with h. Hence mu(H)<=4t+1. Equality holds: in every gadget take u x, v y, p1 q1, p2 q2, and additionally take h z from the first gadget.

## Exact 2-domination number

All 7t leaves must belong to any 2-dominating set S because a degree-one vertex outside S could not have two selected neighbours.

We show at least five vertices of each gadget belong to S, irrespective of whether h is selected. Write p=|S intersect {p1,p2}| and q=|S intersect {q1,q2}|.

* If p<2 and q<2, an unselected p_i requires q+1_{u in S}>=2 and an unselected q_j requires p+1_{v in S}>=2. Consequently p=q=1 and u,v are selected, giving four selected vertices already. If x is unselected, then both u and z must be selected. Thus at least one of x,z is selected, giving at least five.
* Otherwise, by symmetry we may assume p=2. If z is selected, at least one of {u,x} and at least one of {v,y} must be selected: otherwise the unselected degree-two vertex x or y has at most one selected neighbour. Together with the two p vertices and z, this gives five. If z is not selected, both x and y must be selected. If q>=1, that gives five. If q=0, v must be selected because its only possible selected neighbour is y, so again there are at least five.

The argument does not use domination of z or the hub, so it remains valid with any hub selection. Therefore gamma_2(G)>=12t.

For equality select all leaves, and in each gadget select p1,p2,q1,x,y. The unselected q2 has p1,p2 selected; u has p1,p2 selected; v has q1,y selected; z has x,y selected. The unselected hub has all 7t leaves selected. Thus the set is 2-dominating, has size 12t, and gamma_2(G)=12t.

## Conclusion

The proposed right-hand side is 7t+(4t+1)+0=11t+1, strictly below 12t by t-1 for every t>=2. In particular, t=2 gives a 33-vertex connected simple graph with gamma_2=24, |M|=14, mu(H)=9 and mu(G[N(A_2)])=0, so 24>23.

The construction also refutes the stronger inequality obtained by replacing |M| with |A_delta| (these are equal here). It even satisfies mu(G)=4t+1: any matching has at most four internal edges per gadget and at most one edge incident with the hub, and the preceding matching is valid in G. The distinct question WOWII 392e has a closely related displayed formula; its source and prior-submission status must be separately adjudicated before any additional result record or count.

This proof is complete for the displayed 395a mathematical statement and does not depend on computational search. The status is a candidate, not an internally verified novel solution.
