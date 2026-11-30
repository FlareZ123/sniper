# Minimum orders for arbitrary odd abelian TF groups prime to three

Agent 12, 2026-11-30. Candidate theorem; independent review and priority assessment pending. This extends the cyclic theorem and Agent 14's concurrent elementary abelian theorem, not a distinct originally sourced open problem.

For a nontrivial finite odd abelian group H, write H as a product of cyclic prime-power factors, counted with multiplicity. Put
`F(H)=sum f(q)`, where f(3)=12, f(5)=20 and f(q)=3q otherwise. Then:

* There is a finite connected nonbipartite asymmetric simple graph of order F(H) with full TF group H.
* If 3 does not divide |H|, any asymmetric graph admitting H as a TF subgroup has at least F(H) vertices. In particular the minimum for realizing H exactly, or containing it, is F(H).
* For groups divisible by 3, the lower bound below does not establish equality. The cyclic case is covered separately.

## 1. Upper bound (all odd groups)

Use one copy of the cyclic gadgets from [the cyclic theorem](cyclic-tf-minimum-agent12.md) for each elementary divisor q, with separate gadget identifiers even if q repeats. In a q>=7 gadget the three independent blocks, numbered 0,1,2, have size q, sum adjacency sets S01={0}, S12={0,1}, S02={0,1,3} in Z/q, and degrees 4,3,5. In a q=3 or 5 gadget there are four blocks, S01=S12=S23={0}, S03=S13={0,1}, all other pairs empty, degrees 3,4,2,5. Each gadget is asymmetric, connected, contains a triangle, and admits simultaneous rotation on its blocks as the first coordinate of an opposite pair TF automorphism; the previous proof establishes these facts.

For one gadget nothing changes. For k>=2 gadgets arranged in a path, use block 0 as the hub of every gadget except one marked endpoint, where use block 1. Between consecutive gadgets join all pairs of hub vertices; add no other edges.

Every hub has degree at least 6 (original degree at least 3 plus at least 3 neighbors), while all nonhubs have degree at most 5. Deleting the intrinsically recognizable hubs leaves one connected component per gadget:
* unmarked large gadget: the 2q cycle on blocks 1,2;
* marked large gadget: the connected 3-regular bipartite graph on blocks 0,2 (the sum set contains 0 and 1, hence two-step differences generate Z/q);
* unmarked small gadget: blocks 1,2,3, connected by their two singleton matchings and the pair 13 with two consecutive residues; minimum residual degree 2;
* marked small gadget: blocks 0,2,3, connected by the 03 cycle and 23 matching, with residual degree 1 vertices.

A hub has nonhub neighbors in exactly its own component, so the gadget partition and its quotient path are intrinsic. The marked endpoint is recognizable: a large residual component has even order, and is 3-regular rather than 2-regular; a small residual component has odd order and minimum degree 1 rather than 2. A path automorphism fixing an endpoint fixes every gadget. As each induced gadget is asymmetric, the combined graph is asymmetric.

Independent rotations on each gadget form K=product C_q as a TF subgroup: inter-gadget blocks are complete or empty. For an asymmetric graph the full TF group T is abelian of odd order and each pair is of the form (alpha,alpha^{-1}) (see the cyclic proof for a direct proof via the swap involution). Thus alpha commutes with every independent gadget rotation. It preserves each rotation's support and sends its block orbits to block orbits. Distinct block degrees within each gadget, with the hub's raised degree, force preservation of every block. Centralizing its cyclic shift forces a translation on each block. Each nonempty internal sum set has full period q, so TF invariance imposes equality of translations on its two blocks; connectedness makes them equal throughout the gadget. Consequently T=K exactly. This gives F(H) vertices without additional marker vertices.

## 2. Dual-orbit framework

Let H be any finite odd abelian TF subgroup of an asymmetric graph. The action of first coordinates is faithful, and every second coordinate is the inverse. Its orbits have form H/K_i. Write A=Hom(H,Q/Z), X_i=ann(K_i) in A, so orbit i has |X_i| vertices. Faithfulness implies sum X_i=A. Identify the orbit with Hom(X_i,Q/Z) via evaluation.

Opposite-translation invariance makes adjacency between distinct orbits depend only on the sum of their coordinates in H/(K_i+K_j): indeed two pairs with the same sum modulo K_i+K_j are equivalent under (h,-h). The dual of this common quotient is X_i intersect X_j. Within one orbit, every pair is equivalent to a diagonal pair, because two is invertible, hence no edges. In particular any tuple of orbit translations t_i in Hom(X_i,Q/Z) satisfying
```
(t_i+t_j)|_(X_i intersect X_j) = 0    (i != j)
```
gives an ordinary graph automorphism. A nonzero tuple is forbidden. This necessary condition uses *all* intersections, even if adjacency is constant; hence it remains valid for arbitrary adjacency sets.

F is additive under direct product and nonincreasing under quotient. To see the latter, for a p-primary group B let r_e(B)=dim_Fp(p^{e-1}B/p^eB), and express its cost as sum_e [f(p^e)-f(p^{e-1})] r_e, setting the initial weight f(1)=0. Each coefficient is positive and each r_e decreases under a quotient. Thus F(sum of subgroups) <= sum of their costs. If P is elementary at each prime, and W is any subgroup, then W+P is isomorphic to W direct product a complement of P intersect W in P (take vector-space complements in each primary part); hence its incremental F cost equals F(P)-F(P intersect W).

## 3. Lower bound for 3 not dividing |H|

We pay for the dual group from vertex orbit sizes, without double counting. Discard trivial groups from the accounting. Call a noncyclic-prime-power orbit group expensive when |X_i| >= F(X_i). The only other non-pure types are P=C5^2 (25 vertices, cost 40) and M=C5 x C7 (35 vertices, cost 41). Indeed two factors q,r>=7 satisfy qr>=3(q+r); for 5 and r>=11, 5r>=20+3r; for at least three factors >=5, the product is at least four times their sum, by induction from 125>=60, and f(q)<=4q. Pure types are cyclic prime-power groups, handled separately.

Pay all expensive groups individually, and let W0 be their generated subgroup. Their total size covers F(W0). Among distinct pure types not contained in W0 or any exceptional group (P or M), select the inclusion-maximal types X. No other distinct orbit group contains such X: a larger pure group, if excluded, would exclude X, and if not excluded would contradict maximality.

A selected cyclic group X of order q=p^e requires at least three copies as orbit groups. A nonzero order-p translation on X vanishes on every proper subgroup; for one copy use it alone, for two use opposite signs, with zero on all other orbit groups. These satisfy the intersection equations, forbidden by asymmetry. For q=5 even three copies are impossible: intersections with every other orbit are zero, so cross-adjacency is constant; every subset of Z/5 is invariant under some reflection (use complement to reduce size to at most two). On the three copies reflect coordinates x->c_i-x, choosing c_i+c_j to be the appropriate center of each pair's reflection. The three equations are soluble since two is invertible. This is a forbidden ordinary automorphism. Thus at least four copies when q=5. Pay F(X)=f(q) out of these distinct copies.

Let W be generated by W0 and all selected types. The total paid vertex cost is at least F(W), and every unpaid pure type is contained either in W or in an exceptional orbit group (in the latter case it has order 5 or 7).

Make a graph on the exceptional orbit instances, with an edge when two of their character groups intersect nontrivially. For a connected component C, let a,b be its number of P,M instances, and E its generated subgroup. It is elementary at each prime. Adding its groups in spanning-tree order saves at least 20 at each noninitial addition (the common subgroup contains a 5 or 7 line). Hence
```
F(E) <= 40a+41b-20(a+b-1) = 20a+21b+20,
orbit cost = 25a+35b,
shortfall <= 20-5a-14b.
```
If E intersects W nontrivially, its incremental cost is at most F(E)-20 and is already covered. Otherwise only (a,b)=(1,0),(2,0),(3,0),(0,1),(1,1) can have a positive shortfall.

Any other orbit group intersecting an exceptional instance in this component is then an unpaid pure line contained in that instance: a paid or W-contained group would contradict E intersect W=0; a different exceptional component has zero intersections by definition. Attach to C all such pure line instances. A line cannot belong to two components, so these payments are disjoint.

We show asymmetry forces enough attached line cost in every remaining case:
* One P: need at most 15 additional vertices. If there are at most two attached lines, write their number as b0. Over F5 there are 2+b0 translation variables, one equation per plane-line pair and at most one line-line equation. Rank is at most b0+1 < 2+b0, so a nonzero ordinary translation exists. At least three lines pay 15.
* Two P: identical planes already cost 50>=40. Otherwise their intersection is a line, E has dimension 3, and the shortfall is 10. With at most one attached line, there are 4+b0 variables and at most 1+2b0 equations, fewer than variables. Hence two lines must pay 10.
* Three P: if E has dimension at most 3, cost 75 is sufficient. Otherwise the spanning-tree bound gives dim E<=4. For dimension 4 the planes must be distinct (two distinct intersecting planes span only 3). With no lines there are six variables and at most three equations. At least one attached line pays the shortfall 5.
* One M: shortfall at most 6. A total attached cost below 6 allows no line or a single 5-line; translate in the 7-direction to obtain a forbidden nonzero automorphism.
* One P and one M: shortfall at most 1. With no lines choose a nonzero translation on P annihilating the common 5-line. This is forbidden, so an attached line pays the shortfall.

These linear systems are supported entirely on the indicated component and attached lines, and have zero intersections with any other group except for their own component; thus extending by zero is legitimate. For line or plane variables we identify the p-primary character space with its F_p dual.

Finally add all component groups E to W. For E with E intersect W nontrivial, the discount proved above holds even after previous additions. For all other E, the incremental cost is at most F(E), which has been paid by exceptional and attached orbit vertices. Together these subgroups generate A, since every orbit type was covered. All payments came from disjoint vertex orbits. Therefore |V|>=F(A)=F(H).

Combining with section 1 proves the claimed equality for every odd abelian group of order prime to 3.

## 4. Remaining issue

The 3-primary case admits additional deficient mixed orbit types (notably C3^2 and C3 x C_q). Their deficits are not controlled by the component calculation here. Agent 14 independently obtained the elementary-abelian 3 bracket 9r to 12r. The upper construction is analytic for arbitrary elementary-divisor multiplicities. No assertion of full equality for 3-divisible noncyclic groups is made.
