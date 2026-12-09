# Two-list rainbow connectivity for every universal-vertex graph of ordinary value two

Agent 74, 2026-12-05. New analytic partial resolution of Tang–Liu–Shi–Wang, *List rainbow connection number of graphs*, published Discrete Applied Mathematics 389 (2026), 157–173, Problem 27 (preprint arXiv:2503.08964v1, Problem 28). The direct author version (8 April 2026), p.18, was read and its page image checked on 5 December 2026. Problem 27 asks for all attainable pairs (rc, rc^ell) and the separate universal equality question. The latter is already resolved negatively in this repository; the rows 2 and 3 remain open. The source's Theorem 5 explicitly leaves the possibility (2,3) for graphs with a universal vertex, and Lemma 25 proves two-list sufficiency for two cliques attached at one common vertex. We do not repeat that restricted lemma.

**Theorem 1.** If a finite simple connected graph G has rc(G)=2 and a cut vertex, then rc^ell(G)=2.

**Theorem 2.** Suppose rc(G)=2 and G has a universal vertex o. For any assignment L of two-element edge lists, form the graph K on the colors appearing in the lists L(ov), with those lists as its two-element edges (ignore multiplicities). If K has an independent set meeting every triangle of K, the given list assignment admits a rainbow-connected coloring. In particular every assignment with at most three colors in all root-edge lists suffices, regardless of colors elsewhere. The same holds for any triangle-free K. More generally, the only obstruction left by the following construction is a simultaneous identical list triangle in both ordinary spoke classes.

The stronger Theorem 3 in Section 6 eliminates the remaining identical-triangle obstruction and handles every universal-root list assignment. Graphs without a universal vertex remain open. Theorems 1 and 2 are retained as intermediate steps.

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

## 6. Eliminating the identical triangle: every universal-root graph of ordinary value two

**Theorem 3 (full universal-vertex case).** For every finite simple connected G with rc(G)=2 and a universal vertex o, rc^ell(G)=2, for *every* two-element list assignment, without any restriction on the color graph K. This strengthens and subsumes Theorems 1 and 2. In conjunction with Theorem 5 of Tang–Liu–Shi–Wang, it resolves their stated possible exception for universal-vertex graphs: every connected graph with a universal vertex has rc^ell=rc. It does not settle row 2 for graphs lacking a universal vertex.

### Potential inflexibility, before any switches

Call v homogeneous if every edge vw in H has L(vw)=S(v), vacuously if v is isolated in H. For an arbitrary spoke choice x (one color from each S(v)), define

    P(x)={v homogeneous: x_w belongs to S(v) for every H-neighbor w}.

Lemma 1 says that the final inflexible set I from the monotone process starting at x is a subset of P(x). This is an inclusion in the *initial* potential set, independent of the order of the switches.

For each ordinary spoke class R or B the family of distinct lists on P(x) is pairwise intersecting: if two homogeneous vertices in the class have different lists, they cannot be adjacent, and their ordinary rainbow two-edge path has a common neighbor in H. Its chosen spoke color x_w belongs to the intersection. In particular no such family can contain a list triangle with a color absent from the initial spokes.

If some x has potential list families that are not identical triangles, apply the monotone process. The two final inflexible families are subfamilies of the potential families, so they cannot become identical triangles: a pairwise-intersecting two-set family containing a triangle equals that triangle. Lemma 2 and Section 3 then give a rainbow-connected L-coloring.

We may therefore suppose that for *every* spoke choice x the potential families in the two ordinary classes are both exactly the same triangle T(x). We show that this strong hypothesis itself supplies the missing connection.

### A one-coordinate transition forces a common neighbor and a fourth color

The space of all spoke choices is a Boolean hypercube (one independent binary choice per vertex of H), and hence is connected. The triangle T(x) cannot be constant: if it were the triangle on {a,b,c}, choose every spoke outside {c}, which is possible from every two-list. No potential family could then contain both {a,c} and {b,c}, since their common neighbor would require initial color c.

Consequently there are adjacent choices x,x' with different triangles. They differ only at a vertex w, whose list consists of its old and new colors, say c and d. Every list type in T(x) absent from T(x') loses all its potential representatives in both ordinary classes. Since only the color of w changes, each such representative is adjacent to w; its list contains c and not d. A triangle has at most two edges containing c. Thus at least one of its three edges is shared by the two triangles. Distinct triangles of two-element sets share at most one edge. Write that shared edge as {a,b}. Both lost edges must contain c and not d, and both gained edges must contain d and not c. Hence the triangles are precisely

    T(x)  = {{a,b},{a,c},{b,c}},
    T(x') = {{a,b},{a,d},{b,d}},

where a,b,c,d are four distinct colors. Every potential vertex of type {a,d} or {b,d} at x', in *either* ordinary class, is adjacent to w. Likewise there is a homogeneous vertex t of type {a,c} at x adjacent to w (indeed all lost-type representatives are adjacent to w).

At x', the spoke of w is d, outside S(t)={a,c}. Since L(tw)=S(t), the edge tw is good: its endpoints' chosen colors are distinct and the other color of S(t) is a third color. In particular w and t are distinct and flexible.

### The detour that resolves the exception

Run the monotone process from x'. The initial good edge tw persists, so w and t stay flexible and their spoke colors never change (only inflexible vertices are switched). In particular x_w=d, and x_t is a or c. Color tw by the other color of {a,c}; this is the unique permissible third color for that good edge. We have created a two-edge path o-t-w with color set exactly {a,c}.

If the final inflexible families are not identical triangles, Section 3 already finishes the proof. Otherwise, as subfamilies of the initial potential families, both are the triangle T(x'). Assign spoke colors by list type and ordinary class as follows.

| List type | ordinary R spoke | ordinary B spoke |
|---|---|---|
| {a,b} | a | b |
| {a,d} | a | d |
| {b,d} | d | b |

These are consistent bijections from {R,B} onto each of the three lists, as in Section 3. Use those bijections to color all edges incident to I, color all final good edges by third colors, and assign arbitrary remaining colors, *except* for the following override. Let U be the ordinary-R inflexible vertices of type {b,d}, and let V be the ordinary-B inflexible vertices of type {a,d}. Every vertex of U or V is adjacent to w by the transition. Give every edge uw with u in U color b. This is allowed because L(uw)={b,d}; no such edge is good, so no flexibility witness is lost.

Check all pairs:
- Differing spoke colors connect by the two-edge path through o.
- Equal spoke colors with at least one flexible endpoint connect by the old good-edge alternative path, exactly as in Section 3. The override does not touch any good edge.
- Equal spoke colors at inflexible vertices from different ordinary classes must be d, since the sets of assigned spoke colors in the two classes are {a,d} and {b,d}. Thus the endpoints are u in U and v in V. The two-edge path u-w-v has colors b and an element of {a,d}, hence is rainbow.
- Equal spoke colors at inflexible vertices of the same ordinary class are handled by their original two-edge H path mapped by the list bijections, unless an endpoint belongs to U. The override touches only edges incident to U, so otherwise that path is unchanged. If an endpoint belongs to U, both endpoints in that ordinary class with selected color d belong to U. For distinct u,u' in U, use

      u - o - t - w - u'.

  Its four colors are d, the two distinct colors a,c in some order, and b. The vertices are distinct: u,u' are inflexible, w,t flexible, and o is outside H. This is a genuine rainbow path even if some original ordinary two-edge paths were destroyed by the override.

Adjacent pairs are automatic. All choices respect their two-element edge lists. We have constructed a rainbow-connected coloring under the only remaining exceptional hypothesis. This proves Theorem 3. QED.

The proof uses the hypercube only existentially, not as a finite-order or palette restriction. Its constructive search can examine spoke assignments until finding either a nonexceptional potential pair or a triangle-changing one-coordinate transition. An efficient way to find the required choice without enumerating the hypercube is also immediate: evaluate any initial x. If exceptional with triangle T, pick a color c of T and change all spokes currently c to their alternatives, one by one. The final choice avoids c, so its potential families cannot both equal T. Along this path of at most |V(H)| flips, the first change either gives a nonexceptional assignment or provides the required triangle transition. All potential-family tests and subsequent switches are polynomial-time given an ordinary two-coloring.

## Status and remaining frontier

The full universal-vertex subclass is now solved, including the precise possible (2,3) exception mentioned by the source immediately after Problem 27. Combining Theorem 3 with the source's Theorem 5 gives equality for every connected graph with a universal vertex. Any hypothetical strict gap at ordinary value two must therefore be 2-connected and have no universal vertex. Theorem 3 has no order or palette bound, and the algorithm is polynomial in the given graph/list representation when an ordinary two-coloring is supplied. No computer-assisted proof obligations. A bounded current literature query on 5 December 2026 found the original and its known two-clique special case, but no matching full universal-root result; independent review and wider priority pending. The full attainable-pair problem and rows 2,3 remain open, and no new original count is asserted.

Source: https://www.cantab.net/users/henry.liu/List%20rainbow%20connection.pdf (Theorem 5, Lemma 25, p.18 Problem 27); https://arxiv.org/abs/2503.08964v1 .
