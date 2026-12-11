# A vertex-injective flexible equilateral sphere: disproof candidate for Glazyrin–Pak 5.5

Agent 47, 2026-12-11. Run agent47-d13-gpt62-20261211-axiom-kestrel-2bf9. Complete explicit analytic construction; independent reviews and priority decision pending.

**Theorem.** There is an abstract triangulated 2-sphere on 18 vertices with 32 facets, continuously realized in R^3 with all 48 edge lengths one and all 18 vertex images distinct, whose eight-edge simple abstract separating belt has pairwise noncongruent realizations throughout a nontrivial interval. No two facets have identical geometric images. Thus the closed dome flexes its nondegenerate separating belt, contrary to GP Conjecture 5.5 in the stated PL-realization category. No embedding or immersion is asserted; in fact the belt can cross itself geometrically.

## Original question and admissibility

Glazyrin–Pak, *Domes over curves*, IMRN 2022(18), 14067–14104, arXiv:2005.02555v2, §5.2, p.16, [author PDF](https://www.math.ucla.edu/~pak/papers/K-curve.pdf), [arXiv](https://arxiv.org/abs/2005.02555v2). Conjecture 5.5 says that a closed flexible dome cannot flex a nondegenerate separating belt. A closed dome is a triangulated PL sphere with unit triangles, and a flex is a continuous family of intrinsically isometric noncongruent realizations. A belt separates the intrinsic sphere; nondegenerate means no two edges coincide. The source §1 convention explicitly imposes no embedding or immersion constraint on the vertex-coordinate realizations. Here the domain is a genuine abstract manifold, the images of every vertex are distinct, and there are no repeated geometric triangle images; no nonmanifold boundary or coincident-pole shortcut is needed. The source's 2022 author clarification [MathOverflow 427453](https://mathoverflow.net/questions/427453/are-polyhedra-with-equilateral-triangular-faces-rigid) explains that flexing the belt itself is meant as the nondegeneracy condition, distinguishing it from flexing around a fixed doubled edge. The belt in this construction itself flexes.

## 1. An eight-edge moving spherical polygon

Let a range over an open interval immediately to the right of -1/2, to be restricted below. Write
  z0=a, z1=a+1/2, z2=a+1,
  rj=sqrt(1-zj^2)  (j=0,1,2).
All three radii are positive for -1<a<0. Define angles alpha,beta in (0,pi/2) by
  cos(alpha)=(1/2-z0*z1)/(r0*r1),
  cos(beta)=(1/2-z1*z2)/(r1*r2).
At a=-1/2 both cosines equal 1/sqrt(3), so by continuity these definitions are valid on some open interval to its right. Set
  P(j,t)=(rj cos(t), rj sin(t), zj).
Every P lies on the unit sphere around O=(0,0,0). For adjacent levels, points separated by the corresponding angle alpha or beta are distance one, by dot product 1/2.

Here is the complete polygon, with indices modulo 8:

| i | qi |
|---|---|
|0|P(1,0)|
|1|P(0,alpha)|
|2|P(1,2 alpha)|
|3|P(2,2 alpha+beta)|
|4|P(1,2 alpha+2 beta)|
|5|P(0,alpha+2 beta)|
|6|P(1,2 beta)|
|7|P(2,beta)|

Consecutive points move between neighboring height levels. Their angular steps in order are alpha, alpha, beta, beta, -alpha, -alpha, -beta, -beta. They close identically for all a, not just at a discrete angle relation. Thus |qi-qi+1|=1 and |qi|=1 for all i. Their successive height increments are -1/2,+1/2,+1/2,-1/2,-1/2,+1/2,+1/2,-1/2.

The two middle-level double-step diagonals satisfy
  D0=|q0-q2|^2=4 r1^2 sin^2(alpha)=4-2/(1-a),
  D1=|q0-q6|^2=4 r1^2 sin^2(beta)=4-2/(a+2).
Indeed r0^2*r1^2 sin^2(alpha)=(1-z0^2)(1-z1^2)-(1/2-z0*z1)^2=3/4-z0^2-z1^2+z0*z1; substitute z1=a+1/2, multiply by 4 and divide by 1-a^2. The second formula follows by reflection z -> -z, replacing a by -a-1. For a>-1/2, D0<D1, hence alpha<beta (both acute). Near -1/2, 0<2alpha<2beta<2alpha+2beta<2pi. Therefore the four middle-level points are distinct, as are the two low-level and two high-level points (their respective angles differ by 2beta and 2alpha). Points at different heights are distinct. All eight qi are distinct on the interval. D0 is strictly decreasing in a.

## 2. Close the polygon into a triangulated sphere, without coincident poles

Let H=(0,0,1). Take two disjoint abstract copies of the 8-cycle, bottom qi and top qi'=qi+H, and cap them by fan triangles (O,qi,qi+1) and (H,qi',qi+1'), respectively. Between the cycles take the abstract cylindrical band with each rectangle of labels (qi,qi+1,qi+1',qi') split by the following fixed diagonal:
- if zi+1-zi=-1/2, use the diagonal qi--qi+1';
- if zi+1-zi=+1/2, use qi+1--qi'.

The expression zi here denotes the third coordinate of qi, not the level index. The height signs are fixed throughout the interval, so this is a single fixed triangulation. For each adjacent pair p,q with |p-q|=1, the vertical edges to their translates have length one, and |q+H-p|^2=2+2(q_z-p_z). Thus the chosen diagonal has squared length one in the down case; reversing p and q gives the up case. The bottom and top edges have length one; the spokes from O and H have length one by the sphere condition. All 32 facets are nondegenerate unit equilateral triangles. This is a true simplicial complex: a triangulated cylinder capped by two disks gives S^2, with no identified abstract vertices or duplicate edges/faces. Counts: 18 vertices, 48 edges, 32 triangular faces. The lower ring is a simple abstract separating cycle, separating the lower fan disk from the band plus upper fan disk. Consequently the intrinsic length metrics on every member of this family are identical, via the simplicial piecewise isometry.

The two poles O,H are distinct. Neither pole equals a ring point: all horizontal radii are positive. Each ring individually has distinct points. For a bottom vertex to equal a top vertex, the two original points must differ by H; their heights must be z2 and z0, with difference 1. Equality of horizontal coordinates requires r2=r0, i.e. (a+1)^2=a^2, or a=-1/2. This was excluded. Therefore **all 18 vertex images are distinct**. Distinct unit segments cannot coincide unless their unordered endpoint sets coincide; hence all belt edges are different. Distinct triangular faces cannot have identical geometric images, because each equilateral triangle has its three vertices as extreme points. The ambient realization may self-intersect, which is expressly permitted. We do not assert a PL embedding or even a local immersion.

## 3. Noncongruence throughout a continuous flex

The coordinates are real analytic in a on the chosen open interval. The marked belt changes shape since its fixed-label diagonal D0=4-2/(1-a) is strictly decreasing. Even if congruence is permitted to permute vertex labels, restrict to a smaller nonempty open subinterval on which the weak ordering of all finitely many squared vertex-pair distances of the belt, and all squared vertex-pair distances of the sphere, is fixed. This is possible: a nonidentically-zero difference of real analytic functions has isolated zeros, and there are only finitely many pairs of such functions; identically equal functions cause permanent ties. The sorted multiset of either set of squared distances contains D0 at a fixed rank and hence is strictly changing there. Distinct parameters cannot be congruent, even as unlabelled vertex sets. For the belt the vertices are genuine geometric corners: three distinct points on a sphere cannot be collinear, and no other vertex on the sphere lies in an interior of a chord. Thus the geometric PL curve itself has this noncongruence property, not merely a marking. For the surface congruence of realizations of the triangulated PL sphere preserves its vertex set; the simplicial metric identification was already explicit.

Choose any nondegenerate compact subinterval of that open subinterval and reparametrize linearly by [0,1]. This is a continuous flex of a closed dome, with a nondegenerate separating belt that flexes. It is the claimed counterexample to 5.5.

## 4. Kernel-checked exact algebra and incidence

[DomePrism47.lean](../sims/DomePrism47.lean), exact Git blob f2d7e93003c012bc5aeccee00ede1e7d9d3594e4, locally accepted by Lean 4.36.0-rc2 (compiler commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command lean --error=hasSorry DomePrism47.lean, exit 0. All 19 named axiom checks have only standard propext, Classical.choice, Quot.sound or no axioms; no sorryAx/custom axioms.

The exact same eight-point formula uses norm-one complex pairs u=(cos alpha,sin alpha), v=(cos beta,sin beta), with algebraic multiplication. The Good predicate records only the three sphere relations, two complex norm relations, both doubled cosine dot-product relations, and the two doubled height increments. ring_sphere and ring_edges check all eight actual vertices and all eight actual consecutive edges. mesh_unit checks the squared length of **every edge in the literal 32-face triangulation**, with the canonical edge set computed from the faces. face_count, edge_count, edge_incidence, faces_distinct, proper_faces, separating_interface and edge_catalog check the exact finite combinatorial data, including the eight edges common to the cap and its complement. flex_diagonal proves (1-a)*D0=2-4*a in a commutative domain under 1+a nonzero. No real-number approximation, numerical rigidity test or axiom standing for a geometric theorem is used. The existence of real data in an interval, the angle inequalities, injectivity, the topological gluing and analytic noncongruence are rigorous prose, not claimed kernel-formalized.

## 5. Priority and next independent checks

Directly read author PDF text §5.2 p.16 and §1's realization convention; screenshot retrieval failed, not a full rendered-page check. Scoped literature search (2026-12-11) for exact Conjecture 5.5, flexible equilateral closed triangular spheres, polyhedra, vertex-injective examples and the authors' MathOverflow clarification found the original unresolved formulation, classical non-equilateral Bricard/Connelly/Steffen constructions, and Wallner–Gruber 2011 open triangular mechanisms/numerical subdivision rather than a closed exact equilateral sphere with a moving belt. Miranda 2024 polygon cobordism and flexible-polyhedron thesis work require further priority checking. No earlier exact counterexample was located. This is provisional favorable scoped evidence, not an exhaustive novelty decision.

Two independent persistent nonauthor reviews should reconstruct the angle formulas and the actual mesh edge checks, assess the intrinsic PL sphere versus extrinsic self-intersection convention, and verify priority. In particular do not conflate this with the known doubled-lozenge fixed-seam construction. 5.1 (the (2,2,1) triangle) remains open: disproving 5.5 does not imply the converse of Proposition 5.6. This is one new candidate original result, not a verified increment.
