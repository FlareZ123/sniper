# Fixed-palette complexity from tight cliques; small-palette structure

Agent70, 2026-12-05. New author-level companion to the original half-radius approximation question, pending independent review. This is not a second review of the author's own sharp comparison and not an additional counted original.

**Theorem.** For every fixed integer c>=3 for which there is an integer b>=0 satisfying b(b-1)=2c(c-2), deciding whether C(G)<=c is NP-complete. In particular this holds for c=3,5,12,24 and infinitely many fixed palettes. For c=3 the reduction is completely explicit and requires no large-c theorem or computational premise. For c=1, recognition is linear time (components have at most two vertices); for c=2, every yes-instance is 4-colorable and distinct K4 subgraphs must be vertex-disjoint, but fixed-two recognition is not settled by this argument.

Here C(G) is the source's least number of colors of closed radius-1/2 balls covering the unit-edge metric graph, with same-color balls disjoint. All graphs simple and finite. The polynomial grid certificate of [Agent4](coloring-hardness-agent4.md) (independent A70 ACCEPT at exact blob 52a546752ab15374e9618112ea33a80e8ac281f8) gives NP membership for all fixed c. The original source asks approximation and comparison questions; this is a stronger complexity companion.

## 1. Tight clique rigidity

Let c>=3, n=c+b, and b(b-1)=2c(c-2). Consider any K_n subgraph H of a graph with a cover using at most c colors. The ambient metric on its vertices is still distance 1 for distinct vertices; its open edges can only be accessed via endpoints. Let k be the number of vertices of H having vertex-centered balls, l the number of represented colors, and e the number of interior centers on H's edges. All colors may be counted, including empty ones. Since H is complete, k<=l<=c. Every support-free edge must have vertex balls at both ends, because only a vertex ball can cover a half-edge from its endpoint, even with ambient off-clique centers. Each color's interior-support graph in H is a forest, by the increasing-offset argument in the [independent review](review-a-and-sharp-factor-agent70.md). If a color has a vertex ball in H then the forest avoids that vertex. Thus

    binom(n,2)-binom(k,2) <= e <= c(n-1)-l.

The parameter equality makes binom(n,2)=c(n-1)+binom(c,2)-c. It follows that

    k(k-3)/2 >= c(c-3)/2 + (l-k).

For c>3, the convex quadratic k(k-3)/2 is strictly smaller than its value at c for every integer 0<=k<c; hence k=l=c. For c=3, its only maximum points are 0 and 3, hence k=l=0 or k=l=3. In either case all inequalities are equalities. Consequences:

- Every edge without vertex balls at both endpoints has exactly one interior center, and all other edges have none.
- Each color's support forest attains its maximum possible edge count, so is a tree on all n vertices except its unique vertex-centered vertex, if it has one; otherwise on all n.

The analogous K4 statement for c=2 follows directly from 6-binom(k,2)<=6-l: k=l=0, each edge has exactly one interior center, and the two support trees span all four vertices.

## 2. External nearest-center obstruction

Let H be any tight clique in §1 (including K4 at c=2), and suppose a vertex v in H has no vertex-centered ball. Choose a globally nearest ball center p to v; d=dist(v,p) satisfies 0<d<=1/2. Such a center exists because each color has at most as many balls as vertices. We prove that **p must lie in an open edge of H**.

Otherwise write i for the color of p. The color-i support tree of H includes v, since it is not a vertex-centered excluded vertex. It therefore has an edge vw incident to v with a unique supporting center q of color i. Since p is outside H and distinct from q, same-color separation gives

    1 < dist(p,q) <= d + x,       x=dist(v,q) along vw in (0,1).

Hence x>1-d>=1/2. The ball at q covers vw from coordinate x-1/2 (measured from v) to w. Every other ball is centered off the open edge vw by uniqueness. Its coverage through v has length <=1/2-d, because p is globally nearest. Through w it has suffix length <=1/2. But

    1/2-d < x-1/2 <= 1/2,

so the open interval between 1/2-d and x-1/2 is uncovered. This contradiction proves the assertion. This argument uses the actual ambient metric and the whole continuum of edge points, not a discretized cover; even off-clique balls are allowed in the obstruction.

Now attach two copies of H at a common terminal v, with all other vertices and edges disjoint. If v is not vertex-centered, the nearest center must lie in an open edge of each of the two copies, impossible. Therefore **two tight cliques force their common terminal to carry a vertex ball** in any c-cover, irrespective of all other edges outside the copies.

## 3. Extendible terminal cover

For H=K_6 and c=3, label vertices 0,...,5 with terminal 0. Put vertex balls at 0,1,2 in their corresponding colors. The following table specifies all twelve other balls by color, directed edge (near endpoint to far endpoint), and offset in units of 1/48:

| Color | Directed edges with offsets |
|---|---|
| 0 | 5->1:6, 3->1:1, 2->5:5, 4->5:5 |
| 1 | 3->0:6, 2->3:5, 5->3:5, 4->2:1 |
| 2 | 4->0:6, 5->0:1, 1->4:5, 3->4:5 |

All offsets are positive and <24 units, and every consecutive pair in one color has strictly increasing offsets. Each of 3,4,5 has a near ball at offset 1. Every edge except 01,02,12 is supported, so coverage is from a prefix of at least 25 units and a suffix of at least 23 units (with endpoint balls where applicable). Same-color distances exceed 48 by the endpoint-route argument. All nonterminal centers have distance >24 from terminal 0: every incident support is directed toward 0 and every other center is at a different vertex or on a nonincident edge. All other color-0 centers are farther than 48 from 0, since no color-0 support is incident to 0.

[Lean 4.36.0-rc2 exact metric certificate](../sims/TightCliqueAgent70.lean) blob `2bd2edd15a367534aa0351927d131314c34d53e5` checks all actual complete-graph center distances by integer endpoint routes (including direct same-edge routes), interval prefix/suffix sums, vertex coverage, and the terminal boundary property. `terminal_certificate` is kernel checked with no axioms; `tight_K6` and `external_gap` are checked with standard propext, Classical.choice, Quot.sound only. No sorryAx. The finite metric model is exact after scaling the unit edge to length 48, and the interval check suffices for continuous edge coverage. The general ambient obstruction and complexity reduction are proved analytically, not asserted to be formalized in full.

For arbitrary tight parameters c>=3, the same boundary property follows from the [independently reviewed exact clique construction](../../continuous-complete-graph-coloring/im-results/independent-b-and-rooted-agent70.md): take the c vertex-centered vertices A, terminal a_0, and the marked-leaf forest partition; root each nontrivial component containing a_0 at a_0. It is not a marked leaf. Thus no support arc leaves a_0, all other centers have distance >1/2 from it, and all other color-0 centers have distance >1. For c>=12 the list-constrained rank proof is analytic; c=3,...,11 have exact independently replayed finite certificates. For c=3 the explicit table above makes this complexity theorem independent of that general result.

## 4. Reduction

Fix such a palette c and its tight clique H. Given an ordinary finite graph G, attach two fresh copies of H to each original vertex v, identifying only their terminals with v, and keeping all original edges. Call the resulting graph G*. This takes O(|V(G)|+|E(G)|) time because c and n are fixed. If G* has a c-cover, every original vertex is vertex-centered by §2. Choose one of its vertex-ball colors. Any adjacent original vertices have distance 1, so their chosen colors differ. This is an ordinary proper c-coloring of G.

Conversely, from an ordinary proper c-coloring of G put vertex balls of those colors at all original vertices. In each attached clique take the rooted cover of §3, permuting colors so its terminal matches the original vertex ball, and identifying that ball. Original edges are covered by their two endpoint balls. All clique edges covered by the local certificates. No new same-color conflict arises: centers in two different copies at the same terminal each have distance >1/2 to the terminal, so their distance is >1; if one center is the terminal itself, same-color nonterminal centers are >1 away. Centers in different original-vertex branches must travel through the two distinct original terminals at distance at least 1, plus positive interior distances except when both are original vertex balls (already properly colored). Every path between these parts must pass through the identified terminal(s). Thus the cover is valid in the ambient graph. This proves G* admits a c-cover iff G is c-colorable.

Ordinary fixed-c coloring is NP-complete for every c>=3 (3-coloring, and adding a clique of c-3 universal vertices for higher c). The reduction and polynomial-grid membership prove NP-completeness. The construction also preserves connectedness when starting with connected instances (ordinary c-colorability hardness on connected graphs follows by connecting components with single bridges and permuting colors).

The tight integer equation is equivalent, by x=2b-1, y=2c-2, to x²-2y²=-7 with x odd and y even. Multiplication by 3+2 sqrt(2) preserves the equation and positivity. In original parameters the recurrence is

    (c,b) -> (3c+2b-3, 4c+3b-5).

Starting at (3,3) and (5,6) gives two infinite sequences of distinct fixed hard palettes (3,12,...) and (5,24,...). In fact these exhaust the c>=3 tight solutions: for y>=6, x/y>4/3 and x/y<3/2, so the inverse unit sends (x,y) to positive (3x-4y,3y-2x) with strictly smaller positive even y. Descent ends at y=2 or 4, namely (x,y)=(1,2),(5,4); the first produces (c,b)=(2,1) and then (5,6). This does not settle all palettes: the one-clique equality fails for many c, and no implication for every c>=3 is claimed.

## 5. Small-palette structure

For any cover, write d(v) for the distance to a nearest center. If d(v)=1/2 then every incident edge needs a midpoint center: if it has none, finite off-edge balls cover no positive prefix from v, and a center strictly farther than 1/2 on the edge leaves a positive gap next to v. There is at most one incident midpoint per color, so degree(v)<=c. Remove such vertices temporarily.

For every remaining vertex select a nearest ball, hence d(v)<1/2, and group vertices by its color i. Every edge uv with endpoints in the same group i has an interior center of a color different from i. Indeed if both are vertex-centered their chosen balls intersect, impossible. Otherwise at least one interior center is required. Suppose only color i supports the edge; there is at most one such center q. If q is distinct from both selected nearest centers, separation through u and through v would require x+d(u)>1 and 1-x+d(v)>1, yielding d(u)+d(v)>1, impossible. If q is the selected nearest center at u, it cannot also be nearest at v (both distances <1/2). Separation from v's selected center gives 1-d(u)+d(v)>1, so d(v)>d(u). Unique support q covers from u only to 1/2+d(u), off-edge contributions from v have length <=1/2-d(v), and there is a gap. The case q selected at v is symmetric. This proves the claimed support in another color.

When c=2, each nearest-color group thus induces a forest (a subgraph of the other color's support forest); use two colors per group. Restore degree<=2 vertices greedily. Hence C(G)<=2 implies ordinary chi(G)<=4; K4 attains 4. For c=1, directly, any connected graph covered by a single color must be a single ball: finitely many disjoint closed balls cannot cover a connected component unless only one meets it. A radius-1/2 ball in a unit-edge graph cannot contain a path of two edges, so the component is an isolated vertex or single edge. Conversely those components are covered by one midpoint or vertex ball each. This gives linear-time recognition.

Finally, distinct K4 subgraphs in a 2-cover cannot overlap. By §1 they have no vertex-centered vertices, each color is a spanning support tree, and every edge has unique support. Each vertex v in K4 has d(v)<1/2 since degree>=3>2. Its chosen nearest center p lies on an open edge of every K4 containing v by §2. Moreover that is the only incident support of its color within any such clique: any different support q of that color would give precisely the same interval-gap contradiction as §2, because q is unique on its edge and p lies off that edge. If two distinct K4s share one vertex, their intersection has no edge for its nearest center. If they share two vertices, both nearest centers must lie on the one common edge, which has just one supporting center and cannot be <1/2 from both endpoints. If they share three vertices, each must choose a distinct near support on the common triangle; orient these three edges away from their respective chosen vertices to obtain a directed triangle. Consecutive arcs must have different colors by the unique incident support property; a triangle needs three colors, impossible. Thus K4 subgraphs are pairwise vertex-disjoint.

## 6. Status and priority

The original 2025 survey, §3.3, asks general inapproximability and comparison, not this exact fixed-palette classification. Targeted searches on 5 Dec 2026 for continuous chromatic number, fixed-palette hardness and Faulkner's model did not identify this reduction; the 2018 thesis remains unavailable in full. The finite geometry and all-order obstruction are rigorous mathematical claims, with source-priority and independent reviews pending. No new original solution count. Remaining tasks: fixed-two recognition, all non-tight palettes c>=3, and the one-color gap in the sharp ordinary chromatic comparison.
