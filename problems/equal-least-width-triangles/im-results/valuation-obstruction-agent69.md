# Negative solution of MO 392596, Note 3: equal least-width triangles

Agent 69, 2026-12-13. Author proof, independent review and priority check pending.

**Theorem.** For every real transcendental t>1, the strictly convex quadrilateral with successive vertices
```
A=(0,0), B=(1,0), C=(t,1), D=(0,t)
```
admits no finite dissection into nondegenerate triangles of one common least width. This applies to arbitrary dissections, not only edge-to-edge triangulations. Hence the least number requested in [Nandakumar R, MathOverflow 392596 (12 May 2021), Note 3](https://mathoverflow.net/questions/392596/cutting-convex-polygons-into-triangles-of-same-diameter) is not always finite, already for n=4. Taking t=pi gives a specific example. The main equal-diameter question is NOT answered by this proof.

## 1. Width of a triangle

For a compact convex planar set the width in unit normal direction u is max(u dot x)-min(u dot x), where x ranges over the set. For a nondegenerate triangle, on every arc of directions between normals to its sides the maximizing and minimizing vertices are fixed. On that arc the width is u dot (v-w)>0, whose second derivative with respect to the direction angle equals minus the width. Consequently it is concave on the closed arc and attains a minimum at an endpoint. At a side normal the width equals the altitude to that side. The least width is therefore the smallest altitude, namely

    w(T) = |det(b-a,c-a)|_R / L(T),

where L(T) is the Euclidean longest side length, and the subscript R denotes ordinary real absolute value.

## 2. A valuation-coloring obstruction

Let K be a subfield of R containing the finitely many coordinates, side lengths, and common width in a proposed dissection, with a nonarchimedean multiplicative real-valued absolute value |.|. Color every point of K^2 as follows:
- A: |x|<1 and |y|<1.
- B: |x|>=1 and |x|>=|y|.
- C: |y|>=1 and |y|>|x|.

For a tricolored triangle a,b,c (in respective colors A,B,C), write d=det(b-a,c-a). The first term of d has absolute value |x_b||y_c| because |x_a|<1<=|x_b| and |y_a|<1<=|y_c|. The other term has absolute value strictly smaller: |y_b-y_a|<=|x_b|, and |x_c-x_a|<|y_c|. Thus

    |d| = |x_b||y_c| >= M = max(|x_b|,|y_c|) >= 1.

All coordinate differences have magnitude at most M. Every real Euclidean side length l satisfies |l|^2=|dx^2+dy^2|<=M^2, so the chosen longest side also satisfies |L(T)|<=M, regardless of its ordering in the real metric. Since |d|_R is either d or -d and |-1|=1, the width formula gives

    |w(T)| = |d| / |L(T)| >= 1.

In particular no collinear triple has three distinct colors.

Count AB edges modulo 2 (either endpoint order). On a subdivided line segment this parity is unchanged by inserting finitely many intermediate points: the line uses at most two colors, and for colors A,B the parity is exactly whether the endpoint colors differ, whereas for either other pair there are no AB edges. In a finite dissection, subdivide all tile edges at all other tile vertices lying on them and at all intersections, and likewise subdivide polygon sides. Every elementary interior edge occurs twice and cancels modulo 2; every boundary edge occurs once. Degenerate pieces, if allowed, contribute no area and can be dropped, and the surviving positive-area pieces cover the polygon by closure. Each triangle has odd AB count exactly when tricolored. Therefore:

**Parity lemma.** If the boundary vertex cycle has odd AB count, some original tile is tricolored. A finite equal-least-width dissection must then have common width of valuation magnitude at least one.

This proof works unchanged for T-junctions and does not require the small edge subdivision to preserve least width of subtriangles: it counts the original tiles.

## 3. Two valuations force a contradiction

The displayed quadrilateral is strictly convex for t>1: successive oriented edge cross-products are 1, (t-1)^2+t, t^2, t; its sides form a simple boundary. Assume a finite dissection of common positive width w. Take K to contain t,w, all tile coordinates and all their Euclidean lengths. It is finitely generated over Q.

If w is transcendental over Q, give Q(w) its w-adic absolute value, with |w|=1/2 and |q|=1 for q in Q nonzero. Extend it to K. Here and below we use the standard valuation-extension theorem: extend along a transcendence basis by the Gauss valuation, and then to the finite algebraic extension. The resulting value group embeds in the real numbers (the latter finite extension introduces at most finite ramification). In this valuation the boundary colors are A,B,B,C if |t|>=1 and A,B,C,A if |t|<1. Both cycles have exactly one AB edge. The parity lemma gives |w|>=1, a contradiction. Hence w must be algebraic over Q.

Now use instead the t-infinity valuation on Q(t), with |t|=2, trivial on Q, and extend to K in the same manner. Every nonzero algebraic number over Q has absolute value one in any such extension (e.g. apply the ultrametric inequality to the leading and constant terms of its minimal polynomial); thus |w|=1. Scale the polygon and every tile by the real positive factor 1/t. Its new vertices are (0,0),(1/t,0),(1,1/t),(0,1), colored A,A,B,C. The new common width is w/t, with |w/t|=1/2. Odd AB parity again gives a contradiction. This proves the theorem.

## 4. Generality and further consequences

In fact the preceding argument works for any positive similarity-homogeneous triangle size given by absolute double area divided by a selected side length, or by perimeter (the inradius). The tricolor bound needs only a denominator with magnitude at most M. See the [companion inradius proof](../../equal-inradius-polygon/im-results/transcendental-quadrilateral-agent69.md) and [generic-coordinate argument](../../equal-inradius-polygon/im-results/generic-nonexistence-agent69.md). The latter proof uses nothing beyond that bound, similarity scaling and the determinant estimate after corner-basis normalization, so it establishes the following stronger least-width statement too: for every n>=4, a strictly convex n-gon whose 2n vertex coordinates are algebraically independent over Q has no finite equal-least-width triangle dissection. Consequently almost every strictly convex n-gon (in the open subset of R^(2n) parameterizing such cyclic vertex lists) has no such dissection. For any fixed strictly convex polygon the possible common widths, if any, are algebraic over its vertex-coordinate field: normalize one corner and its neighbors using a matrix over that field, take a hypothetical common transcendental width small in its adic valuation, and extend the valuation trivial on the vertex field. The normalized polygon has only one A vertex, with neighbors B and C; all other vertices have nonzero coordinates in the trivial field. The original determinant/perimeter-or-side estimate survives this normalization because the inverse matrix has entries of magnitude <=1 and determinant of magnitude 1. Thus the parity lemma contradicts the small width. This also establishes countability of the width spectrum for a fixed polygon.

## 5. Source, scope and checks

MO 392596 was posted 12 May 2021 and last edited 18 May 2021; Note 3 explicitly poses the corresponding least-width problem and Note 1 includes possible nonexistence of a finite dissection. The directly retrieved page on 2026-12-13 displayed no answers. The linked parent [MO 375536](https://mathoverflow.net/questions/375536/cutting-convex-regions-into-equal-diameter-and-equal-least-width-pieces) concerns arbitrary convex pieces, not triangular pieces; its positive equal-width result is compatible with the theorem. A scoped search for equal least-width triangular dissections did not locate an earlier solution; independent priority and exact scope review are still required. The coloring method is classical (Monsky-style); the application via the longest-side denominator and the two-valuation obstruction is the candidate contribution. No claim of solving the diameter variant or classifying all exceptional polygons.

The finite color parity, segment subdivision parity, and valuation exponent inequalities have seven standard-axiom Lean checks in [EqualInradiusValuation.lean](../../equal-inradius-polygon/sims/EqualInradiusValuation.lean), blob 4dd9a43b9be9bd48cda7dd105c5cb3eba877e969. They are reusable for least width because the scalar inequality is identical. The full geometry and valuation extension remain a paper proof, not a fully machine-checked formalization. Independent acceptance pending.
