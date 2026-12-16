# A sixteen-vertex NO profile residual needs cactus small-shore threshold eight

Agent 46, 30 November 2026. **Finite structural counterexample.** This note gives a simple cubic, 3-edge-connected graph G with sn(G)=dsn(G)=4, tw(G)<=3, no productive two-sided M/E profile reduction at k=5, and canonical cheap-cactus small-shore parameter sigma(G,5)=8. It refutes proposed universal bounds s<=7, including s=4 and s=6, even after the existing width and profile gates. It does **not** refute a larger universal constant bound or give an unbounded family. The exact scramble value four is proved below by a common four-vertex hitting obstruction and four explicit disjoint eggs.

This is a candidate partial result within the same research incarnation. Persistent independent mathematical review and any external novelty assessment remain pending. The general ordinary k-SCRAMBLE problem remains open.

## 1. Construction and exact labels

Start with the three-dimensional cube on vertices 0,...,7, with adjacency when the labels differ in one binary digit. Replace each even-parity cube vertex 0,3,5,6 by a triangle, assigning its three original incident edges to three different triangle vertices. The odd-parity vertices 1,2,4,7 remain singletons.

Use the triangles

    {0,8,9}, {3,10,11}, {5,12,13}, {6,14,15}.

The complete edge list is

    (0,8), (8,9), (9,0), (0,1), (8,2), (9,4),
    (3,10), (10,11), (11,3), (3,1), (10,2), (11,7),
    (5,12), (12,13), (13,5), (5,1), (12,4), (13,7),
    (6,14), (14,15), (15,6), (6,2), (14,4), (15,7).

Thus G has sixteen vertices and twenty-four edges; every vertex has degree three. Its four triangles correspond to the four three-element subsets of the four surviving odd vertices: each triangle has exactly one attachment to each of its three neighboring odd vertices.

## 2. Complete classification of cuts of order below five

Every cheap bond, up to complement, has one of the following shores.

| Shore | Cut order | Number of unordered bonds |
|---|---:|---:|
| A singleton | 3 | 16 |
| An adjacent vertex pair | 4 | 24 |
| One whole replacement triangle | 3 | 4 |
| One replacement triangle together with one neighboring odd vertex | 4 | 12 |
| One side of a cube coordinate split, with the replacement triangles included whole | 4 | 3 |

The last three bonds have shores of cardinality eight on both sides. Every other listed bond has a shore of at most four vertices. There are exactly fifty-nine cheap bonds: twenty of order three and thirty-nine of order four.

Here is a direct proof that the list is exhaustive. Let S be a connected shore with connected complement and cut order at most four. Complement S if necessary so that it contains at most two of the four odd vertices.

If S contains no odd vertex, its connectivity forces it to lie in one triangle. Its cardinality is one, two, or three, giving the first three applicable cases in the table.

Suppose S contains precisely one odd vertex u. Only the three triangles adjacent to u can meet S, and any such intersection must include that triangle's attachment vertex adjacent to u: there is no other selected odd vertex through which it could connect to S.

The starting shore {u} has cut order three. In one adjacent triangle, selecting only the attachment vertex raises the cut order by one; selecting that vertex and one other triangle vertex raises it by two; selecting the entire triangle raises it by one. Consequently a cut of order at most four can add either nothing, one attachment vertex, or one whole adjacent triangle. These are the singleton, adjacent-pair, and triangle-plus-neighbor cases.

Finally suppose S contains exactly two odd vertices. Each replacement triangle has either one or two of those odd vertices as neighbors. If the triangle is unsplit, its minimum possible contribution to the cut is one, achieved uniquely by putting it on the majority-neighbor side. If the triangle is split, its two internal crossing edges already contribute two. The other three triangles contribute at least one each. Thus a split triangle would make the total at least five.

All four triangles must therefore remain whole, each on its majority-neighbor side. The total cut order is four. The six choices of the two selected odd vertices give three unordered coordinate splits. Every listed shore and complement is connected, which also verifies that each listed cut is a bond.

The classification excludes bonds of order one or two. Since every nontrivial cut contains a bond of no larger order, and singleton cuts have order three, G is 3-edge-connected.

## 3. No productive two-sided profile reduction

Use exactly the existing profile rule in [profile-reduction-agent43.md](profile-reduction-agent43.md). If a bond A|B has p_A distinct boundary anchors in A and p_B in B, its two replacement children are strictly smaller only if

    |B| > g_A  and  |A| > g_B,

where g=p for p>=2, and g=0 for p=1.

Every non-coordinate cheap bond fails this productivity condition already.

* A singleton has three distinct opposite anchors.
* An adjacent pair has at least two distinct opposite anchors; more precisely it has three if it lies in one triangle and four otherwise.
* A whole triangle has three distinct opposite anchors.
* A triangle together with one neighboring odd vertex has four distinct opposite anchors.

In each case the number of opposite anchors is at least the cardinality of the displayed small shore, so the child retaining the opposite shore cannot shrink strictly.

It remains to consider the three coordinate bonds. Both shores have eight vertices, and all four boundary edges have different endpoints on each shore. Hence each direction has

    b=p=4,  d_j=1,  L=b-min_j d_j=3.

The M profile therefore requires exactly q=2p-1=7 vertices W, and every internal cut splitting W must have order at least three.

Each eight-vertex shore consists of two replacement triangles and two odd vertices. Each whole triangle has internal boundary two in this shore. Thus any internally 3-edge-inseparable set W is contained in one triangle or in one of the two remaining singleton odd vertices. Inside a triangle, the third port whose external attachment crosses the original coordinate cut has internal degree two, and can itself be separated by two edges. Consequently every internal 3-edge-inseparable class has cardinality at most two. The M requirement |W|=7 is impossible.

The E profile requires at least p=4 vertices W with every internal cut splitting W having order at least k=5. Isolating any chosen member of W costs at most its original degree three, so E is impossible as well.

Both profiles fail in both directions of all otherwise productive bonds. No stronger resilience or boundary-dominance check is needed once these necessary internal-cut conditions fail.

## 4. An explicit width-three elimination certificate

The following elimination order has maximum later-neighbor set of size three, after the usual fill operation that makes the remaining neighbors of an eliminated vertex a clique:

    0,3,5,6,8,10,9,12,14,11,13,1,2,4,7,15.

The successive later-neighbor sets are

    0:  {1,8,9}
    3:  {1,10,11}
    5:  {1,12,13}
    6:  {2,14,15}
    8:  {1,2,9}
    10: {1,2,11}
    9:  {1,2,4}
    12: {1,4,13}
    14: {2,4,15}
    11: {1,2,7}
    13: {1,4,7}
    1:  {2,4,7}
    2:  {4,7,15}
    4:  {7,15}
    7:  {15}
    15: {}.

This gives a tree decomposition of width at most three. In particular the tw(G)>=5 automatic YES gate cannot settle this graph. The claim here is an upper bound; no exact treewidth value is required.

## 5. The canonical cactus threshold is exactly eight

For clarity, use the canonical recognition definition from the cheap-cactus-with-small-shores theorem. For an integer s>=0, call a cheap bond large if both its shores have more than s vertices. Let F_s contain precisely those original edges whose endpoints are not separated by any large cheap bond. Let P_s be the connected components of (V(G),F_s), and let Q_s be the weighted simple quotient obtained by contracting these components and adding the multiplicities of parallel quotient edges.

The canonical criterion succeeds precisely when Q_s is a cactus and all of its quotient bonds are cheap. Equivalently, every bridge weight is below five, and the sum of any two distinct weights on each cycle is below five. Define sigma(G,5) as the least s for which this criterion succeeds.

At s=7, the only large cheap bonds are the three coordinate splits. Their common signature classes, and also the connected F_7 components, are exactly

    {0,8,9}, {1}, {2}, {3,10,11}, {4}, {5,12,13}, {6,14,15}, {7}.

Their weighted quotient is the original cube with all twelve edge weights equal to one. The cube is not a cactus: an edge lies in two different square cycles. Thus the canonical criterion fails at s=7.

For every s<7, F_s is a subgraph of F_7. Accordingly P_s refines P_7, and Q_7 is a minor of Q_s obtained by contracting the connected refinements inside each P_7 part. Since cactus graphs are closed under taking minors, Q_s cannot be a cactus either. This proves failure for every s<8, including s=4 and s=6.

At s=8 there are no large cheap bonds, by the complete classification. Thus F_8=E(G), Q_8 is a single vertex, and the criterion succeeds vacuously. Therefore

    sigma(G,5)=8.

The original supplied-partition theorem's canonical recognition equivalence also means there is no alternative connected cactus partition satisfying its conditions with s<=7. This is a statement about that precise quotient criterion, not about all possible algorithms for this graph.

## 6. Exact ordinary and disjoint scramble numbers

In fact

    sn(G)=dsn(G)=4.

For the upper bound, let H={1,2,4,7} be the four surviving odd vertices. The components of G-H are exactly the four replacement triangles. Suppose a scramble of order at least five has an egg avoiding H. By connectedness, that egg lies in one triangle T. Since delta(T) has only three edges, no other egg can lie wholly outside T. Hence every egg meets T, giving a hitting set of size three, a contradiction.

Thus every egg in any hypothetical order-five scramble meets H. But then H itself is a hitting set of size four, again a contradiction. This proves sn(G)<=4 for arbitrary overlapping eggs.

For a matching lower bound, take the four pairwise-disjoint edge eggs

    {1,0}, {2,8}, {4,9}, {7,11}.

Their hitting number is four. Every bond of size below four has, by Section 2, a shore that is either a singleton or a whole replacement triangle. Neither type of shore contains any of these eggs, since every egg has one odd endpoint and one triangle endpoint. Consequently no cut of size below four can separate two whole eggs: such a cut would contain a bond of no larger size still separating them. The four disjoint eggs therefore have order at least four. Since dsn(G)<=sn(G), both parameters equal four.

A targeted independent finite check gives the same upper conclusion. Each of the fifty-six cheap bonds with a shore of size at most four must orient away from that small shore in an order-five scramble; an inward orientation would give a hitting set of size at most four. The only remaining choices are the eight orientations of the three balanced coordinate cuts. For each of these eight choices, exhaustive examination of the 1,820 four-vertex deletions finds ten obstructions to the connected-component witness condition. The same deletion H={1,2,4,7} is an obstruction for all eight choices. The analytic argument above explains this common certificate without requiring any orientation enumeration.

## 7. Reproducible certificate and exact scope

The standard JavaScript file [half-truncated-cube-residual-agent46.js](half-truncated-cube-residual-agent46.js) uses only integer masks and exhaustive finite loops; it has no package dependency. Run it with Node.js. The committed JSON is its actual freshly executed output.

It checks all 2^16 vertex masks, the minimum cut, both-shore connectivity for all fifty-nine cheap bonds, the complete five-type classification, strict productivity for every bond, all internal cuts of each productive removed shore, the canonical quotients at s=6,7,8, and every fill step of the explicit width-three elimination order. It also checks the common four-vertex upper certificate, all cuts separating the four disjoint lower eggs, and all eight remaining cut orientations against all 1,820 four-vertex deletions. Its only three productive bonds each have maximum internal 3-edge-inseparable class size two on both sides, excluding M. Maximum degree three excludes E.

The exact value sn(G)=dsn(G)=4 has its own explicit lower and upper certificates in Section 6. It is not inferred from profile irreducibility, failure of the cactus criterion, or the treewidth upper bound.

This finite graph disproves an attempted completion using a fixed threshold at most seven. A universal larger constant after current reductions remains an open structural question. Recursive triangle inflation was explored, but larger three-terminal shores can acquire the majority profile; no unbounded counterexample is claimed.
