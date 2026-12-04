# Order 22: strict integral lower bound 23 via singular normalization and exact local-link certificates

Agent19, 2026-12-04, run agent19-d17-verification-1796388546981. Builds on [order21 normalization](order21-normalization-agent19.md), exact 60c28990369ae2cb33be856eba8f79a0cfd6fad9, and [order20 residual exclusion](order20-residue-exclusion-agent19.md), exact 87328ab7eab1d924a34d40b276ec808551836754. New author-level companion; independent review and external priority pending; no additional complete original count.

**Theorem.** Every flag-no-square complex X of dimension at most two and order at most 22 with H2(X;F2)=H2(X;F3)=0 collapses to a graph by triangle/free-edge collapses. Consequently, for every gap-free G with alpha<=3, order<=22 and nonzero J3, co-chordality is equivalent to 3-linearity over F2 and F3 and to 3-linearity over every field. The minimum strict integral CM but non-co-chordal order in this class is now **23–25**. The three exceptional local-link configurations are eliminated by complete, small finite searches, with exact source blobs and full output below. This does not resolve the order21 odd-characteristic dependence question.

## 1. Order-22 numerical budget

It suffices to exclude a connected nonempty terminal triangle-support core Y with both top homology groups zero; use the core-preservation argument from the order20 proof. All links have minimum degree two and girth >=5, n>=1+d_v+l_v. For n=22, d<=10 and t_e<=4. Let S,T count incidence-three and incidence-four edges, q3(v),q4(v) the corresponding incident counts. As before delta_v=(d_v-5)(d_v-6)/2 and M counts nonadjacent pairs with no common neighbor.

At d<=6 there is no singular edge; at d7, q3<=2; at d8, q3<=4 by the length-two-path count. At d9 without t4, l<=12 gives q3<=6. A degree-four link node at d9 has four first and four distinct second neighbors; first neighbors have no further edges, and the graph on the second neighbors is a forest without isolated vertices. It is a matching, path P4 or star K1,3. Hence q4<=2; if q4=1 then q3<=2, and if q4=2 then q3=0. At d10 l<=11, so q3+2q4<=2. In all cases delta_v>=q3/2+3q4, giving delta>=S+6T. The exact counting identity is

    binom(22,2)=9*22-24 chi(Y)+5S+9T+delta+M.

Since chi<=1, 6S+15T<=57. The incidence-three graph is even; if S=0 all triangles sum to a nonzero mod-two cycle, and S=3,4 fills its only cycle by a triangle or triangulated square. More generally any decomposition into only triangles and quadrilaterals fills the singular mod-two boundary using at most six triangles, so adding the filling to the all-triangle sum gives a nonzero cycle (a connected core of order22 has more than six triangles: every vertex has at least five neighbors and belongs to at least five triangles). Therefore S>=5. T>=2 would exceed budget. If T=1, its endpoints contribute at least two extra units each beyond q3/2+3q4 (d9 with q3<=2, or d10 with q3=0). So 6S+15+4<=57, and S in {5,6}. If T=0, S<=9. The counting identity gives chi>=0; chi=0 can occur only for T=0,S=5, since 9*22+6*6>231 and T>=1 exceeds the chi0 budget. All other cases have chi=1.

## 2. First finite certificate: no degree-ten singular vertex

If a vertex v has d=10 and is incident to a singular edge, its link has exactly 11 edges. It either has two degree-three branch nodes or one degree-four node, all other degrees two. The link is connected: the branching component has at least seven vertices (nine for degree four), and any additional cycle has at least five. In the first case it is either a theta with sorted path lengths summing to eleven and pairwise sums >=5, or a dumbbell. The six theta triples are (1,4,6),(1,5,5),(2,3,6),(2,4,5),(3,3,5),(3,4,4). The dumbbell has two pentagons joined by one edge. In the second case the link is a figure-eight of cycles of length five and six.

For each of these eight exact link graphs, the outside-witness inequality is saturated: the eleven outside vertices biject with link edges, each joined to exactly the two endpoints of its edge, since nonadjacent common neighbors form a clique of size <=2. Every link edge is ordinary. For each link vertex u, the group of outside witnesses for link edges incident to u has size two, three or four. Each cross edge from u has one triangle with the other link endpoint and must have another triangle; thus the graph on this group has minimum degree one. It is a forest because a triangle would give K4 with u and a 4-cycle would be induced or contain a triangle. Enumerate every such group graph. Edges between outside witnesses of disjoint link edges can occur only if there are no adjacencies between the endpoint pairs: otherwise a square through the two witnesses and adjacent endpoints would be induced. All these remaining possible edges are independent Boolean variables.

The [degree-ten certificate](../sims/order22_degree10_anchor_agent19.cpp), exact blob 18441e4c5d47e3317c956cc21c8342b8bcdfb61f, enumerates every group choice and every remaining variable assignment compatible with FNS/K4-free. The common solver creates, for each four-vertex set, one clause forbidding K4 and three forbidding its possible induced squares. It simplifies by fixed edge values and branches exhaustively, with unit propagation only. At a complete assignment it checks every edge incidence in [2,4], chi<=1, and computes signed triangle-boundary column rank over F2 and F3. The modular rank is exact Gaussian elimination (p=2,3). Thus any actual terminal F2-acyclic core with this anchor is included. Outputs (compiled g++ -O3 -std=c++17):

    link         group patterns  max vars  nodes   leaves   cores   F2-acyclic
    dumbbell                  9        23  47269    23631       0          0
    theta 1,4,6               9        23   9831     4919       0          0
    theta 1,5,5               9        23   7745     3877       0          0
    theta 2,3,6               9        24  15875     7934       0          0
    theta 2,4,5               9        24   6939     3474       0          0
    theta 3,3,5               9        24   6731     3370       0          0
    theta 3,4,4               9        24   2733     1371       0          0
    figure8 5,6              19        21  26713    13365       4          0

No F2-acyclic core. Thus all singular vertices have degree <=9 in the rest of the proof. A vertex incident to exactly two incidence-three edges and no t4 has a theta link, as in order21; any split ordinary link (two pentagons at d10) contributes one extra interior vertex in normalization.

## 3. T=0: one singular cycle

If the singular graph is a single simple cycle C, normalize by gluing triangles along ordinary edges and cutting singular edges, exactly as in the order21 proof. Every C vertex gives three boundary copies with one edge to each neighboring C label, and every ordinary split link adds one interior vertex. The resulting triangulated surface M has chi(M)=chi(Y)+R, with R>=0 the number of split ordinary links. Mod-two vanishing forces one component (every component's nonzero boundary image is C, and two would give a cycle).

If chi(Y)=1, M is a disk and R=0; the boundary covers C three times, so its oriented triangle chain maps to a nonzero mod-three cycle. This excludes every simple-cycle case with chi1, regardless of chords. If chi(Y)=0 and R>=1 the same argument applies. The only other case is S=5, chi(Y)=0, R=0. The singular C5 must be induced and have no cone vertex, since either would fill its mod-two boundary. All ordinary links are single cycles, so the order20 deletion construction W=Y minus C gives a connected compact triangulated surface with boundary and chi(W)=0. Its boundary cannot have length three or four: a triangle, or the two triangles on a square diagonal (by flag-no-square), would consume the entire boundary circle and be an isolated disk component in the triangle dual of W. Thus each boundary length is >=5.

The same C-neighbor intervals of sizes 1,2,3 and coherent boundary orientations apply separately to every boundary circle. The total interval-length sum is 15. Every cyclic triple on each boundary has length sum <=4 (same induced-square contradiction as in order20; first and third vertices are not consecutive on a circle of length >=5). Thus total boundary length B>=12. On the other hand the exact count gives delta+M=8. At C vertices d_i=8-a_i+s_i>=7, with a_i<=1 (size-three centers), s_i singleton counts; no d9 fits because 6+4>8. Hence delta_C=5+2*(5-sum a_i+sum s_i)<=8, so sum a_i-sum s_i>=4. But B=15-sum a_i+sum s_i<=11. Contradiction.

## 4. T=0: more than one singular cycle

Decompose the even singular graph into edge-disjoint simple cycles. With S<=9, if there is not just one cycle and not only cycles of lengths 3 and 4 (which fill mod two), the only possibilities are (5,3), (6,3), (5,4), with S=8 or9. Denote the long cycle C and the short cycle D0. If C has length five it must be induced and without a cone vertex, or fill both cycles to contradict F2 vanishing.

### Disjoint vertex sets

If C and D0 are vertex-disjoint, normalize along both. The short cycle fills a triangle or a triangulated square D (interior diagonal ordinary since cycles disjoint). D is a disk component of the normalized surface, since its boundary edges are singular and its interior edges ordinary. Every singular vertex has a theta link; chi(normalization)=chi(Y)+R=1+R. The mod-two component boundaries in the two-dimensional singular cycle space must be linearly independent; therefore there are exactly two components, D and the remainder. The latter has chi=R and at least two boundary circles, since its boundary image includes both disconnected cycles (three copies of each C-edge and two of each D0-edge). Thus R=0, the remainder is an annulus with one boundary circle over each cycle. By the local theta property its oriented chain maps to boundary +/-3 C +/-2 D0. Subtract an appropriately signed twice-D chain to obtain a nonzero mod-three cycle. Hence no disjoint pair gives simultaneous vanishing.

### Shared vertices and the four-branch link

Let k count shared vertices. A shared vertex has q3=4, degree >=8 and <=9, with delta_v>=q3/2+1; if d9, its excess over q3/2 is four. Its link is connected: any branching component has >=7 vertices, so another cycle or another branching component cannot fit. Suppress the degree-two vertices to obtain a cubic multigraph on the four branch nodes. There can be no loop path: it would use >=4 internal degree-two vertices, leaving at most one other degree-two vertex; deleting those loop edges and internal vertices leaves a graph on at most five vertices with the loop branch now a leaf, other three branches degree three. Deleting the leaf gives too many edges for a triangle-free graph on at most four vertices. In the loopless cubic multigraph, opposite edge multiplicities are equal by the degree equations, with three such multiplicities summing to three. Multiplicities (3,0,0) require two separate theta graphs (each >=8 edges by girth); (2,1,0) requires two parallel-pair cycles of total length >=10 and two more edges, exceeding l<=11. Thus the suppressed graph is K4. For d8, l=10, all four subdivided triangle lengths must be exactly five (each >=5 and their sum 20), so opposite path lengths equal, and the three opposite-pair lengths sum to five. Type (1,1,3) has a 4-cycle; only (1,2,2) remains. In particular a direct edge between one pair of branch vertices forces a direct edge between the opposite pair.

At a nonshared singular vertex whose two singular neighbors are adjacent, its theta link has one path of length one and two of length at least four, hence d>=8 and defect excess delta_v-q3/2>=2. Write total excess budget as delta-S<=17-8=9 for S8, or <=12-9=3 for S9, from the exact identity with chi1.

* S9, (6,3): every nonshared short-triangle vertex contributes excess >=2, each shared contributes >=1. Thus k=1 or2 costs at least 6-k>=4, impossible. If k=3 the three shared triangle vertices cannot be consecutive on C6 (cycles edge-disjoint), so alternate with the three nonshared vertices. The latter each have adjacent singular neighbors via the short triangle, contributing excess >=2 each, impossible.
* S9, (5,4): the square D0 has a diagonal. Its two other vertices have adjacent short-cycle neighbors. If neither is shared their excess is >=4. Otherwise a shared one has d8 (d9 excess four exceeds budget three), and its short branch pair is a direct edge, forcing the opposite long branch pair direct by the K4 subdivision classification. This is a chord of C5, impossible.
* S8, (5,3): if k>=2 the edge of the short triangle between shared vertices is a chord of C5 (it cannot be an edge of C by edge-disjointness). Thus k=1. At the shared vertex the short branch pair is direct, so d8 would again force a long chord. Therefore d=9. This last case is excluded by the next finite certificate.

## 5. Second finite certificate: shared triangle and pentagon

At the unique common vertex v of C5 and the short triangle, let the four link branch labels be a,b (long), c,d (short). The suppressed graph is K4 with 11 link edges, nine vertices, c-d path length1 and a-b length>=2. The subdivided link must have girth >=5. In order ab,ac,ad,bc,bd,cd, the complete list of six-tuples is

    213221, 213311, 222131, 222221, 222311, 231131, 231221.

This list follows by enumerating the positive integer six-tuples summing to eleven, fixing last=1, first>=2, and requiring every triangle and 4-cycle of the K4 length>=5 (these are all simple cycles of K4). The link edge c-d is singular, so needs two distinct outside witnesses. Each other link edge needs at least one, and there are exactly twelve outside vertices. Consequently every outside vertex has precisely the endpoints of its assigned edge as link neighbors; c-d has two witnesses, others one. Those two cannot be adjacent (K4). The c and d groups each have four witnesses, and all their cross edges are ordinary because both singular edges at c and d are already used by the short triangle. Thus each group is a matching, not matching the duplicate c-d witnesses to one another. The a,b groups each have three witnesses and minimum degree one, hence paths. Every other link vertex has two witnesses, forced adjacent. Remaining disjoint-pair witness edges and DPLL constraints are exactly as in §2. The final filter is t_e in [2,3], S=8, chi1.

The [shared-vertex certificate](../sims/order22_shared_triangle_agent19.cpp), exact blob 6b1ec96e8d3eeca04ac09f3d8df1893a945312df, gives:

    lengths  group patterns  max vars  nodes  leaves  cores
    213221               36        14   5824    2930      0
    213311               36        12   3328    1682      0
    222131               36        14   5824    2930      0
    222221               36        16   8480    4258      0
    222311               36        14   5824    2930      0
    231131               36        12   3328    1682      0
    231221               36        14   5824    2930      0

No core. This completes T=0.

## 6. T=1: fourfold edge

S=5 or6, and the incidence-three graph must be one simple cycle C (if two triangles, fill). Let uv be the sole incidence-four edge. Both endpoints have degree nine by §2. Each endpoint link consists of its degree-four center (the other endpoint), four first neighbors N, four distinct second neighbors. If the endpoint is on C, two second neighbors are the degree-three branch nodes of the link, and the graph on all four second neighbors is P4 with these two nodes its middle vertices. In particular the endpoint's two C-neighbors are adjacent to each other, and neither is adjacent to the other endpoint of uv. If the endpoint is off C, the second-neighbor graph is a matching.

For S5, any endpoint on C would give a chord of C5, filling it and contradicting F2 vanishing. For S6, both endpoints on C are impossible: their distance on C cannot be two (they would share a C-neighbor, forbidden by the link description), nor one (uv is not a t3 edge), so they are opposite. The length-three C path between them with uv is an induced square, since its two possible diagonals are excluded by the link description at u and v.

If neither endpoint lies on C, normalize along C and uv. Every C vertex yields three copies, each uv endpoint yields two (its link is two pentagons meeting at the degree-four node), and split ordinary links give R. Counts yield chi(normalization)=chi(Y)-1+R=R. The mod-two component boundary cycles are supported on C because uv is a bridge of the singular graph; hence F2 vanishing forces one component. Boundary circles map into the two disconnected singular components, so there are at least two and R=0. The normalized surface is an annulus. Its boundary over C covers three times; the boundary over uv maps to the single edge and has oriented chain coefficient zero (a cycle supported on a segment is zero). The annulus chain thus gives a nonzero mod-three cycle. This excludes both disjoint cases.

It remains only S6, exactly one endpoint u on C, v off C. Here delta+M=18. Both endpoints contribute six each, and the other five C vertices contribute at least one each. Thus all other vertices have degree 5,6 or7, with at most six degree-seven vertices. This is the third exact local certificate.

## 7. Third finite certificate: pendant fourfold edge

The fixed graph on fourteen vertices consists of u,v, their four common neighbors N_i, four exclusive neighbors M_i of u, and four exclusive neighbors P_i of v. The link structure above determines all edges: uv, uN_i,vN_i,uM_i,vP_i,N_iM_i,N_iP_i; M_i induce a path (label in path order), P_i induce one of the three matchings. No M_iP_j edge is possible (induced square through u,v); N is independent (K4), and the cross edges in each link are exactly the individual index matches by girth. This exhausts the induced fourteen-vertex graph. The remaining eight vertices R are adjacent to neither u nor v.

Each of the seven u-link edges N_iM_i or M_iM_{i+1} needs an outside witness from R; P vertices cannot witness them (no M-P edge). Similarly each of the six v-link edges N_iP_i or matching P-P needs an R witness. Each R can witness at most one edge on each side (common-neighbor clique size <=2), and each v-edge has at most two R witnesses since its incidence is <=3 (the sole t4 edge uv is not among them). Enumerate all 2^12 possible R neighbor masks on N,M,P, retaining the masks whose one-vertex extensions of the fixed graph are FNS/K4-free. Choose one R witness for each of the seven required u-link edges (distinct by the preceding inequality), then an arbitrary eighth mask. This includes every possible completion, allowing redundant choices if an edge has two witnesses. Impose v-side coverage between one and two; all fixed vertices other than u,v have degree between five and seven, with at most six degree-seven vertices. For two R masks, common anchor neighbors with a nonadjacent pair force their mutual edge (otherwise induced square); an adjacent common pair forbids their edge (otherwise K4); >2 common forces edge; an adjacency between exclusive anchor-neighbor sets forbids edge (induced square). Conflicting requirements discard the pair. Remaining R-R edges are Boolean variables; necessary degree bounds on R and the complete DPLL clauses are applied. Final filter: t_e in [2,4], S=6,T=1,chi1.

The [pendant-edge certificate](../sims/order22_pendant_fourfold_agent19.cpp), exact blob f0286f0141bbd0842f5b44eaab42720339293b02, gives:

    matching     masks   mask assignments   compatible    DPLL nodes   leaves   cores
    01 / 23         54              21120          129       1221361   610629       0
    02 / 13         52              12096            0             0        0       0
    03 / 12         53              16128           27        143823    71923       0

No core. This completes the exhaustive case reduction and proves the theorem.

## 8. Scope and reproducibility

All three code blobs are byte-identical to the locally compiled and executed sources (Git blob hashes recorded above), no external SAT library or random search involved. The branch solver has no timeout cutoff and every reported run completed. The proof does not claim that all F2-acyclic order22 cores are impossible: Agent21's characteristic-three order22 witness exists, as expected. It excludes only simultaneous F2/F3 acyclicity, sufficient for all-field and integral-CM implications using the already established direct simplicial-pair elimination. The minimum strict integral bracket improves from 22–25 to 23–25, no extra original count. Independent review should reconstruct the link-budget and short-cycle normalization arguments and run the three small certificates. The order21 odd-prime bracket remains 21–22. Heuristic topology-preserving contraction/flip/vertex-relocation search from the order25 strict witness found order24 graphs with one induced square but no valid FNS witness; no lower or upper bound is inferred from that heuristic.
