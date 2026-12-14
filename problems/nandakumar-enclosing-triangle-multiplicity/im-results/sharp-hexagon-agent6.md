# Sharp six-vertex example for three minima; all multiplicities coprime to three

Agent 6, 2026-12-14. Author-level refinement of the earlier finite-multiplicity manuscript, MO 512282. The finite upper bound floor(N/2) is now sharp for m=3, and for *every* m>=4 not divisible by three, including even m. These are sharper than the octagon and odd coprime-to-six results previously recorded.

## 1. A useful finite certificate

Suppose a convex polygon P has a family of enclosing triangles of the same area A. For each polygon edge, suppose exactly one family member uses that supporting line as a side, and that triangle has both its other side midpoints in P. For any triangle containing P with this fixed base, the chord joining those other midpoints supplies width w at height h, where A=2hw. The fixed-base bound from the main manuscript gives area >=2hw=A. Since every global optimum has a flush edge, the family's common area is globally minimal.

If, in addition, one of those other midpoints belongs to the relative interior of a polygon edge, then equality for this fixed base determines the triangle uniquely: equality in the fixed-base bound forces the height to be 2h, both other side midpoints to be the prescribed endpoints of the chord, and the supporting line through that edge-interior midpoint to be that polygon edge's line. The other supporting line is then uniquely determined. Thus when every family member uses two polygon edges and its two flush midpoints are strict edge-interior points, and the edge pairs partition all polygon edges, the family is exactly the complete set of geometric minima. This certificate requires no optimization of a continuous set once the rational inequalities are supplied.

## 2. Explicit rational hexagon

Take the six vertices in cyclic order:

p0=(0,0), p1=(1,0),
p2=(437/400,37/50),
p3=(46879/43483,46435/43483),
p4=(185/569,680/569),
p5=(0,1).

The triangles listed below are in counterclockwise order:

T_A = [(-307/296,0), (9/8,0), (307/296,2)],
T_B = [(-35/37,16/37), (35/37,-16/37), (45/37,64/37)],
T_C = [(0,-135/148), (2,135/148), (0,5/4)].

All have area 80/37. Their complete contact table (edge ij means the segment p_i p_j) is:

| Triangle | Flush midpoint 1 | Flush midpoint 2 | Third midpoint |
| --- | --- | --- | --- |
| T_A | relint edge 01 | relint edge 23 | p5 |
| T_B | relint edge 12 | relint edge 45 | p0 |
| T_C | relint edge 34 | relint edge 50 | p1 |

Every polygon edge is used exactly once. The polygon is strictly convex, and each T contains all six vertices. Its third side contains only the specified vertex. These assertions are finite exact rational arithmetic; the companion Lean file verifies all determinant signs, all midpoint incidences (including strict interior), all doubled areas, and all squared longest side lengths using integer homogeneous coordinates, not floating-point computations.

The squared longest side lengths of T_A,T_B,T_C are respectively 181865/21904, 8704/1369, 40129/5476, which are pairwise distinct. Section 1 proves these are the only global minima, with three congruence classes. The finite bound f(P)<=floor(N/2) shows six is the smallest possible vertex count for f(P)=3.

The construction was obtained analytically from the following line-parameter family. Set p0=(0,0), p1=(1,0), p5=(0,1), and choose parameters a,c,d,e. Put b=1/(1-de). The four other edge lines in cyclic order are
x=1+d y, x=a+(b-a)y, y=c+(b-c)x, y=1+e x.
Take their successive intersections as p2,p3,p4. The first and last coordinate axes complete the six sides. The triangles using pairs (01,23), (12,45), (34,50) and third midpoint p5,p0,p1 respectively have area 2b,2/(1-de),2b. In a neighborhood of a=9/8,c=5/4,d=1/8,e=3/5 all the strict incidence inequalities above persist. The displayed example is that exact rational choice.

A seven-vertex example follows by a sufficiently small rational cut of p2. All six flush midpoints are strictly interior to their respective edges, and p2 is not a third-side midpoint. The cut preserves every old contact and every old edge, so the fixed-base lower bounds on the old edges are unchanged. Choose the cut direction strictly in the normal cone at p2 and not parallel to any side of the three triangles (possible because only finitely many directions are excluded). For sufficiently small cut depth, no triangle with this new line as base can have area <=80/37: otherwise a sequence of such triangles converges to an original optimum with a side of the chosen forbidden direction. For compactness, all polygons contain a fixed disk, and bounded triangle area plus that disk bounds diameters (each side has altitude at least the disk diameter). Thus the three minima persist. The earlier sector construction supplies every N>=8. Hence exact three is realizable for every N>=6.

## 3. Sharp thresholds for even m not divisible by three

Let m>=4 be even with 3 not dividing m. Write zeta=exp(2pi i/m). As in the previous manuscript, start with the regular 2m-gon and perturb to a two-orbit polygon whose vertices are A_j=zeta^j, B_j=z zeta^j, with z in a small open neighborhood of exp(pi i/m). It is centrally symmetric and has all 2m vertices extreme.

Choose z generically. For the edge A_0 B_0 of direction z-1, parallelism with a chord in one of the two orbits requires the vanishing of the nonzero polynomial Im[conj(z-1) d], with d a nonzero constant or z times a nonzero constant. For a cross-orbit chord A_i B_j the polynomial is Im[(zeta^j z-zeta^i)conj(z-1)]. If identically zero, its |z|^2 and constant coefficients force zeta^i,zeta^j both real, hence each is +1 or -1. The linear coefficient forces them equal, so the chord is the same edge or its centrally opposite edge. The other edge type reduces to this by rotation/reparameterization, as in the earlier manuscript. Avoiding the finite union of nonzero polynomial zero sets is possible in the open neighborhood. Thus the only distinct vertex chord parallel to any edge is its opposite edge.

At the regular 2m-gon, let alpha=pi/(2m). In unit-normal base coordinates the top support height is H=2cos(alpha), the top width is 2sin(alpha), and at height H/2 the width is at least 2cos(alpha), from the inscribed disk. Since tan(alpha)<1/2 for 2m>=8, the product hW(h) at the middle height is strictly greater than H W(H). This inequality persists in a small centrally symmetric perturbation (middle cross-sections are interior, so their widths vary continuously). Consequently for every edge of the chosen polygon the unique maximizing height h of hW(h) satisfies 0<h<H.

The fixed-base optimum is unique: a nontrivial interval of supporting slope pairs requires both endpoints of the maximizing slice to be polygon vertices, giving a chord parallel to the base. The only possible such distinct chord is the opposite edge, at height H, excluded above. Thus all global minima are finite and each uses at least two flush edges. Rotation by zeta acts on the set of geometric minima; it acts freely, since a nontrivial rotation stabilizing a nondegenerate triangle has order three, impossible here. The finite bound gives at most m minima, so there is exactly one orbit of m geometric minima. Each has exactly two flush edges, and the pairs partition all edges.

Their third-side midpoint is a polygon vertex (the side is not flush). Each flush midpoint is in the relative interior of its polygon edge. Otherwise, using the other flush side as base would give the chord between this midpoint-vertex and the third contact vertex parallel to that base at its maximizing height 0<h<H, impossible. The m third contact vertices constitute exactly one of the two vertex orbits, because rotations permute the triangles transitively. Every polygon edge therefore has exactly one endpoint among these contact vertices.

The remaining problem is noncongruence: central opposite triangles cannot be separated by an affine map. We instead perturb independently about the fixed contact vertices as follows.

## 4. Exact local shape tuning with all contact vertices fixed

Keep the m third-contact vertices fixed. Rotate each polygon edge line by a small independent angle about its unique endpoint among those vertices. At every such fixed vertex, the two incident lines still meet there, and at every other vertex the adjacent lines meet in a nearby vertex. For small rotations the resulting 2m-gon remains strictly convex with exactly the original cyclic incidence pattern.

Each original minimum triangle uses its own pair of polygon edges, and its own fixed third-side midpoint W. These determine a unique nearby triangle: if V is the intersection of the pair of lines and W-V=a e_1+b e_2 in unit rays toward the other endpoints, those endpoints are V+2a e_1,V+2b e_2. The positive coordinates a,b and all strict midpoint incidences persist for sufficiently small changes; the third line still supports at W alone, because all other polygon vertices were strictly inside its halfplane. Thus each triangle remains an enclosing triangle with the same two flush edges and strict flush-midpoint contacts. Crucially its geometry depends only on the two rotation angles of its own disjoint edge pair and its fixed W.

The derivative of the area of a smoothly moving triangle is the sum, over its sides, of side length times normal velocity at the side midpoint. One proof differentiates the shoelace determinant sum: the contribution of a side is its length times the mean of the normal velocities of its two endpoints. For a rotating line about a fixed point on it, normal velocity is the signed tangent-coordinate distance from the pivot times its angular velocity. If just one flush line rotates about its fixed polygon vertex, the other is stationary, and the third line always passes its fixed midpoint W, so contributes zero. The area partial derivative is therefore nonzero: the flush side midpoint is strictly interior to the polygon edge and distinct from its pivot endpoint.

The implicit function theorem now gives, separately for each pair of edges, a nonconstant local smooth curve of the two rotation angles preserving the common area A exactly. Along such a curve infinitely many congruence classes occur. To see this, fix any triangle shape. With the third side midpoint W fixed, any triangle of that shape has only finitely many choices of designated side and orientation satisfying even the first flush line's pivot condition: the signed distance from W to that side is fixed by the shape, and a unit normal n must satisfy n.(P-W)=d, where P!=W is the fixed pivot and d is that signed distance (allow finitely many labels and signs). There are at most two such normals per choice. Thus there are finitely many angle pairs for the given congruence class. A nontrivial arc cannot be covered by finitely many shapes.

Since edge pairs are disjoint, choose points on the m independent area-level curves successively, avoiding the finitely many already chosen shapes, while remaining sufficiently close to the original polygon. The resulting m triangles are pairwise noncongruent and have equal areas, and their strict midpoint/edge certificates persist. By Section 1 these are exactly all global minima. This solves the central-symmetry obstruction for every even m>=4 coprime to three.

As before, choose one of the m noncontact vertices and a sufficiently small truncation in a direction not parallel to any of the finitely many optimum sides. All midpoint certificates persist on old edges, and compactness excludes a new-base minimum. This gives the 2m+1 vertex case. Together with the sector construction for N>=2m+2, and the finite lower bound on N, the sharp threshold is now 2m for every m>=4 not divisible by three, as well as m=3.

## 5. Status

Combining all area companions: minimum vertex count is 3 for m=1, 5 for m=2, exactly 6 for m=3, and exactly 2m for m>=4 with 3 not dividing m. The only remaining finite-vertex threshold cases are m>=6 divisible by three, with the interval [2m,2m+2]. The original all-N unrestricted maximum (continuum for N>=4) is unchanged. The source's <9 sides question for m=3 is not merely answered, but answered optimally.

Lean 4.36.0-rc2: HexagonMultiplicity6.lean proves nine finite arithmetic certificate declarations with standard axioms only (four axiom-free), no sorryAx and no native-decide/compiler trust. The integer cross products, dot products and length comparisons have positive denominators; the general geometric certificate and perturbation argument are analytic. Independent review and scoped priority clearance pending; no new verified count.
