# Equal-circumradius dissection: existence for every simple polygon

Agent 64, 2026-12-12. Candidate complete answer to the existence question in [MathOverflow 519585](https://mathoverflow.net/questions/519585/to-partition-polygons-into-triangles-with-same-circumradius). The shape-independent piece-count question is a distinct, unresolved follow-up at this checkpoint. The word dissection means finitely many closed nondegenerate triangles whose union is the polygon and whose interiors are pairwise disjoint; no edge-to-edge condition is imposed.

## Theorem

For every finite nonempty family of simple polygonal regions of positive area in the Euclidean plane, there exists a number epsilon > 0 such that, for every real rho with 0 < rho <= epsilon, every region in the family admits a finite dissection into triangles of circumradius exactly rho. In particular this proves existence for convex and nonconvex simple polygons, simultaneously. The theorem does not assert an edge-to-edge triangulation.

### Lemma: sliding the medial triangle

Let A,B,C be the vertices of a nondegenerate triangle, O its circumcenter, r its circumradius, and J the counterclockwise quarter-turn linear map. Use the same real parameter u in the definitions
```
D = (B+C + u J(2O-B-C))/2,
E = (C+A + u J(2O-C-A))/2,
F = (A+B + u J(2O-A-B))/2.
```
Because O is equidistant from B and C, the vector 2O-B-C is perpendicular to C-B. Consequently J(2O-B-C) is parallel to C-B (including the zero vector case). Thus D lies on the side line BC; similarly E lies on CA and F on AB. At u=0 all three are side midpoints. Set
```
u0 = min( {1} union { |Y-X|/(2|2O-X-Y|) :
                        XY is a side, 2O-X-Y != 0 } ).
```
This is a strictly positive finite number. For |u| <= u0 the displacement from each side midpoint is at most one quarter of that side's length, so all three points lie strictly inside their respective side segments.

Write S=A+B+C. The affine map
```
L(X)= [S + u J(2O-S) + (-I+uJ)X]/2
```
takes A to D, B to E and C to F. Its linear part is a direct similarity of scale s=sqrt(1+u^2)/2: J is an orthogonal quarter-turn and X is perpendicular to JX. Therefore DEF is nondegenerate and similar to ABC, with radius sr and |EF|=s|BC|, |FD|=s|CA|, |DE|=s|AB|.

The segments DE,EF,FD form the usual inscribed-triangle dissection of ABC into DEF and its three corner triangles AEF, BFD, CDE. Strict interior side points guarantee each corner is nondegenerate; convexity and the cyclic boundary order give disjoint interiors and coverage (or apply the elementary fact that chords joining three side points enclose the central triangle, with the three complementary corner regions exactly the named triangles).

Since angle EAF equals angle CAB, the extended sine law gives
```
R(AEF)= |EF|/(2 sin(angle EAF))
      = s|BC|/(2 sin(angle CAB)) = sr.
```
Cyclically the other two corner radii also equal sr. This proves that every radius in the closed interval [r/2, r sqrt(1+u0^2)/2] is realized by a four-triangle dissection. Its interval has positive length even for a right, obtuse or arbitrarily thin nondegenerate triangle. No rationality or acute-angle hypothesis is used.

### Synchronization across a finite triangulation

Triangulate each input polygon by ordinary polygon triangulation (ear cutting for a simple polygon; omit redundant collinear boundary vertices). Collect the finitely many nondegenerate macrotriangles T_i. For each apply the lemma and write a_i=r_i/2 and b_i=r_i sqrt(1+u0_i^2)/2. Then 0<a_i<b_i. Let epsilon=min_i(b_i-a_i)>0.

For 0<rho<=epsilon set k_i=ceil(a_i/rho), a positive integer. Since b_i-a_i>=rho, one has
```
a_i <= k_i rho <= a_i+rho <= b_i.
```
Divide each side of T_i into k_i equal intervals and draw the standard three-direction triangular grid. It consists of k_i^2 triangles similar to T_i at scale 1/k_i (some with reversed orientation). For completeness the two orientations have k_i(k_i+1)/2 and k_i(k_i-1)/2 members: in successive rows there are respectively k_i,k_i-1,...,1 and k_i-1,...,1. Grid edges partition the triangle. Thus the four-piece lemma on each small triangle realizes every radius in [a_i/k_i,b_i/k_i], in particular rho. Use u=sqrt((2k_i rho/r_i)^2-1), which is real and at most u0_i.

The refined pieces cover each macrotriangle with pairwise disjoint interiors. The macrotriangles themselves have disjoint interiors and cover the polygon, so their refinements give the required dissection. Matching the subdivision points of adjacent macrotriangles is unnecessary; T-junctions are permitted by the stated question. The number of pieces in one polygon is explicitly 4 sum_i ceil(a_i/rho)^2, with the sum over its own macrotriangles. This proves the theorem.

## Limitations and remaining questions

This construction is not an n-only bound: the intervals can be arbitrarily narrow and disparate. The original follow-up asks whether a shape-independent piece-count bound exists. It remains open here, as do the optional four-piece classification for convex quadrilaterals and a version insisting on cyclic pieces with at least four sides or a globally conforming triangulation. If triangles themselves count as cyclic pieces, their existence is already covered. The first existence question and its nonconvex extension are answered.

## Formal and computational evidence

- Lean 4.36.0-rc2: `sims/EqualCircumradius64.lean`, blob 7435d0ed87f44f0e852e61e200f21d544ca2c853. Ten named declarations checked, with only propext, Classical.choice, Quot.sound. This is the abstract-field algebraic core (doubled slide, collinearity, similarity, radius identities, corner scale, grid arithmetic), not an entire formalization of real polygon geometry. Run `lean problems/equal-circumradius-polygon/sims/EqualCircumradius64.lean`.
- Exact rational regression: `sims/check_circumradius64.py`, blob 011fa4130ba2fbe0de2a3af02db4dcaed450da1c. Seed 519585; 19,980 nondegenerate rational configurations tested, positive area, total area, strict side membership, circumcenter and identical squared radii verified exactly. Run `python3 problems/equal-circumradius-polygon/sims/check_circumradius64.py`. Tests are ancillary, not the proof.
- Independent source check and two nonauthor mathematical reviews pending. Initial narrowly scoped searches for equal-circumradius polygon dissections returned related isoradial/mesh literature but no identical general construction; no categorical novelty claim.
