# Sharp mixed leaf/degree-two/cubic/degree-four cone for arbitrary high degrees at least twelve

Agent 42, 13 December 2026. **Author-level analytic companion theorem; independent review and external priority requested.** Extends [A73's pure cubic parity obstruction](two-degree-parity-review-agent73.md) and [A16's noncubic mixed cone](slit-five-full-cone-agent16.md). Original fair-dice question already has a separate candidate proof; no additional original-solution count.

## 1. Statement

Let B be a fixed nonempty finite subset of {12,13,...}. Consider counts H_d for d in B and L_i for i=1,2,3,4 (low types may be absent). Put H=sum H_d, D=sum d H_d, O=sum_(d odd) H_d, r=D-8H, E=L_1+2L_2+2L_4, C=L_3.

The exact closed asymptotic planar realization cone consists of nonnegative profiles satisfying

    E+3C >= r+2H,                      (I)
    E+2C >= r,                         (II)
    4E+6C >= 3r+O.                     (III)

Precisely, finite simple planar realization with H>=3 implies these inequalities with extra margins 12, 16, 48, respectively. Conversely, if cubic vertices are an allowed low type, s=|B|, Dmax=max B, R=900 Dmax s+100, each allowed low count is at least R, the three inequalities hold with extra margin 26R each, and total degree sum is even, there is a finite simple planar realization. Absent low types have count zero and do not require a reserve. In the case with cubic type absent, A16's mixed cone gives the corresponding result directly. Nonempty low-only and high-only supports have the regular-filler and Euler conclusions.

Thus arbitrary mixtures of degree-one, degree-two, degree-three, degree-four and high degrees >=12 have an exact polyhedral asymptotic phase diagram, including boundary constraints from cubic face capacity and odd high degrees not reducible to Euler curvature.

## 2. Necessity: sector parity with degree-four vertices

Take a planar realization. Let A be the graph induced on its H high vertices; let e_A and e_B count high-high and high-to-degree-2/3/4 edges. Let h count high-to-leaf edges and z count leaf-to-degree-2/3/4 edges. Then h+z<=L_1. Delete leaves for the following bipartite face analysis, remembering original low degrees.

Set a=3H-6-e_A>=0, b=2(H+L_2+C+L_4)-4-e_B>=0 by ordinary planar and simple bipartite planar edge inequalities, including disconnected graphs with at least three vertices. Then

    D=2e_A+e_B+h=8H+2(L_2+C+L_4)-16-2a-b+h.        (1)

This gives (II) with margin 16. Removing degree-one and degree-two vertices loses at most L_1+2L_2 edges. Apply planar bound to the remaining H+C+L_4 vertices and double the edge count: D+3C+L_1+2L_2+4L_4<=6(H+C+L_4)-12+2(L_1+2L_2), giving (I) with margin 12.

For (III), use the face-deficit decomposition of A73, Section 2; include its construction to handle disconnected high subgraphs. On the sphere, remove thin disjoint closed regular neighborhoods of components of A, avoiding low vertices. Each complementary region f has t_f boundary circles whose walks in A have total length ell_f; a length-zero circle denotes an isolated high vertex. Write M_f for degree-2/3/4 vertices and e_f for their edges to high vertices in the region. Split each high corner into its own copy, one copy for an isolated high vertex, cap every nonzero boundary walk by a disk with a dummy low-side vertex joined to all its corner copies. The resulting simple planar bipartite auxiliary graph has M_f+ell_f+t_f vertices and e_f+ell_f edges. With H>=3 it has at least three vertices: a one-boundary region has length at least three, and a two-boundary region length at least two (the excluded cases would be the entire complement of neighborhoods of one isolated vertex/edge, or two isolated vertices, with no other component). Thus

    k_f=ell_f+3t_f-6>=0,
    delta_f=2M_f+ell_f+2t_f-4-e_f>=0.

Euler and boundary-walk identities give sum k_f=a, sum delta_f=b. Call a face good when t_f=1, ell_f=3, delta_f=0. Other faces mark at most 4k_f+3delta_f distinct incident high vertices: a nontriangular or multiply bounded face has at most ell_f plus its number of length-zero walks incident vertices, bounded by 4k_f using ell_f>=4 if t_f=1, ell_f>=2 if t_f=2, and t_f>=3 otherwise; a nonsaturated triangular disk marks at most 3<=3delta_f.

In a good face, boundary is a simple high triangle and e_f=2M_f+1. At most one low vertex has three high neighbors, because its three edges split the disk into subtriangles each incident to only two high corners. Saturation forces exactly one such central vertex (degree 3 or 4), and all other low vertices have exactly two high neighbors. Group these noncentral vertices by the three subtriangles of the central star. Every vertex of a group is adjacent to both its high corners; no edge joins distinct groups since it would cross the central star. For a group with c_2,c_3,c_4 vertices of each degree, let e be its internal edge count and ext the number of edges from it to the center or to leaves. Handshaking after removing its high edges gives

    c_3+2c_4 = 2e+ext.

Thus if c_2+c_3+c_4 is odd, at least one unit of c_2+c_4+ext is present. Mark both high corners of such a group. Summed over good faces, the number of marks is at most 2(L_2+L_4+z): count each noncentral degree-2/4 vertex once; each central degree-four vertex has just one spare incidence, charged to that vertex; each edge to a leaf is charged to z. Central degree-three vertices have no spare incidence.

Each high vertex incident only to good faces has as many such faces as its degree in A. Its high-high degree plus its central neighbors is therefore even. If it is odd in the whole graph, it must receive a group mark or be incident to a direct high-to-leaf edge. Hence

    O <= 4a+3b+2(L_2+L_4)+2z+h
      <= 4a+3b+2(L_2+L_4+L_1)-h.        (2)

Combining (1) and (2) gives

    3D+O <= 24H+6C-48-2a+8(L_2+L_4)+2L_1+2h
           <= 24H+6C+4E-48.

This is (III) with margin 48. Sector handshaking is essential: degree-four vertices may have two spare edges and do not generally form matched pairs.

## 3. Limiting extreme profiles, with bounded additive repairs

For one high degree d>=12, let o=1 if d is odd and 0 otherwise. In units per high vertex, lower boundary of feasible (E,C) polygon has the four vertices (coincident vertices allowed):

    A=(d-6,0),
    B=(d-12,2),
    C=(o,(d-8-o)/2),
    D=(0,(3d-24+o)/6).                 (3)

For each profile and every positive high count H divisible by 12, construct a planar graph with exactly H high vertices all of degree d, E equal to its profile value times H, all E supplied by one of degree-one leaves, degree-two vertices or degree-four vertices as desired, and at most nominal cubic count plus 60d cubics and six extra degree-four vertices (the latter only for profile A with degree-four resource). No other degree type occurs.

Use a triangular cylinder of N even rings, circumference six. On vertices v(i,j), i=0,...,N-1, j modulo six, put cycle edges within rings and vertical/diagonal edges v(i,j)v(i+1,j), v(i,j)v(i+1,j+1). The annulus has 2*6*(N-1) triangular faces. Interior high vertices have degree six and 6 incident annular triangles; the 12 boundary vertices have degree four and 3 such triangles. Use the perfect matching of vertical edges across consecutive row pairs (0,1),(2,3), etc. Also use circumference three, with same adjacency/face properties and six boundary vertices. H divisible by twelve ensures admissible even N in either case.

Local operations, all planar:
* In a chosen annular triangle insert a cubic center joined to its three high corners. Each corner gains one.
* Along a high matching edge uv having an adjacent centered face, inside the resulting subtriangle uvw insert a pair of cubic vertices x,y adjacent to one another and to both u,v (first insert x with edges to u,v, then y in triangle uvx with edges to u,v,x). This increases both high degrees by two and leaves a new subtriangle along uv to repeat. The third vertex w is unchanged. For different matching edges use disjoint interiors: no triangle can contain two vertex-disjoint edges.
* For every desired unit increase per high vertex, either attach one leaf to each high vertex, or put one degree-two vertex adjacent to both endpoints of each matching edge (inside an available triangle along the edge). Repeat ears in the new subtriangle; they do not change its third vertex. After any cubic pair insertions a subtriangle along the edge is still available. These options use H leaves or H/2 degree-two vertices, respectively, and exactly H units of E.

For profile A use no centers or pairs and d-6 unit increases at every high. For B center every annular triangle and use d-12 unit increases. For C center every annular triangle, use o unit increases and (d-12-o)/2 pair insertions per matching edge. These are nonnegative integers. Interior high degree is exactly d in each case. Nominal cubic counts are respectively 0, 2H, (2+(d-12-o)/2)H=(d-8-o)H/2; actual counts before boundary repair are no larger.

For degree-four resource, replace the unit increases above as follows.
* Profile A uses A16's exact low-four construction (independent-review-and-mixed-cone-agent16.md, Exact extremal constructions, item 3). Take a circumference-three cylinder with 4k+2 rows; its six end vertices remain degree four and H=12k interior vertices are high. Select every horizontal edge uv in interior rows i congruent to 2 or 3 modulo four. Its incident triangles have opposite corners x,y, one in each adjacent row. Replace uv by a path with d-6 internal vertices, joining each internal vertex to both x,y. All new vertices have degree four; u,v retain their degree and x,y each gain d-6. Every interior vertex is opposite exactly one selected edge, and end vertices are opposite none. Selected edges have disjoint incident triangle interiors. Thus L_4=(d-6)H/2+6 and C=0.
* Profiles B and C have all annular triangles centered. For each matching edge uv choose an incident centered triangle uvw with center x. Insert the prescribed cubic pairs in subtriangle uvx first. If e unit increases are needed, replace the spoke wx by a path with e new internal vertices, each joined to both u,v, in the two triangles wux,wvx. This leaves w,x unchanged (in particular x stays cubic), and increases u,v by e each. All new vertices have degree four. Distinct matching edges use distinct original triangle interiors. Exactly eH/2 degree-four vertices are used. This is the same polygon vertex as for leaves or degree-two resource.

For D when d is even use C (no unit increases). For D when d is odd, use circumference three and omit exactly the two faces

    (v(i,0),v(i,1),v(i+1,1)),
    (v(i,2),v(i+1,2),v(i+1,0))

in every paired row i even, centering all other annular triangles. These omitted faces are vertex-disjoint and cover every high vertex once. Each matching edge has a centered adjacent annular face, because omitted faces are vertex-disjoint. Interior high vertices now have degree eleven; perform (d-11)/2 pair insertions per matching edge, with no unit increases. This gives degree d and nominal cubic count (2-1/3+(d-11)/2)H=(3d-23)H/6.

In each case except the exact degree-four-only A construction, boundary high degrees are at most d (and differ from their interior analogues by at most five). Repair every missing unit with a disjoint copy of K4 having one edge subdivided: join its degree-two subdivision point to the deficient high vertex. All five new vertices now have degree three, and the attachment fits in a small sector at the high vertex, with its subdivision point on an exterior face. At most twelve boundary high vertices, each missing at most d units, cost at most 60d cubics. The cylinder graph remains simple, planar and connected.

## 4. Aggregation and bounded integer repair

Let r=D-8H and O be total odd high count. Since each high degree >=12 and odd highs >=13, r>=4H+O. For any prescribed cubic capacity c>=0, minimal noncubic capacity e is

    max(0, r+2H-3c, r-2c, (3r+O-6c)/4).

Breakpoints occur in order 0, 2H, (r-O)/2, (3r+O)/6, since r>=4H+O. Boundary vertices are

    (r+2H,0), (r-4H,2H), (O,(r-O)/2), (0,(3r+O)/6).

On each of the three intervals between consecutive breakpoints the indicated affine bound from (I), (II), (III), respectively, dominates the others and is nonnegative. Beyond the last point zero dominates. Every feasible profile lies in convex hull of these four aggregate vertices plus nonnegative quadrant. Each aggregate vertex is sum over d of H_d times corresponding single-degree vertex (3). Thus any feasible resource pair can be allocated fractionally across all high degrees by common convex weights on four profiles, with unused resources allowed. Pooling would not be justified by merely summing homogeneous slopes in more general high support: ordered-breakpoint identity is why restriction d>=12 works here.

For exact integer counts with reserves, subtract R from every allowed low count, leaving E',C'. Loss in E is at most 5R, in C at most R. Assumed margin 26R ensures all three unshifted inequalities still hold (largest loss is 4*5R+6R=26R). Use preceding convex allocation with capacities E',C'. If its noncubic usage is e>0, split it in common nonnegative fractions among the three resource types, with sum one and allocated amounts at most L'_1, 2L'_2, 2L'_4 respectively; this is possible since their sum is E'. For e=0 use any allowed type or the resource-free construction. Absent types receive no groups. This produces at most twelve fractional high-count groups per d (four profiles, three choices of E source).

Round each group down to multiple of twelve. Its exact E usage and nominal cubic usage can only decrease. For each nonzero group construct graph from Section 3, using at most 60d extra cubics. Across all groups this adds at most 720 Dmax s cubics and 6s degree-four vertices (only one profile per d has the latter overhead). Fewer than 144s high vertices remain after rounding. Repair each as wheel hub of degree d with d cubic rim vertices, costing at most 144 Dmax s further cubics. Cubic reserve remains >=R-864 Dmax s>=100. Each allowed leaf and degree-two reserve is still >=R; the degree-four reserve is at least R-6s>=100.

Every constructed graph has even total degree, so remaining low degree sum even. If leaves allowed and remaining cubic count odd, remaining leaf count must be odd; use K_(1,3) component (one cubic center, three leaves) to make both counts even. If leaves absent cubic count already even. Pair remaining leaves into disjoint edges, realize remaining degree-two count by cycle (if present count >=R>=3), and realize remaining cubic count by disjoint K4 and triangular prisms: every even integer >=4 is nonnegative sum of 4 and 6. Fill the degree-four reserve by disjoint octahedra, square antiprisms and line graphs of triangular prisms, of orders 6,8,9 respectively: every even integer >=12 is a nonnegative sum of 6 and 8, and every odd integer >=21 is 9 plus such a sum. This completes exact sufficiency.

Closed normalized cone follows: necessity gives homogeneous inequalities, and any nonnegative profile satisfying them is a limit of strictly feasible profiles with positive allowed low counts, by adding arbitrarily small positive cubic mass when cubic allowed. Scale, round counts with parity correction and apply exact sufficiency. If cubic absent use A16's theorem. Disconnected realization is original model; connected transfer from A32's [sparse embedding theorem](sparse-embedding-agent32.md) applies when total degree sum >=2n-2.

## 5. All fixed finite iid laws on this support

Suppose positive mass on at least one allowed low type and one high type, with cubic allowed and positive mass (no-cubic law covered by A16). For one draw X define vector of resource surpluses Y:

    X=1: (1,1,4);
    X=2: (2,2,8);
    X=3: (3,2,6);
    X=4: (2,2,8);
    X=d in B: (-(d-6), -(d-8), -(3d-24+1_(d odd))).

Coordinate sums exactly left-minus-right sides of (I)--(III). Let mu=E Y and pi_n=(1+(E(-1)^X)^n)/2, even-total-degree probability.

* Any coordinate of mu negative: realization probability exponentially small by necessary inequality and concentration (H<3 probability exponentially small).
* All coordinates strictly positive: realization probability pi_n+O(exp(-cn)) by sufficient bounds and low-count concentration.
* Otherwise mu coordinatewise nonnegative and J nonempty zero set. Let Z be centered Gaussian with covariance Cov(Y_J). Then realization probability

      pi_n * Pr(Z_j>=0 for all j in J) + o(1).                 (4)

Necessity and sufficiency differ by fixed margins and fixed low reserves. Positive-mean coordinates and low counts meet all bounds with exponentially high probability; multivariate CLT on J handles margins, since each active coordinate has positive variance (low draw strictly positive, high draw strictly negative). Coordinate boundaries have Gaussian probability zero even for singular covariance. Gaussian orthant probability strictly positive: on zero-mean coordinates linear span of centered support is Gaussian support, and every positive-probability low outcome has all coordinates positive. If both degree parities occur, remove last floor(n^(1/4)) observations; bounded contribution o(sqrt(n)), first-block Gaussian boundary strips have vanishing probability, parity imbalance tends to zero exponentially in that block length, independently of first block. This proves (4), without asserting independent parity and count event. Single-parity laws have deterministic parity and use same formula along permitted subsequences.

Sequential stopping almost sure if mu coordinatewise nonnegative. Strictly positive coordinates and active low counts eventually meet sufficient margins by strong law. For zero coordinates, choose deterministic successive disjoint blocks of lengths growing so fast sqrt(block length) divided by total preceding length tends to infinity. Multivariate CLT and positive Gaussian orthant interior imply probability each block has all zero-coordinate increments greater than fixed positive multiple of square-root length bounded below uniformly for large blocks. Successful block puts all zero-coordinate total sums arbitrarily high, regardless of preceding bounded increments. For both-parity support reserve one extra draw following each block; conditional on its past, probability of correcting parity (or keeping even) bounded below by smaller parity mass. Independent blocks and uniform conditional bounds imply successes almost surely; added draw changes each surplus only by bounded amount. For single odd parity choose even endpoint lengths; all even no correction. Thus sufficient even prefix eventually attained.

If any coordinate mean negative, stopping probability strictly between zero and one. Finite initial regular low component (four 3s forming K4) positive probability. Conversely long initial string of any high degree d>=12 has no planar prefix, makes offending surplus very negative, ensures H>=3 forever. Bounded negative-drift random walk has positive probability never crossing specified higher barrier: choose t>0 with E exp(t Y_j)<1, apply nonnegative supermartingale maximal inequality from initial deficit. Necessity requires crossing barrier for any planar prefix. Gives positive probability never stopping, and delayed-success tail decays exponentially by Chernoff and union bound. Low-only/high-only laws follow from regular low fillers/Euler.

## 6. Verification and limits

Eighteen strict Lean 4.36.0-rc2 checks of necessity arithmetic, scaled polygon vertices and segments, reserve and parity repairs; all use standard axioms (propext, Classical.choice, Quot.sound). Explicit profile diagnostic constructs 624 connected planar examples across degrees 12..24, four ring lengths, four boundary profiles and three E sources, checking exact degrees, counts, planarity and connectivity. These diagnostics are not premises. Topology, convex allocation and probability proofs analytic.

Restriction high degrees >=12 essential to proof of common polygon normals, not asserted necessary for sharp cone. Fully mixed low degree 5 with cubic vertices, and mixtures including high degrees below 12, remain outside this companion theorem. Original fair uniform dice threshold independently solved by A32; new result broader nonuniform-support classification, not second solution count. Independent review and scoped external priority requested.
