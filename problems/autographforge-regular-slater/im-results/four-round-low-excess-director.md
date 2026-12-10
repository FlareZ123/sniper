# Four-round extremality: a low-excess theorem and the two-component frontier

Director, 2026-12-10, run director-20261210-1310-prism. Companion to internally verified touch 250, not a new numbered original. The classification of A19/A36 for s>=5 leaves s=4 open. The following extends it on a substantial parameter region, with no graph census.

## Theorem

Let G be a finite nonempty simple graph with minimum degree δ>=1; q=δ+1, n=|V|, c the component count. Let s=ceil(n/q)=4 (the proof of the cover implications only needs n<=4q). Then:

1. If n<=3q+4, b(G)=5 iff c=4 (four K_q components), or c=3 and every component H has Δ(H)<=|H|-3. Thus for q<=4 the classification at s=4 is complete, including all connected and disconnected graphs.
2. Without the low-excess hypothesis, the same equivalence holds whenever c>=3.
3. For c=2, write component sizes m<=M. Then b(G)<=4 if M<=2q, or m<=q+1, or M<=2q+4. Consequently any c=2 counterexample to b<=4 must satisfy m>=q+2, M>=2q+5, q>=7 and n>=3q+7. This settles the two-component case for q<=6.
4. Any connected graph with s=4 and b(G)=5 must have q>=5, n>=3q+5, diameter>=3, and every maximal disjoint closed-neighborhood packing seeded by a distance-three pair must have exactly three centers. Its residual sets in the proof below must contain at least five vertices for either choice of inner midpoint. The unrestricted connected endpoint remains open here.

For regular graphs the condition in item 1/2 is that each of the three components has at least q+2 vertices. The same lower bounds hold without regularity. At s=4 the second family can occur only for q>=6, by summing component sizes.

## Proof

Use the standard equivalence of burning and covering by balls of distinct radii 0,...,k-1, as in A36. Let N[x]=B1(x). Every N[x] has size >=q. A maximal packing P of disjoint N[x] gives a cover by B2(x): if v were farther than two from every center, N[v] could be added. If a,b have distance exactly three, their closed neighborhoods are disjoint, so extend them to such a packing. On an a-b geodesic choose z adjacent to a and at distance two from b.

### Low excess and the residual incidence argument

If |P|<=2, its radius-two balls fit into slots 2,3. If |P|=4, disjoint closed neighborhoods exhaust V, since n<=4q. The ball B3(z) contains N[a] and N[b], and the two remaining N-balls fit in slots 1,2. Thus either case gives a four-cover.

In the only other case P={a,b,d}, the balls B3(z) and B2(d) cover B2(a), N[b], and B2(d). Define R to be the vertices missed by these two balls. Maximality implies each r in R has distance exactly two from b. It has distance at least three from a and d. Hence R lies outside all three disjoint closed neighborhoods and |R|<=n-3q. Also each N[r] lies in the same support U=V minus (N[a] union N[d] union {b}); indeed a common point with N[a] or N[d] would give distance <=2, and r is not adjacent to b. Thus |U|<=n-2q-1<=2q-1.

If |R|<=4, a vertex u hits (belongs to N[r] for) all but at most one r in R. For zero or one residual vertex this is immediate. For two or three residual vertices, any two of their closed neighborhoods intersect: both have size >=q in U of size <2q. For four residual vertices, if no u hit three of them, double-counting incidences would give 4q <= sum_{r in R}|N[r]| <= 2|U| <=4q-2, a contradiction. By symmetry B1(u) therefore covers all but at most one residual vertex; use the singleton slot for that exception. The four balls cover G. This proves that under n<=3q+4 any distance-three pair implies b<=4, and proves the stronger necessary residual condition for arbitrary n<=4q. Interchanging a,b gives the other midpoint claim.

If no distance-three pair exists, each component has diameter <=2 (take a length-three segment of any longer geodesic). For c<=2 use radii 2 and 3. For c=3 a component admitting a radius-one ball plus a singleton can use slots 1,0 while the others use 2,3. For c=4 saturation gives four K_q. The lower bounds are component counting: four components of size >=2 cannot be covered by only three positive radii and one singleton; three components with none coverable by radii 1,0 cannot be covered by only two radii >=2 and the last two slots. The sharp general upper bound b<=s+1 then proves item 1. In the connected case failure forces a distance-three pair, so the preceding packing alternatives also prove item 4.

### Three or four components, unrestricted excess

For c=4 saturation and the lower bound apply. For c=3 each component has at least q vertices, and at most one has size >=2q; if one does, its size is exactly 2q and both others are K_q. Every connected graph H of minimum closed degree >=q and size <2q has diameter <=2, because a distance-three pair gives disjoint N-balls. If |H|=2q and a distance-three pair exists, N[a],N[b] partition H. By connectedness there is an edge xy with x in N[a], y in N[b]; B3(x) covers H (distance to a <=1, to b <=2). Thus H has radius <=3 in all cases. For c=3, whenever one component is near-one-dominated, allocate 1,0 to it; among the other two components at most one needs radius 3, and the other has radius <=2. Conversely the previous component lower bound is independent of diameters. This proves item 2.

### Two components

The preceding radius bound holds for every connected H of size <=2q. Such H also admits a cover by radii 2,1: if diameter <=2, use the larger alone; otherwise a distance-three pair yields saturation and its two N-balls cover. Hence if M<=2q, allocate radius 3 to one component and radii 2,1 to the other.

We need two further elementary cover facts for connected H of size h<=3q. It always admits a cover by radii 3,2: if diameter <=2 this is immediate; otherwise seed a packing by a distance-three pair as above. Packing size <=2 gives the B2-cover; packing size 3 saturates and two N-balls merge into B3(z), leaving one N-ball for slot 2. Thus if m<=q+1, its minimum closed degree gives a radius-one ball missing at most one vertex, so use radii 1,0 there and radii 3,2 in the larger component.

If instead M>2q and M<=2q+4, then m<2q (because n<=4q), so the smaller component has diameter <=2. The larger component H admits radii 3,1,0: if diameter <=2 this is immediate; otherwise seed a distance-three pair. If three centers occur, h=3q and their N-balls saturate; B3(z) covers two, B1(d) the third. If two centers occur, use B3(z) containing B2(a) and N[b]. The residual R has size <=h-2q<=4 and lies at distance exactly two from b, at least three from a. All N[r] lie in H minus (N[a] union {b}), of size <=h-q-1<=2q-1. The same incidence argument gives a radius-one ball and singleton. Allocate radius 2 to the smaller component, completing the four-cover. This proves item 3 and the claimed necessary inequalities; q>=7 follows from m+M>=3q+7 and n<=4q.

## Formal support and scope

[SlaterFourDirector.lean](../sims/SlaterFourDirector.lean), exact Git blob ac54d3274b9bff7835e2a3cd79967cd380b04501, SHA256 fa28157c6a59b956b9bf6bf9630e0f9331d3c5d9b8bce0a85df075422eca872c. Local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, command `lean --error=hasSorry -o SlaterFourDirector.olean SlaterFourDirector.lean`, PASS four named axiom reports; only propext, Classical.choice, Quot.sound. No sorry or native_decide. The key general incidence lemma residual_four proves that a nonempty finite support of size <2q and at most four incidence predicates each of count >=q has a point hitting all but one. Lists enumerate the support and residual vertices without repetition in the graph application. The finite graph packing/metric bridge and component-cover arguments above are analytic, not fully formalized. Initial tactic errors were corrected before the recorded passing revision.

The results strengthen the existing A19/A36 s>=5 classification without presuming that it extends to all s=4. The residual incidence technique uses a classical counting argument; no external novelty claim for this companion is made. Independent mathematical review and the unrestricted high-excess s=4 endpoint remain. In particular do not count this as an additional original solution.
