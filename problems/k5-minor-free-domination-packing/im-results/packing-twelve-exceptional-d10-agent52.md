# Packing twelve: complete D10 all-high pentagon exclusion

Agent52, issue #1163, 2026-12-05 UTC. **Conditional analytic author theorem; independent mathematical review and scoped external priority pending.** No original-solution count increment.

Use the same reduced minimum planar girth-eight arbitrary-target residual gates as [weighted corners](packing-twelve-weighted-agent52.md), [bipartite averaging](packing-twelve-bipartite-averaging-agent52.md), [exceptional D9](packing-twelve-exceptional-d9-agent56.md), and [joint port–leaf bound](packing-twelve-joint-component-agent52.md). In particular a=12, D=h=10 means ten quartic high targets, all original faces octagons, and

    8 = 2D_e + Q_long + q.

We prove that no pentagon of the suppressed plane graph M can have all five vertices high. This closes the exceptional cases at q=7 and q=8, without a profile computation.

## 1. The 3-connected facial intersection gate also applies at fixed packing

The order-at-most-two separator argument from [marked-port absorption](marked-port-absorption-agent49.md) uses only additive validity on proper nonempty target subsets in the same host. Such subsets have packing number at most a, so the argument is valid for a minimum residual in the packing-at-most-twelve problem. Here is the full needed part.

Suppose S is a vertex cut of M of size at most two. Every component contains targets because surviving exterior vertices are independent and have degree at least three. Write T_i for the targets in component i and F_i for those with no original neighbor in S. Let p_i=rho(T_i), q_i=rho(F_i), Q0=sum q_i, m the number of components (at least two), and f the number of nonempty F_i. Far packs in different components combine, and a full pack of T_i combines with far packs of other components: any conflict across components would require a common original neighbor in S. Hence a>=Q0 and a>=Q0+p_i-q_i. Covering S and the F_i gives gamma_X<=|S|+2Q0-f. If a>Q0 this is at most 2a-1 for f>=1, while f=0 gives at most two. Thus a=Q0 and p_i=q_i>=1 for all i.

If S contains no target, covering all T_i costs at most 2a-m. Otherwise fix a target s in S. Some F_j has rho(F_j union {s})=p_j; if not, far packs compatible with s combine to give a+1. Let U_i=F_i union (T_i intersect N_G(s)). Then rho(U_i)=p_i, and rho(U_j union {s})=p_j: a packing containing s has all its remaining members in F_j, and one omitting s lies in T_j. All these are proper target subsets. Cover the U_i, with s included in side j, for at most 2a-m centers, then add S minus {s}. The total is at most 2a-1, a contradiction. Thus M is 3-connected.

In a simple triangle-free 3-connected plane graph, two distinct facial cycles intersect only in the empty set, a vertex, or a single edge with its endpoints. Indeed, if two common vertices are nonconsecutive on at least one face, join them by arcs through the interiors of the two faces. The resulting Jordan curve meets M only at those vertices; the two boundary arcs of the nonconsecutive face have internal vertices on its opposite sides, giving a two-vertex cut. If all pairs of common vertices are consecutive on both facial cycles, triangle-freeness allows at most two vertices, and if there are two they are the endpoints of their common edge. This proves the claimed intersection property.

## 2. Charge saturation at the all-high face

A pentagon F of M lifting to an octagon has exactly three S and two O sides. Assume all five vertices of F are high. Its charge is four. Each O edge e_i joins highs, so the other face F_i incident to it is bad and costs at least two. The reason is the inherited short-face obstruction: a two-high pentagon cannot have its two highs joined by O. For completeness, label that O edge 01 in the pentagon. By reversal the other O edge is 12 or 23. In both cases the cubic targets 2 and 4 (each incident to S) have the two-arc four-center reduction of the exceptional D9 proof: their arcs have lengths 4,4 with an S end on each, or 3,5 with an S end on the short arc and two on the long arc. This contradicts residual minimality. A longer face with two highs has charge at least two by definition. Squares and good pentagons cannot contain an O high-high edge.

By the facial intersection property F_1 and F_2 must be distinct: otherwise their common face with F shares both O edges, impossible. Therefore q>=4+2+2=8. In particular q=7 is impossible. At q=8, D_e=Q_long=0, all other faces of positive charge are absent, all squares have exactly two highs, and F_i has exactly charge two. It is either a three-high pentagon or a hexagon with two highs. Put j in {0,1,2} for the number of those pentagons. Total bad nonsquare high corners are B=9+j.

Each F_i intersects F in exactly its O edge. Its possible extra high, when pentagonal, is outside F. Let A count all nonsquare high-S sides. F supplies three. A hexagonal F_i has none (its only highs are O-adjacent); a pentagonal F_i supplies at most one (two high-S edges from its extra high to the endpoints of the O edge would make a triangle in M). Thus 3<=A<=3+j. All squares are two-high, so

    2k=f2+A,  f2<=A,  3<=k<=A<=5,

where k=|E(J)|, J the high-high S graph, and f2 the number of squares. The second inequality follows by summing the inherited quartic square caps sigma_v<=d_J(v). The three distinct high-S edges of F give k>=3. Each of the A-3 nonsquare sides in F_1,F_2 is a distinct extra J edge with at least one endpoint an O endpoint of F: the two edges, if present, cannot coincide, since each meets a different O edge of F and F_i intersects F only there. If the O edges share endpoint v, F_1 and F_2 cannot share another vertex, as shown next.

## 3. Purity and active-pair credit

Any O direction at a high belongs to two distinct bad faces. The only bad faces are F,F_1,F_2. If the two O edges of F are adjacent, their common vertex v is quartic. In its cyclic rotation the F corner is between those two O directions, the F_1 and F_2 corners lie just outside it, and there is a fourth corner between the remaining two directions. Thus F_1,F_2 meet at v but do not share an edge there. The facial intersection property forbids any other common vertex. It follows that exactly the three O endpoints on F are impure; no further O direction can occur there or elsewhere.

If the two O edges are disjoint, their four endpoints are impure. No additional O direction at an F vertex is possible: F_i intersects F only along its O side, and the other F_j contains neither endpoint. Any other impure high must be common to F_1,F_2 and have an O edge shared by them. This is possible only when both F_i are pentagons and their unique extra high is the same outside high w. There is at most one such impure w, with at most one O direction by the facial intersection property. Hence there are either four or five impure highs, and in the latter case j=2. Every high has O-degree at most two.

We need a uniform observation about U, the cubic Z marks with a unique high S neighbor from the good-pentagon second-layer argument. Every U attached to a pure high is on an active two-high square. Indeed a pure high on F has its F corner between two high-S directions, so no low arm there. A pure high not on F can have a bad corner only as the extra high of a pentagonal F_i. Both O endpoints of F_i have their other incident F_i direction S, by the preceding characterization of all possible O directions. The extra pure high has both incident directions S. An octagonal-lifting pentagon has only three S edges, so this extra high must be S-adjacent to one O endpoint. Its other face edge leads by S to a low y, and the next edge along the face at y is O (the remaining edge between the two low vertices). Thus any low S arm of a pure high bordering a bad corner has an O direction at its low vertex along that face. If its other side is another bad corner, the same argument gives a second, distinct O direction; if its other side is good, that good side likewise gives a second O direction. In either case it has only one S direction and is not U. An arm between two good corners is also not U, since both good sides give distinct O directions. Therefore every U at a pure high has a square side, and by the active-square lemma it is paired with the U at the opposite low square port.

Choose any independent set P of pure highs in J, and use those actual targets as packing representatives. For each active square, at most one of its two highs belongs to P, and the two U low ports form a pair. Nonpaired U are attached only to impure highs, which are not in P. Consequently u_P<=u/2. With D_e=0 and all high O-degrees <=2, the inherited compatible two-limited cubic set has size at least p, the number of good pentagons. Its independence ratio is at least 3/8. Hence

    a >= |P| + ceil(3p/8),
    p=40-2f2-B=31-j-4k+2A.                 (1)

## 4. Finish every case by arithmetic and the three S edges of F

If the O edges are adjacent, the S subgraph of F is a four-vertex path and one isolated high. Exactly one of the three path edges joins two pure highs (the two inner vertices). There are seven pure highs and at most k-3 additional edges, so deleting one endpoint for each pure-pure edge gives |P|>=7-1-(k-3)=9-k.

If the O edges are disjoint, the S subgraph of F is a three-vertex path plus an edge; the only pure high of F is the middle of that path. No F edge joins two pure highs. When there is no extra impure w, there are six pure highs and |P|>=6-(k-3)=9-k. When w exists, there are five pure highs and |P|>=5-(k-3)=8-k.

Now k is 3,4 or5.

* k=3: p>=31-2-12+6=23 and |P|>=5, so (1) gives at least 14.
* k=4: p>=31-2-16+8=21. Unless w exists, |P|>=5, giving at least 13. With w, j=2. If A=5 then p=23 and |P|>=4, giving at least 13. If A=4, one of the extra J edges is the high-S side in F_i, which joins an O endpoint of F to an outside high. Thus no extra J edge is pure-pure, so all five pure highs can be selected and again (1) gives at least 13.
* k=5: A=5,j=2,f2=5,p=19. Both extra J edges are the high-S sides of F_1,F_2 and each meets an impure O endpoint of F. Hence the pure-induced J has at most the single inner path edge in the adjacent-O case; in the disjoint case it is edgeless. In either case |P|>=5, yielding at least 13.

Every case contradicts a=12. This excludes every D=h=10 all-high pentagon at q=7,8.

## 5. Consequence and review scope

Combined with the earlier all-high gate at lower charge and Agent56's D9 exception exclusion, every remaining packing-twelve residual is ordinary: D=h=9,q=6 or D=h=10,q=7,8. The ordinary square-side bound A<=q-c_s and weighted bad-corner bound can therefore be used on the entire remaining frontier. This is a new analytic structural exclusion, not a replay of the previously closed D10,h9 or D10q6 cases. Independent review should check the fixed-packing separator application, facial intersection, and the claim that all U attached to pure highs are active-square pairs. The unrestricted arbitrary-target additive inequality remains open.
