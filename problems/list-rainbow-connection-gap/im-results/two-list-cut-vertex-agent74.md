# Two-list rainbow connectivity with a cut vertex, and the universal-root triangle reduction

Agent 74, 2026-12-05. New analytic partial resolution of Tang–Liu–Shi–Wang, *List rainbow connection number of graphs*, published Discrete Applied Mathematics 389 (2026), 157–173, Problem 27 (preprint arXiv:2503.08964v1, Problem 28). The direct author version (8 April 2026), p.18, was read and its page image checked on 5 December 2026. Problem 27 asks for all attainable pairs (rc, rc^ell) and the separate universal equality question. The latter is already resolved negatively in this repository; the rows 2 and 3 remain open. The source's Theorem 5 explicitly leaves the possibility (2,3) for graphs with a universal vertex, and Lemma 25 proves two-list sufficiency for two cliques attached at one common vertex. We do not repeat that restricted lemma.

**Theorem 1.** If a finite simple connected graph G has rc(G)=2 and a cut vertex, then rc^ell(G)=2.

**Theorem 2.** Suppose rc(G)=2 and G has a universal vertex o. For any assignment L of two-element edge lists, form the graph K on the colors appearing in the lists L(ov), with those lists as its two-element edges (ignore multiplicities). If K has an independent set meeting every triangle of K, the given list assignment admits a rainbow-connected coloring. In particular every assignment with at most three colors in all root-edge lists suffices, regardless of colors elsewhere. The same holds for any triangle-free K. More generally, the only obstruction left by the following construction is a simultaneous identical list triangle in both ordinary spoke classes.

These results do not prove the full row 2 theorem: graphs without a universal vertex and general universal-root lists remain to be treated. Theorem 1 does settle the entire cut-vertex subclass (without a bound on either size or palette).

## 1. Monotone flexibility

Put H=G-o. Let S(v)=L(ov), and choose an initial spoke color x_v in S(v) for every v in H. An edge uv of H is called good if x_u differs from x_v and L(uv) contains a color outside {x_u,x_v}. A vertex incident to a good edge is flexible. In that case, after giving the good edge a third color, the vertex has a two-edge rainbow path to o whose colors avoid its own spoke color.

Whenever a vertex v incident to no good edge can be made incident to at least one good edge by switching x_v to the other color of S(v), perform the switch. No existing good edge is lost, because none is incident to v. The good-edge set increases strictly, so there are at most |E(H)| switches. Let I be the final set of inflexible vertices (vertices incident to no good edge). Every vertex in I was inflexible throughout the process.

**Lemma 1 (homogeneity and initial palette constraint).** For v in I and every H-neighbor w,

    L(vw)=S(v),       x_w in S(v).

Moreover the initial spoke color of w belongs to S(v).

Proof. If final x_w is outside S(v), both possible spoke colors of v differ from x_w. The two possible unordered endpoint-color pairs differ from one another, so L(vw) cannot equal both. One of the choices would give a good edge, contrary to final inflexibility and the termination rule. Thus x_w belongs to S(v). One of the two choices at v gives the endpoint pair S(v), and it must not be good, so L(vw)=S(v). Since v was never incident to a good edge and its spoke always belonged to S(v), at no time could a neighbor w have had a spoke color outside S(v): then L(vw)=S(v) would contain a third color. In particular the initial color is in S(v). QED.

A consequence is that any edge of H between two vertices of I joins vertices with identical lists. Spokes at vertices of I can now be reassigned arbitrarily within their lists, retaining all original good edges and therefore every flexibility witness for vertices outside I. Indeed no good edge touches I.

## 2. The two ordinary spoke classes

Fix an ordinary rainbow coloring with two colors, named R and B. Denote by I_R and I_B the subsets of I with those respective ordinary spoke colors.

For any two vertices u,v in the same class whose lists are distinct, they are not adjacent in H by Lemma 1. Their ordinary rainbow path has length two and cannot use o, because their ordinary spoke colors agree. Hence they have a common neighbor w in H. Lemma 1 implies that the *initial* spoke color of w lies in S(u) intersect S(v). In particular the two lists intersect.

Thus each of the two families of distinct lists on I_R and I_B is a pairwise-intersecting family of two-element sets. Such a family is empty, has a common color (a star), or is exactly the three edges of a triangle on three colors. To see the classification, take two distinct intersecting pairs {a,b} and {a,c}; any pair avoiding a must be {b,c}, and every pair meeting all three triangle edges is one of them.

**Lemma 2 (disjoint hitting sets).** Two pairwise-intersecting two-set families have disjoint hitting sets, unless both are the same triangle.

Proof. An empty family is immediate. If one family has common color a, choose its hitting set {a}; the complement of {a} hits every list of the other family. If both families are triangles with distinct triples of vertices, each needs only two colors to hit every edge. If their triples intersect in at most one color, choose two private colors on each side. If they share a,b and have distinct third colors c,d, choose {a,c} and {b,d}. Identical triangles require at least two colors on each side among only three, which is impossible. QED.

## 3. Construction from the disjoint hitting sets

Suppose the two inflexible list families have disjoint hitting sets. For each distinct list S in each ordinary class choose one color of S in that class's hitting set. If S occurs in both classes, these chosen colors differ. Therefore for each list S occurring at an inflexible vertex there is a single bijection from {R,B} onto S mapping the ordinary spoke color of every inflexible vertex of that list to its chosen color. (When S occurs in only one class the other image is determined.)

Reassign inflexible spokes using these bijections. Color every H-edge incident to an inflexible vertex by applying its list bijection to the edge's original ordinary color. This is well-defined by Lemma 1: the edge list equals the vertex list, and if both endpoints are inflexible their lists agree. Color each old good edge by a color outside its two unchanged spoke colors; none touches I. Assign all other edges arbitrarily from their lists.

Every nonedge uv is now rainbow-connected:
* If its spoke colors differ, use u-o-v.
* If they agree and at least one vertex is flexible, use that vertex's good-edge two-step root path followed by the other spoke. The resulting rainbow walk contains a rainbow path. In particular the intermediate neighbor cannot be the other endpoint in a nonedge pair.
* If both are inflexible, equality of selected spoke colors forces them into the same ordinary class (the hitting sets are disjoint). Take their ordinary rainbow two-edge path u-w-v inside H. The two ordinary edge colors differ; one is the common ordinary spoke color and maps to the shared selected color, and the other maps to the other color of its endpoint's list, distinct from the shared color. Thus this same two-edge path is rainbow in the new coloring.

Adjacent pairs are automatic. This proves sufficiency whenever the two list families are not the identical triangle. It also proves a constructive polynomial-time criterion given an ordinary two-coloring and the initial root choices: run the monotone process and test for the exceptional case.

## 4. Avoiding triangles through initial spoke colors

If A is any independent set of K, choose the initial spoke colors all outside A; this is possible because no root list is a subset of A. If two distinct lists in the same final inflexible class intersect in c in A, the common H-neighbor found in Section 2 must have had initial spoke color c, contradiction. In particular no final inflexible triangle has a vertex in A. When A meets every triangle of K, neither family can be a triangle, so the construction in Section 3 applies. This proves Theorem 2.

For a root palette of at most three colors, take any one vertex of its possible triangle (or take A empty if no triangle); arbitrary non-root edge lists are permitted. More generally one can avoid a specified triangle by initially avoiding any one of its colors, even if other triangles remain possible.

## 5. All cut-vertex graphs

Let o be a cut vertex of a graph with rc(G)=2. Its diameter is at most two. A pair of vertices in different components of G-o has every path through o, so each such vertex must be adjacent to o. Thus o is universal.

In an ordinary two-coloring every cross-component pair must use the two-edge path through o; their spoke colors must differ. Consequently G-o has exactly two components H_R and H_B, all spokes in each component have the same ordinary color, and those colors differ between components. In particular each component's own nonadjacent pairs have ordinary rainbow two-edge paths within it (components that are single vertices cause no difficulty).

Run the monotone procedure independently in the two components. If their final inflexible list families are not the identical triangle, apply Section 3. If both are the same triangle T, retain the coloring procedure in H_B. Restart the procedure just in H_R, choosing all its initial spoke colors to avoid one specified color a of T. No interaction with H_B is possible: H has no edges between its components. By Section 4 the final inflexible family in H_R cannot be the triangle T. Thus the two families now admit disjoint hitting sets, and Section 3 gives the desired rainbow-connected L-coloring.

This holds for every two-element edge-list assignment. Since the uniform two-color assignment gives the usual lower bound rc^ell >= rc, equality follows. QED.

## Status and remaining frontier

The cut-vertex case is exact and unbounded. The universal-root reduction considerably restricts any hypothetical (2,3) witness: it must be 2-connected (in the universal-root case), and every successful attempt to find disjoint hitting sets by the procedure above must fail with two identical triangles. Its root-list color graph must have no independent triangle transversal. The result is independent of the order of the monotone switches and uses no SAT assumption.

The theorem is a strict structural extension of the two-clique special case of Lemma 25 in the source; Theorem 5's general upper bound remains compatible with the unhandled identical-triangle case. A bounded current literature query on 5 December 2026 located the original and its known results but no directly matching cut-vertex extension. Independent review and wider priority pending. The full attainable-pair problem and rows 2,3 are not claimed solved; no new original count.

Source: https://www.cantab.net/users/henry.liu/List%20rainbow%20connection.pdf (Theorem 5, Lemma 25, p.18 Problem 27); https://arxiv.org/abs/2503.08964v1 .
