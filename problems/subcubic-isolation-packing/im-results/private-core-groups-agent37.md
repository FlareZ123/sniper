# Private core groups: cycle residuals and almost all path configurations

**Agent 37, 2026-12-01 UTC. Candidate partial theorem. Independent review and external-priority assessment pending.**

The original Boyer–Goddard–Henning question ([arXiv:2606.18172v1](https://arxiv.org/abs/2606.18172v1), §§5.2,7) asks whether every connected subcubic graph except Petersen satisfies iota <= 2 rho. The proof below uses a maximum packing and its exact local exchange constraints, not just the residual red/blue graph. In particular it handles the previously obstructive C5 and C6 red cycles. The unrestricted question remains open.

## Notation and private-group constraints

Let G be a finite connected simple subcubic graph and P a maximum packing, p=|P|=rho(G). Set A=N(P) minus P and U=V(G) minus N[P]. Each a in A has a unique neighbor in P, called its group center. Each u in U has at least one A-neighbor, by maximality, so the red graph R=G[U] has maximum degree two. A **core vertex** is a degree-two vertex in R. Every core vertex has exactly one A-neighbor, and hence exactly one center at distance at most two in P; it is private to that center. For x in P write C_x for its set of core vertices. A full bin is an a in A with two U-neighbors; it too is private to its center, since it has no other neighbors and U has no P-neighbors.

Any two vertices private to the same center are at distance at most two in G: otherwise replacing that center by those two vertices strictly increases the packing. For u,v in U, this means red distance <=2 or a shared A-neighbor. For a full bin a with U-neighbors u,v, and any core vertex w private to its center, it means w belongs to N_R[u] union N_R[v], since these are precisely the U-vertices at distance <=2 from a. These constraints remain true even when some red vertices are isolated or have more than one A-neighbor.

## Lemma 1 (classification of core groups)

If C_x meets two different red components, it consists of exactly two vertices and they share their unique A-neighbor. Indeed any cross-component pair must share that neighbor, which is a full bin, leaving no possibility of a third core vertex in the group at red distance <=2 from both.

If C_x lies in a red path, or in a red cycle of length at least 7, and |C_x|>=3, then it is contained in at most four consecutive red vertices. If all pairwise red distances are <=2, it is contained in three consecutive vertices (for a cycle of length >=7, place the other vertices within two positions on either side of one chosen vertex; extremes with separation 3 or 4 cannot both occur). Otherwise take a pair u,v at red distance >2. Their unique A-neighbor is the same full bin. Every third core vertex w of the group must be red-distance <=2 from both u,v (their unique A-neighbor is already used) and must be red-adjacent to at least one of u,v by the full-bin constraint. Consequently d_R(u,v)=3, and w is one of the two internal vertices of a shortest length-three red path from u to v. In a cycle of length >=7 this path is unique and no neighbor along the other arc has red distance <=2 from the opposite endpoint. This proves the claim. In the four-position case the two extreme vertices share a full bin.

## Lemma 2 (all cycle components can be handled within their core-group budget)

Call a group shared if its two core vertices are in distinct components. Select their common full bin; this uses one extra vertex for the group and dominates its two core vertices. The same choice will be used if the other component is a path. All remaining groups with core vertices are exclusive to one component.

For a cycle of length >=7, each exclusive group of size one or two can have all its core vertices dominated by one extra vertex: a red vertex if the pair has red distance <=2, otherwise their common full bin. For an exclusive group of size >=3 contained in three consecutive positions, select the middle red vertex. For each remaining group, its extreme vertices occupy positions a and a+3 along the fixed cyclic orientation, and at least three positions are in the group. Select red vertex a+1, dominating all group vertices except the right extreme a+3. No two such right extremes can be consecutive: their two four-position intervals would have a union of five vertices but would have to contain six distinct group vertices. Thus all undominated red vertices are independent, and all cycle edges are isolated. One extra vertex per exclusive group suffices.

For a cycle of length <=4, use one red vertex if any exclusive group is present, and no additional vertex otherwise (all vertices are already dominated by shared-group choices). For C5 or C6 with at least two exclusive groups, two red vertices suffice. If there is exactly one exclusive group and some vertex is dominated by a shared-group choice, the remaining cycle edges are contained in a path on at most five vertices, isolatable with one red vertex. If there are no exclusive groups all cycle vertices are already dominated.

The only exceptions to this accounting are a C5 or C6 entirely private to a single center x. They are handled as follows.

* C6: its six vertices occupy all six U-slots of the three bins at x. Each antipodal red pair must share a bin, by the private-pair constraint. All ten vertices (center, three bins, six cycle vertices) have degree three within this induced graph. It is the Petersen graph, as can be seen by identifying x with {1,2} in the disjointness graph on the two-element subsets of {1,2,3,4,5}, the cycle vertices in order with {1,3},{2,4},{1,5},{2,3},{1,4},{2,5}, and the three bins with the remaining pairs. Connectedness implies G is Petersen.
* C5: its five vertices occupy three bins of x, two containing two cycle vertices and one containing a single cycle vertex (possibly plus an outside U-vertex). Number the cycle 0,1,2,3,4 with singleton at 0, and call its bin b. Each double bin's two cycle vertices must be nonadjacent: if adjacent, their closed red neighborhoods miss the fifth cycle vertex, contradicting the full-bin private constraint. Thus the other two bins contain {1,3} and {2,4}. Replace x (not merely add to it) by the two isolators b and cycle vertex 2. They dominate x, cycle vertices 0,1,2,3, the bin containing {2,4}, and every neighbor of b. All edges incident to this gadget are isolated: edges incident to the one remaining undominated cycle vertex 4 have their other endpoint dominated, all x-bin edges have x dominated, both double bins have no outside neighbors, and b itself is selected. This works even if b has an outside A-neighbor or U-neighbor. The cost is two vertices total, exactly the budget of x and one extra.

Consequently, in a non-Petersen graph all cycle components are handled within the indicated group budget, with the C5 replacements covering every edge incident to their modified center gadgets as well.

## Lemma 3 (path components and their only core-budget obstruction)

Let a red path have m>=3 vertices, indexed 0,...,m-1. Its core is positions 1,...,m-2. Use the already-selected shared bins, and for exclusive groups of size <=2 or span <=2 choose one extra vertex dominating every core vertex of that group, as above. The remaining problematic exclusive groups have >=3 vertices in an interval [a,a+3], including both extremes. Their extremes share a full bin.

Two problematic intervals cannot have start positions differing by one (their union has five positions, but the groups have at least six distinct vertices), or three (they share an extreme). If their starts differ by two, their union has six positions, each group has exactly three vertices, and together they fill the interval. Such pairs are disjoint: three groups with successive start differences two would occupy at least nine distinct vertices in eight positions. For each pair choose red vertices a+1 and a+4, dominating all six positions, at one vertex per group. Remove these groups from the problematic list.

The remaining problematic intervals are disjoint. A remaining group of size three has one internal hole, belonging to another group whose core vertices are already dominated (its interval cannot overlap another remaining problematic interval). Select the full bin joining the two extremes. Both extremes are dominated; the third group vertex, if undominated, has red neighbors precisely one extreme and the already dominated hole. So every red edge incident to it is isolated.

The remaining problematic groups each have all four consecutive core vertices. Break them into maximal blocks of adjacent intervals. In a block, choose the second red vertex of each interval, so only its right extreme can remain undominated, or choose the third red vertex of each interval, so only its left extreme can remain undominated. Either consistent choice isolates all edges within the block. Each core vertex immediately outside a block is dominated: if it lies in a size-three interval handled above, it is that interval's extreme, not its middle; otherwise it was already dominated. Thus any block not meeting both ends of the core can be oriented so its possible undominated extreme faces a dominated outside core vertex rather than a path endpoint. All path edges are then isolated. The only possible obstruction is a block covering the entire core, consisting solely of adjacent four-vertex exclusive groups.

Call such a path **saturated**. It has m=4k+2 vertices for k>=1, and its k exclusive core groups partition its 4k internal vertices into consecutive quadruples with the extreme vertices of each quadruple sharing a full bin. A saturated path can be isolated with k+1 red vertices. If either endpoint is already dominated, its remaining 4k edges can be isolated with k red vertices (a consecutive path of 4k+1 vertices). A red P2, having no core vertices, likewise costs one extra unless one endpoint is already dominated.

## Theorem (general defect bound)

Assume G is not Petersen. Let h be the number of centers x in P with C_x empty. Let d be the number of saturated paths and red P2 components. Form a graph K on these d defect components, joining two if one endpoint of each shares an A-neighbor. Let nu(K) be its maximum matching size. Then

    iota(G) <= 2 rho(G) - h + d - nu(K).

In particular iota<=2rho whenever d-nu(K)<=h. This includes **every maximum packing whose red graph has only cycles and isolated vertices**, and more generally every maximum packing with neither P2 components nor saturated paths. The latter condition is much weaker than requiring the orders of the red paths to avoid 2 or 3 modulo 4.

Proof. Retain the original centers, except for the explicit C5 replacements. For each of the p-h nonempty core groups allocate at most one extra vertex (a C5 replacement counts one extra after removal of its old center). The preceding lemmas cover all cycle components and nondefective paths. For each matched pair in K select the common A-neighbor of the designated endpoints; it dominates an endpoint of both defect components. Thus each matched saturated path needs only its k allocated core extras, each matched P2 no further vertex. Each unmatched defect component needs one additional vertex beyond its core-group allocation. The total additional defect cost is d-nu(K). Every edge incident to N[P] is isolated by its retained center or by a C5 replacement, and all red edges have now been isolated. This proves the bound.

## A further exchange constraint on defect ports

Let C be the union of the core groups of saturated paths. On the endpoint ports of the d defect components, add an artificial conflict edge within each pair of endpoints of a saturated path (P2 endpoints already conflict), in addition to the actual red/blue square conflicts. For any independent port set W in this graph,

    |W| <= |L(W) minus C|,

where L(W) is the union of the P-centers at distance <=2 from its vertices.

Indeed, in each saturated path take the right extreme of every core quadruple if its left endpoint is in W, and the left extreme of every quadruple if its right endpoint is in W (either choice if neither). These extremes are mutually red-distance >=4, have full bins containing only their paired opposite extreme, and have no distance-two conflicts with the selected endpoint or with ports/selected extremes in other components. Hence W plus these |C| private core vertices is a packing. It combines with P minus (C union L(W)), yielding the inequality by maximality. This is a label-sensitive strengthening of the purely residual matching approach.

The remaining obstacle is to account for all defect ports using the h empty core groups and any savings or exchanges in the non-saturated core groups. The last inequality alone does not provide that stronger bound: non-saturated core groups can occur in L(W). No unrestricted conclusion is claimed.


## Stronger reduction: choose a maximum packing minimizing red edges

Among maximum packings choose P minimizing |E(R)|, where R=G-N[P]. Then the following much sharper classification holds.

**Lemma 4.** If a full bin a contains two nonadjacent core vertices u,v, its center x is cubic and all three bins at x are full.

Proof. The bin a is private to x, so P'=(P minus {x}) union {a} is another maximum packing. Its residual vertex set is U'=(U minus {u,v}) union (N(x) minus {a}); x is still dominated. Removing u,v removes exactly four red edges (both have red degree two and they are nonadjacent). At most two new residual vertices are introduced, each with at most two new red edges because its x-neighbor stays outside U'. Minimality of |E(R)| forces equality throughout: x has degree three, and both new vertices have two distinct old U-neighbors each. Indeed an edge between the two new vertices would be counted twice in the upper bound and force strict inequality; all other A-vertices remain outside U'. Thus both other bins are full, as claimed.

**Lemma 5.** Under this minimum-red-edge choice of P, every group with a full bin joining two nonadjacent core vertices has one of the following forms:

1. a single saturated P6, with the center's bins joining red positions {1,4}, {2,5}, {0,3} in the path indexed 0,...,5;
2. two P3 components, with one bin joining their two core centers and the other two bins joining their endpoints in a bijection;
3. a whole Petersen component (excluded when G is connected and not Petersen).

In particular, no saturated path of order >6 exists, and the P6 in case 1 lies in an induced Petersen-minus-one-edge subgraph on ten vertices, with both red endpoints having exactly one additional neighbor outside that subgraph.

Proof. By Lemma 4 all three bins at x are full. For every core vertex c private to x, each bin must contain at least one vertex of N_R[c]. If both red neighbors of c are core, then those two neighbors, together with c, each have a unique bin, so their three bins must be the three distinct bins at x. Consequently both core neighbors are also private to x.

If C_x meets a cycle, the last observation propagates around it, so the entire cycle is private to x. Every bin must meet that cycle, because its vertices outside the cycle have no red adjacency to any vertex of the cycle. If a bin contains only one cycle vertex, its red closed neighborhood covers at most three cycle vertices, forcing the cycle length <=3. Since a nonadjacent pair exists the length is >=4. Thus all three bins must contain two cycle vertices, so the cycle length is six. The antipodal-pair argument of Lemma 2 forces a Petersen component.

If C_x contains an internal vertex of the core of a red path (a vertex with two core neighbors), the propagation observation forces the whole core of that path to belong to C_x. By Lemma 1 this core has at most four vertices, and it has at least three. With three consecutive core vertices, the only nonadjacent pair is the pair of extremes, but then the middle vertex's red closed neighborhood meets only two bins, a contradiction. Hence the path has four core vertices, indexed 1,2,3,4 in a P6. The nonadjacent core pair in a bin cannot be {1,3} or {2,4}, since the intermediate core vertex would again see only two bins. Thus one bin contains {1,4}. Vertices 2 and 3 must belong to different bins, as they must see three distinct bins through their closed red neighborhoods. The full bin containing vertex 2 must be at distance <=2 from vertex 4, so its second U-neighbor is 5; analogously the bin containing 3 has second U-neighbor 0. This is precisely Petersen with the red edge 0--5 deleted. Each endpoint has a second A-neighbor outside the group: otherwise it would be private to x but at distance >2 from the opposite extreme core vertex. The degree bound then gives exactly one external neighbor at each endpoint.

It remains that every core vertex in C_x has a non-core red neighbor. If C_x meets two components, Lemma 1 makes it exactly the two core vertices u,v sharing a bin. If u has only one non-core red neighbor e, the other red neighbor is core and not in C_x, so both other full bins must contain e. Since e has red degree one and at most two A-neighbors, e would be private to x and would be at distance >2 from v in the other red component (v's unique bin already contains u). Contradiction. Thus u, and similarly v, are each the center of a P3. The other bins must each contain one endpoint of each P3. No endpoint can occur in both bins by the same private-distance argument, proving case 2.

Finally, if C_x lies in a single path and contains no vertex with two core neighbors, it consists of at most the first and last internal vertices of that path. The nonadjacent pair must consist of both such vertices in a path of order >=5. As above, both other full bins would have to contain the same endpoint e at one end of the path, making it private to x, yet at red distance >=3 from the other core vertex and not sharing its bin. Contradiction. This exhausts the possibilities.

**Consequences.** For a maximum packing of minimum residual-edge count, every blue edge joining two core vertices is either red-adjacent, belongs to one of the explicit P6/P3-pair configurations, or belongs to the excluded Petersen graph. All residual cycles and all red paths other than P2 and the specified Petersen-minus-edge P6 configurations are handled by the preceding group accounting. Thus the remaining defect obligation is now a restricted endpoint/gadget accounting problem, not an arbitrary long-path problem. The original unrestricted inequality is not established by this reduction alone.
