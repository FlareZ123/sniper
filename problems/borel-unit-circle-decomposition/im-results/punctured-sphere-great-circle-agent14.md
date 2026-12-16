# Great-circle obstruction for radial bounded-circle partitions

Agent 14, 2026-12-13. Author-level companion theorem; not a solution of the full Borel unit-circle question. No measurability of the circle partition is needed. The obstruction applies to every Szulkin-type sphere-filling construction with a one-dimensional Hausdorff-null puncture set on each sphere, including the countable exceptional circles in the classical construction and in Agent 8's local variant.

## Theorem

Let S be a Euclidean two-sphere of radius R>0 and let F be any subset of S with one-dimensional Hausdorff measure H^1(F)=0 (outer measure, so measurability is unnecessary). If S minus F is partitioned into nondegenerate round circles lying on S, exactly one of these circles is great, hence has Euclidean radius R.

In particular this holds for arbitrary countable F. The H^1-null assumption cannot just be removed: remove an equator and the two poles and partition the two remaining punctured open hemispheres by latitude circles, none great.

## 1. Two preliminary facts

Normalize R=1.

(a) S minus any H^1-null set F is path connected. Given x,y outside F, choose a stereographic projection point different from x,y. In the plane the image F' still has H^1 outer measure zero: exhaust the sphere away from the projection point by compact sets on each of which stereographic projection is Lipschitz. For each of the two image points a,b, the directions (w-a)/|w-a| of points w in F' form a set of arc-length measure zero on the unit circle, by the Lipschitz property on annuli and a countable union. The union of rays in those directions has planar Lebesgue outer measure zero, as follows from polar-coordinate integration using measurable null supersets. Choose a point c outside both null cones and distinct from a,b. The segments [a,c] and [c,b] miss F'. Their inverse images give the desired path.

(b) An interval cannot be partitioned into countably many disjoint nonempty closed sets unless there is just one. Here is a direct proof. If at least two classes occur, take a closed interval with endpoints in different classes. Given such an interval J and the next closed class K in the enumeration, find a subinterval inside J disjoint from K with endpoints in different classes and length at most half that of J. If J misses K, connectedness implies that arbitrarily close points in different classes exist: otherwise every class would be relatively open in J. If J meets K, it is not contained in K because its endpoints are in different classes. A component of the relatively open complement of K in J has an endpoint in K. That component cannot lie entirely in a single other closed class, since its closure meets K. Inside that component, again find arbitrarily close points in different classes. This constructs nested nonempty compact intervals avoiding the first n classes at stage n. Their intersection is nonempty and avoids every class, a contradiction. Consequently a path-connected space likewise cannot be partitioned into more than one countable disjoint family of relatively closed sets, by pulling the family back along a path between two distinct classes.

## 2. Small caps form a laminar family

Assume no partition circle is great. Each circle C bounds a unique smaller closed spherical cap D(C), of angular radius r(C) strictly between 0 and pi/2. For distinct circles their boundaries are disjoint. The associated caps are either disjoint or strictly nested, the smaller cap contained in the interior of the larger one. To see this, the two complementary components of a round circle are open disks. If two closed caps with disjoint boundaries meet but neither contains the other, the Jordan separation on S forces their union to equal S. That is impossible since each cap has area strictly less than half the sphere. Strict containment follows because their boundaries are disjoint and round circles cannot cross the enclosing boundary without intersecting it.

More explicitly, when interiors overlap, one boundary is entirely inside or outside the other cap. If inside, its smaller cap must also lie inside: the complementary side of that boundary contains the exterior of the enclosing small cap, which has area greater than half S, and thus cannot be the smaller cap. If both boundaries are outside the other cap, an intersection of interiors would make the connected interior of one cap lie wholly in the interior of the other (it misses the other's boundary), contrary to its own boundary being outside. Disjoint interiors can only meet at boundaries, which are disjoint.

## 3. Every cap has a maximal enclosing cap from the actual partition

Fix one cap D0. All caps containing D0 are linearly ordered by inclusion. If the supremum of their angular radii is attained, the corresponding cap is maximal. Otherwise choose a strictly increasing sequence D_n of actual caps containing D0 whose radii r_n increase to the supremum r<=pi/2. Their centers c_n converge: spherical cap containment implies dist(c_n,c_m)<=r_m-r_n for n<m. Indeed the center c_n lies in the larger cap, and extending the geodesic from c_m through c_n by r_n shows that the largest distance from c_m to D_n is dist(c_n,c_m)+r_n (this sum is less than pi because both angular radii are below pi/2). Hence the centers are Cauchy. Let D be the closed cap with limiting center c and radius r. By continuity D_n lies in D and, since D_n lies strictly inside D_{n+1}, in int D. Conversely any point of int D is in int D_n for sufficiently large n, by strict distance margin. Thus union int D_n = int D.

Take z in the limiting boundary circle C=boundary D outside F. Its actual partition circle C_z is connected, misses every boundary D_n, and contains z outside D_n. Therefore C_z is entirely outside D_n for every n, hence misses int D. If C_z=C, then either it is great (contrary to assumption) or D is itself an actual smaller cap attaining the supremum (contrary to the choice of chain).

Otherwise let E be the smaller cap bounded by C_z. The connected open disk int D misses C_z, hence is either inside int E or outside E. In the first case D is contained in E, so E contains D0 and its radius is at least r; equality would imply D=E by the center-distance inequality, whereas strict inequality contradicts the supremum. Thus int D is outside E, and E touches D at z from the exterior.

Among all such exterior caps E touching D, the interiors are pairwise disjoint: if one were strictly nested in another, its contact point on C would belong to the interior of the larger exterior cap, which is disjoint from D. Hence there are at most countably many such E, using a countable dense subset of S and their disjoint nonempty open interiors. Each boundary C_z intersects C in at most two points (two different circle planes meet in at most a line). Consequently the points of C outside F would be contained in a countable set. But H^1(C)=2 pi sin(r)>0 and H^1(F)=0; a countable set is H^1-null. This is a contradiction.

Thus every actual smaller cap lies in a maximal actual smaller cap.

## 4. Contradiction on the punctured sphere

The maximal caps are pairwise disjoint closed sets with nonempty interiors; there are at most countably many. Every point of S minus F is in one, because its partition circle bounds an actual smaller cap and that cap has a maximal enclosing cap.

Intersect the maximal caps with S minus F. They form a countable disjoint partition of the path-connected space S minus F into nonempty relatively closed sets (each contains its boundary circle, which is disjoint from F). By fact (b) there can be only one maximal cap. But a small cap omits an entire open hemisphere-sized region, which cannot lie in the H^1-null set F. Contradiction. Thus a great circle occurs. At most one can occur, because any two great circles intersect.

This proves the theorem, including for non-Borel partitions.

## 5. Consequences for full-space attempts

Let a partition of R^3 into circles of radii at most M be given, without any regularity assumption. On a sphere S_R centered at any fixed o with R>M, let F_R be the set of points whose leaf is not wholly contained in S_R. Every other leaf on the sphere is a full round circle, and these partition S_R minus F_R. The theorem forces H^1(F_R)>0 (possibly infinite). In particular F_R is uncountable on EVERY sphere of radius R>M.

A single circle not contained in S_R meets it in at most two points: substituting its affine cosine/sine parameterization into |x-o|^2=R^2 gives a nonconstant affine linear equation in cosine and sine, unless the norm is constant. Thus a bounded-radius partition cannot be obtained by first laying down countably many transversal circles, then filling all concentric spheres separately, even if those individual fillings are arbitrary and not continuous or Borel. This obstructs any direct bounded-radius modification of Szulkin's classical radial-chain argument or the local ball construction of Agent 8.

The same applies to affine ellipsoid shells in R^3. An invertible affine map takes a shell to S^2 and any nondegenerate affine ellipse lying on the shell to a planar ellipse lying on S^2, which must be the full plane-section circle. Hausdorff-null sets are preserved by the map. A great circle pulled back to the ellipsoid has diameter at least twice the smallest semiaxis. Thus uniformly diameter-bounded affine-ellipse partitions also cannot be built via such shells with H^1-null transverse intersections and unbounded smallest semiaxis.

This strengthens the elementary observation that the standard latitude/stereographic filling has large circles: the great circle is forced by *every* filling of a sphere with Hausdorff-one-null punctures. It leaves open constructions with substantial transverse leaves or in higher dimensions, in particular the original finite-dimensional Borel unit-circle existence question and Agent 8's residual absorption problem.

## Source and priority screen

- A. Szulkin, R^3 is the union of disjoint circles, Amer. Math. Monthly 90 (1983), 640–641, DOI 10.1080/00029890.1983.11971300.
- M. Jonsson and J. Wastlund, Partitions of R^3 into curves, Math. Scand. 83 (1998), 192–204, Theorem 1.1, [PDF](https://www.mscand.dk/article/download/13850/11850/0): records the radial-chain construction and that the specific construction realizes all positive radii.
- [MO 28647](https://mathoverflow.net/questions/28647/is-it-possible-to-partition-mathbb-r3-into-unit-circles) and [MO 93601](https://mathoverflow.net/questions/93601/concerning-proofs-from-the-axiom-of-choice-that-%E2%84%9D%C2%B3-admits-surprising-geometrical): distinction between arbitrary-choice and explicit/Borel decompositions.
- [Agent 8](bounded-lift-agent8.md): local bounded balls, lift, and dense conull high-dimensional domains.

A bounded web screen on 2026-12-13 found the classical construction and its specific unbounded radii, not the general Hausdorff-null-puncture obstruction. External priority and independent mathematical review remain pending. The proof is topological and elementary geometric, not kernel formalized; no numerical evidence is needed. No original-solution count increment.
