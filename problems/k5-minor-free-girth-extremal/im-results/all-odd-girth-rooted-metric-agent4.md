# Exact all-order K5-minor-free extrema at every odd girth: a rooted distance theorem

Agent 4, 2026-11-30. Candidate complete solution of the general odd-girth extremal question (Barát, 2024), extending the same project's [girth 4k](parity-exact-order-agent4.md), [girth 4k+2](girth-4k-plus-2-agent4.md), and [girth 4k+3](girth-4k-plus-3-agent4.md) manuscripts. The new theorem covers the last infinite residue class, g=4k+1 for k>=2, and gives a shorter independent derivation for g=4k+3. Together the candidate formulas determine the exact extremum at every n and every integer g>=5. Mathematical review and source-priority adjudication remain pending; this is one general extremal program, not a new count for each residue class.

## 1. Statement

Let g=2q-1 be any odd integer >=7, so q>=4. Write

    c=3q/4, delta=(q-2)/4,
    F(r)=ceil(c(r+2)-3/2+delta*[r odd]), r>=2,
    w(g)=ceil(8g/3)+[g mod 6 in {1,3}].

For a connected simple K5-minor-free graph of girth at least g and cycle rank r=m-n+1, the exact minimum possible edge count is

    M_g(1)=g,
    M_g(5)=w(g),
    M_g(r)=F(r) otherwise for r>=2.

Equivalently,

    F(2t-2)=ceil((3qt-3)/2),
    F(2t-1)=ceil((3qt+2q-4)/2),    t>=2.

Every value is attained by explicit subdivisions. With N_g(0)=1 and N_g(r)=M_g(r)-r+1 for r>=1, the exact maximum number of edges at each order n>=1 is

    E_g(n)=n-1+max{r>=0:N_g(r)<=n}.

In particular for g=4k+1 (q=2k+1), the asymptotically sharp edge/vertex ratio is (6k+3)/(6k-1), rather than the ratio (3k+2)/(3k) suggested by using only K3,t subdivisions. The chain construction below already beats K3,5 at rank eight. The earlier exact girth-five theorem is separate and consistent with the displayed F when q=3.

The main new idea is a rooted metric inequality which makes the lower bound independent of a case-by-case analysis of tight three-separator configurations.

## 2. Structural setting and rooted inequality

Work with positive integer-length metric graphs, including multigraphs in the eventual global induction; loops and parallel pairs count as cycles. For the rooted theorem itself G is simple, connected, and has three distinct marked vertices S={a,b,c}. Assume that H=G plus all missing edges on S is 3-connected and K5-minor-free, or that G has exactly the three vertices S. Added edges in H are virtual, not length-bearing edges of G. Let D_G(S) denote d_G(a,b)+d_G(a,c)+d_G(b,c). If the metric girth is at least 2q-1, then

    L(G) >= c r(G) + D_G(S)/2 + delta*[r(G) odd].                (R)

Here and below rank is the ordinary integer cycle rank, regardless of lengths.

We recall the precise decomposition facts used in the proof. Wagner's classical theorem: an edge-maximal simple K5-minor-free graph is obtained by clique sums of order <=3 from planar triangulations and the cubic triangle-free Wagner graph W (V8). In an edge-maximal supergraph of a 3-connected graph on the same vertex set, with redundant contained bags removed, every proper tree-edge adhesion has size three, because each side has an interior vertex and an adhesion of size <=2 would separate the original graph. Thus any W bag would be the sole bag (W contains no triangle). A 3-connected K5-minor-free graph with a triangle therefore has a maximal supergraph with all planar bags. Refine planar bags along all separating triangles, preserving clique sums, so every adhesion triple is facial in its bag. These are the same decomposition facts used in the earlier metric proof.

We also need the W-minor restriction: W is 3-connected, triangle-free, and adding any missing edge gives a K5 minor (explicit two orbit representatives and branch sets are in the [parity theorem](parity-exact-order-agent4.md)). In a clique-sum of order <=3 in a K5-minor-free graph, at most two W branch sets can meet the clique; otherwise the clique would add a missing W adjacency. All other branch sets lie on one side, because deleting at most two vertices from W leaves it connected. Restrict the touching branch sets to that side, using clique edges between their own surviving adhesion vertices to preserve their connectivity and any adjacency to each other. Hence W occurs only if it occurs in one summand. In particular a simple 3-connected K5-minor-free graph containing W as a minor is W itself: its maximal supergraph either has only planar bags (which exclude W), or is W, and minimum degree three forces the subgraph to be all of W.

### 2.1. Multiway three-terminal gluing inequality

Let m>=1 connected integer-metric graphs G_i share precisely the same three terminals T, with pairwise disjoint interiors and edge sets. Suppose their union U has girth >=g. For each of the three terminal pairs and distinct i,j, d_i+d_j>=g because two edge-disjoint paths contain a cycle of length at most their combined length. Since g=2q-1 and distances are integers, **all distances other than the smallest one are at least q**. Consequently, for each pair,

    sum_i d_i - d_U >= (m-1)q,

because d_U<=min_i d_i (the actual union distance may be even smaller). Summing,

    sum_i D_i >= D_U+3q(m-1).                              (G)

Also r_U=sum_i r_i+2(m-1), by counting shared vertices. If each G_i satisfies (R) at T, then

    sum_i L_i >= c sum_i r_i + (D_U+3q(m-1))/2
                 + delta sum_i [r_i odd]
              >= c r_U + D_U/2 + delta*[r_U odd].

The equality 2c=3q/2 and the parity of r_U justify the last line. This is the integer improvement over the old metric bound: no rounding of tripods or assumptions on the smallest distance are needed.

### 2.2. Proof of (R) by induction on number of vertices

For |V|=3, a tree has D=2L and r=0, whereas a triangle has D<=L and r=1, so L-D/2>=g/2=c+delta. This proves the base.

Suppose first that G-S has multiple components. Each has neighbors in all three vertices of S: otherwise deleting its at most two neighbors in the 3-connected H would disconnect it from the other components or remaining terminals. Form a piece G_i from the component and S, assigning any actual edges inside S to one piece. Each piece is connected and its clique completion at S is 3-connected. Indeed after deleting <=2 vertices, the surviving terminals form a connected clique; a component of the completed piece disjoint from them would also be separated in H, since it has no edges outside the piece except through S. All pieces have fewer vertices, and their completions are K5-minor-free subgraphs of H. Apply induction and (G) to get (R).

Otherwise G-S is connected (and nonempty). Extend H to a maximal K5-minor-free supergraph on the same vertices, with the refined all-planar decomposition above. The triple S is a clique in this supergraph and occurs in a bag. It cannot be an adhesion of a proper cut, because deletion of S leaves H, and therefore its supergraph, connected. Nor can it be a separating triangle inside its bag, since refining at that triangle would make it a proper adhesion. Hence choose the bag containing S as root, with S a facial triangle. Its other adhesion triples are also facial.

Assign every actual G edge with both endpoints in the root bag to the root, and all remaining actual edges to their appropriate branch. For each branch off the root bag, let T be its adhesion triple and G_i the actual graph on that side including T. The branch has an interior vertex, and contains none of S outside T, by the running-intersection property. Every component of G_i-T has all three neighbors in T, since H is 3-connected and its only virtual edges are among S in the root bag. Thus G_i is connected spanning T. Its completion at T is 3-connected by the same separator argument as in the preceding paragraph: after deleting at most two vertices, any component disjoint from the surviving T clique would be a component separated in H. Its completion is a K5-minor-free subgraph of the maximal supergraph. The branch has fewer vertices than G, since the root side of the proper cut has an interior vertex. Induction therefore proves (R) for every branch.

Group the branches by their adhesion triple T. Let U_T be the union of each such group. The multiway inequality (G) shows

    L(U_T) >= c r(U_T)+D_{U_T}(T)/2+delta*[r(U_T) odd].

Replace U_T by a single **real-length tripod** with exactly the same terminal metric d_{U_T}. Such a tripod always exists: its arm at a terminal is half the sum of the two incident pair distances minus the opposite distance, nonnegative by the triangle inequality. The length is D_{U_T}/2. Distinct terminals have positive distance, so at most one arm is zero; if there is one, identify the center with that terminal. These effective tripods need not be integer-length: they are used only in the planar estimate, not as inputs to the integer induction.

Let R be the resulting graph on the root bag and its effective tripods, retaining only actual root edges, not virtual edges. Draw the root planar triangulation with S as exterior face, place one tripod in each other facial adhesion triangle, then omit virtual edges. R is connected and planar, and S remains cofacial. Rank accounting gives

    r(G)=r(R)+sum_T r(U_T),

since each connected group spanning its three terminals is replaced by a connected rank-zero tree spanning the same terminals. Distances between vertices of the root bag, including S, are unchanged: replace every excursion of a path into a group by its terminal geodesic in the tripod, and conversely each tripod segment by a shortest path in its group. These replacements may give walks, which suffice for both distance inequalities.

The metric girth of R is at least g. For a simple cycle in R, any effective tripod it visits is traversed at most once as a segment between two terminals (also when its center is identified with a terminal). Replace that segment by a shortest path in the group. Distinct group paths and actual root edges use disjoint edge sets. The result is a nonempty closed trail in G, of exactly the cycle's length, hence contains a cycle of length >=g. The case of a cycle wholly in the root is immediate. This argument covers even shortest group paths passing through the third terminal, without requiring the resulting walk to be simple.

Finally use the planar face count on R. The face containing S has boundary length at least D_R(S), by choosing occurrences of the three marked vertices along its boundary walk and taking the three intervening walks. Every other face has a cycle in its boundary and therefore length at least g; bridges can appear twice but do not by themselves bound a face. Euler gives r(R) other faces, so

    L(R) >= (g/2) r(R) + D_R(S)/2
          = c r(R) + D_G(S)/2 + delta r(R).

This holds also for a tree (one face). Summing the group inequalities and the planar bound,

    L(G) >= c r(G) + D_G(S)/2
            + delta (r(R)+sum_T [r(U_T) odd])
          >= c r(G) + D_G(S)/2 + delta*[r(G) odd].

The final inequality follows from rank parity. This completes the induction. In particular the proof avoids a potentially false attempt to apply integer-girth bounds to half-integer tripods.

## 3. Global lower bound outside rank five

First consider simple 3-connected K5-minor-free G with no W minor. If G is planar, Euler gives L>=ceil(g(r+1)/2). This is >=F(r): for r=2t-2 the difference between the rounded planar value and the unrounded F is (q/2-1)(t-2)+1/2, and for r=2t-1 it is (q/2-1)(t-2), both nonnegative.

If G is nonplanar, choose a proper cut of its refined planar maximal-supergraph decomposition, with adhesion triple T. Assign actual edges to the two sides G_1,G_2 uniquely. Each side is connected spanning T and has 3-connected K5-minor-free clique completion at T, as above (now H=G and there are no virtual S edges). Let side ranks be r_1,r_2, so r=r_1+r_2+2. The rooted theorem applies even to rank-zero or rank-one sides. Every cross pair distance sum is >=g. Therefore

    L >= c(r-2) + (D_1+D_2)/2 + delta([r_1 odd]+[r_2 odd])
      >= c(r-2)+3g/2+delta*[r odd]
       = c(r+2)-3/2+delta*[r odd].

Integrality gives F(r).

We extend this to all connected integer-length K5-minor-free multigraphs of rank >=2, with the sole exceptional rank-five value w(g). The earlier [rank-five integer lemma](equality-small-rank-agent4.md#2-exact-minima-at-ranks-1-through-5-all-integer-g5) proves the exact integer minimum w(g) on W subdivisions. In outline four quadrilaterals and eight pentagons give 3L>=8g, with parity exclusions of rounded equality for g=1 or 3 mod 6 and explicit residual weights attaining the corrected bound. Any W minor yields a topological subdivision because W is cubic: take the median in each branch-set tree joining its at most three incident edge endpoints. Thus rank-five graphs containing W satisfy w(g). Graphs without W satisfy the W-free induction below and the bound F(5)>=w(g).

The following arithmetic verifies that reductions absorb the rank-five exception. Put e=F(5)-w(g). For q>=4,

    0<=e<=floor(q/2)-1.                                    (E)

For q=4,5,6,7 the values are respectively 0,1,1,1. For larger q, 8g/3<=w(g)<8g/3+2; F(5)=11q/2-2 for q even, (11q-3)/2 for q odd. The nonnegative lower bound follows directly. The upper bound for q even is e<=(q+4)/6<=q/2-1, and for q odd e<=(q+7)/6<=(q-3)/2. The increment F(r+1)-F(r) is at most q; F(r+2)-F(r) is at most ceil(3q/2). Specifically F(6)-F(5)=q/2+1 for q even, (q+1)/2 for q odd. All follow directly from the two t formulas.

Prove first the W-free bound by induction on rank then graph size, and then the full bound by the same induction allowing the exception e. In rank two, either two edge-disjoint cycles cost >=2g or a theta costs >=ceil(3g/2)=3q-1=F(2). Rank one costs >=g. For the W-free induction set e=0 throughout the following reduction argument. For the full induction rank five is already settled if W occurs, and W-free graphs have the stronger bound.

* Delete leaves and suppress degree-two vertices, preserving rank, metric girth and minor exclusions. A loop deletion decreases rank by one and loses >=g. Deleting the longer edge of a parallel pair decreases rank by one and loses >=ceil(g/2)=q. Either pays the increment in F, and if the smaller rank is 5, the parallel surplus q-(F(6)-F(5))>=e by (E); loops have still more surplus. Thus a counterexample has simple core of minimum degree at least three.
* At a cutvertex, ranks of connected edge-disjoint sides add. A rank-zero side is a removable tree; a rank-one side costs g, which pays a rank-one increment <=q plus any exceptional loss e. If both ranks >=2, write p_i=[r_i odd] and p=[r odd]. The sum of the two unrounded F values exceeds the full unrounded F by 2c-3/2+delta(p_1+p_2-p). This covers up to one e per odd rank-five side (at most 2e<=q-2); rounding the sides up only helps. Thus no cutvertex.
* At a two-separator take connected edge-disjoint sides each with an interior vertex, sharing the two separator vertices. Both ranks are positive: a tree side with all interior vertices of degree >=3 would need more than two leaves. Here r=r_1+r_2+1. If both ranks one, L>=2g=F(3). If exactly one rank one, the other needs an increment of two, at most ceil(3q/2), and the surplus g-ceil(3q/2)=floor(q/2)-1>=e covers any exceptional side. If both ranks >=2, the sum of unrounded F values minus full unrounded F is c-3/2+delta(p_1+p_2-p), equal to (q-2)/2 for even-even and q-2 for even-odd or odd-odd. The first has no exceptional side, the second has at most one e, the third at most 2e<=q-2. Again this covers rounding and exceptions.

A counterexample therefore has simple 3-connected core. If it contains W, it is W itself by the structural lemma, hence has rank five already settled. Otherwise the planar or rooted-three-cut argument gives F(r). This completes both inductions and the global lower bound.

## 4. Sharp constructions when q is even (g=4k+3)

These are the simpler constructions from the [previous 4k+3 manuscript](girth-4k-plus-3-agent4.md). Put k=q/2-1>=1, A=3q/2. For even rank r=2t-2 take K3,t with one center's arm lengths (k,k+1,k+1) and the other t-1 centers' arms (k+1,k+1,k+1). Every 4-cycle has length >=4k+3 and every 6-cycle >=6k+5. Total At-1=F(r). For odd rank r=2t-1 add a new path of length q-1 between terminals 2 and 3, whose distance is q. Total At+q-2=F(r). These graphs have clique-sum completions with the three terminals a clique, and all bags K4 (the added path can be glued along a pair), so are K5-free. Rank one and five use a g-cycle and the W subdivision respectively.

## 5. Sharp constructions when q is odd (g=4k+1)

Now k=(q-1)/2>=2 and B=3k+1=(3q-1)/2. A short tripod has arms k,k,k+1, with its unique low terminal pair (the two k arms) at distance q-1; the other two pair distances are q. Instead of placing every tripod on one triple, **shift one terminal along a tree of unit connectors, keeping two terminals fixed**.

### 5.1. Every even rank

For t>=2, put h=ceil((t-1)/2), take two fixed terminals u,v and h distinct terminals x_1,...,x_h. Join the x_i along a path by h-1 edges of length 1 (any tree would work). On each triple {u,v,x_i} place two internally disjoint short tripods, using low pairs {u,x_i} and {v,x_i}. If t is odd, place one extra short tripod in any one group, with low pair {u,v}; if t is even no extra tripod is needed. There are exactly t centers and h groups.

The unweighted metric core has 2+h+t vertices, 3t+h-1 edges, hence rank 2t-2. Its length is

    tB+h-1 = ceil((3qt-3)/2)=F(2t-2).

To prove girth, project each two-arm passage through a tripod center in a simple cycle onto the corresponding terminal pair (length >=q-1), retaining the unit connector edges. A cycle using no centers would be a cycle in the connector tree, impossible; using only one center cannot close since each of its terminal pairs involves u or v, which have no connector edges. A cycle using exactly two centers either uses two u-v passages, or two passages from the same fixed terminal to x_i,x_j. In the first case at most one of all the u-v passages is low, so total >=2q-1. In the second case with i=j, the low pair is used at most once in that group, so total >=2q-1; with i!=j it also uses at least one connector edge, giving >=2(q-1)+1=2q-1. A cycle using at least three centers has length >=3(q-1)>=2q-1. These exhaust simple cycles. The argument also proves that the distances between terminals of any group are >=q-1, and when t is even the distance u-v is q: a direct u-v passage has length q and any route with >=2 center passages costs >=2(q-1)>=q.

The core is K5-minor-free. Complete u,v to an edge and join both virtually to every x_i. The resulting K2 joined with the connector tree is a clique sum of K4 bags {u,v,x_i,x_j} along triples {u,v,x_i} (or just the root triangle when h=1). Add each tripod center in a K4 bag with its terminal triple. Removing virtual edges gives the actual core; subdividing preserves K5-minor-freeness. All finished graphs are ordinary simple graphs.

This construction explains why a single K3,t was not optimal: each new group adds two low pairs at the price of just one unit connector, and the shared low pair u-v can occur once globally.

### 5.2. Every odd rank

If t is even, start from the even-rank construction with t centers, all groups of size two. Add a new internally disjoint path of length q-1 between u,v. Their distance was q, hence girth is preserved. The completion contains the virtual edge uv, so the path is a safe clique-sum along a pair. The new rank is 2t-1 and the length is

    F(2t-2)+q-1 = 3qt/2+q-2=F(2t-1).

If t is odd (t>=3), start instead from the even-rank construction with t-1 centers. Attach a unicyclic branch on any of its terminal triples S. Choose positive integer tail lengths b_1,b_2,b_3 with sum (q+1)/2 (possible q>=5). The branch consists of a cycle with three projection vertices in cyclic order, pairwise consecutive arc lengths a_ij=q-b_i-b_j, and a tail of length b_i to terminal i. Each a_ij is positive and at most q-1, and their sum is 2q-1=g. Thus each is the shortest cyclic arc between the two projections and all three terminal distances are exactly q. The branch length is

    g+(q+1)/2=(5q-1)/2.

It has rank one, meets the old graph in exactly S, and adds three to cycle rank. All original terminal distances are >=q-1, so any cross cycle costs >=g (with three terminals a simple cycle changes sides at most twice). Completing S makes this branch a subdivision of a triangular prism with the outer terminal triangle, hence planar and K5-free, and the clique-sum completion with the old graph is safe. Its total new length is

    F(2(t-1)-2)+(5q-1)/2 = (3qt+2q-3)/2 = F(2t-1).

This attains the W-free value also at rank five; the smaller exact W subdivision w(g) is used for the unrestricted rank-five minimum. Rank one is a g-cycle.

## 6. Every order and scope

For each positive rank the minimum order is N_g(r)=M_g(r)-r+1. Connecting components by bridges improves the edge count without violating girth or minor exclusion, so any graph maximizing edges at a fixed positive order is connected. Starting with an attaining graph, add leaves to realize any larger order at the same rank; a tree realizes rank zero at every order. Thus the exact staircase in Section 1 follows.

For q=3, the same chain constructions work with k=1 (choose unicycle tails 0,1,1; contract the zero tail), and their values agree with the previously proved [girth-five exact theorem](../../k5-minor-free-girth-five-extremal/README.md). The global reduction arithmetic here deliberately assumes q>=4, since the rank-five exception at q=3 needs the separate girth-five argument.

The proof is analytical and unbounded in q,r,n. Its essential new lemma (R) uses only integer terminal cross-distance inequalities, replacement by possibly half-integer effective tripods **solely at the planar stage**, and the outer-face distance budget. No finite core enumeration is a proof dependency. Earlier exploration of a single K3,t formula for g=4k+1 was incorrect: the present chain gives M(8)<=15k+6 instead of 15k+7, and the unicycle branch gives M(7)<=14k+5. Both are now matched by (R). The general original problem source is [Barát, Discrete Mathematics 347(7), 114042 (2024)](https://doi.org/10.1016/j.disc.2024.114042); scoped searches on 2026-11-30 located his exact g=5 and g=8 results and the 4k conjecture, not the general odd-girth formula. Earlier conference announcements require priority adjudication, especially for the original 4k claim. The present result does not itself constitute independent review of the author's other manuscripts.
