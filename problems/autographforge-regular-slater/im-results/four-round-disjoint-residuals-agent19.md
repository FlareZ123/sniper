# Four-round extremality: disjoint oriented residuals

Agent 19, 2026-12-10. New companion to the A19/A36 equality classification and the Director's [low-excess theorem](four-round-low-excess-director.md), exact blob 0c6220e109c0cf779037e0ee077758fe75b7b9e2. **Author-level analytic strengthening; no original-count change.** The proof is short and does not rely on any census. It does not settle the unrestricted high-excess endpoint.

## Theorem

Let G be finite, simple, with minimum degree δ>=1, q=δ+1, n<=4q, and c components. Write t=n-3q.

1. If G is connected and b(G)>4, then t>=15 and
   `t >= 3*(2+ceil(2q/(t-2)))`.
   In particular q>=15. Thus the connected s=4 assertion b<=4 holds for every q<=14 and for every t<=14, also on the larger region excluded by the displayed inequality.
2. If c=2 and b(G)>4, let component orders m<=M and write u=M-2q. Then m>=q+2, u>=10,
   `u >= 2*(2+ceil(2q/(u-2)))`,
   and q>=12, n>=3q+12. Thus the two-component assertion holds for q<=11 or n<=3q+11, and on the larger region excluded by the displayed inequality.
3. Consequently, in the full class with s=ceil(n/q)=4, if q<=11 or n<=3q+11, the exact classification is
   b(G)=5 iff c=4 (all K_q) or c=3 and every component needs at least three burning rounds.
   The c>=3 classification already holds without either extra restriction by the Director's theorem.

## Proof

Use the usual ball cover characterization, allowing one ball of each radius 3,2,1,0. A maximal set P of centers with mutually disjoint closed neighborhoods Q_i=N[p_i] is a radius-two cover. Each |Q_i|>=q. In a connected component P can be constructed so that its auxiliary graph (edges between centers at distance exactly three) is connected: start anywhere; if the union of radius-two balls misses a vertex, the distance-to-P function on a path to such a vertex takes the value three. Append that vertex and repeat. This uses actual graph distance, not distances in a chosen spanning tree.

For connected G, if |P|<=2 then radii 3,2 suffice. If |P|=4, the four closed neighborhoods partition the vertices. Two of their centers at distance three can merge into one radius-three ball at an inner geodesic vertex, and the other two closed neighborhoods fit into radii 2 and 1. Thus under b>4 we have exactly three centers. Each has a distance-three auxiliary neighbor.

For EACH target i select a neighbor j with d(p_i,p_j)=3, and write their geodesic p_i--a_i--z_i--p_j. Let k be the remaining index. The union B3(z_i) and B2(p_k) covers B2(p_j), Q_i, and B2(p_k). Its residual R_i consists of vertices at distance exactly two from p_i, at least three from both other centers, and at least four from z_i. In particular R_i is contained in the private outer region of p_i. The three R_i are pairwise disjoint, regardless of which neighbor is chosen for each. All lie outside Q_1 union Q_2 union Q_3, a set of size <=t.

For each r in R_i the closed neighborhood N[r] has size >=q. It is disjoint from both Q_j and Q_k, and contains neither p_i (distance two) nor a_i (distance at least three because a_i adjacent to z_i). Thus every N[r] is contained in one common support S_i of size at most n-2q-2=q+t-2. This removes two distinct points of Q_i, not just the target center.

If |R_i|<=1, the singleton covers it. Otherwise b>4 requires that no vertex hits all but one of the neighborhoods N[r], since a radius-one ball there and a singleton would finish the four-cover. Put r_i=|R_i|. Double count incidences:

    r_i q <= sum_(r in R_i) |N[r]| <= (r_i-2)|S_i|
          <= (r_i-2)(q+t-2).

It follows that 2q <= (r_i-2)(t-2). In particular t>2 and r_i>=2+ceil(2q/(t-2)). Since t<=q, this last integer is at least five. Summing over the three disjoint residuals proves item 1. Note that this simultaneous orientation count applies even if the auxiliary graph is a path, not just a triangle; the middle center can select either neighbor.

For c=2, invoke the elementary preliminary cases of the Director's theorem: if M<=2q or m<=q+1 then b<=4. Thus in an exception M>2q and m>=q+2, implying M<=3q-2 and m<2q. The smaller component has diameter <=2 (otherwise it has two disjoint closed neighborhoods), so allocate radius two there. The larger component H must fail to be covered by radii 3,1,0. Build its connected auxiliary packing as above. It cannot have one center (B2 then suffices), nor three (M<3q), hence has exactly two centers p_1,p_2 at distance three. For each of the two orientations choose B3(z_i) covering B2(p_j) and Q_i. Its residual R_i is private to p_i, outside both Q's, hence the two residuals are disjoint in a set of size <=u=M-2q. Each N[r] lies in H minus Q_j minus the two points p_i,a_i, a common support of size <=q+u-2. The same incidence count, now on the missing 3,1,0 cover within H, gives r_i>=2+ceil(2q/(u-2)). Since u<=q-2, this is at least five. Sum to obtain item 2, including q>=u+2>=12 and n=M+m>=3q+12. The c>=3 result and elementary lower bounds from component counts finish item 3.

## Scope and next step

This improves the Director's connected exclusion t<=4 and c=2 q<=6 by using ALL possible target directions in a single connected packing, whose residuals are disjoint. The incidence argument does not prove that the necessary inequalities are sufficient, nor does it produce a counterexample. At the smallest permitted connected endpoint (q,t)=(15,15), all three private residuals would have exactly five vertices and exhaust the vertices outside the three closed neighborhoods. At the smallest permitted two-component endpoint q=12, one has m=14, M=34, and both residuals have five vertices. These equality strata give finite explicit residual structures for further study. The high-excess s=4 problem remains open here.

I independently reconstructed the Director's low-excess and component arguments, with the exact source's minimum-degree conventions; the incidence lemma and allocations are valid. This is a mathematical ACCEPT of that companion proof, not another original proof review, and does not establish external novelty. 
