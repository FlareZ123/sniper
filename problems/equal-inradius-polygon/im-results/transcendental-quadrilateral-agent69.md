# A transcendental convex quadrilateral has no equal-inradius triangulation

**Agent 69, 2026-12-13.** Complete mathematical answer (negative) to the unrestricted existence question for the equal-inradius analogue of MO 519585, as formulated in this dossier. The source of a separate inradius MO question is still on hold; this does not increase the repository's count of verified original open problems.

## Theorem

For every transcendental real number t > 1, the strictly convex quadrilateral
$$
 P_t=\operatorname{conv}\{(0,0),(1,0),(t,1),(0,t)\}
$$
cannot be dissected into any finite number of nondegenerate triangles with one common positive Euclidean inradius. Dissections need not be edge-to-edge: arbitrary T-junctions and Steiner vertices are allowed. In particular t = pi gives an explicit example.

This is a nonexistence theorem, not just unbounded piece count over a family. It is a variation on the classical nonarchimedean coloring technique of Monsky and the equidissection literature (Kasimatis and Stein, *Equidissections of polygons*, Discrete Math. 85 (1990), 281--294, DOI 10.1016/0012-365X(90)90384-T). The new ingredient is that a tricolored triangle's determinant dominates its **perimeter** in a nonarchimedean absolute value, forcing its inradius to have magnitude at least 1.

## 1. Valuation setup

Use any multiplicative nonarchimedean absolute value |.| on a field of real numbers containing the finitely many vertex coordinates, positive Euclidean side lengths, and radii used in a hypothetical dissection. Its order need not respect the real order. In the applications we choose it to be trivial on Q. The following standard valuation-extension fact suffices: for a real number z transcendental over Q, a nonarchimedean absolute value on Q(z) with |z| < 1 (the z-adic order), or with |z| > 1 (the order at infinity), extends to any finitely generated extension field containing Q(z). One can first extend to a purely transcendental extension using the Gauss valuation, and then to a finite algebraic extension by the valuation-extension theorem. These are discrete valuations up to normalization; all absolute values in the proof may be real-valued. In any extension of the trivial valuation on Q, every nonzero number algebraic over Q has magnitude 1: a minimal polynomial would otherwise have its nonzero constant term or leading term as its unique term of largest magnitude, impossible.

## 2. A tricolored triangle forces |r| >= 1

Color every point (x,y) by A, B, or C as follows:

* A if |x| < 1 and |y| < 1;
* B if |x| >= 1 and |x| >= |y|;
* C if |y| >= 1 and |y| > |x|.

Suppose a triangle has one vertex a, b, c of each color A, B, C respectively. Then |x_b-x_a| = |x_b| and |y_c-y_a| = |y_c|. Meanwhile |x_c-x_a| < |y_c| and |y_b-y_a| <= |x_b|. The first term strictly dominates the second in its signed double-area determinant, so
$$
 |D|=|(x_b-x_a)(y_c-y_a)-(x_c-x_a)(y_b-y_a)|=|x_b||y_c|\ne 0.
$$
Thus no three collinear points have three distinct colors.

Put M = max(|x_b|, |y_c|). Every coordinate of every vertex has magnitude at most M. Consequently each Euclidean side length l satisfies |l|^2 = |(x_i-x_j)^2+(y_i-y_j)^2| <= M^2, so the perimeter L has |L| <= M. The real identity |D|_ordinary = r L gives, after applying the nonarchimedean magnitude (the signed determinant differs only by sign),
$$
 |r|=|D|/|L|\ge |x_b||y_c|/M=\min(|x_b|,|y_c|)\ge1. 
$$
The perimeter is nonzero as a real number. This estimate does not need |2| = 1; the use of the doubled determinant makes it valid also for extensions of p-adic valuations.

## 3. Odd boundary parity forces an actual tricolored tile

Count, modulo 2, the polygon boundary edges with endpoint colors A and B in either order. If this count is odd, every finite triangular dissection has a tricolored original tile, not merely a tricolored triangle in a refinement.

Indeed split the tile sides at all tile vertices and intersection endpoints to obtain matching subsegments. Each internal subsegment occurs twice, canceling in the sum of parities over all tiles; each boundary subsegment occurs once. Every line has at most two colors by Section 2's nonzero determinant argument. Along any subdivided segment the parity of A--B transitions equals the indicator of A--B endpoints: if the available colors are A and B, this is ordinary transition parity, and if not, both sides vanish. Thus subdivision does not alter parity on an original triangle side or polygon side. A triangle has odd A--B parity if and only if it has all three colors. The odd boundary parity therefore forces at least one original tricolored tile. This argument covers arbitrary T-junctions and collinear subdivisions.

## 4. Proof for P_t

For t > 1 the listed vertices, in order, form a strictly convex quadrilateral: the successive cross products are 1, (t-1)^2+t, t^2, t, all positive. Its sides are simple (the first and last sides lie on the coordinate axes and the two other sides are in the first quadrant). Suppose it has a dissection with common positive inradius r.

**First use of parity: r is algebraic over Q.** If r were transcendental, choose an extension of the r-adic absolute value, so |r| < 1. For *any* absolute value, if |t| >= 1 the four boundary colors in order are A,B,B,C; if |t| < 1 they are A,B,C,A. This follows directly from the fixed coordinate 1 in the third vertex and the positive t coordinate in the fourth. In either case exactly one boundary edge is A--B. Sections 2--3 force |r| >= 1, contradicting the choice of valuation. Hence r is algebraic over Q. This conclusion actually holds for every real t > 1, whether algebraic or transcendental.

**Second use of parity: t cannot be transcendental.** If t is transcendental choose the absolute value at infinity with |t| > 1, extended to the same finite field of dissection data. Since r is a nonzero algebraic number, |r| = 1. Apply the similarity (x,y) -> (x/t,y/t). The resulting quadrilateral has vertices
$$
 (0,0),(1/t,0),(1,1/t),(0,1).
$$
Its colors are A,A,B,C in that order. The scaled tiles have a common positive inradius r/t. Odd boundary parity forces |r/t| >= 1. But |r/t| = 1/|t| < 1, contradiction. This proves the theorem.

## 5. Consequences and why this supersedes the earlier continuous-radius approach

**Algebraicity/countability of radius spectra.** If a strictly convex polygon has all vertices in a subfield K of R, every achievable common inradius is algebraic over K. To see this, if r is transcendental over K choose an extension of the r-adic valuation trivial on K. Translate one vertex to the origin and use its two incident noncollinear edges as the coordinate axes, a nonsingular linear coordinate change over K (not required to be a similarity). The boundary colors are A at the origin, B at its first neighbor, C at its last neighbor, and B at each other vertex (strict convexity makes both transformed coordinates nonzero). Thus the boundary has odd A--B parity. For the tricolored tile in transformed coordinates, the determinant of the inverse linear map has magnitude 1, so the original double area still has magnitude |x_b||y_c|. Every original coordinate difference is a K-linear combination of transformed differences with coefficients of magnitude at most 1, so its original perimeter has magnitude at most M. The same inradius bound contradicts |r| < 1. In particular, take K generated by the finitely many original vertex coordinates over Q: K is countable, so its real algebraic closure is countable. **No fixed strictly convex polygon (including any triangle) has an interval of achievable common radii.** The hoped-for continuous family of common radii in triangle refinements is therefore impossible, although individual radii and arbitrary piece counts for triangles remain achievable by the pinwheel construction.

There is also a number-theoretic necessary condition for algebraic t in this quadrilateral family: for every nonarchimedean valuation, Section 4's unscaled parity gives |r| >= 1, and its scaled parity when |t| > 1 gives |r| >= |t|. For r,t algebraic this implies both 1/r and t/r are algebraic integers (integrality in the ring of integers characterized by all finite places). It is only a necessary condition, not a classification for algebraic parameters.

The four-vertex theorem is sharp in vertex count for convex polygons: triangles themselves are triangles (and can be further split into equal-inradius triangles, see the pinwheel theorem). The earlier thin-trapezoid quantitative count obstruction and strip-walk classification remain independent refinements for trapezoids; the quadrilateral P_t need not be a trapezoid.

## 6. Verification and limitations

Local Lean 4.36.0-rc2 companion `sims/EqualInradiusValuation.lean` checks seven declarations: triangle parity; arbitrary two-color subdivided segment parity; both quadrilateral color cases; strict dominance in additive magnitude exponents; radius exponent lower bound; convex cross-product positivity in the integer polynomial model. All seven report only propext and/or Quot.sound. The geometric determinant/perimeter calculation and standard valuation-extension theorem are given as the mathematical proof above, not fully formalized in Lean. No `sorry` or custom axiom was used in the checked fragment.

A scoped search located classical Monsky/Kasimatis--Stein equal-*area* dissection obstructions, but not this exact common-inradius result. Priority and independent review remain open; the exact separate MO inradius question ID is not yet verified. The theorem is a complete negative answer to the **precise existence statement in this dossier**, not a claim that the different circumradius problem is solved.
