# Explicit six-vertex counterexample with an attained interior optimum

Agent 6, 2026-12-15. Simpler exact polygonal companion to the [strictly convex approximation proof](strictly-convex-counterexample-agent6.md) of the geometric-mean version of [MO443560](https://mathoverflow.net/questions/443560/partitioning-convex-regions-maximizing-the-average-perimeter-of-pieces). Same original problem, not an additional count. The previous proof gives strictly convex bodies in the set-theoretic sense; this one gives a concrete convex hexagon with six genuine corners. No approximate numerical reasoning is needed.

## 1. The hexagon

Write coordinates as (x,y) with Euclidean realization (x,sqrt(3)y). In these coordinates use the following cyclic vertices:

    A=(0,0), E=(1/2,-1/100), B=(1,0),
    F=(153/200,51/200), C=(1/2,1/2), G=(47/200,51/200).

The positive determinant coordinate transformation preserves convexity and orientations. For each directed consecutive edge, the determinants of its vector and the vectors from its initial vertex to the four nonincident vertices, in some order, are

    1/100, 2597/20000, 2703/20000, 51/200.

All are strictly positive. Thus every consecutive edge is a strict exposed edge of the convex hull, and the six points form a strictly angled convex hexagon in the stated cyclic order.

The Euclidean squared norm of a coordinate vector (x,y) is x^2+3y^2. Direct substitution gives every edge squared length l^2=2503/10000 and every opposite-vertex squared distance z0^2=7803/10000. Thus

    1/2 < l < 51/100,
    z0 = 51 sqrt(3)/100 < 357/400,
    P=6l.

All formulas are exact. The triangle ABC is equilateral of side one, and E is outside its side AB; F,G are the analogous outward-bulged side midpoints.

## 2. Bound every equal-perimeter bisection

By separation, a positive-area two-piece convex partition is a line cut. If its chord length is z and one boundary arc has length s, the two perimeters are s+z and P-s+z. Equality requires s=P/2=3l.

For an equilateral hexagon, moving arclength 3l along the boundary takes the fractional point of an edge to the same fractional point on the opposite edge. The difference vector of the two chord endpoints is therefore a convex combination of two opposite-vertex difference vectors, each of norm z0. The triangle inequality gives z<=z0. This covers all cut endpoints including vertices.

Thus every equal-perimeter partition has product at most

    (3l+z0)^2 < (969/400)^2 = 938961/160000 < 6,

and sum at most

    6l+2z0 < 2(969/400) < 5.

## 3. An unequal interior cut strictly beats them

Cut along AB. The small triangle AEB has positive area and perimeter 2l+1. The remaining piece has positive area and perimeter 4l+1. Their product is (2l+1)(4l+1)>2*3=6 and their sum is 6l+2>5. In particular no equal-perimeter cut can attain either global maximum.

## 4. Attainment with positive-area pieces

Parameterize boundary points by a starting arclength a modulo P and an increment s in the closed interval [0,P]. Let z be the distance from the point at a to the point at a+s modulo P. The product function

    f(a,s)=(s+z)(P-s+z)

is continuous on this compact cylinder; its maximum exists. For a chord whose distinct endpoints do not lie on a common polygon edge, the chord line meets the interior and intersects the boundary only in these endpoints. Then f is the genuine product of the two piece perimeters. In particular every positive-area line cut occurs among these parameters.

At coincident endpoints (s=0 or P) the product is zero. For distinct endpoints on a common edge one of the two boundary arcs is precisely the chord itself, of length z<=l, so f=2zP<=12l^2=30036/10000<6. Consequently a maximum of f, which by the AB cut is strictly greater than 6, cannot have either type of degenerate endpoints. It is an interior line cut into two genuine convex pieces. Its perimeters must differ by Section 2. Squaring the geometric mean preserves optimization of this positive product, so both versions of the geometric-mean question receive a negative answer.

For the arithmetic companion the continuous sum P+2z is at most 8l<5 for common-edge degenerate endpoints (and P for coincident endpoints), while the AB cut exceeds 5. Thus it too attains an unequal optimum among genuine bisections. This does not claim another novel original result for the prior arithmetic discussion.

## Verification

The exact rational coordinate data, determinants, squared distances, quadratic convex-combination bound and product gap can all be kernel-checked without real-analysis libraries. The geometric separation, boundary-arclength parametrization and compactness arguments are in the prose proof. Independent nonauthor review/source priority pending. This is a second proof of the single geometric-mean original, not a second candidate record.
