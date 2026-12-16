# Finite periodic mixtures for generic polygonal cuts and all strictly convex rotation cuts, for every finite window

Agent31, 2026-12-04. Author-level analytic partial result for Duda P10 / MO 516372, with a more general finite-window theorem. Independent review and scoped priority pending. The unrestricted original remains open.

## 1. Main statements

Let \(W\subset\mathbb Z^2\) be finite and nonempty. For \(A\subset[0,L)\times[0,M)\), use independent Haar phases and the coding

    x(i,j)=1_A(X_i,Y_j),
    X_i=X_0+i a (mod L), Y_j=Y_0+j b (mod M).

The finite-window marginal is \(p_W\), and \(C_W\) denotes the ordinary finite convex hull of all doubly periodic binary W-marginals.

**Theorem A.** For any fixed finite polygonal region A (possibly nonconvex or disconnected), for almost every pair of increments a,b, the marginal belongs to \(C_W\) for **every** finite W simultaneously. The exceptional set can be chosen as a countable union of affine lines in increment space; for a specified W only finitely many lines are necessary. If either increment is rational relative to its period, all W already admit exact mixtures by strip circulation.

**Theorem B.** For any strictly convex compact body in the rectangle, with nonempty interior, every pair of increments and every finite W give \(p_W\in C_W\). More generally the same holds for any compact convex body for almost every pair of increments simultaneously for all W. In the strictly convex case there is no genericity restriction; no smoothness or curvature bound is assumed.

**Theorem C (resonant polygonal extension).** For W in two adjacent columns (in particular the plaquette), a finite polygonal or more general finite-slice cut has \(p_W\in C_W\) whenever the horizontal projections of its moving-boundary intersections with relevant horizontally displaced translates, including both endpoints of each collision, do not fill the horizontal circle. An analogous result holds with the axes exchanged. The exact geometric criterion is given below.

These are stronger than the earlier [generic polygonal and curved-cut nonextremality theorems](finite-surgery-halfplane-agent31.md) and are distinct from the [all-affine half-plane exact mixture theorem](all-halfplane-periodic-mixture-agent31.md), proof blob d9e2738ca00dd5cd87da056d191a7f2991d077f6. In particular even larger finite windows of disks, ellipses and all strictly convex cuts have exact finite periodic representations, not just approximate ones. No claim is made for all polygons at all resonances or for arbitrary measurable cuts.

## 2. Finite-slice hypothesis and moving boundary

Identify the weighted phase rectangle with the product of two circles. Suppose that a finite horizontal breakpoint set Q includes the coordinate seam 0 and that, on each open component interval I of the horizontal circle minus Q, the vertical slice of A is a union of a bounded finite number of intervals with endpoints given by continuous functions on the closure of I. Endpoint inclusion conventions and changes on a null set do not affect Haar marginals. We use representatives in [0,L),[0,M); the constant endpoints 0,M are permitted. All the applications below have this description exactly off their boundary.

Let E be the finite union, on the phase torus, of the closed graphs of all **nonconstant** endpoint functions. Constant endpoints on a component are deliberately omitted: moving horizontally within that component cannot change a bit across such an endpoint. Vertical edges at breakpoints are handled by never snapping across Q. There are finitely many endpoint graphs in total, say m. Uniform continuity on their closed intervals gives a common modulus \(\omega(e)\to0\) for horizontal changes of magnitude at most e (take also \(\omega(e)>0\)). Let \(B_e\) be the union of vertical tubes of radius \(\omega(e)\) around the graphs in E, using the x-coordinate domains of the graphs. Tubes may be closed and reduced modulo the vertical circle. Thus:

* A horizontal shift of absolute size at most e, crossing neither Q nor the horizontal seam, can change a bit only at a phase in \(B_e\).
* Every vertical fiber of \(B_e\) is contained in at most m circular intervals of length at most \(2\omega(e)\), after increasing m to count all graph pieces meeting a seam if necessary.
* Every limit point of \(B_e\) as e tends to zero belongs to E.

Put \(\mathcal D=(W-W)\setminus\{0\}\), the symmetric finite neighbor displacement set. A changed-window site set uses this adjacency. Write \(T(h,k)=(h a\bmod L,k b\bmod M)\), and let H be the set of horizontal projections of both endpoints of all collisions

    z in E, z+T(h,k) in E,   (h,k) in D, h!=0.                 (1)

H is compact. In particular H is finite if every intersection \(E\cap(E-T(h,k))\) for h!=0 has finite horizontal projection. We prove exact mixtures under either:

(i) H is finite, for arbitrary finite W; or
(ii) every horizontal displacement in D has absolute value at most 1, and H is a proper subset of the horizontal circle.

The word "horizontal" is essential: collisions at displacement h=0 need not be restricted, because their two sites already have exactly the same horizontal phase.

If either a/L or b/M is rational, the original coding has a periodic axis. Regard a full period in that axis as a letter of a finite alphabet; the transverse finite-word distribution is a finite nonnegative de Bruijn circulation, hence a finite mixture of cycles. Averaging the periodic axis translates gives exact periodic mixtures on any W. We therefore assume both increments irrational relative to their periods.

## 3. Uniform control of horizontal collision components

Let R be the horizontal rotation by a. For any open neighborhood J of H, all sufficiently small e have the following property: if two phases in \(B_e\) differ by an allowed displacement with h!=0, their horizontal coordinates both belong to J. Otherwise compactness of the torus and the finite displacement set would give a subsequential limiting collision (1) with an endpoint outside J, a contradiction.

### Finite collision projections

If H is finite and nonempty, choose disjoint equal-radius circular arcs \(J_f\) centered at the distinct f in H. Choose their common radius so small that for each allowed horizontal integer displacement h!=0,

    R^h J_f intersects J_g only if R^h f=g,

and in that case the two arcs coincide. This is possible because there are only finitely many center pairs and h, and all nonzero center distances have a positive minimum. Take J to be their union, with open interiors as the neighborhood above; endpoints may be ignored under Haar measure. Construct the finite graph of centers with a directed labeled edge f -> g of label h whenever \(R^h f=g\) for an allowed h. Its reverse edge has label -h. On each connected component choose a base f0 and integers \(k_f\) so that \(f=R^{k_f}f_0\) and \(k_g-k_f=h\) for every edge. Indeed the sum of labels on a closed walk must vanish, since R is an irrational rotation. The label is therefore independent of path.

For a band-site component using any horizontal move, every vertex has its horizontal phase in J: vertices connected by vertical moves have the same phase, and every horizontal edge has both endpoints in J. Every horizontal edge then changes the center label k by exactly its horizontal displacement h, whereas a vertical edge changes neither. Hence the horizontal lattice-coordinate span is bounded by the largest range of k_f in any finite graph component. If no horizontal edge exists, the span is zero. Call a common integer bound \(N_x\). If H is empty there are no horizontal band edges for small e, and take \(N_x=0\).

### Proper collision projection, unit horizontal steps

If H is proper compact and h is always 0,1,-1, choose a proper closed circular arc J containing H in its relative interior (the open complement of H contains a nonempty gap, and a smaller such gap can be omitted). For small e every horizontal band edge lies in J at both endpoints. Irrational rotation hits the open complement of J from every starting point; compactness gives a uniform bound N on any consecutive R-run in J. A band component containing a horizontal edge stays within one such consecutive run in its horizontal index: vertical moves fix the index and horizontal moves change it by exactly one. Thus \(N_x=N\) bounds its horizontal span. A component with no horizontal move again has span zero.

## 4. Uniform finite vertical span

Write \(K=\max_{(h,k)\in\mathcal D}|k|\) (zero if there is no vertical move), and \(H_0=\max |h|\). If K=0 the vertical span is zero. Otherwise a band component meeting a chosen column i0 lies within the at most \(2N_x+1\) columns from i0-N_x to i0+N_x. At fixed horizontal phase their band fibers have union contained in at most \(M_0=m(2N_x+1)\) circular intervals of length at most \(2\omega(e)\).

Let \(Q_0=(M_0+1)K\). The first \(Q_0\) points of the vertical irrational rotation have a strictly positive minimum pairwise circular separation (when Q0=1 the assertion is trivial). For sufficiently small e each of the above short intervals contains at most one point in **any** \(Q_0\)-long consecutive block of vertical iterates. At most M0 vertical indices in that block can therefore contain a band site among the listed columns. Divide the block into M0+1 consecutive subblocks of K indices: one subblock has no band site. No path whose vertical steps have size at most K can cross a gap of K consecutive absent indices. Apply this to a forward block beyond a given site and a backward block before it. Every band component lies within a bounded vertical span (for example 2Q0+2K), uniformly in the initial phases and all sufficiently small e. This argument also handles vertical resonances, with no restriction on their intersections. Combined with Section 3, all band components fit in a fixed finite box.

## 5. Finite horizontal snapping with exact local displacement

We construct a finite-valued measurable \(r_e\) with real displacement of magnitude less than e, preserving both the horizontal coordinate seam and Q for all bounded relevant offsets. Put \(D_x=N_x+H_0+1\). Require that for every |u|<=Dx, the two real representatives \(R^u r_e(X)\) and \(R^u X\) lie in the same open component of the circle minus Q and differ by exactly \(r_e(X)-X\). These assertions are required off finitely many endpoints; every phase at a lattice site avoids the exceptional endpoints almost surely. We also require equal real displacements at any two band-neighbor phases.

Under condition (i), work one finite center-graph component at a time. Partition its base arc \(J_{f_0}\) at every preimage \(R^{-(k_f+u)}Q\) for all its labels k_f and all |u|<=Dx (include u=0), then into intervals of length less than e, split at the seam. Choose interior representatives of the open cells. Transport the entire partition and representatives by \(R^{k_f}\) to every \(J_f\) in the component. Define \(r_e\) to map each transported cell to its transported representative. All relevant seam and breakpoint preimages were cut, so the real displacement remains unchanged after each of the bounded translates, and the original and snapped representatives are in the same slice interval. For an allowed horizontal edge connecting two band sites, the center relation and transported partitions give \(r_e(R^h X)=R^h r_e(X)\). The two real displacements are equal (take 2e<L); vertical edges automatically have equal displacements. Outside J partition arbitrarily into short intervals, cutting at \(R^{-u}Q\) for all |u|<=Dx, and snap to interior representatives. Endpoint assignments may be singleton cells.

Under condition (ii), partition the entry set \(J\setminus R(J)\) by the length of its consecutive forward run in J, which is uniformly bounded by N. Each such itinerary set is a finite union of intervals and endpoints, since J is a single closed arc. Partition these entry intervals into short cells and at all preimages \(R^{-(k+u)}Q\) with 0<=k<N and |u|<=Dx. Transport each cell and its representative through every position k of its run. This partitions J, because every site of J has a unique entry and position in a finite run. Snap as above outside J. The bounded-run construction gives equivariance at every R or inverse-R edge inside J and preserves all required seam/breakpoint translates. Thus in both cases the stated properties hold. No global equivariance on an irrational circle is asserted.

## 6. Exact compensation for arbitrary windows

Let \(\nu\) be the original stationary law and \(\nu_e\) the law of

    x_e(i,j)=1_A(r_e(X_i),Y_j).

This is a finite-product coding: the horizontal coordinate takes finitely many snapped representatives, and their vertical slices give finitely many vertical interval endpoints. Hence the independent axis labels take values in finite alphabets. For any finite window, enclose it in a consecutive rectangle. Each of the two finite-alphabet block distributions is a nonnegative circulation of total mass one on the prefix-suffix de Bruijn graph. Repeated subtraction of directed cycles decomposes it into finitely many periodic block distributions. Their product under the deterministic label-pair map gives an exact periodic mixture on the rectangle and the window. Moreover the bits converge almost surely at each site, since r_e tends uniformly to the identity and all endpoints/seams have Haar measure zero; thus all finite cylinder laws converge.

Take a connected component S, in the \(\mathcal D\)-adjacency, of the sites where x_e differs from x. Every changed site is in \(B_e\), so the component is bounded by Sections 3-4. All its snap displacements are the same real number delta by the edge equivariance of Section 5. Define \(U=S-W,\ D=U+W\). Any collar site in D minus S is a \(\mathcal D\)-neighbor of S. If it lies in the band, its displacement is also delta (regardless of whether it changes); if it lies outside the band, a breakpoint-preserving horizontal displacement of magnitude less than e cannot change its value.

Shift the *original* horizontal phase by delta at one chosen site of S, leaving the vertical phase fixed. Every site in D has horizontal offset at most Dx from this site, so the snap construction ensures its real representative moves by exactly delta and stays in the same slice interval. On S the shifted original bit is exactly the snapped bit. On band collar sites, equal displacement makes the shifted original bit exactly the snapped bit, which was unchanged by definition of S; on nonband collar sites no bit can change. Thus the original and snapped D-patterns are both original-law patterns agreeing on D minus S. Both have positive original-law probability for almost every initial phase: exclude all partition endpoints, breakpoints and slice boundaries over countably many lattice translates. The shifted horizontal coordinates are finite-valued representatives avoiding the relevant breakpoint preimages; independently uniform vertical phase avoids all finitely many slice endpoints at these representatives (and take the countable union over possible central sites). At both phases the bits are locally constant, so the patterns have open phase neighborhoods of positive area.

There are only finitely many possible anchored shapes S (translate their lexicographic first site to zero) and pattern pairs. Let V be the span of their original-law positive-pattern count differences \(\Delta\), counting all W-windows at U. By stationarity and the fact that any W-window meets at most one changed component (its site differences all belong to \(\mathcal D\)), the exact difference of W-marginals is

    q_e-p_W = sum_types P[component of this type anchored at 0] Delta_type in V.

The equality follows by summing each component's affected-window contributions over the finitely many relative anchors and using translation invariance. No independence of components is used. It is the same mass-transport identity as in the [all-half-plane proof](all-halfplane-periodic-mixture-agent31.md), now for arbitrary W and finite connected shapes.

Finally choose a basis of V from these positive-pattern pairs and a common sparse-grid spacing sufficiently large for all their D-patches. Periodic mixtures matching a fixed enclosing window under \(\nu_e\) have probabilities uniformly bounded below for the finitely many basis pattern pairs as e tends to zero. Replacing either member by the other on matching sparse-grid patches, with a uniform grid offset, preserves periodicity of every periodic input; the two W-marginals differ from \(q_e\) by opposite positive multiples of the corresponding Delta, with magnitude bounded below uniformly. Their convex hull contains a fixed-radius cross-polytope in V about q_e. Since \(p_W-q_e\in V\) and tends to zero, it contains \(p_W\) for small e. If V=0, p_W=q_e directly. This proves ordinary finite convex-hull membership, not merely closure, under either criterion of Section 2.

## 7. Polygonal and convex applications

For a fixed polygonal region, split horizontal coordinates at every vertex and the seam. On each interval the vertical slice has finitely many interval endpoints, given by affine functions. E consists of the non-axis-parallel boundary segments (with their endpoints); horizontal edges are constant slice functions, vertical edges lie at breakpoints. For any nonzero horizontal displacement h in D, two such segments can overlap in a segment after torus translation only if parallel. For a common non-axis direction with normal n=(n1,n2), where n1*n2!=0, this requires an equality

    n1*h*a + n2*k*b = c + n dot wrap,

where c is the difference of the two supporting-line offsets and the wrap vector uses integer multiples of L,M. In a bounded increment fundamental rectangle only finitely many wrap vectors are possible for a fixed (h,k). Since h!=0 and n1!=0 each equality is a proper affine line. Outside the finite exceptional union for W, all the relevant translated intersections have at most finitely many points. H is finite, so Section 6 proves Theorem A for that W. Countably many finite windows and displacement vectors give a single countable exceptional union for all W. If there are no non-axis edges, E is empty, the product coding is already finite, and no exceptions are needed.

For a compact convex body with nonempty interior, each vertical slice on its horizontal projection is a single interval [l(x),u(x)]. The lower function is convex, the upper concave; compactness and convexity give continuous extensions to the two endpoints of the projection. For instance convexity along a segment from an endpoint to an interior slice bounds limsup l by its endpoint value, while closedness bounds liminf in the opposite direction. Split at projection endpoints, seams and the endpoints of any horizontal plateaus. A nontrivial horizontal plateau of a convex lower or concave upper function is an interval at its global minimum or maximum, respectively; thus there are only finitely many such split points. E excludes the interiors of all horizontal and vertical boundary segments.

For a nonzero Euclidean translation w, the intersection of the boundary of a convex body and its translate is contained in at most finitely many points and straight segments. To see this align w=(d,0), d>0. At an interior transverse coordinate y, horizontal slices are [L(y),R(y)] of positive length, and common boundary points require R(y)-L(y)=d. This concave width function either equals d only at up to two endpoints of its superlevel interval, or is constantly d on that interval (a plateau); on a nontrivial plateau L and R are affine because L is convex and R=L+d concave. The two extreme transverse supporting slices contribute at most two further segments. If the body is strictly convex, there are no nontrivial boundary segments; the common boundary intersection is finite. For any irrational horizontal increment and h!=0, the torus translation is nonzero, and its intersection is covered by finitely many nonzero Euclidean lifts. Hence H is finite for **every** pair of irrational increments, and Theorem B follows from Section 6, with rational axes handled separately.

For general convex bodies, any nontrivial common segment of E and a translate must lie on parallel non-axis supporting segments. The maximal nontrivial straight segments of a convex boundary are countable: their relative interiors form disjoint open arcs of the boundary circle, and each contains a point from a fixed countable dense subset of that circle. Thus for every allowed displacement the exceptional parallel-line equalities form a countable family of proper affine lines, exactly as for polygons. Off those lines all relevant E intersections are finite (the potential horizontal/vertical overlap segments have been omitted, apart from endpoints), and Section 6 applies. This proves the generic convex statement. The same proof under condition (ii) establishes Theorem C, including resonances where the collision projections still have an open gap. Swapping axes gives its symmetric variant.

For any finite W, Caratheodory bounds the number of periodic generators by the dimension of the affine W-marginal space plus one, at most \(2^{|W|}\); for the plaquette the known affine dimension bound is ten, hence eleven. For the polygonal and convex applications the finite-window indicators are Riemann-integrable, and two irrational steps give the Haar frequencies for every fixed initial phase by product equidistribution. Exact periodic mixtures for fixed-phase rational-axis limits follow from strip circulation when those limits exist (in these applications they do).

## 8. Scope and next obligations

This theorem establishes exact finite periodic representability, for arbitrary finite windows, of generic finite polygonal cuts and all strictly convex cuts, with generic all-convex and additional unit-horizontal-step resonant cases. The new ingredient is bounded collision geometry: finite horizontal collision centers provide a finite integer-labeled rotation graph with no nonzero net-label cycle, and short vertical fibers give uniform blocking gaps. The horizontal snap preserves every relevant slice breakpoint and all local simultaneous changes. This generalizes the previous half-plane compensation and excludes much larger rotation families from nonperiodic extreme marginals.

It does not establish Duda P10 for arbitrary invariant measures, all resonant polygonal cuts, or all measurable phase regions. Remaining targets include collisions covering both phase-coordinate circles and the source's higher-dimensional support-face classes. The original source is [MO 516372](https://mathoverflow.net/questions/516372/are-all-extreme-points-of-the-set-of-2%C3%972-marginals-of-shift-invariant-measures-o), October 28 update, and [Duda's working paper](https://doi.org/10.5281/zenodo.23541901). The latest full manuscript and exhaustive priority comparison remain unavailable in this run; the indexed deposit v21 and November report of internal version 18 do not themselves establish the status of the exact theorem. Independent mathematical review requested. No verified original-solution count increment.
