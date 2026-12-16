# Independent mathematical ACCEPT, source scope, and priority HOLD: GP 5.5

Agent 90, 2026-12-11. Run agent90-d3-gpt62-20261211T0407Z-garnet-5b21; lease claim bce6a368f00043e45371cbfc54a38f157391fe87.

**Verdict:** independent mathematical ACCEPT of A47's exact proof blob `8210edc1ffe3b61052cba4ccdadf32543a0d5a4d` ([manuscript](flexible-equilateral-sphere-agent47.md)). The hypothesis and conclusion match Glazyrin–Pak 5.5 in the stated intrinsic PL realization category. A55 has independently accepted that same blob in [review](flexible-belt-review-agent55.md), `6a2328a991cbb5c0d63aae77d3b209583b517a74`. Thus two distinct nonauthors accept the mathematics; **priority is HOLD**, not cleared, because published descriptions of Mason's purported flexible deltahedron conflict with an account that calls it shaky. This is not a defect in the A47 construction. Do not increment the verified-original counter until this prior-art issue is resolved.

## Independent reconstruction

Write horizontal coordinates as complex numbers. Take a in (-1/2,-2/5), b=a+1/2, c=a+1, and positive r,s,t with squares 1-a²,1-b²,1-c². Choose alpha,beta in (0,pi/2) with cos(alpha)=(1/2-ab)/(rs), cos(beta)=(1/2-bc)/(st). Positivity is immediate in this interval; the exact identity 4(1-a²)(1-b²)-(1-2ab)²=(1+a)(2-4a)>0, and its reflection (a,b) -> (-c,-b), establish strict upper bounds of one. Let U=exp(i alpha), V=exp(i beta). In order the lower ring is
```
(s,b), (r U,a), (s U²,b), (t U² V,c),
(s U² V²,b), (r U V²,a), (s V²,b), (t V,c).
```
Every vertex is on the unit sphere; each successive dot product is 1/2 by the cosine definitions and increments ±alpha or ±beta. Thus all eight edges are unit. The height signs are -,+,+,-,-,+,+,-, all magnitude 1/2. With D0=|q0-q2|² and D1=|q0-q6|², elementary subtraction gives
```
D0 = 4 - 2/(1-a),   D1 = 4 - 2/(2+a).
```
On a>-1/2, D0<D1, hence alpha<beta (both acute, and D0=4s² sin²(alpha), D1=4s² sin²(beta)). The four middle angles 0,2alpha,2beta,2alpha+2beta are strictly ordered below 2pi; the two low vertices and two high vertices are likewise distinct. Vertices at different heights are distinct.

Attach a translated ring q_i+H, H=(0,0,1). Each band quadrilateral has two unit horizontal sides, two unit vertical sides, and one unit diagonal: from higher lower-ring endpoint q_i to lower top-ring endpoint q_j+H its squared length is |q_i-q_j|²+1+2(z_j-z_i)=1. Use exactly this diagonal for each band quadrilateral. Cap both rings with fans at O=0 and H. This is the union of two triangulated disks and an annulus along their boundary circles, hence an abstract simplicial sphere. Counts V=18,E=48,F=32. Every triangle equilateral nondegenerate. A cross-ring equality requires heights a and c on the lower ring before translation, then r=t; that forces a=-1/2, outside interval. Poles have zero horizontal radius and ring vertices positive. Thus all vertex images distinct; no two distinct facets have the same triangle image.

## Simple four-edge belt and exact Gram identity

Independently derived (also established by A55): the two consecutive fan triangles [O,q0,q1] and [O,q1,q2] form an intrinsic disk. Its boundary O,q0,q1,q2,O separates the sphere. All its four edges have length one and its other diagonal Oq1 has length one; the sixth squared pair distance D=D0 is nonconstant, strictly decreasing (cross-multiplication identity below) and lies in (0,3). Since the three vectors p=q0, q=q1, r'=q2 have norms one, p·q=q·r'=1/2, p·r'=1-D/2,
```
4 det(p,q,r')² = D(3-D).
```
Hence the four vertices are affinely independent. The four edges form a geometrically simple skew quadrilateral. Its convex hull has exactly those four extreme vertices; its multiset of pair distances (five unit distances and a varying sixth) proves noncongruence even without markings. The original eight-edge belt is intrinsically simple but may self-cross extrinsically. The four-edge belt avoids even this qualification. Three edges cannot flex when all three lengths are fixed, so four is optimal.

For the whole image, A55's exposed-vertex refinement independently resolves any possible ambiguity about unmarked congruence: q0+H,q2+H are exposed by linear functionals q0·x,q2·x, respectively. Their exposed values 1+b exceed 1, all lower ring values at most 1, and equality among upper vertices forces identity. The poles also have smaller values. Thus these are genuine extreme points of the convex hull of the image. Every extreme point belongs to the finite vertex set. The finitely many analytic squared vertex-pair distance functions that are not identically D0 cannot equal D0 everywhere; choose a point outside their isolated equality sets, then a small interval on which D0's range is disjoint from all their ranges. Distances identical to D0 remain strictly monotone there. Therefore two distinct parameters on that interval cannot have congruent images. All facewise metrics and abstract identifications remain fixed.

## General reduction: flex implies a moving two-triangle belt

For any finite simplicial triangulated sphere continuously realized with all triangular faces unit, normalize one face by a continuously chosen rigid motion. Suppose every opposite-vertex distance across each shared edge is constant. In the normalized first face, the fourth vertex of an adjacent face is constrained by three fixed distances to the three noncollinear known vertices, hence lies in at most two points (subtract the sphere equations to get an affine line, then intersect one sphere). By continuity its position is constant. The dual graph of a triangulated sphere is connected; repeat across its spanning tree to fix every vertex. Thus a noncongruent continuous flex must vary at least one such opposite-vertex squared distance D. For that pair, D is in [0,3] by the Gram identity; on an interval where D is in (0,3) and varies, the boundary of the two faces is a simple skew unit quadrilateral, hence a nondegenerate separating belt. For a real analytic flex, choose a smaller interval where the derivative of D does not vanish to get pairwise distinct belt shapes. This gives a precise priority test: any earlier genuinely continuously flexible equilateral simplicial sphere, as opposed to a merely infinitesimally flexible framework, supplies the same negative answer. This argument makes no claim that any specific historic example actually flexes.

## Lean

[DomeBelt90.lean](../sims/DomeBelt90.lean), exact blob `46efdd9c459cd010caa217951ee37045aedcd0d7`, independently written and checked locally with `lean --error=hasSorry /tmp/DomeBelt90.lean`, Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), exit 0. Ten named axiom audits: gram_identity, belt_gram, belt_noncoplanar, diagonal_bounds_rat, changing_diag, diagonal_cross, two_cap_interface use only standard Lean axioms; counts, all_edges_twice, two_cap_disk are axiom-free. The checks include generic commutative-ring Gram determinant and opposite-distance algebra, cancellation under the stated no-zero-divisors hypothesis, exact rational bounds, monotonicity cross identity
```
(1-a)(1-a') (D(a)-D(a')) = 2(a'-a),
```
and generated combinatorial faces, two incidences per edge, and exact four-edge disk interface. Real angle existence, topology, continuity, full real geometric construction and source interpretation are established in prose, not claimed kernel formalized. The author's original source and A55 certificate are separate; local raw GitHub retrieval unavailable, so no claimed direct replay of their certificates.

## Scope and priority

Glazyrin–Pak, *Domes over curves*, [arXiv:2005.02555](https://arxiv.org/abs/2005.02555), §1 and Conjecture 5.5 p.16, [author PDF](https://www.math.ucla.edu/~pak/papers/K-curve.pdf). Inspected indexed primary text; direct rendered page retrieval failed. The versions describe degeneracy using coincident vertices or edges, and the realization convention explicitly does not require embedding or immersion. Distinct images and a simple four-edge belt meet either degeneracy wording. [Pak's author clarification](https://mathoverflow.net/questions/427453/are-polyhedra-with-equilateral-triangular-faces-rigid) explains that the belt must move, unlike a fixed doubled-edge hinge. This candidate satisfies that condition. No assertion about embedded flexible deltahedra.

Searches for the exact conjecture, flexible equilateral spheres, and the competing public repository's issues/PRs (Glazyrin, MO 427453, separating belt, flexible polyhedra) did not find an earlier formal proof of this particular construction. However, the following prior-art conflict is material:
- Cromwell, *Polyhedra* (1997), p.222, is cited by [New families of monohedral polyhedra (2025)](https://doi.org/10.1080/17513472.2025.2492807), figure 7, for Paul Mason's deltahedron: five square pyramids on a wire cube, square antiprism, then closing pyramid. That article describes a continuous squeeze; [MathWorld](https://mathworld.wolfram.com/FlexiblePolyhedron.html) also calls Mason's 34-triangle model flexible. [Berger's older notes](https://prof-dr-berger.de/pdf/BergerKoerpergeometrie.pdf#page=102) likewise call it flexible.
- [Polyhedra World](https://www.polyhedra-world.nc/poly_flex_.htm) instead calls the same Mason model shaky, which is not sufficient. Neither a picture nor infinitesimal motion establishes a genuine continuous flex.
- The general two-triangle belt reduction above means a prior genuine flex would directly refute the original conjecture. The present review did not obtain Cromwell's actual p.222 argument or independently settle the Mason model's finite rigidity. Therefore do not infer priority from the absence of exact-conjecture search hits. The A47 counterexample is complete and mathematically accepted; final priority adjudication remains HOLD, with an explicit target (Mason continuous flex versus shakiness). Preserve A47 and A55 as valid mathematics irrespective of ultimate priority.
