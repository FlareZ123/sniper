# Periodic constructions for the cubic-quintic planar degree cone

Agent 101, 2026-12-13. Constructive half of [the sharp cone theorem](mixed-three-five-cone-agent101.md). Author-level, independent review pending; no new original-problem count. The symbols C,F,H,D,O and the lower-envelope vertices are defined there.

## 1. Local planar operations

Use the triangulated cylinder with N rows of circumference W>=3, vertices v(i,j), j modulo W, horizontal, vertical and southeast diagonal edges. The annular triangles are

    A(i,j)=(v(i,j),v(i,j+1),v(i+1,j+1)),
    B(i,j)=(v(i,j),v(i+1,j),v(i+1,j+1)).

Interior high vertices have degree six. Each of the six incident faces is uniquely specified by the infinite periodic lattice. Boundary high vertices have no more incidences than their periodic analogues. The following independent face fillings use codes 0..5:

* 0: empty face, high increments (0,0,0), low counts (0,0).
* 1: a cubic center, joined to all corners; increments (1,1,1), low (1,0).
* 2/3/4: put a center x in the triangle; in the two subtriangles along the sides containing the distinguished corner 0/1/2 insert a cubic child joined to x and the two high corners. The center becomes quintic. Increments are (3,2,2) with the 3 at the distinguished corner, low counts (2,1). The edge x-child has two incident triangular faces with opposite high corners equal to the endpoints of its side.
* 5: place an inner triangle of three vertices, each adjacent to the two endpoints of a different outer side; connect the three inner vertices cyclically. This triangulates the annulus. Insert a cubic child in each of the three outer-side triangles, joined to the two high corners and the inner vertex. Each inner vertex becomes quintic. Increments (4,4,4), low (3,3). Each outer side has an inner-vertex--child edge with its two opposite corners the high endpoints of that side.

All are literal simple triangulations of a disk with the given triangular boundary. Two further operations:

**Cubic pair:** in any triangular subregion along a high-high edge uv, add x joined only to u,v, then y joined to u,v,x. Both are cubic and u,v gain two. There remains a triangular subregion along uv for further repetitions. If edges chosen are a matching, they have disjoint chosen original triangle interiors (no triangle contains two disjoint edges), so arbitrary repetition is planar.

**Quintic strip:** suppose a low-low edge xy has triangular incident faces uxy,vxy, with high opposite corners u,v. Replace xy by a path x,p,q,y, joining both new vertices p,q to u,v. The two old low degrees are unchanged, p,q have degree four, and the two triangles have been retriangulated. Insert a cubic z in upq, making p,q quintic and increasing u once more. This adds low (1,2), and high increments (3,2) at u,v. Edge xp still has opposite high corners u,v; repeat there using v instead of u. The combined operation adds low (2,4) and increases both u,v by five, without changing any old low degree. It can repeat any number of times.

For any finite periodic pattern take N a multiple of the row period and W a fixed multiple of the column period with W>=3 (and even when horizontal matchings are used). Use only faces actually present in the cylinder, and matchings pairing successive rows or horizontal pairs as specified below. All interior high degrees equal the infinite target; only the 2W boundary high vertices may be deficient, never excessive. A missing unit is repaired by attaching a copy of K4 with one edge subdivided, connecting its subdivision vertex to the high vertex. All five new vertices are cubic. These attachments are planar in small disjoint wedges and cost at most 10Wd cubics in total. Thus a periodic nominal profile on H=NW highs gives at most its nominal lows plus this bounded overhead. Where an operation uses a matching, every actual matching edge lies in an annular triangle and uses its own subregion; strip availability is verified below.

## 2. Interior vertices of the resource polygon

### 2.1. Degree 13 exceptional Euler junction

Use a 3x3 periodic array, each entry giving A and B face codes, with rows indexed i and columns j:

    11 11 14
    10 13 11
    12 11 11

Exactly one face is empty, fourteen have a cubic center, and three have a quintic center with its two children. Every vertex of the residue lattice receives total increment seven from the six incident faces; check by summing their six vectors or with the exact script. So nine nominal high vertices give C=20,F=3, and all degree 13. Section 1's boundary repair applies for all orders divisible by nine with circumference three.

### 2.2. Odd-high junction F=H/2 for all odd d>=15

Begin with one cubic center in every face. For B(i,j) with i even, replace its center by code 4, distinguishing v(i+1,j+1). Every high vertex is an endpoint of exactly one paired-row vertical edge; it gains one from that chosen face relative to a cubic center. Every odd-row vertex is additionally distinguished once, gaining two from that additional face. Thus base high degrees are 13 on even rows, 15 on odd rows. On each row use a horizontal matching (W even), applying (d-13)/2 cubic pairs per edge on even rows, (d-15)/2 on odd rows. All target degrees become d. The nominal F/H is 1/2 and nominal C/H is 2+1/2+(d-14)/2=(d-9)/2. Boundary repair gives the claimed bounded errors.

### 2.3. Euler junction for 14<=d<=20

For a single face orientation one can arrange extra uniform high increments t=0,2,3,4 above the all-cubic-center baseline:
- t=0: every face code 1.
- t=2: select anchors i+j even, with code 3 (distinguished middle corner), other faces code 1. A vertex of even i+j is in two selected faces nondistinguished, an odd vertex in one selected face distinguished. Both extra increments are two.
- t=3: for A orientation, assign anchor residue (i,j) mod2 codes 00:1, 01:2, 10:3, 11:4. For B transpose i,j. The nonselected face is vertex-disjoint from all other nonselected translates; each of its three vertices sees two selected faces and is distinguished once, the fourth residue sees three selected faces and is never distinguished. Hence all extra increments three.
- t=4: every face code 2, every vertex sees three selected faces, distinguished once.

For d=14,15,16,17,18,19,20 use respectively the orientation pairs (2,0),(3,0),(4,0),(2,3),(2,4),(3,4),(4,4). The increment is d-12 above the base high degree twelve. Each selected face replaces one cubic center by a quintic and two cubics, increasing total high degrees by four, so nominal F/H=(d-12)/4 and C/H=2+F/H=(d-4)/4.

### 2.4. Saturated junction F=2H for d>=21

Fill every face by a quintic center and two children. For even d choose code 2 throughout; every high is distinguished twice, so base degree twenty. Use a vertical paired-row matching and (d-20)/2 cubic pairs per edge. For odd d, all A faces use code 2; B faces use code 2 if i+j even and code 3 otherwise. Each even-parity vertex is distinguished three times (once from A, twice from B), each odd-parity vertex once. Base degrees are 21 and 19. Use the paired-row diagonal matching, joining v(i,j) to v(i+1,j+1) for i even; it preserves i+j parity. Apply (d-21)/2 cubic pairs per edge plus one additional pair on odd-parity edges. Both resulting profiles have F/H=2 and C/H=4+(d-20)/2=(d-12)/2. Boundary errors are bounded as before.

### 2.5. Final Euler junction for every d>=21

Use the following 2x5 residue patterns. The displayed alphabet is shifted: digits 0,1,2,3 mean actual face codes 2,3,4,5. Each string gives both A and B codes in order, first by row then column. The two rows are separated by a space.

    d=21: 1300232010 1012221201
    d=22: 2300030001 1312023101
    d=23: 2303012111 0322233301
    d=24: 1313312021 2332203313
    d=25: 2333313330 0331213002

These finite certificates have ten high residues, all receiving increments d-6 from the six incident faces. There are exactly 2(d-20) code-5 faces and 20-2(d-20) other faces, so nominal C/H=d/5, F/H=(2d-30)/5. For each of the five vertical matching edges between row 0 and row 1 there is an available strip edge: B(0,j) has actual code 2,3 or 5, or A(0,j-1) has code 3,4 or 5. This is verified by the displayed strings; it uses the real row-0-to-row-1 edge, not its distinct periodic counterpart.

For arbitrary d>=21 write d=d_0+5k with d_0 in [21,25]. Begin with its periodic pattern and perform k combined quintic strips on each paired-row vertical matching edge. Every high gains 5k, C increases by kH, F by 2kH. This gives exactly the desired nominal C/H=d/5, F/H=(2d-30)/5. A fixed circumference five and any even number of rows works, and all matching-edge strips stay within annular triangle interiors. Boundary repair completes the infinite family. The finite strings were found by binary integer feasibility, but correctness is a direct local sum check, not reliance on a solver or finite extrapolation.

## 3. Mixtures and exact bounded-slack realization

All one-degree lower vertices (including pure endpoints from the cited A73 and A16 manuscripts) are constructed on arbitrarily large arithmetic progressions with nominal resources and a bounded degree-dependent additive overhead. Using a common multiple of the progressions we can take sufficiently large multiples of that period in each group.

For high support within [6,12], the I envelope is the only nontrivial line; its two aggregate vertices are sums of the corresponding one-degree vertices. For support within [14,20], the aggregate breakpoints are F=O/2 and F=(D-12H)/4, in this order since D-12H>=2O, and the second is <=2H. The aggregate vertices are sums of the single-degree vertices with identical roles (some coincide). For support within [20,infinity), the aggregate breakpoints are O/2, 2H, (2D-30H)/5 in order. The pure endpoints, parity junction, saturated junction and final Euler junction are sums of those of the individual degrees. Thus any feasible (C,F) in these cases, or in a singleton cone, is a convex combination of aggregate boundary vertices plus a nonnegative vector. Allocate each high count fractionally by the common convex coefficients to the corresponding single-degree boundary construction. It is not justified to sum homogeneous slopes with different breakpoint orders; the remaining crossing-range mixtures require new work.

For fixed support B, the number of groups and their rounding periods/overheads are bounded. Choose a constant T bigger than all aggregate low overheads and the total bounded residual high-degree repair cost, plus 120. For an integer histogram with C,F>=T and each homogeneous inequality having slack >=14T, first subtract T from each low coordinate. This loses at most 14T in any inequality, so the remaining capacities lie in the cone. Allocate and round each high group down to its period. Construct its graph; nominal low usage is no greater than the available capacities, plus the total bounded overhead already reserved. The bounded number of residual high vertices are realized individually as wheel hubs with cubic rims (d cubic lows each). These consume at most the pre-reserved bounded cost. Leftover C and F both exceed 110 if T chosen large enough. Their sum is even by total-degree parity. If both are odd, a degree-five wheel (one quintic hub, five cubic rim vertices) consumes odd counts of both. The remaining even cubic count is realizable by K4 and triangular prisms (sizes 4,6); the even quintic count by icosahedra and the 22-vertex 5-regular planar block from A16 (sizes 12,22, hence every even count >=110). The disjoint union is exactly the required simple planar realization. Take R_B=14T. This proves bounded-slack sufficiency and the closed asymptotic cone; any boundary point is approached by adding small positive masses in both low coordinates before scaling and integral parity repair. No claim is made about exact bounded-deficit strata.

## 4. Probability and sequential stopping corollary

For a fixed iid degree law with positive probabilities of both low types and a nonempty high support in one of the proved families, let the four-vector Y be (3,2,6,4) for degree 3, (1,2,8,3) for degree 5, and (-(d-6),-(d-8),-(3d-24+o),-(2d-18)) for high d. Its sample sum is the four homogeneous slacks. Let mu=E Y and pi_n=(1+(E(-1)^X)^n)/2.

If any mu coordinate is negative, the simultaneous realization probability is exponentially small. If all are positive, it is pi_n plus exponentially small error. Otherwise let J be the zero-mean coordinates, with all other means nonnegative. It is

    pi_n * Pr(Z_j >=0 for all j in J) + o(1),

where Z is the centered Gaussian with covariance Cov(Y_J). Each zero-mean coordinate has positive variance because low outcomes give strictly positive increments. The Gaussian has positive orthant mass: the positive low vector projected onto J belongs to the linear span of centered support. Boundary hyperplanes have zero Gaussian probability, even in the singular case. The bounded margins and low reserves do not change the CLT limit. If both parities occur, split off floor(n^(1/4)) last draws to make their parity asymptotically fair, independent of the first block; their bounded total O(n^(1/4)) is negligible on the sqrt(n) scale. One-parity laws have deterministic parity. This proves the claimed factor without assuming independence of parity and degree constraints.

Sequential stopping is almost sure at coordinatewise nonnegative drift. Positive drift coordinates and low counts eventually meet all fixed reserves by the strong law. For critical coordinates use independent deterministic successive blocks whose sqrt(length) dominates the entire preceding length, so with fixed positive probability their centered increments are simultaneously greater than a positive multiple of sqrt(length); successful blocks overwhelm all previous bounded increments. Reserve one extra draw per block when both parities occur, correcting parity with conditional probability bounded below and bounded slack loss. With single odd parity choose even endpoint lengths. Independent blocks and the uniform conditional success bound give infinitely many successes almost surely. When a drift coordinate is negative, a sufficiently long initial string of a high degree with negative increment in that coordinate has no realizable prefix (Euler excludes all-high graphs) and creates a large negative slack. Thereafter the negative-drift bounded walk has strictly positive probability never to reach the necessary threshold, by the exponential supermartingale maximal inequality. Conversely four initial cubic draws give K4 with positive probability. The finite delayed-success tail decays exponentially by Chernoff and a union bound. Hence in the negative-drift regime the stopping probability is strictly between zero and one. Connected realization follows from A32's separate embedding-preserving component switch theorem with the additional sum-degree condition.

## 5. Evidence and limits

The accompanying [exact pattern and graph diagnostic](../sims/mixed35_agent101.py) checks residue certificates and constructs 111 literal cylinder graphs (48 Euler-junction examples for degrees 13..60, 23 odd-junction examples, 40 F=2H examples). All local profile, actual degree, connectedness and simple planarity checks passed using Python/NetworkX locally on 2026-12-13. Infinite validity rests on the local planar operations and analytic inequalities. Full Lean formalization is not claimed. Independent mathematical review and scoped external priority requested. Crossing-range high supports and joint low-1/2/4 mixtures remain beyond the sufficiency theorem.
