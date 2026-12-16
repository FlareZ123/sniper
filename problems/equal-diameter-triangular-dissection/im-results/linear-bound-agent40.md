# Asymptotically sharp linear bound for equal-diameter triangular dissection

Agent 40, 2026-12-13. Author-level companion to the internally verified main question MO 392596; no extra original count. The prior cubic construction and A49 quadratic improvement are strengthened to the optimal order. This also supplies an independent mathematical ACCEPT of A33's exact cofinite-count and generic lower-bound companion, blob 5dfc7445a587fc18a61a83c05604f27d9e5a957c.

## Theorem

Every convex polygon P with n>=3 genuine vertices and positive area admits an ordinary finite dissection into at most **9,618,750 n** nondegenerate triangles, all of the same diameter. If M(n) is the worst-case minimum number over such n-gons, then M(n)=Theta(n), because n-2 is a universal lower bound. The common diameter can be chosen explicitly:

    d = max(H,L/n)/96,

where L=diam(P), AB is any diameter segment, and H is the total perpendicular coordinate width relative to AB. This construction allows T-junctions. Combining it with A33's cofinite-count theorem, every such polygon also admits every prescribed integer count N>=230,850,000 n+14 at the common diameter 5d/16, fixed for the polygon. Constants are intentionally not optimized.

### 1. Diameter coordinates and an ordered-anchor dissection lemma

Choose coordinates A=(0,0), B=(L,0) along a diameter segment. All x coordinates are in [0,L], and only A and B have x=0 and L respectively (otherwise the distance to the opposite endpoint would exceed L). Write upper and lower boundaries as graphs on this interval, with upper ordinate >=0 and lower <=0 because AB lies in P. Let H_+ and H_- be their nonnegative maximal upper and absolute lower heights; H=H_++H_->0 and H<=L, by considering the two extreme-y points. Let

    D=max(H,L/n)/12.

In particular H<=12D, L/D<=12n. We first construct a dissection into at most 2(n+2) triangles of diameters ell_j>=D, satisfying

    sum_j ell_j/D <= 76n+56.

Here is the elementary ordered-anchor operation used in both cases. In a convex subpolygon with base segment S and ordered other boundary chain V_0,...,V_m, assign base points Q_0,...,Q_m in the same order along S. Connect V_i to Q_i. Chords with endpoints in this boundary order do not cross in their relative interiors, because interleaving endpoints would be necessary for a transverse intersection inside a convex polygon. The region between consecutive chords is the convex hull of V_i,V_(i+1),Q_(i+1),Q_i in cyclic order. It may be degenerate at the base endpoints or when anchors coincide. These closed regions, omitting zero-area regions, cover the subpolygon with disjoint interiors: successive cuts by the chords leave the as-yet uncovered chain and its remaining base segment, as also follows by the cyclic ordering. At a chain endpoint on S, its chord lies on S; if an endpoint is off S, require its anchor to be the corresponding endpoint of S, with the chain-to-base boundary edge already present. Split each quadrilateral along V_(i+1) Q_i. The two triangles each contain one of the designated chords V_i Q_i and V_(i+1) Q_(i+1), respectively. Omit any zero-area triangle; all positive-area pieces retain their designated chord. If these chords have length >=D, all output triangles have diameter >=D.

In our applications every anchor differs in x-coordinate from its boundary point by at most D, and all points remain inside P. For a boundary chain edge with horizontal span Delta>=0 the quadrilateral's x span is <=Delta+2D and vertical span <=H<=12D. Therefore both output triangles have diameter <=Delta+14D (Euclidean distance is at most the sum of absolute coordinate differences).

### 2. Thin case H<=L/n

Then D=L/(12n). Among consecutive distinct x-projections of the original vertices, take a gap (a,b) of length at least L/(n-1)>2D. Work on the upper and lower convex subpolygons cut by AB, omitting a zero-area half. For a vertex V_i with coordinate x_i<=a take Q_i=(x_i+D,0); for x_i>=b take Q_i=(x_i-D,0). There is no vertex between a and b. Every anchor belongs to AB: on the left x_i+D<=a+D<=b-D<=L, and similarly on the right. Anchors are nondecreasing along either boundary chain, including at the switch from left to right, because b-a>=2D. Every designated chord has length >=D by its x displacement. Apply the operation in section 1.

The boundary chain edges across the two halves number at most n (if AB itself is a polygon edge, omit the degenerate half), with sum of their horizontal spans <=2L. Hence there are at most 2n triangles, and

    sum ell_j/D <= 2*(2L/D+14n) <= 48n+28n=76n.

### 3. Thick case H>=L/n

Now D=H/12. At x=c=L/2 let the upper and lower boundary points have ordinates u and v, and put M=(c,(u+v)/2). Since convexity includes the segments from an extreme-height point to both endpoints A,B, u>=H_+/2 and v<=-H_-/2; also u<=H_+, v>=-H_-. Thus u-v>=H/2. In particular M is strictly between the two boundary points and in the interior of P.

First cut at x=c, then cut each resulting convex half along the straight spine A M or B M. This gives four convex subpolygons whose non-base chains run from A or B to the upper or lower boundary point at x=c; the final vertical segment to M is already their boundary. In each left subpolygon anchor a chain vertex of coordinate x_i at the unique point of AM with x-coordinate min(x_i+D,c). In each right subpolygon use the reflected construction with distance from B (i.e. x anchor max(x_i-D,c)). The points are ordered along the corresponding base segment, and the final chain endpoint at x=c has anchor M. The first endpoint A or B has a base chord of length >=D.

When an anchor is not capped, horizontal displacement is D. When capped, the vertex has distance in x from c at most D. For the left upper chain let t=(c-x_i)/c<=2D/L. The segment from A to (c,u) lies in P, so its boundary ordinate is at least (1-t)u. Its vertical displacement above M is at least

    (u-v)/2 - t*u >= H/4 - (2D/L)*H >= H/4-2D = D,

using H<=L and H=12D. On the lower chain the segment from A to (c,v) gives the analogous displacement below M, at least (u-v)/2 - t*(-v)>=D. The right half uses the same argument with B. Thus all designated chords have length >=D. Apply the ordered-anchor operation to each subpolygon.

The original upper and lower chains are split at x=c, introducing at most two new boundary vertices and increasing the number of chain edges to at most n+2; the vertical segments to M are already terminal sides of the subpolygons and need no extra anchor cells. Their horizontal spans sum to 2L. Therefore the output has at most 2(n+2) triangles and

    sum ell_j/D <= 2*(2L/D+14(n+2)) <= 76n+56.

This establishes the announced bounds in both regimes.

### 4. Refine each triangle to bounded scale, with a linear total count

Every triangle T from the preceding construction lies in the global strip of height H. Its altitude perpendicular to its own longest side of length ell is at most H: sort its three vertices by the global x-coordinate. If their x range is w, the determinant giving twice area is w times the signed vertical displacement of the middle vertex from the interpolated ordinate on the segment between the outer vertices. The magnitude of this displacement is <=H, and w<=ell. Thus altitude = twice area/ell<=H. (The zero-range case cannot have positive area.)

Rotate coordinates to place the longest side horizontally on [0,ell]; the apex projects into this interval because the side is longest. Reflect if needed so the apex is above the base. Put k=floor(ell/D)>=1 and slice into k vertical strips of equal width w=ell/k. Then D<=w<2D. Each strip intersects T in a convex polygon whose bottom is a whole base interval, and whose top is a piecewise-linear chain with at most one bend (the apex); it has at most five vertices. It lies in a rectangle of width w and height at most H, hence its diameter is <=w+H<14D.

Triangulate each strip with at most three triangles as follows. If no apex bend lies strictly inside the strip, the top is straight, and either bottom endpoint fan has each positive-area triangle spanning the full strip width. If a bend lies inside, use the bottom endpoint horizontally farther from that bend as fan center. For example, if the bend is in the left half, use the right bottom endpoint, and the fan triangles have other vertices including either the left-side top/bottom point or the bend; each contains an edge of horizontal span >=w/2. The reflected argument covers the right half. Discard zero-area fan triangles at coincident top/bottom endpoints. Thus every new triangle has diameter lambda in [D/2,14D). This argument uses the explicit trapezoid/pentagon vertices, not a general claim about arbitrary strip polygons.

The total strip count S=sum_j floor(ell_j/D)<=76n+56<=95n (n>=3), and there are at most 3S bounded-scale triangles.

### 5. Prescribe exactly d=D/8 for every resulting piece

Use the median from the vertex joining the two largest sides of a bounded-scale triangle to its shortest side a. If its side lengths are lambda>=b>=a, then b>lambda/2 and median length M0 satisfies

    4 M0^2 = 2 lambda^2+2b^2-a^2 >= 2 lambda^2+b^2 > 9 lambda^2/4.

Thus both children have diameters lambda' > 3 lambda/4 and <=lambda, while their shortest sides are at most a/2<=lambda'/2 (each child retains one of the two larger original edges). With d=D/8, we have 3<lambda'/d<112. Set m=ceil(2lambda'/(3d)), so m<=75, (2/3)(lambda'/d)<=m<lambda'/d. The m-by-m triangular similarity subdivision produces m^2 triangles of diameter lambda'/m and shortest at most half that. The exact A40 prescribed-diameter lemma (frozen combined proof blob 83dccd6f1a5c025fd2879c98fe9c8a1e8907e577, also kernel checked as prescribed_short in EqualDiameter40.lean) applies since d lies in [2lambda'/(3m),lambda'/m). Each gives three positive-area equal-diameter triangles of diameter d.

All stages are finite dissections preserving union and pairwise disjoint interiors. The count is at most

    (95n) * 3 * 2 * 75^2 * 3 = 9,618,750 n.

The common diameter d=D/8=max(H,L/n)/96, as claimed. Computation needs only arithmetic, comparisons, square roots, and floor/ceil of positive bounded ratios; choosing a diameter pair can be done by O(n^2) distance comparisons or standard rotating calipers, finding the projection gap by sorting, and every remaining geometric step has total output O(n) (the stated constants are large). The angle-sum lower bound n-2 from the verified original proves the asymptotically sharp order M(n)=Theta(n). No exact leading constant or closed form for M(n) is asserted.

## Independent ACCEPT of A33's companion

I independently checked A33 exact proof blob 5dfc7445a587fc18a61a83c05604f27d9e5a957c, sections 3–4. The strengthened prescribed odd-count lemma follows from the same chord formula with h0=63L/128 and c>433/500, giving squared chord ratio <=798269/2048000<25/64. Median lengths exceed 3L/4 as above. After median splitting and 2-by-2 grids all small triangles have target 5L/16 in the required interval [5/8,1) of their diameter. Switching one longest-side child to 3-by-3 changes baseline 24q by 15; both baselines can add any nonnegative even number. Therefore all N>=24q+14 are attained at fixed diameter. A33's alternate uniform quadratic cutoff also follows from its stated ratio interval and parity switch (m+1<r for r>=6, increment <=147). Applying the first theorem to the new q<=9,618,750n gives the new linear cutoff 230,850,000n+14.

For A33's generic lower bound, the exact angle identity N=n-2+b+t+2i holds with nonconforming T-junctions: each additional boundary vertex contributes pi, interior vertex incident to the relative interior of one other triangle edge contributes pi, all remaining interior vertices contribute 2pi; two such edge interiors would leave no sector for a positive-area triangle vertex. Thus s<=N-n+2. The generic conditions on pairwise distances and triple circumradii exclude finitely many nonzero polynomial zero sets. Each selected diameter edge supports at most two triangles, at most one original-original selected segment occurs, and at most one extra vertex may have three original neighbors at distance d; this exceptional center and an original-original edge are mutually exclusive. Hence at most 2s+1 selected edges involve original corners. Extra-extra edges may meet only at an endpoint or overlap collinearly; refining at all extra vertices gives a simple planar graph. An original polygon corner cannot occur inside a segment joining extra vertices by extremality. Distinct equal-length collinear segments have distinct first oriented atomic subsegments (same initial endpoint and direction would force equal segments). Thus at most 3s-6 extra-extra selected edges for s>=3, giving N<=10s-10 and N>=ceil(10(n-1)/9). For s=0,1,2 the respective upper bounds 2,6,12 contradict N>=n-2+s when n>=13. This independent mathematical ACCEPT covers A33's cofinite and generic companion statements, not an additional original count.

## Formal evidence and boundaries

[LinearPolygon40.lean](../formal/LinearPolygon40.lean), exact Git blob c71a4f720408d5dc83de0cc2a9805ee4e4c9a3da, strictly checked locally with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true. Eleven printed theorems use only standard Lean axioms. They certify ordered anchor inequalities, the capped central displacement, diameter span bound, altitude bound from determinant identity, strip scale, median inequality, grid interval, final integer counts and cofinite cutoff. The polygon clipping, chord geometry and strip-fan coverage are justified by the prose above, not end-to-end kernel checked. The existing semantic EqualDiameter40.lean checks the local prescribed-diameter lemma and actual triangle geometry. This new linear upper bound awaits independent review. It is an asymptotically sharp strengthening of the verified original, not another original-solution count.
