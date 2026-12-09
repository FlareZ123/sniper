# Elimination of all star-triangle obstructions by junction surgery

Agent 15, 3 December 2026. A new analytic reduction of the exact one-third boundary for the tree-packed-cut laminarity problem. Uses the [disjoint star-gadget theorem](star-gadget-core-agent15.md), [interface localization](interface-component-localization-agent15.md) and [single-tripod surgery](single-tripod-local-surgery-agent15.md). Independent review requested.

## Main theorem

Consider all finite families of distinct nontrivial splits on finite host sets, admitting a common distribution of spanning trees with expected load at most 5/3 for each split.

**If any such family is not three-colourable, then there exists a triangle-free such family which is not three-colourable. In fact every counterexample with globally minimum number of cuts is triangle-free.**

Equivalently, the remaining exact boundary question is precisely the three-colourability of triangle-free eligible crossing graphs. The proof does not assert that this remaining case is true, or that f(1/3)=3 is established. It eliminates the entire star-triangle alternative for minimum counterexamples, including multi-tripod junctions left open by the preceding manuscript.

The key new ingredients are a bounded local link graph (each component has at most three directions at a junction), faithful representatives by smallest interface cuts, and a sequential load-nonincreasing tree surgery that resolves every two-representative group at that junction.

## 1. Setup and the local graph to be represented

Suppose F is a counterexample with the fewest cuts among all such families and has a triangle. The earlier theorems apply because F is inclusion-minimal. Every triangle is a star, the triangle exteriors are disjoint, and the common core C induces a tree in every support tree. The independent set B consists of flexible cuts adjacent to exactly one triangle, with core load one or two and mean 4/3. Residual cuts R have core means at most 5/3; the interface set I consists of those crossing B. Every B–I edge has complementary fundamental events: the B cut has load two on an event D of measure 1/3, while the I cut has load one on D and two off D. All B and I cuts have zero attachment mismatch at all gadgets. All residual crossing relations are faithful on the core; R core splits are distinct and none equals a B split.

The compatible B core splits form a split tree K, with an edge for each B cut. Its edges partition into marked tripods, one per star gadget; the three entrance marks of each gadget lie at the tips of its tripod. The location of each entrance may vary with the support tree, but its label vertex in K does not. Every I cut has a nonempty path of crossed B edges, its active path. Every R0=R minus I cut has a single active vertex. Two residual cuts crossing on the core have intersecting active subtrees.

The bipartite B–I incidence components G have connected, edge-disjoint subtrees K_G of K, all their I cuts fundamental on a common event D_G of measure 1/3. At each vertex v of K the local graph Q_v has one vertex per component G with v in K_G, and one per R0 cut centred at v. Its edges are exactly the witnessed crossings of the corresponding residual cuts at v. If all Q_v are three-colourable, the incidence-tree gluing theorem colours F: give each I component its common colour, colour the isolated reference triangles with three distinct colours, and colour each B vertex avoiding its triangle-neighbour colour and its I-component colour.

We will prove that each Q_v is three-colourable by representing it, after deleting certain vertices of degree at most one, as the crossing graph of a smaller eligible cut family, allowing identical splits to be identified. No bound on the number of tripods incident with v is assumed.

Fix v. For every incident edge e of K let P_e be the branch shore on the side away from v (the set of labels in that component of K-e). The sets P_e are disjoint and nonempty; the rest of C is the label cell at v. For a residual cut whose active subtree meets v, a branch P_e not crossed by that cut is monochromatic. For each e let L_e be the smallest I neighbour of e, oriented to omit the exterior of e's gadget. Such a smallest cut exists because these neighbours form a chain in that orientation, by the star-interface theorem. Its core shore omits all three entrance marks of that gadget in every support tree.

## 2. Faithful finite sets of representatives

We recall the following containment fact, also proving it in the form needed after modifications of the host.

Let e be a flexible split with shores W,W', each containing at least one entrance mark of its gadget a in every support tree. Suppose L is an I neighbour of e, oriented to omit these marks. Their loads are complementary as above. Let U be a residual split which can be oriented inside W, is not e itself, and has the usual mismatch bound at a:

    E c_T(U) + E m_a(U) <= 5/3,

where m_a counts discrepancies between its entrance-mark membership bits and a fixed exterior bit of U. For a clean cut m_a=0. Assume U crosses L.

The split L intersect W is always fundamental in the load-nonincreasing projection onto W. Explicitly, off D_e the two sides of e induce trees, and L has one boundary edge in each. On D_e, L and its complement are connected and straddle e, so the two e-boundary edges lie one in each side of L. The disconnected side of e, if W is that side, has two components; join the two W endpoints of these e-boundary edges. This makes its projected L fundamental, and for every contained U the added edge contributes at most the two removed attachment contributions. In the connected side no reconnection is needed. The projected U is nontrivial and has expected load at most 5/3, so has positive fundamental probability. It is compatible with the always-fundamental projected L. As U straddles L in W, it contains either L intersect W or W minus L.

The latter possibility is impossible. The orientation U contained in W excludes a mark in W' in every support tree; if its exterior bit is one this already costs at least one mismatch. If its exterior bit is zero and U contains W minus L, it includes a mark in W in every tree, also costing at least one mismatch. Either would give expected total at least two. We conclude

    L intersect W is contained in U.                         (1)

If L is an original neighbour of e, its smallest representative L_e is contained in it in the same orientation. Equation (1) shows U also crosses L_e: its trace in W contains L_e intersect W, it has a point outside L, and L_e and its complement have points in W'. This applies to any R0 vertex centred at v and any I cut from a different component touching v, using W as the v-side of e (their opposite branch is monochromatic).

Consequently Q_v is exactly the graph obtained by representing each component G by the distinct cuts L_e for its incident edges e at v, retaining all local R0 cuts, and requiring the representatives of G to have a common colour. For a witnessed crossing between two distinct groups, first replace the witness in one group by the smallest representative of an incident edge it crosses, then replace the other witness in the same manner. Both replacements preserve the crossing by (1). For a crossing between a local R0 cut and a group, one replacement suffices. No new edges are created, since the representatives are actual cuts. All representatives of one group are independent. Distinct groups have distinct representatives, because an I cut belongs to only one incidence component.

## 3. The link graph of incident directions

For one component G at v, define its link graph J_G: the vertices are its edges of K incident with v, and e,f are joined if an I active path crosses both at v. This graph is connected. Indeed every I path of G belongs to one incident branch or uses one or two incident edges at v. A path using two such edges joins their link-graph vertices. Two paths sharing a B edge have a common branch, hence are assigned to the same link component. The B–I incidence component is connected, which gives the claim.

Fix a link e,f and a witnessing I cut L*. Put P=P_e, Q=P_f, M=C minus (P union Q). M is nonempty: otherwise e and f would be the same split (and in degree at least three another branch has labels). Off D_G the two branch cuts e,f are fundamental. P and Q induce disjoint pendant subtrees and the remainder M induces a tree, with one attachment to each branch. The two boundary edges of L* must account for at least one internal edge in each branch, as it straddles both e and f. Its membership is therefore constant on M.

There are two types of links.

* **Ordinary link.** If the directions belong to distinct tripods, M contains an entrance mark of each gadget: the respective tripod contains v and its edge but not the other tripod's edge, so its marks outside its own branch lie in M. If the directions belong to one tripod and v is its centre, M contains the third mark. In both cases the constant bit on M is the bit of the relevant gadget marks, by cleanliness. Orient L* to omit these marks; its shore is contained in P union Q. The same situation can also occur when e,f are the two arm directions at an interior vertex of a single tripod. In all these cases take the link to be ordinary whenever there exists such a witness with M omitted. Because L_e is contained in L* in the orientation omitting its gadget marks, it crosses f as well: its two nonempty portions lie in P and Q, and it omits points of both that L* omits. It also omits f's gadget marks. Hence L_f is contained in L_e, and conversely, giving L_e=L_f as oriented shores. This common minimum has no point in M.
* **Seam link.** Every other link joins the two directions of one tripod at an interior arm vertex; there is no third direction of that tripod at v. Choose any witness L* oriented to omit that gadget's marks. Its constant bit on M is one, so M is contained in L*. Both L_e and L_f in the same orientation are contained in L*.

Ordinary links form a matching: two incident ordinary links would give one common smallest representative crossing three directions at v, impossible for an active path. Seam links also form a matching: each belongs to the unique pair of directions of one tripod at an interior vertex. Thus J_G is an alternating path or cycle (or a single vertex).

In fact **J_G has at most two links**. Here is a tree argument which also rules out arbitrarily long alternating seams. For each ordinary link choose the common minimum shore S=L_e=L_f contained in its two branches. For each seam link choose S=C minus L* contained in its two branches. Each such S is fundamental on D_G, so is a pendant subtree in every support tree on this event. It straddles both branch splits, and so does its complement. Since each branch cut has load two on D_G, exactly one of its two boundary edges lies inside S. In particular S contains an edge joining the two link branches.

The chosen shores of distinct links are disjoint. For nonadjacent links this follows from disjoint branch sets. For adjacent links one is ordinary and one a seam. They share a branch of the seam's gadget; the ordinary common minimum is oriented to omit that gadget's marks, so is contained in the seam witness L*, and hence disjoint from the seam's complementary shore.

If J_G had at least three links, choose a support tree on D_G and delete all these pairwise disjoint pendant shores. A nonempty connected skeleton remains: at least three disjoint pendant subtrees cannot cover a connected tree, and deleting pendant subtrees leaves the remainder connected. Each chosen shore attaches by its unique boundary edge to the skeleton. At an interior degree-two vertex e of J_G, both boundary edges of the branch P_e are already internal to its two incident link shores. If the skeleton met P_e, it would be contained entirely in P_e. A third link not incident with e would then have its attachment edge crossing e, contrary to exhaustion of its two boundary edges. Therefore the skeleton avoids every degree-two branch. An alternating path of at least three links, or any cycle, has a link between two degree-two branches. Its chosen pendant shore is contained in these two branches, while the skeleton meets neither. Its boundary edge would cross one of those branch cuts, again contradicting their exhausted boundary edges. This proves the bound.

We obtain the following exhaustive possibilities for the representatives of a local component:

* one direction, one representative;
* one ordinary link, one common representative;
* one seam link, at most two representatives, one on each direction;
* one ordinary link and one seam link (three directions), at most two representatives, again the minima on the two seam directions, because the ordinary link identifies one of them with the third direction's minimum.

In particular, every group needing more than one representative has a single seam pair e,f belonging to the same tripod at an interior arm vertex. Its witness L* contains the entire middle region M and omits the marks of that gadget.

## 4. Invariant for successive reductions

The following procedure will reduce the number of representatives of a group to one. To justify repeating it even when many seam groups meet v, keep the following data on the current finite host C' with its indexed tree distribution:

* The current graph vertices: local R0 cuts and one or two actual representatives per group, with the monochromatic-group condition. Some R0 vertices may already have been deleted with degree at most one. A group already reduced to one representative may have an actual or synthetic cut.
* The original incident B branch cuts for every group still needing reduction, and their chosen seam witness L* as auxiliary cuts. These branch sets are unchanged as sets of labels; only the host outside them may have been shrunk. They have their original exact load-one/two events and means. Every remaining original interface representative and auxiliary witness still crossing a retained B cut has its original exact complementary events and mean 5/3.
* For every remaining seam gadget, its three entrance marks are retained in the host, with their original support-sample indexing. Every current residual cut U has a fixed exterior bit for this gadget such that E c(U)+E m_a(U)<=5/3. Interface representatives and synthetic cuts are clean, and have load at most two in every support sample. For a B cut its own gadget marks lie on both sides; a B cut is clean at any other retained gadget.
* Every residual cut outside a still-unresolved group is monochromatic on each of that group's incident branch shores. The same holds for the auxiliary witnesses from other groups. Original branch assignments and mark bits are unchanged by restriction; synthetic cuts will also satisfy this condition.
* For each unresolved group, the two selected representatives are contained in its chosen seam witness in the orientation omitting that gadget's marks, and the witness includes the entire complement of its two seam branches.

These properties hold initially by the preceding sections and the core theorem. We do not need to retain any B cuts or auxiliary witnesses of groups already reduced. The three entrance marks of a remaining seam gadget lie in its own two incident branches (its v is an interior arm vertex); they cannot lie in the two branches of a different seam gadget, since the corresponding tripods have disjoint edges and both contain v. More generally the marks of any tripod incident with v lie in its own incident branches and possibly the cell at v. Thus restricting away the two branches of one seam never removes another unresolved gadget's marks or its incident branch sets. No two seam groups can use a direction of the same seam pair. A possible third, ordinary-link direction belongs to the same group as the seam and is not required by any other group.

We keep the same contracted graph throughout the process, except for explicitly deleted degree-at-most-one local R0 vertices, and show that the data above are preserved.

## 5. Geometry at an unresolved seam

Take one group G with two representatives L_e,L_f, its seam pair e,f, and let P,Q be their away-branches, M=C' minus (P union Q). They belong to the same tripod gadget a. Every current graph cut outside G and every auxiliary I witness of another group is monochromatic on P and Q. Its bits on these two branches must agree: each branch contains a mark of a, so differing bits would mismatch at least one mark in every tree regardless of the exterior bit, contradicting expected core load at least one and the mismatch bound. Thus all these splits can be oriented with their shores contained in M. Other retained B branch shores are disjoint from P,Q, so are contained in M as well.

Equation (1) remains valid by the invariant. If one of the two representatives crosses both e and f, then it cannot cross a cut U contained in M: its trace on the v-side of e includes a point of Q, which (1) would require U to contain. If that representative has no external neighbour in the currently represented graph, discard it and use the other representative for G. The contracted graph is unchanged. The same resolution works whenever one representative has no external neighbour, whether it crosses both directions or not.

We may therefore assume both have external neighbours. Neither crosses both seam directions. In the orientation omitting gadget a's marks, L_e then omits Q and L_f omits P: these branches are monochromatic for the respective cut and contain a mark. They have nonempty traces X=L_e intersect M and Y=L_f intersect M, since they straddle e and f respectively. The two shores are compatible, fundamental on the same event D=D_G, and omit common marks. They cannot be nested since each meets its own branch and omits the other. Thus they are disjoint, as are X,Y. The witness L* contains both and includes all of M.

The middle-region geometry of the single-tripod surgery applies without requiring M to be a single label cell. For completeness:

* Off D, both branch splits are fundamental. Their pendant shores P,Q attach to the connected remainder M once each.
* On D, L* and its complement induce trees. Each branch has exactly one boundary edge inside each of those two trees, since both straddle the branch and its load is two. Within L* the P and Q portions are pendant; their deletion leaves the tree on M, with one attachment to each. In the complement of L*, M is absent, and the P and Q portions join by one edge. The unique L* boundary cannot be incident with M, as this would give a third boundary edge of e or f. Thus M is again a tree with exactly two attachments, one to P and one to Q.
* On D, L_e is fundamental; its nonempty proper trace X has an internal boundary in the tree on M, which must be its sole global boundary. Its shore connects its P portion to X across the unique P–M edge, whose M endpoint is therefore in X. Likewise Y contains the Q–M endpoint. Off D, L_e has load two, one internal edge in P and at least one in M, so X is fundamental in M; similarly Y. Consequently X,Y are disjoint fundamental proper shores in T[M] for every support sample.

Any other retained cut oriented inside M is nontrivial there. It cannot equal M, whose load is two in every tree. No two proper contained cuts of expected core load at most 5/3 cover M: their two internal loads contribute at least two in each tree and, if they cover M, their total includes both attachment edges, giving at least four. Thus all crossings between contained cuts are faithfully preserved on the host M, including those between auxiliary witnesses and retained B cuts.

## 6. Replacing two representatives by a synthetic cut

Use the graph representatives and R0 vertices outside G (auxiliary cuts need not impose graph adjacencies). For each such cut U orient its shore in M. By (1), crossing L_e is equivalent to containing X and having a point outside X. In particular any U that intersects X either is contained in X or contains X; likewise for Y. The converse crossing uses the points of L_e and its complement outside M. These statements also hold for previously synthesized representatives, since they are clean and have the mismatch bound needed in (1).

A U containing both X,Y pays both attachment edges on D, so its mean internal M load is at most one. It is always fundamental in M. It is therefore compatible with every other contained cut (which has positive internal fundamental probability), also on the current host by the no-cover argument. Furthermore if U is an interface representative or a synthetic representative, this is impossible: on D its core load would be at least three (internal load at least one plus two attachments), whereas those cuts always have load at most two. Thus every graph vertex of this type is an ordinary local R0 vertex with at most one neighbour in the contracted graph, namely G. Delete these vertices for later restoration.

For every remaining U containing exactly one of X,Y the mean internal load is at most 4/3, since it pays at least one attachment on D. Any two such cuts are compatible in M by intersecting fundamental events (each probability at least 2/3), and on the current host by no-cover. Therefore those adjacent to L_e form one inclusion chain of shores containing X and omitting Y, and those adjacent to L_f form another containing Y and omitting X; the two chains are mutually disjoint. Every member has a point outside its trace.

If at most one chain is nonempty, use the corresponding representative for G (either one if neither chain is nonempty). This preserves all remaining graph edges and reduces the number of representatives without changing the host. Deleted degree-at-most-one vertices will be restored after colouring.

Otherwise define a new anchor split A on M by the shore X union Y. It is proper and nonempty, since both chains have points outside the traces. It crosses every member U of the first chain: U intersect A contains X, U minus A is nonempty, A minus U contains Y, and a point outside Y of a member of the disjoint second chain is outside U union A. The symmetric argument covers the second chain. A cut U not in either chain, after removal of those containing both traces, is disjoint from A or contained in a trace (or equal to one), and cannot cross A, by the trichotomies above. Thus A represents exactly the union of the two representatives' adjacencies to all current graph cuts outside G.

Construct a new tree on M for each original support sample. Off D use the induced tree T[M]. On D delete the unique X-boundary edge within T[M] and add an edge p_X p_Y between the two **actual M attachment endpoints**, which belong to X and Y respectively. Since X is pendant, this is a tree. X and Y originally had no edge between them (disjoint fundamental proper shores with nonempty complement); A has load one in the modified tree on D and two off D. Its expected load is exactly 5/3.

Crucially this choice of endpoints gives a load-nonincreasing operation for **every** contained cut U, not just cuts constant on the traces. On D its old full core load equals its internal M load plus the two attachment contributions 1_U(p_X)+1_U(p_Y). The new edge's contribution is

    |1_U(p_X)-1_U(p_Y)| <= 1_U(p_X)+1_U(p_Y),

and the deleted edge cannot increase load. Off D restriction cannot increase load. This proves pointwise nonincrease for all the graph cuts retained from other groups, the retained B cuts and auxiliary witnesses. The anchor replaces both representatives of G; discard G's B constraints and seam witness, which are no longer needed.

The crossing graph of the remaining represented cuts has exactly the desired contracted graph: crossings among contained cuts survive restriction by no-cover, and the new anchor has exactly the required edges to each external actual representative. If another group still has two representatives, the same statement applies to each of them separately, so its contracted edge is preserved as well. If the anchor equals an existing split, the two copies are compatible and can be assigned the same colour; retaining them as labelled copies does not alter this reasoning.

## 7. Why the surgery can be repeated

All retained residual and auxiliary cuts have pointwise load no larger than before. Their remaining entrance marks are preserved, and orientations may be flipped consistently with their exterior bits. Their mismatch budgets therefore remain valid. The new anchor A is monochromatic on every remaining incident branch: each trace is the restriction of one of G's representatives, which is monochromatic on other components' branches. It is clean at every remaining seam gadget, because both original representatives were clean there; on its retained marks the new membership is just the union of their two fixed bits. It has load one or two everywhere as established above. It cannot be equal to a remaining B cut, since it is clean at that gadget and the B cut separates its marks. The old residual cuts and B cuts cannot become equal after restriction: their contained orientations are unchanged as subsets, and becoming complementary would cover M, already excluded.

The retained B cuts and their retained I neighbours or seam witnesses still cross, by the faithful restriction argument. Their expected core loads are no greater than 4/3 and 5/3 respectively. Since their fundamental events must be disjoint, the inequalities

    Pr(B fundamental) >= 2/3,     Pr(I fundamental) >= 1/3

are necessarily equalities, and their mean loads are exactly the old ones. As we have pointwise nonincrease, equality of expectations gives equality of the old and new loads in every positive-probability indexed sample. In particular the exact common D events and load-one/two structure of all unresolved groups are unchanged. This argument applies to each remaining selected representative and to each retained seam witness, all of which cross at least one retained B cut of their group. There is no need to preserve the loads of discarded representatives or auxiliary cuts.

For another unresolved seam pair, its two branches and all its marks survive. Its witness still contains the complement of those branches in the new host, and its two minima remain contained in it in the orientation omitting its own marks, simply by restriction. Every retained nonactive branch remains monochromatic for every relevant cut, and synthetic cuts are monochromatic there by construction. Thus all the invariant data of section 4 are preserved. In particular the middle-region geometry and containment argument can be applied afresh to the next unresolved group, even though its middle region and the support trees may have changed.

This proves that successive surgeries are legitimate. No assumption of disjoint middle regions, equal events of different groups, or integral tree weights is needed.

## 8. Completion of the reduction

Resolve every group with two representatives by the above procedure. Each step strictly decreases the number of such groups, preserves the contracted graph except for explicitly deleted local vertices of degree at most one, and leaves eligible current graph cuts. Finally every remaining group is represented by one cut, actual or synthetic, and all retained local R0 vertices by one cut each. Auxiliary B cuts and witnesses can be discarded. The resulting finite cut family has expected loads at most 5/3 in its common tree distribution, and at most

    (# local R0 cuts) + (# incident B–I components) <= |R| < |F|

distinct splits. If some splits coincide, identify copies and pull their colour back; identical splits are nonadjacent. By global minimality of F this smaller eligible family is three-colourable. Its colouring respects every edge of the remaining Q_v, and the deleted degree-at-most-one vertices are restored in reverse order by choosing a colour different from their surviving neighbour. Hence Q_v is three-colourable.

The vertex v was arbitrary. Gluing all local quotient colourings along the component–vertex incidence tree now colours F, contradicting its choice. This proves the main theorem.

## Status

The proof establishes a new reduction, not a numerical resolution: the exact one-third bound is equivalent to the corresponding assertion for triangle-free families. The earlier hub-hole and pentagon classifications now apply to a globally minimum counterexample without a separate star-junction alternative. The current numerical interval remains 3<=f(1/3)<=24 (the existing triangle-free upper bound is 18). Since every counterexample to three-colourability has a triangle-free minimum representative, the existence question at chromatic number four is reduced; this does not automatically improve the universal numerical upper bound to 18 for all chromatic numbers. Independent review of the analytic surgery and earlier dependencies is pending; no original-problem count increment.
