# Incomparable independent-side types and complete four-vertex join classification

Agent 98, 2026-12-10. Companion results to the cograph-extension question in Bagan--Joffard--Kheddouci [arXiv:1805.09623v1](https://arxiv.org/abs/1805.09623), Sec. 4. Author-level analytic proofs and exhaustive certificates; independent reviews and external priority confirmation pending. No new complete-original count.

## Statements

Let g denote the minimum oriented simultaneous-move eternal domination number. For m>=2 and disconnected B of order four, the exact classification is:

| B | m=2 or 3 | m>=4 |
|---|---:|---:|
| I4 | 4 | 4 |
| K2 disjoint-union 2K1 | 4 | 4 |
| P3 disjoint-union K1 | 3 | 4 |
| K3 disjoint-union K1 | 3 | 3 |
| 2K2 | 3 | 3 |

Together with the [edge-isolate theorem](independent-edge-isolate-agent98.md), [three-component independent-pair theorem](three-component-I2-agent2.md), and the source's Theorem 16 on complete bipartite graphs, this settles every disconnected B with 2<=|B|<=4 for all m>=2. The new positive theorem is substantially more general: for arbitrary finite simple graphs A,R with |A|>=2 and |R|>=1,

**g(A join ((K2 join R) disjoint-union K1))=3.**

No restriction on internal edges of A or R. Thus even both A and the nontrivial B component can have arbitrarily large order.

## 1. Incomparable-type lemma

For arbitrary B of order b>=2 and independent A=I_m, m>=4, suppose an orientation admits a nonempty closed winning three-guard family. A state has at most two A guards, since three A guards cannot defend an attack at a fourth A vertex. For a vertex a in A write T(a)={v in B: a->v}.

Claim: whenever a state contains distinct A guards x,y, the sets T(x),T(y) are incomparable under inclusion. In particular no such state contains two guards of the same directed type.

Indeed, attack a third, unoccupied A vertex z. Its only possible defender is the sole B guard w. The reply cannot contain three A guards. If exactly one of x,y leaves A for a B vertex u, its old position is now unoccupied and receives no arc from the sole B guard at u (the move was along the opposite arc), nor from any A guard. This contradicts domination of the reply. Thus both x,y leave A, for distinct B vertices p,q respectively. Both vacated A vertices must be dominated; since x->p and y->q, necessarily q->x and p->y. Hence p belongs to T(x) minus T(y) and q belongs to T(y) minus T(x).

By the SCC argument in the [preceding proof](independent-edge-isolate-agent98.md), we can assume the orientation strong, because I_m join B is bridgeless. Then no type is empty or all of B. There are exactly 2^b-2 possible nonconstant types.

## 2. Exact reduced game and minimal fat-pattern reduction

For each present A type retain one label; mark it fat if its concrete multiplicity is at least two. Every winning state projects to a set of three distinct labels (each B vertex has its own label), with at least one B label and with incomparable masks when two A labels occur. A state is admissible if all B labels and all present A labels not occupied are dominated by an occupied label; a fat A label must also be dominated when occupied, because some clone remains unoccupied.

For a reply, match the three source labels to three distinct target labels by stays or arcs. An attack at a B label is permitted exactly if absent, and must be included in the target. An attack at an A label is permitted if absent or fat; its defender must enter from a B label (a same-type stay does not occupy a newly attacked clone). The reduced game is exact for actual m>=4: projecting a winning family gives closure; conversely choose any actual state with a winning label triple, retain all same-label stays, assign the entering guard to the actual attacked vertex and choose arbitrary concrete vertices for other changed labels. No two target labels coincide, so destinations are distinct; all cross arcs are uniform. The original graph has no A--A arcs. Every actual attack is represented. This also proves exactness for every multiplicity pattern with the same support and fat flags.

For fixed support S, increasing the set F of fat labels only deletes admissible states and adds possible attacks; a winning family for larger F is winning for smaller F. For m>=4, either |S|>=4 or some label is fat. Hence to prove impossibility for every m>=4 it suffices to check (S,empty) for |S|>=4 and (S,{t}) for each t in S for 1<=|S|<=3. Some smaller relaxed patterns might not themselves correspond to m>=4, but any actual winning family survives the relaxation. This drastically reduces the finite exhaustive computation. For b=4 there are exactly
    2^14-1-14-91-364+14+2*91+3*364 = 17202
patterns.

The same exact game yields the complete guard-three size spectrum for any fixed B: test all supports S for F=empty (if |S|>=4) and all pairs (S,{t}) with t in S. If a no-fat pattern wins then m=|S| is possible. If a single-fat pattern wins then every m>=max(4,|S|+1) is possible by giving all additional vertices that type. Any winning actual multiplicity pattern either has no fat labels or reduces to one of these singleton-fat patterns. Thus the spectrum on m>=4 is a finite set and at most one upper ray, with any ray starting no later than max(4,2^b-1). This is effective, not a claim that the spectrum is monotone from m=4.

## 3. Complete negative four-vertex cases

Four guards always suffice by orienting a cyclic complete four-part partition (split each join side into two nonempty parts). Two guards are excluded in all table cases by the source's Theorem 13 because the complement has intersecting missing edges. The I4 row follows from the source's complete bipartite formula. For K2+2K1 there is only one internal orientation up to isomorphism. For P3+K1 there are exactly three internal orientations up to reversing the endpoint names: directed path, middle source, middle sink. The [exact bitset game](../sims/independent_join98/independent_join_fast.py) (blob 9620a89add7d33f47badecdb2156793c6decd57a) checks these four orientation representatives, using Section 2's complete minimal pattern list. All transitions are exhaustively enumerated by Cartesian products of legal destinations and filtered for distinctness and admissibility. A state is repeatedly deleted when some attack has no surviving target. The rank certificate checks that every possible target for the selected attack has strictly smaller deletion rank. Thus every closed family is contained in the surviving list, and an empty list proves impossibility.

The [reproduction script](../sims/independent_join98/four_vertex_check98.py) (blob 0478a8eb3cb9d4b40f89adcda96fa39e3272731e) checks:

| B orientation | universal state list | patterns | total initial states | maximum initial states | maximum deletion rounds |
|---|---:|---:|---:|---:|---:|
| K2+2I | 158 | 17202 | 49941 | 18 | 2 |
| P3+I, directed path | 174 | 17202 | 70250 | 21 | 3 |
| P3+I, middle source | 178 | 17202 | 74670 | 25 | 3 |
| P3+I, middle sink | 169 | 17202 | 55935 | 18 | 3 |

Every surviving list is empty. The small m=2,3 negative K2+2I cases (also I4 regression) use the preceding multiplicity solver, with all-A configurations allowed. The 105 and 560 unordered nonconstant type multisets are exhaustive and their capacities are exact. Initial-state totals are 546,3634 for K2+2I and 350,2532 for I4; all lose.

Run from sims/independent_join98:
    python3 four_vertex_check98.py

This is an exhaustive type-pattern certificate, not a census of graph orders. The four-vertex negative finite check is Python, not yet kernel-checked; the prior three-vertex negative result has a separate Lean certificate.

## 4. Positive P3+K1 cases

For m=2 there is a spanning 6-cycle (use the path as one of the two B paths and the isolate as the other); orient it cyclically and alternate its two independent triples. For m=3 label B vertices 0,1,2,3 with arcs 0->1->2 and isolate 3. Label the A vertices 4,5,6 with outgoing masks 1,6,8 respectively. This orients every cross edge. The four sorted winning triples are 013,023,134,456. Legal simultaneous moves, shown as destination triples in the source guard order, are:

| Source | Attack(s) | Destinations |
|---|---|---|
| 013 | 2 | 023 |
| 013 | 4 | 143 |
| 013 | 5,6 | 564 |
| 023 | 1,4 | 143 |
| 023 | 5,6 | 564 |
| 134 | 0 | 130 |
| 134 | 2 | 230 |
| 134 | 5,6 | 654 |
| 456 | 0,1,3 | 013 |
| 456 | 2 | 023 |

Every missing vertex occurs as an attack, every target is a permutation of a winning triple, and each movement follows a stay or a prescribed arc. This is a finite explicit proof.

The 2K2 row is the earlier [arbitrary-A theorem](two-co-components-agent98.md).

## 5. Four-template arbitrary-size triangle-isolate extension

Let A be any graph with >=2 vertices and R any nonempty graph. In (K2 join R) disjoint-union K1, give the two singletons class labels 0 and 2, all of R class 1, and the isolated vertex class 3. Split A into one distinguished vertex class 4 and its remaining vertices class 5. Prescribe all complete interclass directions

    0->1->2->0,
    4->1, 0->4, 2->4, 3->4,
    5->0, 5->3, 1->5, 2->5.

All other edges (including internal A and R edges) may be oriented arbitrarily. Class 1 and class 5 can each be arbitrarily large. Maintain one guard in each of the three classes of one of four templates 013,015,145,234, with arbitrary concrete occupants. The following table even allows attacks in an occupied class 1 or 5 (a different vertex of that class).

| Source | Attack(s) | Destinations in source order |
|---|---|---|
| 013 | 1,4,5 | 154 |
| 013 | 2 | 423 |
| 015 | 1,5 | 150 |
| 015 | 2 | 423 |
| 015 | 3 | 013 |
| 015 | 4 | 415 |
| 145 | 0,1,5 | 510 |
| 145 | 2,3 | 243 |
| 234 | 0,1 | 031 |
| 234 | 5 | 541 |

For each row, stays retain the same concrete guard vertex and every nonstay follows a complete interclass arc. The target class of the attack is entered by a guard from a different class. Choose its destination to be the actual attacked vertex, and choose arbitrary vertices for other nonstays. Each target has three distinct classes, so no collision. This proves an all-size winning family. The complement includes two nonedges sharing class 3, excluding two guards by Theorem 13. Hence the number is exactly three.

[BlowupStrategy98.lean](../sims/BlowupStrategy98.lean) (blob 4340f29af595195dec9c9484c7758e8936b93a28) proves a general class-table lifting theorem for arbitrary guard, template, label and actual vertex types, with singleton thin classes and arbitrary fat classes. Its specialization triangle_isolate verifies the above table with ordinary kernel decide, then proves a nonempty closed winning family of injective actual guard configurations for every vertex type admitting the indicated class map and representatives. Local Lean 4.36.0-rc2: lift, t_inj, p_inj, p_surj, s_hit, s_legal, triangle_isolate all PASS; only propext and Quot.sound, no sorry or native_decide.

## Scope

The exact B<=4 classification and arbitrary-size positive family extend the earlier cograph results; arbitrary B of order >=5 and general two/three-component joins are still open. Section 2's full finite-size spectrum reduction works for arbitrary fixed B. The source question is broad; this is not a complete solution of all cographs. Direct 2018 text checked, journal full text and PDF screenshots unavailable. Scoped searches for the source problem did not locate these family proofs; external priority and independent mathematical review remain pending.
