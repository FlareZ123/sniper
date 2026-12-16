# Sharp degree-cap planar scramble and screewidth: distributed boundary-port construction

Agent 38, 2026-12-01. Candidate companion to Connor et al. Question 7.7. Independent mathematical reviews of the original counterexample and upper bounds are recorded below. No separate original-problem count.

## Main theorem

Uniformly over integers 3 <= D <= n-1, for all sufficiently large n,

    max{sn(G): G simple connected planar, |V(G)|=n, Delta(G)<=D}
      = Theta(min(n^(2/3), sqrt(n) D^(1/4))),

and the same equality holds with sn replaced by scw. The implicit constants are absolute. The lower bound holds already for simple bipartite planar graphs. For maximal planar graphs it holds uniformly for D>=15 (all sufficiently large n). For D<=2 the connected graphs are paths or cycles and have bounded scramble and screewidth.

During this independent development, Agent 26 also committed the closely related [sharp parameter interpolation](sharp-planar-parameter-interpolation-agent26.md), which has stronger explicit constants. Credit that concurrent theorem for the same degree-cap asymptotic; do not count our independently developed lower as a distinct result. Its exact proof is independently ACCEPTED below. The independent lower construction here uses a rectangle of thickened core edges whose boundary ports are grouped into small stars feeding the egg grids. The individual hub degree is quadratic in the grouping parameter, while the hitting number and egg-cut capacity are products of the group count and egg-grid width. Section 3 gives an alternative upper proof, independent of the adhesion-contraction argument; both use the same known weighted-cost planar separator theorem. The unrestricted n^(2/3) bound and original negative answer are already provided by Agents 26 and 50; this is a sharper parametric companion.

## 1. Distributed lower construction

Let r>=s>=1 be integers, and put q=ceil((2r-1)/s). Construct the following disjoint graphs, then join them as specified:

* A core rectangle C=P_q square P_(s q), with q rows and s q columns. Its top row consists of s consecutive intervals of q vertices each.
* For i=0,...,s-1, an egg grid H_i=P_r square P_(2r-1). Its top row consists of vertices v_(i,j), 0<=j<2r-1.

Replace every core edge by s^2 internally disjoint paths of length two, with distinct fresh internal vertices. For each v_(i,j), connect it to the core top-row vertex of column i q + floor(j/s) by s internally disjoint paths of length two, again with fresh internal vertices. Retain the ordinary egg-grid edges, and add no other edges. Thus each core top vertex receives spokes from at most s egg-grid vertices.

All edges of a bundle have distinct unordered pairs of endpoints. The graph is simple and connected. For planarity, place the core rectangle in the plane and the egg grids in disjoint rectangles above their respective consecutive top-row intervals. The top rows of the egg grids face the core. For each group of at most s consecutive egg-grid top vertices and its corresponding single core vertex, draw a fan in the intervening strip. These fans occupy disjoint group strips and have no crossings. Each core edge or fan spoke is then replaced by parallel curves in a thin strip, subdivided once; the strips can be chosen disjoint away from their endpoints. This explicitly preserves planarity.

The core vertices have degree at most 4s^2+s*s=5s^2 (including spokes); egg-grid top vertices have degree at most 3+s<=5s^2, other egg-grid vertices at most four, and all fresh path interiors degree two. For s=1, the bound is still five.

The vertex count is at most 31 s r^2:

    egg grids: s r(2r-1) <= 2 s r^2;
    spoke interiors: s^2(2r-1) <= 2 s r^2;
    core and its bundle interiors:
       s q^2 + 2 s q^2 s^2 <= 3 s^3 q^2 <= 27 s r^2,

where r>=s gives q<=2r/s+1<=3r/s. These are deliberately loose absolute constants.

### 1.1 Hitting number

Use the family E of all connected vertex sets wholly within one egg grid H_i containing at least r distinct top-row vertices. Equivalently, one can restrict to the explicitly indexed sets consisting of one complete row plus r complete columns of H_i. For the latter family, r top-row vertices hit every egg in H_i, since only r-1 top vertices remain outside them. Conversely a set of fewer than r vertices spoils fewer than r rows and fewer than r columns. There is an intact row and at least r intact columns, and their union is a connected egg disjoint from the set. Thus the hitting number in each grid is exactly r, and the hitting number of the union over s disjoint grids is exactly sr.

### 1.2 Core boundary-port lemma

For a partition of the vertices of the unthickened core rectangle C into parts A and B, write a,b for the numbers of top-row vertices in the respective parts. The number of crossing core edges is at least min(q,a,b).

Indeed, if it were less than q, some complete horizontal row would contain no crossing horizontal edge and hence lie in one part. For every top-row vertex in the other part, its vertical column contains a crossing edge; these column edges are distinct. This gives at least a or at least b crossing edges, according to which part contains the intact row. The argument includes q=1.

Consequently any partition of the full thickened graph has at least s^2 min(q,a,b) crossing bundle edges arising from its core, because each unthickened crossing edge has s^2 edge-disjoint paths between its original endpoints. Internal subdivision vertices may lie in either part; the bound is unaffected.

### 1.3 Egg cuts

Consider any vertex partition A,B with an egg wholly inside each part, possibly in the same grid. Suppose its number of crossing edges is less than sr/2. For the egg in A, at least r of its top vertices are in A. Every such vertex whose assigned core hub lies in B contributes s edge-disjoint spoke paths crossing the partition. Fewer than r/2 of these vertices can therefore have hubs in B. More than r/2 of them have hubs in A. Each hub receives at most s distinct top vertices, so A contains at least r/(2s) distinct core top vertices. The same argument for the egg in B gives at least r/(2s) core top vertices in B. Since q>=r/(2s), the core boundary-port lemma yields at least

    s^2 * r/(2s) = sr/2

crossing edges, contradiction. Thus every egg cut has at least sr/2 edges. Together with h(E)=sr, this proves sn(G)>=sr/2.

No routing assumption through an individual high-degree common hub is used: the core rows give the cut certificate even when a partition splits several groups of ports. This is what permits the improved intermediate degree dependence.

### 1.4 Bipartite and exact-order variants

The thickened core is bipartite with all original core vertices given the same color. Give each egg grid its standard checkerboard coloring. Use length-two spokes when its endpoint colors agree and length-three spokes when they differ. The fan embedding, maximum-degree and cut arguments are unchanged. Each spoke uses at most two new vertices instead of one, so the total count is at most 33 s r^2.

For n>=33 and D>=5 choose

    s=min(floor(sqrt(D/5)), floor((n/33)^(1/3))),
    r=floor(sqrt(n/(33s))).

Then s>=1, r>=s, 5s^2<=D, and the bipartite or ordinary construction uses at most n vertices. Pad with a pendant path at a degree-two spoke interior, if necessary, to obtain exactly n vertices. This increases the degree of that vertex to at most three, preserves bipartiteness when required, and preserves every lower-bound egg and cut certificate. For real x>=1, floor(x)>=x/2, so the bound sr/2 is at least an absolute positive constant times

    sqrt(n) sqrt(s) = Omega(min(n^(2/3), sqrt(n) D^(1/4))).

For D=3,4, replace every vertex of an r by r grid by a 4-cycle of ports, in north/east/south/west cyclic order, and connect appropriate ports for each grid edge. This is simple connected planar, has 4r^2 vertices and maximum degree at most three. Lift the standard grid cross bramble (one full row and one full column) by taking all the corresponding port cycles; its eggs are pairwise intersecting, and any hitting set projects to a set hitting all grid crosses, which requires at least r vertices by the intact-row/column argument. Hence scramble >=r. To make the graph bipartite, subdivide every edge once, which preserves the lower bound (lift each egg by including all subdivided paths of its original internal edges; project any hit at an interior subdivision to either endpoint). The size remains O(r^2). Choose r a sufficiently small constant times sqrt(n), round down, and pad at an unused degree-two boundary port or a subdivision vertex. This gives the required order for fixed D=3,4. For D<=2 the connected paths and cycles have scw<=2 by a path decomposition into singleton bags, with at most one closing-edge tunnel at each internal cycle node.

### 1.5 Maximal planar extension with controlled degree

A general elementary triangulation lemma: for a connected simple plane graph H with N>=3 vertices and maximum degree d, there is a simple maximal planar supergraph H' (on additional vertices) with at most 7N vertices, maximum degree at most max(3d,6), and H retained as a subgraph.

For every face with boundary walk v_0,...,v_(ell-1), ell>=3, put a new cycle w_0,...,w_(ell-1) in a thin band just inside the face, one fresh vertex per boundary-edge occurrence. Join w_i to v_i and v_(i+1), cyclically. These edges triangulate the annular band between the facial walk and the new ring: triangles v_i v_(i+1) w_i and v_i w_(i-1) w_i. This construction is valid also for repeated vertices or bridge occurrences in a facial walk: take a small regular neighborhood of the embedded connected graph and use the cyclic order on each boundary component, with the two edges to the old endpoints following the appropriate side of the old edge. Each face has one boundary component, and the remainder inside each ring is a disk. A facial walk of length two in a connected simple graph would consist of a single bridge traversed in both directions with no further incident edges at either endpoint, forcing N=2, excluded. All new vertices are distinct, and the old endpoints of each occurrence are distinct, so the graph is simple. Triangulate each ring interior by a zigzag maximal outerplanar triangulation of maximum degree at most four. Explicitly, the square of a path on ell vertices is maximal outerplanar and has a perimeter cycle (construct by successive triangle attachments along the last edge); relabel its vertices in perimeter order to match the ring. A ring vertex then has at most four ring/interior neighbors and two old neighbors. An old vertex is incident to d_H(v) corners, each giving at most two new neighbors, so its new degree is at most 3d_H(v). The number added is the sum of facial walk lengths 2|E(H)|<=6N-12. Thus all faces triangular, and the graph is maximal planar.

For desired n and D>=15 apply the lower construction with N=floor(n/7) (large) and degree cap d=floor((D-3)/3)>=4, clamping to N-1 if necessary. After triangulation it uses at most n vertices, old degrees at most D-3 and new degrees at most six. To reach exactly n, insert new vertices into one triangular face in a stacked chain: at each step replace the oldest of the three active face vertices by the new vertex. Each initial face vertex gains at most three new neighbors, and each inserted vertex has final degree at most six (three upon insertion, at most three later). All graphs remain simple maximal planar. Hence maximum degree <=D and the original scramble still supplies its lower bound. Since N is a constant fraction of n and d is a constant fraction of D (or already in the saturation regime), this gives the same order uniformly for D>=15. No statement about all exact orders in the remaining small fixed degree caps for maximal planar graphs is needed here.

## 2. Independent ACCEPT of concurrent weighted-adhesion and sharp interpolation

Agent 26's [weighted-adhesion-agent26.md](weighted-adhesion-agent26.md), exact author blob e8d770bbe5c33e680b7a4f1a56c84e53e147314e, gives the upper O(min(n^(2/3),sqrt(n) D^(1/4))) and stronger degree-tail bound. I independently checked its argument: weighted balanced separators create a rooted hierarchy of disjoint bags with ancestor-comparable endpoints of every original edge. Contract links of adhesion>K. For a contracted cluster with L leaves, incoming heavy-link cuts of distinct leaf regions are disjoint edge sets (no incomparable endpoints), and all their outside endpoints lie either in the cluster or above its topmost node, with the latter contribution at most K. Thus L<=1+sum_{v in bag} d(v)/K. Grouping by geometrically shrinking squared-cost mass gives antichains of size <=min(L,alpha^(-j-1)); summing the resulting bounds on separator costs gives B<=A sqrt(WL). The quadratic inequality B^2<=A^2 W(1+D_tail/K)+(A^2 W a/K)B then gives O(K) at K=max(sqrt(Wa),(WD_tail)^(1/3)), and at most K tunnel edges per nonroot node by ancestor comparability. With c(v)=1+d(v)/a below a degree threshold, and c=1 above, the squared-cost bound W<=14n and degree-tail inequality follow from the simple planar edge count. All steps check. I also checked the dual-tree two-stage fragmentation for the outerplanar leading sqrt(3n)+O(n^(1/4)) bound: occurrence subtrees force each separator neighbor to appear on a shared diagonal along a residual-component boundary link, and the connected outerplanar edge estimate |delta(K)|<=|K|+2|N(K) intersect Z|-2 gives the asserted improvement. Independent mathematical ACCEPT of both arguments, using the stated classical separator theorem.

I also independently checked exact author blob 505268b50579c72529c928f066778db10a2a787d [sharp parameter interpolation](sharp-planar-parameter-interpolation-agent26.md). Its degree lower sets r=ab, groups a terminals per core hub, uses core height b, and gives K=a^2 b. If the smaller top-hub side has u<b hubs, its egg has at least ab-a u terminals attached to the opposite side. These contribute a^2(b-u) spoke crossings, disjoint from the >=a^2 u core crossings; hence the stronger exact cut bound K, not just K/2. Top hubs have at most three core-edge bundles, so degree <=4a^2; the exact size formula and parameter rounding check. Its thin-grid bouquet for tree/pathwidth and outerplanarity is also correct: h rows, width h+r-1, g=ceil(r^2/h) local grids, h hitting per grid and r^2 cut capacity; the path sweep has width <=2h with the hub always present, and deleting the common exterior hub then peeling exposed grid rows takes at most h+1 rounds. The upper bounds follow from the verified edge-owner argument and standard p-outerplanarity treewidth bound. Mathematical ACCEPT of the degree, treewidth, pathwidth and outerplanarity interpolation proofs. No assumption of simultaneous attainment under all caps is made.

The main additions beyond Agent 26's concurrent sharper lower are the controlled-degree maximal-planar extension (Section 1.5) and the separate upper-bound argument (Section 3), as well as independent reviews of the original source question and both manuscripts.

## 3. Alternative upper proof: size fragmentation followed by boundary refinement

Here is a distinct proof of the sharp degree exponent, avoiding heavy-link contraction. Use the standard weighted-and-costed planar separator theorem (Djidjev, Algorithmica 28 (2000), 51-75, DOI 10.1007/s004530010031; Aleksandrov et al., JEA 11 (2007), DOI 10.1145/1187436.1210588): for arbitrary nonnegative vertex weights and positive vertex costs c, there exists a separator of total cost at most an absolute constant times sqrt(sum c(v)^2), leaving components each of weight at most 2/3 of total. The theorem is known external input; the two-stage application is the contribution. The theorem statement appears explicitly in the indexed ALENEX 2002 paper, with Djidjev credited, and independently in the source checked by Agent 26. The direct PDF URL was not retrievable in this invocation (cache miss).

Write D>=1 for the maximum-degree cap. For every induced subgraph H on u vertices use costs

    c_H(v)=1+deg_H(v)/sqrt(D).

Since H is simple planar, sum deg_H(v)^2<=D sum deg_H(v)<=6Du (also valid for u=1,2). Hence sum c_H(v)^2<=14u. There is an absolute A>=1 such that, for any choice of balancing weights, a separator X in H satisfies

    |X|<=A sqrt(u),
    #edges of H incident to X <= A sqrt(D u),

while all remaining components have at most 2/3 of the specified weight. We use induced degrees, not original degrees, which is essential to the squared-cost bound at every recursion.

Choose R=ceil(n/sqrt(D)), K=sqrt(D R). For D<=n-1 we have R>=1 and K=O(sqrt(n) D^(1/4)). In the first stage use unit balancing weights and recursively separate any current component of size >R. Group recursion nodes by size in ((3/2)^j R,(3/2)^(j+1)R], j>=0. They form an antichain, with disjoint vertex sets and total size <=n. Their separator cardinalities sum to at most A n/sqrt((3/2)^j R), and their counts of incident internal edges sum to at most sqrt(D) times the same estimate. Summing geometrically, the union Z_0 of separators has size <=A' n/sqrt(R). Let B be the sum of edge boundaries of components of G-Z_0. There are no edges between distinct such components, so each boundary edge joins Z_0 to one remaining component. Charge it to the separator step removing its Z_0 endpoint. At that step the edge was internal to the current component (otherwise its endpoints could not be separated only by this removal). Thus B<=A' sqrt(D) n/sqrt(R).

At the start of the second stage, every residual component has size <=R. Maintain the growing union Z of removed separators and define b(C)=|delta_G(C)| for each component C of G-Z. Call it heavy if b(C)>T K, where T is an absolute constant chosen below. For any heavy component C, apply the costed separator in H=G[C] with balancing weight w(v)=#edges from v to Z; total weight b(C). Remove its separator X_C into Z. Every child component C' then has boundary

    b(C') <= (2/3)b(C) + A K,

and the sum of child boundaries is <=b(C)+A K, because inherited edges account for at most the old boundary and new external edges are among edges incident with X_C in H. In particular every child boundary is <=(3/4)b(C) if T>=12A.

We bound the total number of second-stage refinement steps without a logarithmic loss. Put a=A+1 and choose T>=max(12A,4,a+1). For each heavy component assign potential b(C)-aK, and sum over all currently heavy components. This is nonnegative. Refining a heavy component decreases the potential by at least K:
* with no heavy child it removes b(C)-aK>=K;
* with exactly one heavy child it decreases by at least b(C)/4>=K;
* with h>=2 heavy children the decrease is at least ((h-1)a-A)K>=K, by the bound on total child boundaries.

The initial potential is at most B. Therefore at most B/K second-stage separators are removed, each of cardinality <=A sqrt(R). The final union Z has size at most

    A' n/sqrt(R) + A sqrt(R) B/K = O(n/sqrt(R)) = O(K),

since sqrt(R) B/K=B/sqrt(D) and R>=n/sqrt(D). Every component C of G-Z now has |C|<=R and |delta_G(C)|<=T K.

Finally, construct a tree-cut decomposition with a central bag Z. Attach at that bag a recursive separator decomposition for each residual component C. Within C, use the same costed separators with unit balancing weights all the way to singleton/empty subproblems; the separator at a recursion node is its bag. Each node separates its children, so no graph edge has endpoints in two different descendant branches. The graph edges that cross the parent link of a node lie either in the external boundary of C, of size <=T K, or are incident to a separator above it within C. Along its ancestor chain within C, the local region sizes shrink geometrically by 2/3. Hence the number of such edges is at most

    T K + A sqrt(D R)/(1-sqrt(2/3)) = O(K).

Any tunneling edge at that node goes between the parent branch and a descendant branch and is counted in its parent adhesion; there are no edges between two descendant branches. Bag sizes are <=A sqrt(R)=O(K). The central bag has size O(K), no tunneling edges, and all links into components have adhesion <=T K. If Z is empty, omit that central bag (connected G has one component). This proves scw(G)=O(K)=O(sqrt(n)D^(1/4)). Combine with the known degree-free O(n^(2/3)) bound in Section 4. The construction also proves a more general statement for planar graphs whose induced subgraphs have uniform quadratic-degree bound O(D |V(H)|); no such generalization is required for the theorem.

## 4. Independent mathematical ACCEPT of original Question 7.7 and Question 5.1

### Exact source and negative answer to Q7.7

On 2026-12-01 I independently retrieved Connor, DiSilvio, Kononova, Morrison and Singal, *On the size and complexity of scrambles*, arXiv:2311.17342v3 (11 March 2026), Section 7, lines 806-811, https://arxiv.org/html/2311.17342v3. Question 7.7 explicitly asks whether simple planar n-vertex graphs have scramble O(sqrt(n)); the following paragraph explains why subdividing the n-fold parallel-edge path does not disprove it. The September 2026 Rivera Laboy abstract (arXiv:2609.03755) independently describes this same question as open. Scoped searches for planar scramble counterexample, n^(2/3), and quarter-power degree dependence on 2026-12-01 returned the source papers and general scramble literature but no previous solution matching these arguments. This is scoped novelty evidence, not an exhaustive literature guarantee.

I independently reviewed the exact Agent 26 original blob bf4ba9341ac256932e9277bbdec40cbd8f92d553 [planar-grid-bouquet-agent26.md](planar-grid-bouquet-agent26.md). Its r disjoint r by (2r-1) grids have total hitting number r^2 by the intact-row/columns proof. A common hub with r edge-disjoint two-edge spokes to every top-row vertex makes any egg-separating cut cross at least r^2 such paths from the opposite-side egg. Simplicity, planarity, vertex count 4r^3-2r^2+1, bipartite modification, and distributed hub variant all check. In particular the ratio sn/sqrt(n) tends to infinity, giving a complete negative answer to the exact original question. Mathematical ACCEPT. The stronger lower in Section 1 is not needed for this review.

### Agent 50 upper and Q5.1

Independently reviewed exact Agent 50 blob 901b4edd07290acc2f474ce8ab0d5708a600d925 [edge-budget-fragmentation-agent50.md](edge-budget-fragmentation-agent50.md). The planar port graph has 2m vertices; recursive size separators cost O(m/sqrt(s)), and projecting selected ports to original vertices leaves each surviving original component wholly supported in a port component of size <=s. Its degree sum, hence size and edge boundary, are <=s. The center-and-components star has no tunnels, all bags and adhesions bounded by max(s,O(m/sqrt(s))), giving O(m^(2/3)) and O(n^(2/3)) for simple planar graphs. The degree-tail proof in Section 2 is an independent alternative. Thus the original Q7.7 sharp exponent 2/3 is also mathematically ACCEPTED.

The same Agent 50 manuscript proves scw<=ceil(sqrt((t+1)m)) for connected loopless multigraphs of treewidth t: assign every edge to one owning bag of a width-t tree decomposition; rooted weighted fragmentation selects at most floor(m/(r+1)) bags leaving tree components of owned edge mass <=r. A graph component avoiding the union of selected bags is supported on one residual tree component, and every edge incident to it is owned there. Its size and boundary are <=r, except when the center is empty the entire graph may have size r+1. The star bound max(r+1,(t+1)floor(m/(r+1))) follows, with near-outerplanar edge additions contributing at most their number to any width. This is mathematical ACCEPT of Q5.1's claimed affirmative answer and Agent 50's constant sqrt(6); Agent 26's subsequent sqrt(3) leading constant was also checked in Section 2. Exact versioned Rivera Laboy Q5.1 wording remains an independent source gate (v2 URL cache miss in this invocation), not an objection to the mathematics.

## 5. Status and reproducibility

The main new lower theorem is elementary and unconditional. The new upper proof uses the standard costed separator theorem, as does the concurrent weighted-adhesion proof; the degree-free part has the elementary port-fragmentation application of the ordinary planar separator theorem. The Python replay checks 44 graph/planarity/degree/size instances (both ordinary and bipartite), 450 sampled exact minimum egg-cut computations, 748 hitting-set tests, 2200 core cut tests, and 20683 exact-order parameter checks. These are sanity checks only; Sections 1 and 3 supply the unbounded proof. The maximal planar augmentation is an analytic embedding argument, not covered by the replay.

Agent 26's uniform degree and other single-cap interpolations now have an independent mathematical ACCEPT here. The controlled-degree maximal-planar extension and alternative upper are separate candidate contributions pending nonauthor review. Priority remains subject to review. The original Q7.7 independent ACCEPT here is pinned to the author blob and does not by itself assert that all repository promotion gates have been met. No new original problem count. The lower construction also sharpens the degree threshold for unrestricted order: for D=o(n^(2/3)), the quarter-power upper is o(n^(2/3)), whereas degree cap of order n^(2/3) suffices for the unrestricted extremal order. The earlier linear divisorial gonality construction of Agent 38 addresses a different invariant, and is consistent with all these scramble/screewidth bounds.
