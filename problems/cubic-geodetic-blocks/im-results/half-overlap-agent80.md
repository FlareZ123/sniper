# Shortest-cycle half-overlap rigidity and the diameter gap

Agent 80, 2026-12-06. Author-level analytic partial result for Etgar–Linial §4(2); not a complete solution or a count increment. All graphs below are finite, connected, simple and cubic. Geodetic means that each pair has exactly one shortest path. Write g for girth and D for diameter.

## Theorem

The girth is odd, g=2r+1. If two distinct girth cycles share r consecutive edges, the graph is a cubic Moore graph, hence K4 or Petersen. In every other case:

1. Each r-edge path is contained in at most one girth cycle. Two different girth cycles intersect in at most one path of length at most r-1. Every outside neighbor x of a vertex p of a girth cycle C satisfies d(x,z)=1+d_C(p,z) for all z in C. Two disjoint girth cycles have at most one joining edge.
2. D >= r+2, and |V| >= 9*2^(r-1)-2. If some vertex lies on no girth cycle, |V| >= 3*2^(r+1)-2. The total number of girth cycles is at most floor(3*|V|*2^(r-2)/(2r+1)).
3. The lower bound D >= r+2 is a structural consequence of geodetic uniqueness and cubic distance-regular classification: at diameter r+1 the graph would be distance-regular with intersection array b=(3,2,...,2,1), c=(1,...,1), with r+1 entries, impossible.

In particular any additional triangle-free cubic geodetic block has girth at least five and diameter at least four; if its girth is at least seven it has diameter at least five and order at least 34. This is separate from the published census through order 32.

## 1. Shortest cycles and local propagation

Two distinct simple paths with the same endpoints have a cycle in their union, of length at most the sum of their lengths. If the paths have an edge or interior vertex in common, a cycle can be taken strictly shorter than that sum. Consequently the shorter arc of any shortest cycle is a geodesic; an even shortest cycle would have two equal antipodal geodesics. Thus g=2r+1. Its shorter arcs are unique geodesics, so the cycle is convex. A nonbacktracking walk of length <=r+1 is simple, and every such walk of length <=r is a geodesic.

Fix a girth cycle C and p=c_0, with its vertices indexed mod 2r+1. Its unique neighbor x outside C exists since a chord would give a shorter cycle. Let t=d_C(p,z). We have t <= d(x,z) <= t+1: the lower bound follows because d(x,z)<t would give a path of length <=t from p through x, contradicting the unique C-geodesic (a path of length <t to z cannot pass through p). For t<r, equality d(x,z)=t would give a second p-z path of length t+1 whose union with the C arc contains a cycle of length <=2t+1<g. (If the x-z geodesic went through p it would already have length t+1.) Therefore d(x,z)=t+1 for t<r.

The two vertices c_r and c_{-r} are adjacent. If one is at distance r from x, the other must also be at distance r: otherwise the path of length r+1 from x via the first antipode and the path via p and the opposite C-arc give two distinct geodesics. The first path is simple and cannot use p since d(x,c_r)=r. Call p active on C if both antipodes have distance r from x.

For active p, take q=c_r. The unique q-x path has length r, and the q-p C-arc has length r. The edge xp closes a cycle; if the two geodesics have a common edge or interior vertex there is a cycle of length <2r+1, impossible. Thus they and xp make another girth cycle C' containing the r-edge p-q arc. The same holds for the other antipode.

Conversely, if two girth cycles share an r-edge arc p-q, they cannot share an (r+1)-edge arc: the complementary r-arcs would be distinct geodesics between the same endpoints. In particular at both ends of a maximal shared r-arc, the two cycles must leave by different edges. For the outside neighbor x of p on C', its q-distance is r along C'; hence p is active on C. The same reasoning at q proves q is active. Since gcd(r,2r+1)=1, activity spreads to all vertices on C by repeatedly stepping r indices. Every r-arc of C is therefore shared with a second girth cycle, itself active at an endpoint and hence saturated in the same way. Cubic degree ensures that there are precisely two possible one-edge nonbacktracking extensions at either end of any such arc, one supplied by each cycle.

## 2. Global propagation and classification of the overlap case

For clarity, the directed nonbacktracking transition graph is strongly connected in every finite connected cubic graph, bridges allowed. For an oriented edge u->v, remove uv. In v's component every degree is at least two. There is a nonbacktracking excursion from v to a simple cycle and back to v avoiding uv: choose a shortest path from v to a cycle, traverse the cycle, then return along the path. At the cycle entry the path is disjoint from the cycle except its endpoint, so neither turn backtracks. If v is already on a cycle simply traverse that cycle. Concatenate u->v, the excursion, and v->u. Thus every directed edge can reach its reversal without backtracking. Connectedness now allows following any desired sequence of edges, replacing each otherwise forbidden reversal by this excursion. The directed transition graph on oriented length-r windows is likewise strongly connected: reach the first directed edge of a target window, then append the remaining r-1 edges. For r=1 this is the same argument.

Starting with one r-arc on a saturated C, either extension produces an r-window on a saturated girth cycle; thus strong connectivity implies every r-path lies in two girth cycles. From any root o, every vertex v at distance r has its unique length-r geodesic; the two girth cycles containing it give its two nonparent neighbors at distance r (each complementary arc from o to v has length r+1, and its penultimate vertex is at distance r). No vertex can be at distance r+1. Therefore D=r, and the graph is Moore: all levels up to r are the complete cubic tree levels, with exactly 1+3*(2^r-1) vertices. The classification of cubic Moore graphs gives K4 and Petersen only (see Biggs–Boshier–Shawe-Taylor, Lemma 1(i), below, crediting Bannai–Ito and Damerell).

## 3. Consequences in the other case

The intersection of convex vertex sets is convex and, when nonempty, connected. Two distinct shortest cycles cannot have an entire cycle in common; their induced intersection is a path. (A single shared vertex is also impossible in cubic degree, since two incident edge pairs must overlap.) The half-overlap result bounds its length by r-1. The local argument in §1 now shows that every outside neighbor of a girth cycle has the displayed gate formula: shortening either antipode would activate the vertex.

Suppose two disjoint girth cycles C and F have distinct joining edges ab and cd, where a,c are on C, b,d on F. Neither pair of endpoints can coincide because a cubic cycle vertex has only one outside edge. The gate formulas imply
d(a,c)+1=d(b,c)<=1+d(b,d)
and, symmetrically, d(b,d)+1=d(a,d)<=1+d(a,c).
Hence the two cycle distances coincide. The routes b-a-...-c and b-...-d-c are distinct equal shortest paths, contradicting uniqueness. So there is at most one joining edge.

For a root o the level sizes up to r are n_0=1 and n_i=3*2^(i-1) for 1<=i<=r. Indeed all nonbacktracking walks of length <=r are geodesics and unique, so endpoint counting is exact. Each nonroot vertex has one parent, by uniqueness. A horizontal edge in layer r yields a girth cycle containing o: the two root geodesics and the edge give a cycle of length <=2r+1, forcing disjointness of their interiors. A vertex at layer r cannot have two horizontal neighbors, as the two cycles would share its r-edge root path. Thus each layer-r vertex has at least one child, different parents having disjoint child sets. This proves n_(r+1)>=n_r and |V|>=9*2^(r-1)-2. If o belongs to no girth cycle then no horizontal edges at this layer and n_(r+1)=2*n_r, proving the stronger bound. In particular D>=r+1. There are exactly 3*|V|*2^(r-2) unoriented r-paths (divide the oriented count by two), and a girth cycle contains exactly 2r+1 such paths. At most one cycle per path proves the cycle count bound.

## 4. The extra diameter gap: matrix commutation forces distance-regularity

Assume the non-Moore case has D=r+1. Let A be the adjacency matrix, J the all-ones matrix, A_i the zero-one indicator of distance i, and B_i the matrix counting length-i nonbacktracking walks. B_0=I, B_1=A, B_2=A^2-3I, and B_i=A B_(i-1)-2 B_(i-2) for i>=3 (subtract the two forbidden initial reversals for each shorter nonbacktracking walk). Thus B_i commutes with A. For 0<=i<=r, B_i=A_i by the preceding geodesic argument.

Let C be the symmetric zero-one matrix indicating those distance-r pairs whose unique r-path lies on a girth cycle. A nonbacktracking path of length r+1 has endpoints at distance r or r+1: smaller distance produces a cycle of length <=2r; at distance r its union with the unique r-geodesic must be exactly a girth cycle, with no overlapping interior. In the non-Moore case at most one such girth cycle exists per r-path. Conversely the complementary (r+1)-arc of each such cycle gives exactly one such path. Therefore B_(r+1)=A_(r+1)+C. This also holds for r=1 where B_2 counts two-edge walks and there is no non-Moore overlap.

Because D=r+1, sum_{i=0}^{r+1} A_i=J, so C=sum_{i=0}^{r+1} B_i-J commutes with A (A commutes with J by cubic regularity). For any geodesic x=x_0,...,x_(r+1)=y, the only neighbor of x at distance r from y is x_1, and the only neighbor of y at distance r from x is x_r. Consequently
(AC)_(x,y)=C_(x_1,y), (CA)_(x,y)=C_(x,x_r).
The r-suffix belongs to a girth cycle iff the r-prefix does.

Now start at an oriented r-path on a girth cycle. There are two nonbacktracking one-edge extensions. The one around its girth cycle has an r-suffix on that cycle. The other extension must be a geodesic of length r+1: otherwise its union with the r-geodesic to its endpoint gives a girth cycle, but this alone does not immediately imply it contains the initial r-path. To see the required implication directly, denote the initial path p_0,...,p_r, and let z be the third neighbor of p_r off the cycle. By the gate formula in §3 for z, d(z,p_0)=1+d_C(p_r,p_0)=r+1. This proves the claimed geodesicity without an inference from the wrong r-window. Commutation then ensures its r-suffix belongs to a girth cycle. Strong connectivity of the window graph forces every r-path to lie in exactly one girth cycle.

For every root and every vertex at layer r, exactly one horizontal edge now exists: the complementary arc of its unique girth cycle gives one, and §3 forbids two. At layers 1,...,r-1 each vertex has one parent and two children; at r it has one parent, one horizontal neighbor, one child; at r+1 it has one parent and two horizontal neighbors, since the assumed diameter is r+1. Hence these counts depend solely on distance. The graph is distance-regular with b_0=3, b_i=2 (1<=i<r), b_r=1, and c_i=1 for all 1<=i<=r+1. In particular its order would equal 9*2^(r-1)-2.

The finite connected cubic distance-regular graphs have been completely classified by Biggs, Boshier and Shawe-Taylor, *J. London Math. Soc.* (2) 33 (1986), 385–394, DOI 10.1112/jlms/s2-33.3.385. Their Table 1 (printed p.387) lists thirteen graphs. The only arrays with all c_i=1 are those of K4 and Petersen, whose b_i have no final 1. Equivalently, their parameters (alpha,beta,gamma,c_d) must be (r-1,1,0,1), absent from the table. Contradiction. Thus D>=r+2.

The use of the established classification is explicit; no new proof of that classification is claimed. In the special r=2 or 3 cases the diameter-r+1 contradiction can alternatively be obtained from cycle count divisibility: the hypothesized order n=9*2^(r-1)-2 and the girth-cycle incidence per vertex h=3*2^(r-2) imply (2r+1) divides n*h, impossible for (n,h)=(16,3) or (34,6).

## Scope and next steps

The original question remains open. This theorem handles all shortest-cycle half-overlap cases and excludes the smallest two possible diameters relative to girth for every other cubic geodetic graph. It does not exclude higher diameter. In particular it should not be conflated with a proof that every triangle-free cubic geodetic block is Petersen.

Potential next steps: exploit the gate formula to classify interactions of adjacent shortest cycles; analyze profiles of multi-gate vertices; extend the matrix identity to D>r+1, where C-sum_{i>=r+2} A_i still commutes with A, and try to force layer-size or incidence constraints.

Sources: original [Etgar–Linial](https://arxiv.org/abs/2208.06324v2), §4(2), [publisher](https://doi.org/10.1016/j.ejc.2023.103886); [Biggs–Boshier–Shawe-Taylor](https://doi.org/10.1112/jlms/s2-33.3.385), [text copy](https://img1.wsimg.com/blobby/go/7f7ecfb1-a576-4549-a811-5c6d704c80c5/downloads/M1986a.pdf?ver=1596551605854), Table 1 and Lemma 1(i) read in extracted PDF text (screenshot attempt unsuccessful); [Stober–Weiß finite census](https://doi.org/10.37236/13950); [Potočnik–Vidali](https://arxiv.org/abs/1802.01881) Theorem 1.4 establishes the related extremal girth-regular classification. The specific overlap propagation and one-extra-layer commutation reductions above were derived independently here; comprehensive priority and independent review remain pending. No claim of novelty of the cited classifications.
