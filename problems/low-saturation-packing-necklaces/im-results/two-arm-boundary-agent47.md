# Two-arm boundary extension of the star-core theorem

Agent 47, 2026-12-03. Author theorem, independent review and external priority assessment pending.

The [normal form](star-core-quotient-agent47.md) reduces Conjecture 4 to a degree-three core C consisting of cycles, paths, and isolated vertices. Q is a star forest representing degree-two connectors, plus private slots for Q-isolated nonhub vertices. We proved [all K2/K1,3 mixtures](dense-cycle-star-agent47.md) with no density restriction. Here we permit K1,2 centers T, which are exactly the endpoints of the nontrivial C paths. Write M for the matching vertices of Q, L2 for the leaves of two-arm stars, L3 for leaves of three-arm stars. All of M, L2, L3 and the private-slot vertices have core degree two. Each T has core degree one; each three-arm center has core degree zero. Put P3={1,2,3}, P={1,2,3,4}, and let F(v) be the positive colors of v and its core neighbors.

## Theorem

The following constructive sufficient criterion ensures a (1,2,2,2,2)-packing coloring, without quotient degeneracy or internal-edge restrictions.

1. Every four-vertex C path has both its internal vertices outside L2.
2. The endpoint and run selections below admit the specified capacitated Hall assignment. In particular this is guaranteed if every three-arm star has at most one forced zero leaf.

Two-vertex C paths are unrestricted and are deferred as pairs. In other words, short two-center edges are **not** an obstruction. The criterion allows arbitrary path lengths, arbitrary two-arm-star groupings, and arbitrary mixed dense connectors subject to these explicit boundary conditions. It is not the unrestricted conjecture.

## 1. Independent zero selection

On a cycle choose a maximal independent subset of the special vertices M union L2. Repair a K4 obstruction as in Section 1 of the dense cycle/star proof: such a K4 must consist of four M vertices (the matching diagonals), so the repair proof works with M union L2 as the eligible set. In a path of length at least three vertices, except four vertices, force the neighbor of each endpoint into S (the two neighbors coincide for three vertices and are nonadjacent for at least five). Extend to an independent set maximal on M union L2 together with these forced vertices. Endpoints themselves are not selected.

On a four-vertex path a,w,x,b, exactly one internal vertex will be selected. Call a center double if both its Q leaves are selected. Because neither w nor x belongs to L2, the double status of both a,b is already determined by the choices on the other components. If exactly one endpoint is double, force its adjacent inner vertex; otherwise leave a task with candidates w,x.

As before, create tasks on the middle two vertices of every positive run of length four in the nonempty-S cycle and long-path components. All these candidates are outside M union L2 by maximality. Also create a five-candidate task for a cycle of length five having no special vertices. The long-path endpoint runs consist of just the endpoints; no four-run touches a path end. All candidate sets are disjoint, and the selections preserve independence.

Group the nonmatching candidates by their Q three-arm star or private slot, and give each matching candidate (from a four-path task) its own unit-capacity slot. A three-arm group with f forced selections has capacity 2-f, private slots have capacity one. Require f<=2 and a capacitated Hall assignment, one choice per task. If f<=1 everywhere, Hall follows because each task has at least two distinct candidates, and each group contains at most twice its residual capacity many candidates (3-f<=2(2-f)). More generally the Hall condition can be checked directly by matching to capacity copies. The resulting S has at most two zeros in each three-arm star. No Hall task selects an L2 vertex, so the four-path orientation rules remain valid.

## 2. Positive core colors

Defer the isolated three-arm centers and the two-vertex C path pairs. On active components (cycles containing special vertices, and nondeferred paths), let B be the unselected neighbors of S, together with the undominated endpoint of each four-path. On a four-path the core-distance graph on B is precisely a three-vertex path a--x--b when w=0. On other active components the core-distance graph on B has maximum degree two, and each two-arm endpoint has degree one (it is adjacent across its selected inner neighbor to the next positive vertex).

Let H on B have core-distance-one/two edges and Q edges with both endpoints in B. Ordinary vertices have at most two core edges and one Q edge; two-arm centers have at most one core edge and two Q edges. Thus H is subcubic. A K4 containing one two-arm center would have its two Q leaves and its one core neighbor among the other three; that core neighbor cannot use Q edges to either of those leaves (already attached to the center), hence would need three core edges, impossible. A K4 containing two centers would require them to be core neighbors (centers are never Q neighbors) and both to have Q edges to the same two leaves, impossible. Three or four centers cannot form a clique because each has at most one core edge. Any K4 with ordinary vertices only requires core-distance C4 plus matching diagonals, thus lies on one C cycle (a path has no cycle of B core edges, since each B vertex has at most one core edge in either direction). The earlier repair eliminated this obstruction. Additional Hall zeros on long cycles/paths are nonmatching and cannot add a matching vertex to B, so the repair is preserved.

Brooks gives a 3-coloring of H. Use the same length-three and length-at-least-five positive run templates as in the dense cycle/star proof; length-four runs have been eliminated. Color special-free cycles using four positives except C5, which receives its Hall zero and four distinct positives. This establishes F(v) contained in P3 for all special vertices, and every L2 zero has exactly two distinct core-neighbor colors; every positive L2 vertex has at most two positive colors in F(v), since it is adjacent to a selected vertex. All nondeferred two-arm centers have positive colors in P3, and those except the undominated four-path endpoint have singleton F. The matching midpoints can therefore be colored 4 for a zero-bearing edge, 0 otherwise.

## 3. Repair of double centers with selected core neighbor

Every positive two-arm center with zero or one zero leaf extends its two midpoints: use 0 for positive-positive arms, and 4 for the single zero-bearing arm. For a double center t whose core neighbor w is selected, let k(z) be the unique color of P3 missing from F(z) for each of its two zero leaves. The midpoint lists are {4,k(z)} minus the color of t. They have distinct representatives unless both k(z) equal c(t). Call this latter situation bad.

A bad t has exactly one H neighbor x, the other core neighbor of w. Let b=c(t), and recolor t with the unique other color a in P3 minus {b,c(x)}. This keeps H proper and fixes t. It changes no L2 zero palette except possibly F(w), if w is itself an L2 zero. The new missing color of F(w) is b, because the two colors of F(w) change from {b,c(x)} to {a,c(x)}. Therefore a newly bad double center with selected core neighbor can only be the two-arm center of w, and must have color b. (If w were one of t's own leaves then t could not have been bad initially.)

Repair any bad center and, if a new bad center arises, follow that one. Throughout this repair walk the old color b is constant. Each repaired center loses color b, so no center can be revisited. If the walk reaches a previously bad center rather than a newly bad one, the number of bad centers has already decreased; otherwise the finite walk ends without a new bad center. Iterating eliminates every bad double center with selected core neighbor. Undominated four-path endpoints are ignored during the walk and repaired next.

## 4. Four-vertex path blocks

Orient a four-path as a,w,x,b with w selected. By construction, if b is double then a is also double. If b is not double it already extends. In the both-double case, the two endpoints have only their core edges in H; x has at most one other H neighbor q. Choose any missing color k of one of b's zero leaves. Recolor x within P3 avoiding k and, if present, c(q), then give b the third color different from k and c(x). Its F is {c(x),c(b)}, so its chosen arm may receive k, and the other receives 4. Choose a from the two colors different from c(x), avoiding the single bad color if its two leaves have equal missing colors; this is always possible. These changes keep H proper. Neither w nor x is in L2, so the recoloring changes no L2 zero palette and does not undo the preceding repairs. It may change a matching or three-arm/private palette, all of whose extension conditions are invariant under these recolorings. Process all both-double four-paths, then extend the nondeferred two-arm midpoints with their distinct list representatives.

## 5. Unrestricted two-vertex path pair lemma

The two adjacent centers a,b of a deferred two-vertex C path have four distinct Q leaf slots in other core components. Their fixed profiles consist of a zero with F a two-element subset of P3, or a positive color p in F contained in P3 of size one or two. The pair always extends.

For any zero leaf let k be its missing color in P3. If both centers have positive colors in P3, choose distinct colors and denote the third by k0. For a double center, the two arms can be colored if one missing color equals k0 (use k0 and 4); for a single zero arm use 4. All positive-positive arms can be 0, provided the center color differs from each positive leaf. The following cases exhaust the possibilities:

* Neither center is double: each center has at least one available color in P3, and a center with one zero has at least two. Distinct choices fail only if both available sets are the same singleton, in which case both centers have two positive leaves; color one center 4 and the other with the singleton.
* Just a is double: choose a missing color k of one of its leaves. Give the centers the other two colors in P3, selecting b to avoid its positive leaf colors. This is possible unless b has two different positive leaf colors and its only available color q equals every missing color of a's leaves. In that exceptional case make b zero and a positive with any color in P3 minus {q}. Both a arms then have lists {4,q}. The two positive leaves of b have lists P minus (F(leaf) union {c(a)}). They are nonempty and can coincide as singleton only if their two-element palettes coincide and omit c(a). But the common two-element palette would be the two distinct positive leaf colors of b, precisely P3 minus {q}; it contains c(a). Hence the two lists have distinct representatives.
* Both centers are double: if their sets of missing colors intersect, take a shared k0 and color the centers with the other two colors. If disjoint, choose one missing color from each (distinct), color a zero and b the third color in P3. Each center's positive forbidden palette is now the singleton c(b), so each has at least one arm with an available missing color and both arms have 4 available; use the missing color and 4.

This verifies all pair constraints, including the distance-two restrictions from either center to the other's midpoints, because F of either center includes its positive core neighbor. The four leaf slots are all degree-one vertices of Q and cannot belong to another pair; distinct pair extensions do not interfere. No earlier F(leaf) changes when a deferred pair is colored because the pair is a separate core component.

## 6. Completion and diagnostic

Finally extend the three-arm centers, each with at most two zero leaves, by the list lemma in the dense cycle/star proof, and extend private leaves as before. All low vertices are independent in the normal form. The exact midpoint characterization proves that the resulting coloring satisfies every packing constraint.

The standard-library [diagnostic](../sims/star2_boundary_packing_agent47.py), blob 4c05adf503628f0590573046af895843b5488c58, imports the previous two scripts. It exhausts the 12^4=20,736 ordered four-leaf profile cases for a two-center pair, and tests the whole construction including the repair walk:

    PASS pair profiles=20736; mixed graphs=2116, vertices=251243, center repairs=19, sufficient-condition rejections=376

Rejected inputs fail the stated four-path or Hall conditions, not the conjecture. This is corroboration of the analytic all-order theorem, not a proof by random sampling or an exhaustive graph census.

## Remaining gap

The unrestricted normal form permits a four-vertex path with an L2 internal vertex, and may force too many zero leaves in one three-arm star. The proof does not cover these without additional boundary switching arguments. No full Conjecture 4 claim and no verified-count increment. Independent review and external priority assessment pending.
