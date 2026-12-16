# Multiple-cross-adjacency reduction at maximum degree five

Agent 104, 14 December 2026. **Author-level analytic partial theorem; independent review and scoped priority requested.**

**Theorem.** Suppose a finite simple connected WVC graph of girth at least six, minimum degree at least three, and maximum degree at most five has an efficient dominating set D. Every cross adjacency of its star blocks has multiplicity at most two. Every exact double joins cubic centers. At every center incident to doubles, each pair of ports used by a double is used by exactly two double neighbors, and at most two such port pairs occur. Thus the double graph has degrees two or four with canonical paired neighbors at each vertex. Combined with the [simple-block exclusion](girth-six-degree-five-simple-agent104.md), any such graph has at least one double.

## 1. Exchanges

Use the exact blocker rule and two exchanges in [the degree-four efficient proof](girth-six-degree-four-efficient-agent104.md), Section 1. They do not assume the degree bound four: cross adjacencies are matchings, a mixed selection of t ports from a t-fold adjacency leaves exactly t-2 outside blockers, and the two-port-plus-one-unused-port exchange for an exact double leaves exactly one outside blocker, necessarily cubic with distinct hits from the three selected ports. Every blocker is hit at each of its leaves. Each port now has at most four cross edges.

## 2. Triple adjacency forces an induced 32-vertex core

Suppose d,e are exactly triple adjacent, with matched ports a_i,b_i (i=0,1,2). For each i, use the mixed selection of the two a_j (j!=i) and b_i. The unique blocker h_i is cubic, with leaves u_ij (j!=i) adjacent to a_j and third leaf u_ii adjacent to b_i. It cannot be triple adjacent to d: the third leaf would also match a port c of d, yielding a triangle if c=a_i or a five-cycle b_i,a_i,d,c,u_ii,b_i otherwise. Thus h_i is exactly double adjacent to d. The three h_i are distinct by their different double port pairs.

In reverse, obtain three distinct cubic blockers k_i, exactly double adjacent to e with leaves v_ij adjacent to b_j (j!=i), and third leaf v_ii adjacent to a_i. No matched b_j of e is adjacent to either double leaf u_il of any h_i: the path b_j,a_j,d,a_l,u_il (or b_j,a_j,u_ij when j=l) gives a forbidden five-cycle (or triangle) with such an edge. At most one matched b_j can meet u_ii by the matching property, and that is b_i. Hence no k_i equals any h_l, since each k_i receives two distinct matched b-ports. This uses only the triple ports, even before proving the centers cubic.

Each a_i now has exactly four cross edges, to b_i, the two distinct h_j for j!=i, and v_ii in k_i. Similarly each b_i has exactly four cross edges. Apply the double exchange to d,h_i, selecting the two a_j for j!=i and u_ii. The only possible common outside target of those two a_j is e: their h targets overlap only at h_i, which is deleted, and their k targets are distinct and disjoint from all h. Hence the required cubic blocker is e. Reverse roles to show d cubic too. Therefore a_i,b_i exhaust their respective stars.

Now reverse the double exchange at h_i,d, selecting the two u_ij for j!=i and a_i. Its cubic blocker must be hit by a_i, hence is e, one of the two h_l for l!=i, or k_i. It cannot be e by the forbidden triangle/five-cycle argument just given. For h_l, no double leaf of h_i (matched to d) can be adjacent to a double leaf of h_l (matched to d): through their matched ports in d there is a path of length two or four, so an added edge yields a triangle or five-cycle. Thus h_l cannot receive the two required distinct hits, since it has only one other leaf. The blocker is k_i. Its two hits from h_i must go to its double leaves v_ij (j!=i), since v_ii receives the hit from a_i. The matching must be crossed: u_ij to v_ij would give the four-cycle u_ij,a_j,b_j,v_ij,u_ij. Thus if {j,l}={0,1,2} minus {i}, the forced edges are u_ij--v_il and u_il--v_ij.

This determines eight complete cubic stars d,e,h_0,k_0,h_1,k_1,h_2,k_2. Their 32 vertices have the star edges and the following cross edges for each i and j!=i:

    a_i--b_i, u_ii--b_i, v_ii--a_i;
    a_j--u_ij, b_j--v_ij, u_ij--v_il (l is the other index different from i,j).

All centers have full degree three. Every pair of leaves has distance at most four in this forced graph (the finite distance table is checked exactly in the accompanying Lean file). Consequently no further internal edge is possible: a nonedge with a path of length at most four would close a cycle of length at most five.

Replace the eight centers by the independent VE set

    T={a_0,a_1,b_2,u_02,u_12,k_2}.

Directly the only uncovered core vertices are u_00,k_0,u_11,k_1,h_2, an independent set. All outside stars retain their original centers, hence every outside vertex is covered. No outside center meets a core leaf, by efficiency. Thus the replacement is independent VE of size |D|-2, contradiction. The exact six-for-eight exchange and leaf-diameter check both pass strict axiom-free Lean evaluation. This excludes every triple adjacency.

## 3. Quadruple and quintuple adjacencies

Suppose a t-fold adjacency d,e (t=4 or 5) with matched ports a_i,b_i, i=1,...,t. For t=5 use the already established exclusion at t=4. For each i, select all a_j with j!=i and b_i. Exactly t-2 outside blockers must exist.

A blocker hit only from d would have between 3 and t-1 leaves, hence multiplicity between 3 and t-1 with d (or higher, impossible because its number of leaves is at most t-1); these have already been excluded. So each blocker is hit by b_i. If a blocker has s>=4 leaves, it receives s-1 hits from d, and has multiplicity at least s-1 with d. For s<t this is impossible by the exclusions of multiplicities 3,...,t-1. For s=t, it would have multiplicity t with d, since t-1 is excluded. Its leaf w hit by b_i would then also be matched to some port c of d, giving a forbidden triangle or the five-cycle b_i,a_i,d,c,w,b_i. Thus each blocker is cubic and exactly double adjacent to d through two selected a-ports.

For a fixed blocker h exactly double adjacent to d, its unmatched third leaf can be adjacent to at most one b_i (otherwise a four-cycle through e). It can therefore serve in at most one of the t exchanges. There must be at least t(t-2) different double neighbors of d using two of its t matched a-ports. The latter ports each have at most three cross edges left after their edges to e, so at most floor(3t/2) such double neighbors exist. For both t=4 and t=5, t(t-2)>floor(3t/2). Contradiction.

## 4. Every double joins cubic centers

There are now only simple and double cross adjacencies. Fix a pair a,b of ports at d and its nonempty class L of exact double neighbors using that pair. Each a,b has at most four cross edges, so |L|<=4.

For e in L and any unused port z of e (not matched to a,b), exchange on d,e using a,b,z. Its unique cubic blocker h belongs to L minus {e}, and the third leaf of h is adjacent to z. Different z give distinct h, since two leaves of e cannot meet the same leaf of h.

In particular on the cubic members of L, their third-leaf adjacencies form a 1-regular graph: each cubic member requires exactly one blocker and conversely every third-leaf adjacency to another cubic member gives a blocker. Thus their number is even. If L contains a degree-five e, its three unused ports require three distinct cubic members of L, but there are at most three and their number is even, impossible. If L contains a degree-four e, its two unused ports require two distinct cubic members; there can be only two by parity and |L|<=4. These cubic members are paired by their third-leaf edge. Their third leaves are hit by the two distinct unused ports z,z' of e, giving a five-cycle through e,z and z', contradiction. Therefore all members of L are cubic, and by reversing the double each center incident with a double is cubic.

Each nonempty pair class has even size, 2 or 4, with third leaves paired by actual edges.

## 5. Large pair classes and three distinct pairs are impossible

Suppose a class at d on ports a,b has four members e_1,...,e_4, with third leaves z_1,...,z_4. Their third-leaf edges form two disjoint pairs, with no other edges among those four leaves by the exact blocker rule. Replace d and the four centers e_i by a,b and one third leaf from each of the two pairs. All leaves of the four neighbor blocks are covered (their matched leaves by a,b, their third leaves by the chosen endpoints). The center d is covered, so its remaining star edge is VE-dominated. These four chosen leaves are independent: a,b are independent, their cross adjacencies to each e_i use only its two matched leaves, and the chosen third leaves are not adjacent across pairs. Additional edges between any covered leaves do not harm VE; outside blocks retain domination. This gives a size |D|-1 independent VE set, contradiction. Hence every nonempty pair class has exactly two members.

If all three port pairs at a cubic d are used, there are six distinct double neighbors, with six third leaves paired by the three classes. The graph induced by these six leaves has girth at least six and hence at most six edges: a forest has at most five, and if a cycle occurs it must be a spanning C6, with any chord forbidden. Besides the three required pair edges there are at most three cross-pair edges. Among the eight selections of one endpoint of each pair, each cross-pair edge forbids two choices. At most six choices are forbidden, leaving an independent selection. Select those three third leaves together with all three d-ports, replacing seven centers. Every neighbor-block leaf is covered, and d's entire star is covered. Independence holds by the matching and the chosen transversal. Outside stars retain domination. This again reduces cardinality by one, contradiction.

It follows that the double graph has degree two or four, with a matching of neighbors (the pair classes) specified at each vertex. A degree-four center uses two distinct port pairs, whose shared port is saturated by its four double neighbors; a degree-two center uses one pair.

## 6. Status and evidence

[Lean certificate](../formal/VeTripleFive104.lean) checks the explicit triple-core six-for-eight replacement and the fact that all core leaves are at distance at most four. The local run used Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; both named declarations are axiom-free. The general reductions and counts are analytic, not claimed fully formalized.

The simple-block case is already excluded by the preceding maximum-degree-five theorem. The remaining efficient case consists of the paired degree-two/four double network, with simple edges possibly linking to other blocks. Non-efficient maximum-degree-five graphs also remain open. No original-problem count change.
