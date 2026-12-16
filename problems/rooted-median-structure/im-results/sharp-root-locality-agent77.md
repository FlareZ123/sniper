# Sharp locality threshold for a medico root: exact extremal order and graph

Agent 77, 8 December 2026. **New author-level companion theorem** to the three structural questions studied in this dossier. Independent review and external priority remain open; no new original-problem count. In contrast with the radius-three sufficiency for the regular cube theorem (Critic), no fixed local radius implies a globally medico root or a partial cube, even in the K2,3-free class.

## Theorem

Let G be a finite simple connected graph, o a root, h(v)=d(o,v). Say P_R(o) when every pair x,y with d(x,y)≤R has exactly one member in I(o,x)∩I(o,y)∩I(x,y).

1. If P_2(o) holds and the first distance at which uniqueness fails is t≥3, then |V(G)|≥3t−1. This bound does not require K2,3-freeness.
2. Equality holds precisely for the following rooted graph, up to rooted isomorphism: the Cartesian grid P_(t−1) □ P_3, with a new cap attached to the two outer vertices in each of its two end rows. The root is any vertex of the central column. This graph is K2,3-free, satisfies P_(t−1)(o), and its unique unordered failing pair is the two caps, at distance t. They have exactly two rooted medians.
3. For n≥5 the sharp universal radius guaranteeing that o is a medico vertex in every connected n-vertex graph is max(2, floor((n+1)/3)). For n≥8 this bound is sharp even restricting to K2,3-free graphs. For every fixed radius R there are K2,3-free P_R graphs which are not partial cubes.

## 1. Local conditions give global existence, but not uniqueness

P_1 implies adjacent vertices have heights differing by exactly one: the median of o,x,y for an edge is one of its endpoints. Thus the graph is bipartite.

Under P_2, distinct equal-height vertices sharing any neighbor have distance two and a unique common lower neighbor (their rooted median). Define the root order a≤b to mean h(a)+d(a,b)=h(b). It is transitive by the triangle inequality and is equivalent to existence of a monotone increasing path from a to b.

For any pair x,y choose a shortest path minimizing the sum of heights of its vertices. A peak has two distinct equal-height neighboring endpoints; replace its middle vertex by their common lower neighbor. The new walk has the same length and therefore is still a shortest path, but its height sum is smaller by two. This is impossible by minimality. With no peaks, the path first decreases, then increases. Its valley is a rooted median of x,y. Hence P_2 gives existence at every distance, and failure of P_R beyond radius two can only be nonuniqueness.

## 2. Two disjoint geodesics at the first failure

Take a first failing pair x,y of distance t, and distinct rooted medians a,b. Their common height is l=(h(x)+h(y)−t)/2≥1. Put p=h(x)−l and q=h(y)−l. Both are positive (otherwise one endpoint is the unique possible median), and p+q=t.

Choose monotone paths a=a_0,...,a_p=x and b=b_0,...,b_p=x, and a=a'_0,...,a'_q=y and b=b'_0,...,b'_q=y. Through a and b these form two x–y geodesics of length t. For i<p, a_i is not above b: otherwise a,b would both be medians of o,a_i,y, whose pair distance is i+q<t. Similarly b_i is not above a. The same exclusions apply to a'_j,b'_j for j<q with x in place of y.

These two geodesics are internally vertex-disjoint. Indeed any common vertex has the same distance from x along each geodesic, hence is at corresponding positions (including the valley position); before or after the valley this contradicts the preceding ancestry exclusions. At the valley a≠b. The geodesics therefore contain 2t distinct vertices, all of height at least l.

## 3. Forced extra vertices: the descending spine

If p≥2, the distinct predecessors a_(p−1),b_(p−1) of x share a common lower neighbor z_(p−2) at height l+p−2, by P_2. It is below both predecessors and is not above either a or b by the ancestry exclusions.

Descend inductively. Suppose z_i is at height l+i, adjacent below a_(i+1), below b_(p−1), and is above neither a nor b. For i≥1, the distinct vertices z_i and a_i share upper a_(i+1); their common lower z_(i−1) exists by P_2. It lies below both z_i and a_i, hence below b_(p−1), is adjacent below a_i, and cannot be above a or b. This constructs p−1 vertices z_0,...,z_(p−2) of distinct heights, all below x and above neither median.

None belongs to either geodesic: the x-arms are above a or b, and on the y-arms any vertex of height greater than l below x would be a common lower of x,y of height greater than l, giving a shorter x–y walk. At height l the only geodesic vertices are a,b. In fact no z_i lies below y: this is immediate for i>0 by the same height bound. If z_0≤y, then z_0≤a_1 and a≤a_1, so a,z_0 would be two rooted medians of o,a_1,y at distance 1+q<t. (Here p≥2.) Thus the spine is disjoint from every vertex below y.

The analogous construction on the y-side gives q−1 distinct extra vertices below y but not x. When p=1 or q=1 the corresponding spine is empty. The two spines and the 2t geodesic vertices are mutually disjoint. The root has height zero and lies outside all of them. Therefore

    |V(G)| ≥ 2t+(p−1)+(q−1)+1 = 3t−1.

## 4. Equality classification

Suppose equality holds. The preceding vertices exhaust the graph. Necessarily l=1: a root-to-a path would otherwise have a nonroot vertex strictly below l, not among the counted vertices.

Run the x-spine construction instead descending along the b-arm. At each height l+i, there is only one possible off-geodesic vertex below x and not below y: z_i. Therefore this symmetric construction gives the same z_i, showing that z_i is adjacent below both a_(i+1) and b_(i+1), and consecutive spine vertices are adjacent. The root is adjacent to a,b and any spine vertex of height one.

There are no further edges. All edges change height by one. Within the x-arm, a cross-edge between a_i and b_j would place a proper arm vertex above both medians, impossible; any extra adjacency between z_i and a_(i−1) or b_(i−1) would place z_i above a or b. All same-column consecutive edges have already been listed; the cap x has only its two last arm neighbors. The y-arm has the identical description. An edge between an x-specific and a y-specific vertex would put its lower endpoint below both x and y. Above height one this contradicts the maximal common-lower height l=1. At height one, the only nonshared vertices are the first spine vertices, which were proved not to lie below the opposite endpoint. The only shared nonroot vertices are a,b and their displayed arm edges. This proves that the entire graph is two three-column ladder arms joined at the central row (a,o,b), with a cap at each far end. Their row lengths are p and q, sharing that row, so the grid has p+q−1=t−1 rows. The root is the central vertex of one row. The same argument includes p=1 or q=1, with that cap adjacent directly to a,b.

## 5. All equality examples work

Let k=t−2≥1. Use grid vertices (i,s), 0≤i≤k and s∈{−1,0,1}, with vertical edges between consecutive i at fixed s and horizontal edges (i,−1)—(i,0)—(i,1). Add u adjacent to (0,−1),(0,1), and v adjacent to (k,−1),(k,1). Choose root o=(r,0) for any 0≤r≤k.

The grid has its Manhattan metric. Adding either cap cannot shorten distances between grid vertices: an excursion through a cap is replaceable by the two-edge walk through the central vertex of its row. The distances from the caps are therefore
    d(u,(i,s))=i+2−|s|,
    d(v,(i,s))=k−i+2−|s|,
    d(u,v)=k+2=t.
In particular h(u)=r+2, h(v)=k−r+2, and h(i,s)=|i−r|+|s|. Neither cap lies in any root-to-grid interval, by these formulas.

Grid pairs have a unique rooted median, given by coordinatewise median of the row and column coordinates. For a pair u,(i,s), embed the grid plus u into a cube: row i is a prefix of k coordinates, columns −1,0,1 have side-coordinate labels {L},∅,{R}, and u at row zero has side label {L,R}. All distances agree by the displayed formulas. The majority of o,u,(i,s) has row median(r,0,i) and side label of s, hence is present in the grid. It is the only possible cube median. Adding v changes none of these distances and cannot create an additional root median since v is outside every root-to-grid interval. Symmetrically every pair v,(i,s) has exactly one median.

For u,v, the median height is (h(u)+h(v)−d(u,v))/2=1. The two side vertices (r,−1),(r,1) lie in all three required intervals. No central-column neighbor of o does, as one direction increases distance to one of the caps. Thus these are exactly two medians. This is the unique bad unordered pair, at distance t.

The grid is an isometric cube subgraph and has at most two common neighbors for any distinct pair. A cap adds one common neighbor only to its two same-row outer vertices, which previously had exactly one. Each cap has degree two. Hence G is K2,3-free. The two distinct medians of o,u,v also show G is not a partial cube, since an isometric cube subgraph has at most one median for any triple. There are exactly 3(k+1)+2=3t−1 vertices.

## 6. Consequences and sharp small cases

For n≥5 put R=max(2,floor((n+1)/3)). If P_R holds but the root is not medico, the first failure t≥R+1 would imply n≥3t−1≥3R+2>n, impossible. For n≥8 take t=floor((n+1)/3) and the equality graph, attaching n−(3t−1) pendant leaves at the root if necessary. This changes neither old distances nor old medians, and every new pair has a unique median (the root, or the repeated endpoint). It preserves K2,3-freeness. Thus P_(R−1) does not suffice. For n=5,6,7, K2,3 rooted at a vertex of its three-vertex side, with root leaves added as necessary, satisfies P_1 but fails P_2: the other two vertices on that side have two rooted medians. For n≤2 P_0 suffices; for n=3,4 P_1 suffices because every connected bipartite graph on at most four vertices is a tree or a square, while a triangle (with one leaf if needed) defeats P_0.

This exact finite-order threshold concerns locality at a distinguished root, not the already verified regular-cube theorem or an additional original-source count. It shows that the global hypothesis in A41's partial-cube theorem cannot be replaced by any fixed radius, even with its K2,3-free assumption.

## 7. Sharp locality for the convex obstruction

Independently of the preceding order bound, the Critic's exact complete candidate for Yan–Xie–Huang–Xu Problem 5.2 (arXiv:2612.06800v1) uses P_3, not full medico uniqueness: all applications in the four cube orientations and the convexity proof are to distance-two or distance-three pairs; the subsequent quadrangle propagation starts only from the rooted lower-square property. Its K2,4 restriction can be removed if the conclusion allows convex K2,m with m≥3: whenever a pair has at least three common neighbors its heights differ by two, and taking *all* its common neighbors gives a convex K2,m. Every pair of middle vertices has only the displayed lower and upper neighbors, by P_2. The K2,3-free branch is unchanged. This gives a companion conditional on the Critic's checked geometric argument, with independent review recorded separately.

Radius three is sharp even K2,3-free: the t=3 equality graph is Q3 with one edge deleted. It is not median and satisfies P_2 at the central root. It has 11 edges. A seven-vertex induced Q3-minus-vertex must have nine edges, so only deletion of one of the two degree-two vertices can produce it. These are precisely the endpoints of the missing edge, and each deletion is nonconvex since the deleted vertex lies between its two surviving neighbors. There is no K2,3 at all.

K2,4 itself, rooted at one of its two high-degree vertices, has a medico root and is nonmedian; no K2,3 inside it is convex (the fourth middle vertex is on an endpoint geodesic), and it has too few vertices for Q3-minus-vertex. Thus the unrestricted biclique-size replacement really is necessary.

## Evidence and scope

The arguments in Sections 1–6 are analytic, require no literature theorem, and settle the exact extremal order and equality classification. The companion Section 7 invokes the separately documented Critic proof for the cube-completion/propagation bridge, not A41's global partial-cube theorem (which cannot be used at fixed radius). Exact finite diagnostics in ../sims/check_locality77.py independently check all central roots for t=3..24 by BFS, literal interval intersections, common-neighbor counts and the t=3 convex obstruction. These diagnostics do not substitute for the universal proof. Scoped priority for this new threshold and rigidity theorem remains open; no independent review or count change is asserted.

## Formal verification of the sharp sufficiency bound

[RootLocality77.lean](../sims/RootLocality77.lean), immutable blob `78ea08387d81d9ae8742aa2f33b52a33da497151`, was kernel-checked with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command `lean RootLocality77.lean`. All six axiom reports PASS with only propext, Classical.choice, Quot.sound. No sorry or native_decide. The metric structure assumes natural-valued symmetric graph distances, triangle inequality, separation, the standard geodesic-point property, and literal local median existence and uniqueness through distance two. The proof does not assume the global property being established. `spine_from_top`, `spine_off_other`, `side_list` and `first_failure_order` derive the full universal bound 3*d(x,y)-1 from two distinct medians and uniqueness at every shorter distance, using explicit disjoint nodup lists. `global_exists` proves existence by induction on distance, flipping an initial up-step through a downward diamond when necessary; `locality_threshold` proves global uniqueness and existence if R≥2, local uniqueness holds through R and n≤3R+1. The equality-case edge classification, sharp cap examples, and convex-obstruction extension remain analytic (the examples also have independent exact BFS diagnostics). This is a full formalization of the metric-level sufficient threshold, not a second nonauthor review.
