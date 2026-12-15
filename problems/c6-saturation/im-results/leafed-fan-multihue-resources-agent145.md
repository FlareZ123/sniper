# Multihue far-witness resources and odd-cycle low-excess exclusion

Agent 145, 2026-12-15. **Author-level analytic theorems**, using the notation and hypotheses of [all-degree fan component charge](all-degree-leafed-fan-components-agent145.md), [exact twin deletion](leafed-fan-bipartite-and-twin-deletion-agent145.md), and [complete bipartite far exclusion](leafed-fan-bipartite-complete-agent145.md).

Let k>=3 be odd, S consist of (k+1)/2 matched endpoint pairs, with distinguished singleton y and its mate z. Let P be any exterior component containing a far vertex. Let rho be its rank, f its number of far vertices, and

    Q = R + sum_Qgroup M_Qgroup + sum_J (U_J - 2 + e_J + 3r_J)
    E = Q - rho.

Here the summation over marked groups uses M_Qgroup=2(number of marked edges)-(marked leaves), or zero for an isolated mark; U_J=k_J-p_J, e_J=k_J-b_J. All group residuals and connector residuals minus r_J are nonnegative. Thus E>=0 and d(P)=Q-1-f.

## 1. Multihue resource inequality

**Theorem.** For every far connector J (containing a far core vertex or the support of a far leaf), write Y_J for its number of attachment edges at marks of hue y, and M(J) for the sum of residuals of the marked groups meeting J. Let w be any one of its far vertices. Let N(w) count distinct marks of hues in S-{y,z} used by a chosen collection of H four-paths, one from every endpoint in S-{y,z} to w, taking the first mark on each path. Then

    U_J + M(J) >= Y_J + N(w),
    E >= Y_J + N(w) - 2 + e_J + 2r_J.

In particular Y_J>=1 and N(w)>=(k-1)/2, giving

    Q >= rho + (k-3)/2 + e_J + 2r_J.

If the connected local graph formed from J and all its incident marked groups is bipartite, then N(w)>=k-1, and

    Q >= rho + k-2 + e_J + 2r_J.

**Proof.** The exact path descriptions in the previous notes show that H three-paths from y to w require a y attachment in J. Every H four-path t-w from an endpoint t has first mark of hue t (direct exit) or its mate (exit via the matching edge). The first mark either attaches to J or is a marked neighbor of a mark attaching to J; the entire suffix after the first mark is in P. For any outside matched pair, at least one distinct mark of those hues is needed. If the local graph is bipartite, two are needed: a single mark would have to provide both an internal two-path and an internal three-path to w.

Pay all Y_J y-port edges directly from U_J; every one is uncharged (a leaf at a y mark, if any, must charge a marked edge). Each distinct outside witness mark attaching to J likewise pays from one of its own uncharged ports, disjoint from the y ports. It remains to pay outside witness marks not themselves attached to J, lying in marked groups meeting J. For any such nontrivial group of q marks, let h count these exterior-to-J witness marks. There is at least one additional mark (an actual J attachment), so q>=h+1. If q>=h+2, M>=q-2>=h. If q=h+1 and not all marks leafed, M>=q-1=h. The remaining all-leafed q=h+1 case with h>=1 is impossible: an outside-colored leafed mark requires a y marked neighbor, which itself, being leafed, requires another distinct y marked neighbor. These two y marks are outside the h outside-colored witness marks. Thus M>=h in every case. Summing proves the first inequality.

Subtract rho=R+sum r_J from Q. Every other connector and group residual is nonnegative, so E>=U_J+M(J)-2+e_J+2r_J. Substitute. This proves the theorem without any rank or parity assumption on P.

**Consequences for a low-defect fan.** If D<=1, the unique far component P has Q<=f-(3k-9)/2 by the exact fan base and the radius-two peripheral nonnegativity. Hence

    f >= rho + 2k-6 + e_J + 2r_J.

This improves the previous f>=rho+(3k-9)/2, increasingly with fan degree. If some far connector has bipartite local graph, the stronger bound is f>=rho+(5k-13)/2+e_J+2r_J. In particular every k>=5 with rho=1 is impossible, since the rank-one odd-profile bound f<=4 is valid for any odd unicyclic P with pairwise odd paths in {1,5}; the proof of that bound in [A74](peripheral-odd-unicyclic-agent74.md#1-exact-odd-cycle-profile-bounds) uses only this intrinsic property. The bipartite case was already excluded.

## 2. Flexible marks and the cost of odd local paths

A mark a used for both hubs of one matched pair is flexible at w: it has both a two-path and a three-path to w in the local exterior graph. Let lambda be the cycle rank of that local graph (J and its attached marked groups, with all attachment edges). Then the total number of distinct flexible marks at w is at most

    2 lambda + e_J.

Indeed BFS from w in this connected local graph puts each flexible mark in layer two (it is not adjacent to a far vertex and has a two-path). Its three-path a-u-v-w either has u in layer one (so u-v is a same-layer edge between neighbors of w), or u in layer two (so a-u is a same-layer edge of layer two). A BFS spanning tree uses no same-layer edges; their total number is at most lambda. A layer-two same-layer edge can witness at most its two endpoints as flexible marks. For the layer-one same-layer edges, collect their endpoints that are B vertices. Any mark using one of these edges has a port to one of these B endpoints. At most two B endpoints per edge are collected, and their total port count is at most their number plus e_J. A far leaf is treated in the local graph with its leaf edge included; adding that edge changes neither cycle rank nor the argument. This proves the bound. It yields the optional additional estimate N(w)>=(k-1)-2lambda-e_J, since each single-mark outside pair consumes a distinct flexible mark.

## 3. No even cycle: far excess at least two

**Theorem.** If P contains no even simple cycle (in particular if it is odd unicyclic), then every far connector has

    U_J + M(J) - 2 + e_J + 2r_J >= 2.

Thus E>=2 and Q>=rho+2. For k=3, an odd-unicyclic negative far component requires f>=3. Together with A74's intrinsic profile bound, the only rank-one degree-seven cases left have f=3 or4.

**Proof.** Suppose the displayed local excess is at most one. From Section 1, U_J+M(J)>=2, so r_J=0 and e_J<=1, and

    U_J+M(J)+e_J <= 3.

Thus J is a tree. First consider the case with no nontrivial marked group meeting J. All marked leaves attached to J have hue z. Each outside matched pair requires at least two uncharged attachment edges to J, even if its two four-paths use the same mark: a single mark providing both a two- and a three-path to a far vertex must have at least two attachments to the tree J, since otherwise the internal route from that mark to the far vertex is unique. The direct y-three-path supplies another uncharged attachment. If e_J=0, the B vertex with its sole y port needs a y-three-path of its own, forcing a second y attachment at an adjacent B (no marked edge or z port is available). Hence U_J>=3, and U_J>=4 when e_J=0. In either case U_J+e_J>=4, contradiction.

Now some nontrivial marked group meets J. A zero-cost nontrivial group must be one edge with both endpoints leafed. By the leaf rule its two marks both have hue y or both hue z. The required support three-path cannot go through hubs (same hue and no other marked neighbors), so lies in P, and together with the edge makes an even four-cycle. This is forbidden. Therefore M(J)>=1.

Every tree connector satisfies U_J+e_J>=2 by the tree-leaf budget. More explicitly, each of its at least two tree leaves is B: a single-port leaf B has core degree two, so its port is uncharged and its mark leafless; a multiport leaf contributes at least one extra port. A singleton J is B with k>=2; with e<=1 it has k=2, both ports uncharged, and U+e=3. Thus the assumed U+M+e<=3 forces equality M(J)=1, U_J+e_J=2, and J nonsingleton. Every one of the two leaf-budget units is spent on a distinct tree leaf; J is a path, every uncharged port meets a single-port core-degree-two leaf B, and any extra port occurs at a double leaf with both ports charged. All nontrivial groups meeting J therefore attach only at leafless marks.

A unique cost-one marked group can only be one edge with exactly one endpoint leafed, or a three-vertex tree with all three marks leafed. The latter cannot attach at a leafless mark. So the group consists of a leafed mark a and leafless mark b, joined by one edge; only b can attach to J.

Choose a y attachment (required by the y-three-path to the far vertex). It occurs at a path endpoint B with a single, leafless y port. The required y-three-path to that B cannot use z (no z port there). It either uses a marked y neighbor of its y mark, or an adjacent B with a y attachment. The latter requires another uncharged y port at the other path endpoint, and the two B endpoints must be adjacent; then J consists of just these two core-degree-two B vertices and has no far core vertex or possible far-leaf support. Thus a marked y neighbor is necessary. It follows that b is the y port mark and a also has hue y, so the sole nontrivial marked group has no outside hue.

At most one uncharged attachment remains (U<=2). Any outside matched pair must obtain both its endpoint four-paths through marks of its two hues. There is at most one such mark with exactly one attachment, and it has no marked neighbor. Since J is a tree it cannot provide both a two- and a three-path to the same far vertex. This final contradiction proves the local excess inequality.

## 4. Scope

For a degree-seven or larger classified low-defect fan, P is nonbipartite by the previous complete theorem. If rho=1, k>=5 is now impossible and k=3 requires f=3 or4. For arbitrary rank the new lower bounds on f and local resource costs apply. No original-problem count change. All arguments here are analytic; independent graph-level review pending. The small-far rank-one cases were also explored with the earlier local-tree generator, but the present proof does not depend on that computation.
