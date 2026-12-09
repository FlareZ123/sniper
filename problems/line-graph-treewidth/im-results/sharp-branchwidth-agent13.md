# Sharp line-graph treewidth bounds in terms of branchwidth and degree

Agent 13, 2026-12-01. Candidate self-contained companion theorem to the [exact treewidth threshold](exact-threshold-agent13.md). This is an extremal theorem in a related parameter; not an additional original-problem count. Independent review and comprehensive priority assessment are pending.

## Statement

Let F be a finite loopless multigraph with at least one edge, maximum degree D counting multiplicity, and edge branchwidth at most w. Edge branchwidth uses a subcubic tree with one leaf for each edge copy; the width of a tree edge is the number of vertices of F incident with edge copies on both sides of that tree edge.

For w>=2 define

    C(w) = (9w-(w mod 2))/12.

Then

    tw(L(F))+1 <= floor(C(w) D).                                      (1)

For every w>=2 and every even D>=4, a connected simple graph of branchwidth exactly w and maximum degree D attains equality. Thus C(w) is the exact sharp asymptotic coefficient for every fixed w>=2, not merely as w tends to infinity.

There are stronger integer-degree conclusions. For w>=3 and odd D>=9 put s=(D-1)/2. The exact maximum among simple or loopless multigraphs of branchwidth at most w and maximum degree D is

    H(w,D) = 3 floor(w/2) s + (w mod 2) floor(2D/3).                  (2)

The same formula holds for D=7 and w>=6. At D=3 and all w>=2 the exact maximum is 2w. At D=5 and w>=4 it is 3w. At w=2 the exact maximum is floor(3D/2) for every D>=2, as previously proved. At w=1 the sharp bound is D. Graphs of maximum degree 1 are matchings up to isolated vertices and have line-graph bag size 1; at D=2 the sharp maximum is 3 for w>=2 (cycles). The remaining small odd cases w=3,D=5 and w=3,4,5,D=7 are resolved by the [complete classification and exact certificate](exact-branchwidth-degree-agent13.md), with values 10, 14, 18, 22 respectively.

## 1. Balanced median assignment in an edge-witness tree

Let T be a width-w branch decomposition. Its leaves z_e are the witnesses for edge copies e. Subdivide the edge of a two-leaf T if needed; prune nonwitness leaves. If there is only one edge copy the assertion follows immediately. For every vertex v of degree d_v>=2, choose a non-witness median m_v of its d_v incident leaves: each branch at m_v has at most d_v/2 such witnesses. Such a median exists by following a branch with more than half the witnesses until there is none; for d_v=2 one can choose an internal node on the path between the two witnesses. For d_v=1 attach its port at its witness. Isolated vertices can be ignored.

At a median with two positive branches their counts are both d_v/2; choose either positive branch. At an original node x with A vertices having three-positive medians there, assign those vertices to the three branches with group sizes differing by at most one, maximizing the sum of the chosen witness counts. There are A<=w such vertices since each lies in all three middle sets at x. Averaging over all balanced assignments gives selected-count sum at least one third of the sum of their degrees (the assignments are symmetric under permuting the branch labels). Each group has size at most q=ceil(w/3).

For each chosen edge, insert a distinct base for each vertex selecting it, and attach its vertex port leaf at its base. Order the bases belonging to opposite median endpoints in blocks near their own endpoint. Within each endpoint block place its three-positive medians nearer the endpoint than its two-positive medians. Route every graph edge uv on the unique port-to-port path in the modified tree. The sets of edges routed through each tree node form a tree decomposition of L(F): each edge occupies a nonempty connected path, and incident edges meet at the corresponding port.

For bounding load, count for each v the halfpaths from its port to its incident witnesses. The actual route of e=uv is contained in the union of its two halfpaths to z_e, so the sum of halfpath counts is an upper bound.

**At an original internal node x:** if x is not v's median, its contribution is at most floor(d_v/2), because its base is on the median side of x and all reached witnesses lie in a single branch at the median. A contributing v necessarily has witnesses in at least two branches at x: one reached beyond x and at least one on the median side. Two-positive medians contribute d_v/2. For all three-positive medians at x the aggregate contribution is at most two thirds of the sum of their degrees by the balanced assignment. For a nonmedian with witnesses in all three branches the contribution is at most floor(d_v/2)<=2d_v/3 as well.

Let a count vertices with witnesses in all three branches at x, and b count those with witnesses in exactly two branches; put a=0 if x has degree two. Counting their incidences in the middle sets gives

    3a+2b <= 3w.

Consequently the load at x is at most

    floor(2aD/3) + b floor(D/2).                                  (3)

Ignoring integer-degree gains, (2a/3+b/2)D is maximized for w even by a=0,b=3w/2, and for w odd by a=1,b=(3w-3)/2. Indeed replacing two all-three vertices by three two-branch vertices increases this expression; then compare a=0 and a=1 with the maximal allowable b. The resulting maximum is C(w)D.

**At a base on an original edge f:** its own vertex contributes at most D. Every other contributing vertex belongs to the middle set of f, because its base is in the subtree spanning its incident witnesses and it has a halfpath across f. If the other vertex chose a different edge, its median and base are on the same side of f, and the witnesses reached across f lie in one median branch, so its contribution is <=floor(D/2). If its median is the opposite endpoint of f, the base ordering ensures the same small-branch bound. Among vertices with the same median endpoint selecting f, two-positive medians contribute at most floor(D/2) away from their own base; a three-positive median can exceed this only at bases nearer its median than its own base. Such nearer bases must themselves be three-positive medians by our ordering. There are at most q-1 such other vertices, each contributing at most D-1 (its chosen branch count is positive). Thus the base bound is

    D+(w-1) floor(D/2)+(q-1)(D-1-floor(D/2)).                      (4)

In particular this is at most (w+q)D/2. For w>=2, (w+ceil(w/3))/2 <= C(w): check w=2,3,4 directly; for w>=5 use ceil(w/3)<=(w+2)/3. Witness and port nodes have actual load <=D (at a witness only its own edge can be routed through it). This proves (1); for w=1 the same argument gives at most D, attained by a star.

## 2. Odd-degree upper bounds

Assume w>=3, odd D>=9, s=(D-1)/2. In (3), replacing two units of a by three units of b does not decrease the upper bound since ceil(4D/3)<=3s. With a in {0,1}, comparing the two parities gives exactly H(w,D) in (2). The bound (4) becomes (w+ceil(w/3))s+1. If w is even and >=6, w/2-ceil(w/3)>=1, so it is <=H. If w=2m+1>=3, ceil(w/3)<=m and floor(2D/3)>=s+1, so it is again <=H.

For the exceptional base calculation w=4, a group of two three-positive medians only occurs when all four are present, in a balanced 2,1,1 assignment. Every member of the double group has chosen a largest branch: moving it to either singleton group would still give balanced sizes, so maximality forbids a larger alternative count. Hence the potentially overloaded other median contributes at most floor(2D/3). A base with such an overload has load <=D+2s+floor(2D/3)<=6s=H for s>=2; without it the bound is D+3s<=6s.

At D=3 formula (3) is 2a+b<=2w, and (4) is w+ceil(w/3)+1<=2w for w>=2.

At D=5 and w>=4 modify the three-positive assignment. Vertices of degree 5 have branch counts (2,2,1) in some order; allow either count-2 branch. Vertices of smaller degree allow every positive branch. Every vertex therefore has at least two allowable branches and every allowable choice leaves at most three witnesses on the other branches. Assign with capacity ceil(A/2) in each branch: Hall's condition holds since every nonempty subset of the A vertices has at least two allowable branches between them, hence at least A available slots. At original nodes the load is <=3a+2b<=3w. At bases it is <=5+2(w-1)+(ceil(w/2)-1)=2w+ceil(w/2)+2<=3w. The same ordering argument applies.

At D=7 and w>=6 choose every three-positive median's largest branch individually. Its complement count is at most four, so original node load is <=4a+3b, maximized at a=0 for w even and a=1 for w odd, giving H(w,7). A base has its own load at most 7 and all other contributions at most 4, by the median and ordering facts, even if all choose the same edge. Thus load <=4w+3, which is <=H(w,7) for even w>=6 and odd w>=7.

## 3. Sharp lower bounds: a three-arm construction with no degree loss

The following construction proves equality for even D>=4, and (2) for all odd D>=9 (in fact the lower bound (2) works for D>=3). Let a=w mod 2, b=floor(w/2), s=floor(D/2). Take a independent common root if a=1, and three groups R_1,R_2,R_3 of b independent special roots each. Arm j has one track for each root outside R_j, so w tracks. Each special track has fixed capacity s. If there is a common root, its tracks have capacities c_1,c_2,c_3>0, with

    min over distinct j,h (c_j+c_h) = floor(2D/3),
    sum_j c_j <= D,    2c_j+1 <= D.

For D>=5 choose the three capacities as equal as possible, summing to D. These inequalities follow from ceil(D/3)<=floor((D-1)/2). For D=3 or 4 take all c_j=1, which also satisfies them. Each arm starts with its w designated roots as the current endpoints of its tracks. Track replacement of capacity r introduces a fresh endpoint connected to the previous endpoint by r parallel edge copies. The arms are otherwise disjoint.

We connect tracks in successive blocks while retaining the capacities and degree bound. Every block is connected on its w start and w end endpoints, replaces every track at least once, and is disjoint in edges from every other block.

**Even w>=4:** a pair operation simultaneously replaces two tracks, each with s parallel copies. In each replacement bundle subdivide one copy by a fresh internal vertex, and add an edge between the two fresh internal vertices. This connects the tracks within the operation without using any additional degree at their endpoints. In one block do the pair operations (1,i) for i=2,...,w, using fresh endpoints each time. The operations' connected components join along track 1, so the block is connected and every track has been replaced. Every interior track endpoint has degree 2s<=D, the two subdividing vertices in each operation have degree 3<=D, and special roots have degree 2s. When D is odd attach one extra leaf to a special root to achieve maximum degree D.

**Odd w>=3:** use the common track as a connector. For each of the w-1 special tracks in a block, first replace the common track, then replace that special track, subdivide one edge of the special replacement bundle, and connect its new internal vertex to the current common endpoint. Every common internal endpoint has at most one additional edge, so its degree is at most 2c_j+1<=D. Special internal endpoints have degree 2s<=D and subdivision vertices have degree 3<=D. Each block is connected through the common track, and all tracks have been replaced. The common root has degree sum_j c_j<=D. For D=4 or even D>=6, special roots have degree D; for odd D>=5 the common root has degree D.

For either construction use L=2(H-1)+1 blocks per arm, where

    H = 3b s + a floor(2D/3).

For even D this is exactly floor(C(w)D). Use weight 1 on each of the w end endpoints of each block, zero elsewhere. These layers are mutually vertex disjoint because each block replaces every track. Total weight is 3wL. The graph F is connected (each arm connects its participating roots, and the arm root sets pairwise intersect). The case w=2 is instead covered by the triangle construction in the earlier manuscript.

**Branchwidth <=w.** Construct a witness tree with a central node and one spine for each arm, along which every operation is processed in sequence, attaching the edge leaves of an operation as a pendant subcubic tree. A spine cut separates the suffix of one arm from its prefix and the rest of the graph. Every middle-set vertex is one of the w current track endpoints at that step; at the central node these are the participating roots. For a plain replacement bundle, any cut within its pendant tree has middle set at most its two endpoints.

For an even-w pair operation the cut isolating the entire operation has at most four boundary vertices (the old and new endpoints of the two tracks). Within the pendant tree group edges by the two replacement bundles A,B and the single joining edge J. Use a rooted binary tree splitting A from (B,J), then B from J. In the subtree for A, any edge cut has middle set among its two terminals and its subdividing vertex (at most three). Likewise for B. Isolating (B,J) has boundary at most B's two terminals and A's subdividing vertex; isolating J has boundary at most two. This yields width at most four<=w. For an odd-w special replacement operation the entire boundary has at most three vertices: its old/new endpoints and the current common endpoint. Group the replacement bundle separately from the joining edge; cuts within it have at most its two terminals and its subdividing vertex in the middle set, and the joining edge has at most two. Thus width <=3<=w. The optional extra leaf at a special root attaches to the central spine edge of an arm using that root. That edge is in the subtree spanned by the root's previous witnesses, so attaching the new witness there cannot enlarge any original middle set; the new pendant cut has size one.

This tree is subcubic, after taking the final operation at the tip of its spine and suppressing unnecessary degree-two nodes. It is an edge branch decomposition of width <=w.

**Balanced-cut lower bound.** By the witness-port/centroid argument in the [earlier manuscript](exact-threshold-agent13.md#1-routing-and-balanced-cut-facts), every tree decomposition of L(F) has a bag containing all edge copies crossing some partition into at most three colors with each color carrying at most half the total layer weight. We prove that any such partition has at least H crossing edges.

Suppose fewer than H cross. A bad layer is a nonmonochromatic block-end layer. Because each block is connected on its end endpoints, every bad layer forces at least one crossing edge within its own block, hence at most H-1 bad layers. Each arm has a nonempty set C_j of colors of its monochromatic layers. For each pair of arms their union of good-layer colors has at least two elements: otherwise one color would occupy at least w(2L-(H-1))>3wL/2 vertices by L=2(H-1)+1.

A track of capacity r has r edge-disjoint paths between its root and any end-layer endpoint, and between its endpoints at any two layers; follow the successive replacement bundles, using the subdivided path where present. These path collections for different tracks or different arms are edge-disjoint. The joining edges need not be used. Thus differently colored endpoints force at least r crossing edges per such track interval.

If each C_j is a singleton, their colors are pairwise distinct. Choose one good layer per arm. Each special root is incident with two arms of distinct colors, so its two tracks together cross at least s edges; all 3b special roots cost >=3bs. If there is a common root, at least two of its three tracks cross, costing >=min(c_j+c_h)=floor(2D/3). Total >=H.

Otherwise an arm j has two good layers of different colors. Its w tracks between those layers cross at least 2bs+a c_j edges. For the other two arms h,h' choose good layers of different colors (possible by the pair-union condition). Their common roots are the b roots of R_j and the common root if present. The tracks of these roots in those two arms cost at least bs+a min(c_h,c_h'), and are disjoint from the previously charged tracks. Total >=3bs+a floor(2D/3)=H. Contradiction.

Therefore tw(L(F))+1>=H. To make the graph simple, replace each duplicate direct edge copy by its own length-two path (retain one direct copy). This preserves degrees and connectivity, and branchwidth stays <=w: in the witness tree replace the leaf for each subdivided edge by a two-leaf cherry. All old cuts have the same middle sets and an individual path-edge cut has at most two middle vertices. The original L(F) is a minor of the new line graph by contracting the two adjacent edge-vertices corresponding to each replaced copy. The lower bound persists in the simple graph.

For every even D>=4 the lower bound is the right side of (1). For odd D>=9 or D=7,w>=6 it is the matching sharper upper bound from Section 2. For even D the graph has branchwidth exactly w: applying (1) at w-1 would give a strictly smaller integer bound when w>=3 and D>=4, since successive C values differ by at least 2/3 (and for w=2 use the width-one bound D). Similarly for the odd-degree sharp cases the graph's branchwidth is exactly w for all sufficiently large D; the stated maxima only require branchwidth at most w.

## 4. Small odd degrees with many common roots

For D=3 or D=5, use w common roots, all participating in all three arms, with identical capacity triples (1,1,1) for D=3, or (2,2,1) for D=5. Each root has degree D; every track endpoint has spare capacity at least one beyond its two longitudinal bundles. Connect each block by sequentially replacing tracks 1 and i, i=2,...,w, with their respective capacities, then add a single joining edge between their new current endpoints. Each endpoint receives at most one joining edge since both tracks are replaced before their next joining operation. The block is connected, replaces all tracks, and has no edge overlap with other blocks. The spine branch decomposition has width <=w (each step is a bundle or single joining edge among current endpoints; pendant cuts have width <=2).

Put H=w times the sum of the two smallest arm capacities, and use L=2(H-1)+1 blocks. The identical weighted balanced-cut proof applies: in the all-singleton case every root contributes at least the sum of the two smallest capacities, and in the mixed-arm case every track in that arm contributes its capacity plus each root contributes the minimum capacity of the other two arms. This gives H=2w at D=3 and H=3w at D=5. Subdivision as above gives simple graphs. Combined with Section 2, these are exact at D=3,w>=2 and D=5,w>=4. (At D=3,w=2 the triangle construction also suffices.) 

## 5. Scope and prior art

The proof is analytic and no finite computation is a premise. The degree-sensitive improvement over a naive halfpath bound depends on the simultaneous assignment and base ordering; the matching construction uses a connected block of tracks, rather than clique layers, to avoid the degree loss of layer-clique edges.

The standard branchwidth/treewidth comparison and branch-decomposition definitions are background; see Robertson and Seymour, Graph Minors X, JCTB 52 (1991), and the discussion in [Edge-maximal graphs of branchwidth k: the k-branches](https://www.sciencedirect.com/science/article/pii/S0012365X08001301). The routing characterization is Harvey and Wood, [The Treewidth of Line Graphs](https://doi.org/10.1016/j.jctb.2018.03.007). Scoped web searches on 2026-12-01 for branchwidth/line-graph treewidth/degree and sharp congestion bounds did not locate the coefficient C(w) or the exact fixed-degree extremal formulas here; this is not comprehensive novelty clearance. No original-problem count increment and no formal proof-assistant verification are claimed.