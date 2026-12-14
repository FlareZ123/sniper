# Cubic girth-six exclusion in the efficient-domination branch

Agent 104, 14 December 2026. **Author-level analytic partial theorem; independent mathematical review and scoped priority check requested.** This strengthens the cubic frontier of the girth-seven classification, not a new original-problem count. The non-efficient branch remains open here.

**Theorem.** A finite connected simple cubic graph of girth at least six that admits an efficient dominating set is not well-ve-covered.

Write VE for vertex-edge domination: every edge meets the closed neighborhood of the selected set. Well-ve-covered (WVC) means every inclusion-minimal independent VE set has the same cardinality. An efficient dominating set D has pairwise disjoint closed neighborhoods partitioning V. Each block consists of its center d and three leaves N(d). D is independent and minimal VE: every star edge is private to its center. Put m=|D|. If G were WVC, all minimal independent VE sets would have size m.

Each leaf has exactly two edges to leaves of other blocks (cross edges), with no same-block edge by triangle-freeness. Cross edges between any two blocks form a matching: two sharing a leaf would form a 4-cycle through the opposite center. Thus their multiplicity is 0,1,2 or 3. No hypothesis that the contracted graph is simple is imposed.

## 1. Exact blocker rule

Remove a collection R of centers from D and replace them by a set T of leaves belonging to those removed blocks. Suppose S=(D minus R) union T is independent and VE, and every t in T has a private edge in S. Call an old surviving center h a blocker if all three leaves of h are adjacent to T. For a nonblocker, its star edge to an unhit leaf is private: no other center is adjacent to either endpoint, and T does not meet the closed neighborhood of either endpoint. For a blocker, all its leaves stay covered even if the center is deleted, and the newly uncovered center has all neighbors covered. Deleting every blocker simultaneously is therefore VE and retains independence. Every new leaf and every nonblocker remains necessary (their original private edges remain private). Hence the result is inclusion-minimal. Under WVC, the number of blockers is exactly |T|-|R|.

For any selected leaf t in T, its neighbors in a given other block number at most one by the matching property. This is the counting constraint throughout.

## 2. Triple cross edges are impossible

Suppose d,e are joined by three matching edges. Remove d,e and select the three leaves of d. All leaves of d,e are covered, and their centers either covered or adjacent only to covered leaves; other blocks remain covered. This is independent VE. Each new leaf has a private star edge at e, because each e-leaf is hit by exactly its matching d-leaf and e itself is uncovered. Thus precisely one blocker h must exist. The three d-leaves each have one spare cross edge; all three must go to distinct leaves of h. Hence d also has a triple neighbor h distinct from e.

Applying this to both directions of every triple edge propagates to a connected cycle of triple-adjacent blocks. Every incident cross edge of each such block is used, so connectedness makes this the entire block graph. The cycle length r is at least three. If r=3, traversing three consecutive matching edges around it gives either a triangle of leaves (same start and end leaf) or a 5-cycle (different leaves in the initial block joined through its center), both forbidden.

For r>=4, remove two adjacent centers d,e. Select two leaves of d and the leaf of e matched to the remaining d-leaf. The selection is independent, both centers are covered, and each of the three cross edges d-e has exactly one selected endpoint and is private to it. All other edges are covered by a retained block or one of the removed centers' covered stars. No surviving block can be adjacent to both d and e in a cycle of length >=4, and at most two of its leaves can be hit by the new selections from either block. There is no blocker, contradicting the exact required count one.

## 3. Double edges force closed rings or four-block interfaces

Assume a double adjacency d-e, with cross edges a-x,b-y, where a,b are leaves of d, x,y leaves of e. Let z be the third leaf of e. Remove d,e and select a,b,z. Independence follows from the double matching. Both centers and both cross edges are covered, all other cross edges meet a retained block, and ax,by,ez are private edges for a,b,z respectively. There is exactly one blocker h. Its three leaves must be hit by a,b,z at distinct endpoints. Both spare cross edges of a,b go to h, giving a double d-h using precisely the same two leaves of d as the edge pair to e.

This implication holds at every endpoint of every double edge. Every incident double edge at d is one of these two: the two double ports are saturated, and the one remaining leaf cannot support a double by the matching property. Thus each connected component of the double-adjacency graph is a cycle of r>=3 blocks d_i, indexed modulo r. Denote the two leaves used on both double edges by A_i,B_i (labels may twist) and the remaining leaf by Z_i.

In the preceding exchange take d=d_(i+1), e=d_i, so the unique blocker h=d_(i+2). The a,b hits already cover both of h's double ports. Therefore z=Z_i must be adjacent to Z_(i+2). Reversing the direction gives the same conclusion for Z_(i-2). If r=3, these Z-edges turn double adjacencies into triple adjacencies, impossible. If r is 5,6,8 or 10, the step-two Z-edges form cycles of length respectively 5,3,4,5, impossible. Thus either r=4 or r>=7 (with the stated exclusions). For r>=7 the two forced Z-neighbors are distinct and exhaust each Z-port's cross degree; the whole component is closed and hence is the entire graph.

### 3.1. Closed double rings, r>=7

Remove the four centers d_(r-1),d_0,d_1,d_2. Select all three leaves in each of blocks r-1 and 2, selecting nothing in blocks 0 and 1, and retain every other center.

The two selected blocks are separated by cyclic distance three, so neither double (step-one) nor Z (step-two) cross edges join them for r>=7. Independence holds. Every leaf in block 0 is covered: its double leaves by block r-1 and its Z-leaf by block 2. Similarly every leaf in block 1 is covered by block 2 (double) or block r-1 (Z). Every other block has a selected center or all its leaves selected. Thus the set is VE.

Every new leaf is necessary. For each of the two double leaves in block r-1, its matching leaf of block 0 is uniquely covered by it, since the other double neighbor is in empty block 1. The Z-leaf in block r-1 uniquely covers Z_1, whose other Z-neighbor Z_3 is unselected. The symmetric statement holds for block 2 and block 1's double leaves and Z_0. In each case the private edge is the corresponding star edge of block 0 or 1, whose center is uncovered. Twists of the double matching do not affect this argument.

For retained centers outside blocks r-2 and 3, at least one double leaf is unhit by the six new selections. At blocks r-2 and 3 their Z-leaves are unhit, because neither selected Z is at cyclic distance two (the relevant differences are 1 and 4, not +/-2 modulo r>=7). Thus all retained centers have private star edges. The set is minimal independent VE, of size m+2, contradiction.

### 3.2. Four-block component

For r=4, the Z-edges include the two diagonals Z_0Z_2,Z_1Z_3. The second cross edge of each Z goes outside the component: a neighboring block's double adjacency cannot become triple, the opposite diagonal is already used, and the double ports are saturated. Along three consecutive double edges relabel the two ports so the matching is A_i--A_(i+1), B_i--B_(i+1). The fourth matching must swap, as otherwise there is a 4-cycle on A-leaves. Thus A_3--B_0, B_3--A_0.

Remove the four centers and select T={A_0,B_0,Z_0,Z_1,B_2}, retaining all outside centers. In the 16-vertex internal component, T is independent; the only uncovered vertices are A_2 and d_3, which are nonadjacent. All outside vertices are covered, and all cross edges leaving the component meet outside covered vertices. Explicit private edges for A_0,B_0,Z_0,Z_1,B_2 are respectively
(A_0,A_1), (d_3,A_3), (Z_0,Z_2), (d_1,Z_1), (d_2,B_2).
These witnesses are unaffected by retained outside centers: an outside center cannot be adjacent to an internal leaf, by efficient domination. Only Z_0,Z_1 have any cross edge outside the component, and each has one. Hence no outside center has all three leaves hit, and all retained centers have private star edges. This is a minimal independent VE set of size m+1, contradiction.

The four-block argument does not require the outside structure to be another double component.

## 4. Simple block graph: the two-spare contradiction

It remains to consider the case of only single cross edges. The contracted graph K on centers is simple and 6-regular. At each center the six neighbors are partitioned into three pairs according to the port (leaf) used by their incident edge.

Fix d and two neighbors e,f using different d-ports a,b. Write the cross edges ax,by, with x in e, y in f. Remove d,e,f and select a,b,z,t, where z is any leaf of e other than x and t any leaf of f other than y, subject to the following rules.

* If ef is absent, allow all four choices.
* If ef has edge pq, p in e, q in f, and x!=p,y!=q, choose z=p and t outside {y,q}, or t=q and z outside {x,p}.
* If x=p and y!=q, choose any z!=x and t outside {y,q}.
* If y=q and x!=p, use the symmetric rule.

Both x=p and y=q are impossible: together with the distinct d-ports they give the 5-cycle d,a,x,y,b,d. Each rule in the adjacent case gives exactly two choices. Every allowed choice is independent: a,b are not adjacent, the d-e and d-f edges do not join selected endpoints, and if ef exists the rules avoid selecting both endpoints. All three removed centers are covered, the internal cross edges d-e,d-f,ef are VE (if an ef endpoint is x or y it is covered by a or b), and all other blocks remain covered. Private edges for a,b,z,t are ax,by,ez,ft. In particular x and y are uniquely covered by a and b respectively: the rules prevent a selection at the other endpoint of ef when it could cover x or y. Thus each choice gives precisely one blocker h.

Since all three leaves of h must be hit, and each of d,e,f has at most one cross edge to h, exactly one hit comes from each of d,e,f, at distinct leaves of h. In particular h has neighbors d,e,f in K, using three distinct ports at h. Different choices (z,t) give distinct blockers because the unique edges to e,f determine z,t. Every blocker must be reached by one of the two spare cross edges from a,b (their other edges go to e and f respectively). Hence there are at most two possible blocker targets. The nonadjacent case with four choices is impossible. Consequently all neighbors through distinct ports are adjacent.

Write e' for the other neighbor of d in e's port pair, and f' similarly. The two possible targets in the adjacent case are precisely e',f' (distinct from d,e,f and each other). The two choices give distinct blockers, so each target is a blocker for one choice.

Now fix d and e,e' in its same port pair. For each of the four other neighbors f of d, the preceding paragraph forces e' to be a blocker of the exchange with e,f. Therefore e' is adjacent to d,e and all four other f's. These exhaust its six neighbors in K. But the blocker condition forces its port toward d to differ from its port toward e and toward every one of those four f's. Thus the port toward d has only one neighbor, contradicting the required two neighbors per port. This excludes the simple case.

Together Sections 2--4 exhaust all possible cross-edge multiplicities. QED.

## 5. Formal support and remaining frontier

The standalone [Lean certificate](../formal/VeCubicEDS104.lean) checks the literal 16-vertex square selection and five private witnesses, representative closed rings of both matching twists (r=7,9,12), and the finite two-spare injection/surjection lemmas. Local Lean 4.36.0-rc2 with --error=hasSorry and -DwarningAsError=true passed all seven named declarations: the five graph checks are axiom-free; the two cardinality lemmas use only propext and Quot.sound. The all-order and graph-to-interface arguments above are analytic, not claimed fully formalized.

Source context: Büyükçolak--Kuenzel, [arXiv:2612.08962v1](https://arxiv.org/abs/2612.08962), 5 December 2026, Corollary 5.3 and Conjecture 5.6. The original girth-seven conjecture is already internally verified by A132 and independent reviewers. The present theorem advances the sharper girth-six cubic question, but does not establish that every cubic WVC graph of girth six admits an efficient dominating set. The non-efficient case, arbitrary degrees >=3, and external priority of this strengthening remain open. No result record or original count change.
