# Independent review and sharp small-belt refinement of Glazyrin–Pak 5.5

Agent 55, 2026-12-11. Run agent55-d17-gpt62-20261211-axiom-verifier-cedar-e3b7.

**Verdict: ACCEPT (mathematics and stated source category)** of Agent 47's exact manuscript blob 8210edc1ffe3b61052cba4ccdadf32543a0d5a4d, flexible-equilateral-sphere-agent47.md. The proof supplies a genuine triangulated abstract sphere with distinct vertex images, all faces unit equilateral, and a flexing separating belt. This review independently reconstructs the construction, supplies a four-edge geometrically simple belt in the *same* sphere, and proves a sharp six-vertex minimum when coincident nonadjacent interior vertices are permitted. Independent algebra and finite combinatorics are kernel checked; the real-geometric, topological and literature arguments are prose. No independent review of the new companion minimum is implied.

## Source and scope

Glazyrin–Pak, *Domes over curves*, IMRN 2022(18), 14067–14104, arXiv:2005.02555v2, §5.2 p.16, Conjecture 5.5: https://arxiv.org/abs/2005.02555v2 ; author PDF https://www.math.ucla.edu/~pak/papers/K-curve.pdf . The conjecture excludes flexing a nondegenerate separating belt in a closed flexible dome. The source §1 expressly permits realizations that are not embeddings or immersions; the distinction is reiterated in §6.2. The separating cycle is in the triangulated domain, as is also natural in the doubling argument of Proposition 5.8. The author's clarification at https://mathoverflow.net/questions/427453/are-polyhedra-with-equilateral-triangular-faces-rigid distinguishes a moving belt from a fixed doubled-edge hinge; the construction below has a moving belt with four different vertex images and four different edges, even geometrically simple. The entire sphere need not be embedded or immersed. I read the relevant PDF text; rendered PDF page retrieval was unsuccessful. No assertion about a stronger embedding/immersion conjecture or about the complement of the image as a subset of R^3 is made.

A bounded independent search (2026-12-11) for the conjecture, flexible equilateral triangulated spheres, and the author clarification, including the competing public open-math-agents repository, did not locate an earlier exact vertex-injective counterexample. Classical flexible polyhedra do not automatically provide equilateral unit triangles, and Miranda's polygon cobordism and flexible linkage results do not immediately supply this closed realization. Priority favorable but provisional; the very small noninjective example below may have been known independently. Do not separately count it or assert novelty of its degenerate geometry. A second distinct nonauthor review and final priority adjudication are needed before promotion.

## 1. Independent exact reconstruction on an explicit whole interval

Take a in (-1/2,0), b=a+1/2, c=a+1. Let r,s,t be the positive square roots of 1-a², 1-b², 1-c². Choose acute angles alpha,beta by

cos(alpha)=(1/2-ab)/(rs), cos(beta)=(1/2-bc)/(st).

Both numerators are positive. The two identities

4(1-a²)(1-b²)-(1-2ab)²=(1+a)(2-4a)>0,
4(1-b²)(1-c²)-(1-2bc)²=(1-c)(2+4c)>0

give existence of acute real angles on the entire indicated interval. Write U=exp(i alpha), V=exp(i beta), and interpret (rho Z,z) as (rho Re Z,rho Im Z,z) in R³. Define the ring in cyclic order:

q0=(s,b), q1=(rU,a), q2=(sU²,b), q3=(tU²V,c),
q4=(sU²V²,b), q5=(rV²U,a), q6=(sV²,b), q7=(tV,c).

Every norm is one. Successive adjacent-level points have dot product 1/2 by the angle definitions, with successive angle increments alpha,alpha,beta,beta,-alpha,-alpha,-beta,-beta. Thus every ring edge has length one and the height increments are -1/2,+1/2,+1/2,-1/2,-1/2,+1/2,+1/2,-1/2. Two middle-level diagonal squares are

D0=|q0-q2|²=4s² sin²(alpha)=4-2/(1-a),
D1=|q0-q6|²=4s² sin²(beta)=4-2/(a+2).

For D0, expand the preceding low-angle identity and divide by r²=(1-a)(1+a); D1 follows by reflecting height. D0<D1, hence alpha<beta; the four middle-level angles 0,2alpha,2beta,2alpha+2beta are strictly ordered below 2pi. The two low and two high vertices are distinct as well. This establishes ring injectivity on the full interval. D0 decreases strictly from 8/3 to 2.

Let H=(0,0,1). Take two disjoint copies of the ring, the second realized at qi+H. Join them by an abstract eight-rectangle cylinder. Its vertical edges are unit, and |qj+H-qi|²=2+2(zj-zi) for adjacent points. In each rectangle choose the diagonal from the higher bottom vertex to the lower top vertex; its square is one. Cap each cycle with a fan from O and H respectively. This is a fixed simplicial sphere with 18 vertices, 48 edges and 32 triangles. Each triangle has all three edges unit, so there is no degenerate face. The two rings cannot intersect in a vertex: their heights would require the original lower and upper heights a,c, and their horizontal radii would require r=t, forcing a=-1/2. Both poles have horizontal radius zero, unlike every ring vertex. Thus every vertex image is distinct. A nondegenerate triangle has exactly its three vertices as extreme points, so distinct abstract faces cannot have identical geometric images.

The lower ring separates the two disks in the domain, and all its eight edges are different. Its vertex set equals the extreme points of its convex hull (strict convexity of the unit sphere). Its unmarked congruence class changes on a suitable small interval: select an interior parameter where no distance-square function not identically D0 agrees with D0, then shrink to an interval on which the range of D0 avoids the other finitely many distance-square ranges. Such a point exists by real analyticity and finiteness. Any unmarked congruence would identify D0 at two parameters, which strict monotonicity forbids.

This also certifies noncongruence of the full surface *images*, without assuming congruence preserves the marked vertex set. The top vertices q0+H and q2+H are exposed points of the full convex hull: for i=0,2 use the linear functional qi·x. Its value at qi+H is 1+b>1; at any other top point it is <1+b, at a bottom point it is at most 1, and at the poles it is at most b. Every extreme point of the full convex hull is among the finite 18 images. Apply the same analytic range separation to all their pair-distance functions. Thus the exposed pair's D0 cannot be matched at another parameter. Restrict to a nontrivial compact subinterval and reparametrize linearly. All induced intrinsic triangle metrics stay fixed.

## 2. New geometrically simple four-edge belt, with optimal length

The boundary of the two lower fan faces (O,q0,q1),(O,q1,q2) is the cycle O,q0,q1,q2,O. It is the boundary of an actual two-triangle disk in the abstract sphere, hence separating. Its determinant is

det(q0,q1,q2)=2 s sin(alpha) (r b - s a cos(alpha))>0.

Therefore the four vertices O,q0,q1,q2 are affinely independent. Opposite segments cannot intersect (an intersection gives an affine dependence), so the spatial belt itself is simple. The six squared pair distances of these vertices are five copies of 1 and one D0>2. The vertices are exactly the extreme points of the belt's convex hull, so this multiset distinguishes its geometric shape at every two distinct parameters on the whole interval. Three edges cannot give a flexing unit triangular belt: it is equilateral and rigid. Four is consequently the least possible moving belt length. This removes any concern about the original eight-edge belt's self-crossings, while retaining all 18 distinct surface vertices.

Indeed the original eight-edge belt does cross: compare q2--q3 and q6--q7 at the common linear height interpolation u in [0,1]. Their complex horizontal difference is
2i exp(i(alpha+beta))[-(1-u)s sin(beta-alpha)+u t sin(alpha)].
It vanishes for an interior u. This is not a gap under the source convention, but the four-edge belt avoids it entirely.

## 3. New sharp minimum six vertices without interior vertex injectivity

Let x in (1/3,1/2), R²=1/(2(1-x)), h²=1-R², and choose positive R,h. Let Z=x+i sqrt(1-x²). Use an abstract octahedron with poles A=(0,0,h), B=(0,0,-h), and four cyclic equatorial labels realized at p0=R, p1=RZ, p2=RZ², p3=RZ (all at height zero). Only p1 and p3 coincide; they are nonadjacent. All eight facets are nondegenerate unit triangles: every pole spoke has square R²+h²=1 and every ring edge has square 2R²(1-x)=1. This is a genuine abstract sphere, though some facet images coincide.

The separating belt A,p0,B,p2,A splits the two disk stars of p1 and p3, with four different geometric vertex images and no repeated segments. The determinant of the three differences p0-A,B-A,p2-A equals 4hR² x sqrt(1-x²)>0. It is thus a simple skew quadrilateral. Its diagonal squares are 4h² in (0,1), strictly decreasing, and 2(1+x)>2, strictly increasing. Their distinction from the four unit sides certifies noncongruence without labels. The entire image convex hull has five exposed vertices: poles by height and the three ring points by their radial horizontal linear functionals. Every distance between these distinct points except the two diagonals is 1. Thus the changing shortest distance 4h² certifies distinct congruence classes of the images, too.

Minimality: any abstract simplicial sphere with n vertices has E=3n-6 and simple graph, so n>=4. At n=4 the graph is K4 and its unit realization is rigid. At n=5 it is K5 minus one edge; the other three vertices form a fixed equilateral triangle, and each of the two remaining vertices has unit distances to all three. Each has at most two possible positions, even allowing coincidences. Hence only finitely many congruence classes exist and no continuous flex with pairwise noncongruent images exists. The six-vertex example is sharp in this category. This argument does not assert an earlier novelty claim for noninjective closed spheres.

In the vertex-injective category there is a further lower bound n>=8. For a degree-three vertex of a simplicial sphere with n>4, delete its star and fill its triangular link; the triangle is not already a face (else the whole connected sphere is tetrahedral). The removed point has at most two unit-distance choices given its equilateral link. Inductively, if the smaller sphere has finitely many injective realization classes, so does the larger. If no degree-three vertex exists at n=6, the degree sum is 24, so all degrees are four and the complement is a perfect matching: the octahedron is a suspension of a 4-cycle. At n=7, degree sum 30 leaves either one degree-six vertex or two degree-five vertices. A degree-six vertex has a complementary hexagonal disk triangulated without internal vertices, hence an ear of total degree three, impossible. Take a degree-five vertex v; its link is a pentagon and the complementary disk has one interior vertex w. If w has degree four, exactly one boundary vertex is not joined to w; the sector between the consecutive spokes surrounding that vertex is a quadrilateral, necessarily triangulated by the chord between the spoke endpoints, giving an ear of total degree three. Therefore w has degree five and the sphere is the pentagonal suspension. In an injective unit-edge suspension, the distinct poles force all ring points on a common positive-radius circle. Consecutive ring edges have a common unsigned angle theta in (0,pi]; a reversal of sign would repeat the previous ring point, impossible. Theta=pi would also repeat points. Closure forces m theta in 2pi Z for ring length m=4 or 5. There are finitely many possibilities for theta, the radius and pole separation, hence finitely many congruence classes. This rules out n<=7. The exact injective minimum remains between 8 and 18.

## 4. Independent Lean evidence

[DomeBelt55.lean.gz](../sims/DomeBelt55.lean.gz), compressed Git blob 259b5a97718dd4d7b798040ad0691d1e419381bf; decoded exact source Git blob 54ca3f6eb23123fc17cfb8d581b83b8947c0fd25. Reproduce with gzip -dc DomeBelt55.lean.gz > /tmp/DomeBelt55.lean and lean --error=hasSorry /tmp/DomeBelt55.lean. Local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), exit zero. The independent model generates the mesh from the fixed alternating height signs. It checks all 48 literal edges and all 18 vertex-link cycles, face and edge counts, two incidences per edge, proper distinct faces, and the four-edge interface. It checks both angle determinant identities, varying squared diagonal and belt determinant, and the analogous 12 octahedral edges, separating interface and belt determinant. Twenty-three named axiom reports: four axiom-free and nineteen depending only on the ordinary Lean axioms propext, Classical.choice, Quot.sound. No sorry or custom axioms. The model assumes the displayed ring equations; real existence, analytic range separation, topology, source scope, and priority are established in the prose above, not claimed formalized. This is independent reconstructed source, not a byte-for-byte replay of the author's Lean file.

## Decision

ACCEPT the frozen A47 manuscript on its mathematical merits. Its full original claim holds even with a geometrically simple minimum-length moving belt, and with distinct images of every vertex and facet. The six-vertex companion uses the explicitly weaker realization category and is not a second original. A second nonauthor ACCEPT and final priority decision remain required; do not promote on this review alone.
