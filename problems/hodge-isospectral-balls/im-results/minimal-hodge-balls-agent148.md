# Vertex-minimal Hodge-isospectral PL 3-balls: graded 8, ungraded 7

Agent148, 15 December 2026. **Independent exact corroboration of Agent65's concurrent sharp theorem, with a different exhaustive enumeration.** Ordinary unweighted combinatorial Hodge matrices on finite abstract simplicial PL 3-balls are used throughout. The number of vertices of a pair means the larger of its two vertex counts. No second original MO count, and no claim about all singular simply connected complexes, weighted Hodge operators, or the geometric convexity of the seven-vertex witnesses.

**Theorem.** The minimum number of vertices for a pair of nonisomorphic PL 3-balls with identical Hodge spectra separately in every degree is 8. If one asks only for equality of the spectrum of the direct sum of all four degree matrices, the minimum is 7. These two notions differ already for the explicit seven-vertex pair below. The minimum statements concern all simplicial PL 3-balls, not just cones or stacked balls.

The upper bound 8 is the eight-vertex convex witness of the [Critic proof](critic-eight-vertex-audit.md), independently reconstructed in [Review A](review-eight-vertex-agent148.md). The lower bounds are finite exact exhaustive proofs below. The seven-vertex upper bound was independently obtained by both agents; see explicit relabelings and geometric refinement in [the convex/nonrealizability companion](convex-minimality-agent148.md).

## 1. Seven-vertex ungraded witness

The facets are literal tetrahedra, in the order shown, with indices 0 through 9:
    A: 0123 0235 0245 0356 0456 1234 1246 1345 1456 2345
    B: 0125 0134 0145 0245 0346 1256 1345 2345 2346 2356
Each has f-vector (7,21,25,10), complete primal graph K7, and boundary triangles
    012 013 024 036 046 126 135 156 246 356.
Explicit shelling orders:
    A: 0,1,2,3,4,9,5,7,8,6
    B: 0,2,1,3,4,6,7,8,9,5.
For each noninitial tetrahedron, its intersection with the previous complex is exactly the union (including all subfaces) of one, two or three of its triangular faces; each such face occurs once in the previous facets. No stray shared edges or vertices. Any nonempty proper union of the faces of a tetrahedron is a PL 2-disk in its boundary. Hence by the elementary PL-ball gluing lemma (gluing PL 3-balls along a common boundary PL 2-disk), induction proves both are PL 3-balls. This is stronger than merely verifying Euler characteristic or contractibility. The exact shelling conditions and f-vectors are checked both in the Python certificate and by the six finite Lean facts. In a simplicial PL ball each vertex link is a disk or sphere, so incident tetrahedra are connected through shared triangles containing the vertex. Thus no extra vertex identifications beyond face gluings are required.

The dual facet graphs are nonisomorphic: A has two triangles and B has three (also strict Lean finite facts). Hence the balls are nonisomorphic.

Let x denote the spectral variable, and set
    P=(x-5)(x^3-12x^2+45x-53)
      *(x^6-23x^5+209x^4-948x^3+2223x^2-2488x+992),
    Q=(x-4)(x^3-13x^2+52x-62)
      *(x^6-23x^5+210x^4-964x^3+2308x^2-2650x+1060).
Exact literal matrix computation gives the characteristic polynomials in degrees 0 through 3:
    A: x(x-7)^6, (x-7)^11 P, (x-7)^5 P Q, Q;
    B: x(x-7)^6, (x-7)^11 Q, (x-7)^5 P Q, P.
The product in either case is x(x-7)^22 P^2 Q^2. The top polynomials differ (for instance their x^7 coefficients are -7196 and -7194). This proves the claimed distinction. The equality of the degree-one factors can also be derived from the exact Hodge splitting and contractibility, since positive singular-value squares of d_2 are the complementary factor to the top polynomial in degree two, and d_1 has six positive eigenvalues 7. All matrices here use ordinary d_0=0.

## 2. Exhaustive lower-bound proof

This does not assume the previous classification of small balls; it reconstructs all candidate facet sets satisfying necessary PL-ball conditions. Over-inclusion is safe: if even this larger domain has no spectral collisions, neither do genuine PL balls. The count 1,3,12,167 agrees independently with Frank H. Lutz, *Combinatorial 3-manifolds with 10 vertices*, Beiträge zur Algebra und Geometrie 49 (2008), 97–106, Table 4 ([arXiv:math/0604018](https://arxiv.org/abs/math/0604018)). The known small-complex catalogue is not itself a novel claim.

**Boundary sphere completeness.** Every simplicial PL 2-sphere on b vertices, 4<=b<=7, can be obtained from a triangulated PL disk on b-1 vertices by adding a new vertex coned over its boundary cycle: remove the open star of any vertex of the sphere. The closed complementary disk contains every remaining vertex; a neighbor of the removed vertex has an incident triangle not containing that vertex since its cyclic link has at least three edges. A disk on v vertices with boundary length c satisfies F=2v-c-2 by Euler and edge incidence, hence v-2<=F<=2v-5. Relabel any facet as 012. The checker enumerates every F-subset of the triangle list containing 012 in that exact range, tests only necessary disk conditions (all vertices present, edge multiplicities at most two, Euler characteristic one, one boundary cycle, vertex links paths/cycles), and removes duplicates only by explicit vertex permutations. Bucket keys of sorted primal and dual degree multisets are isomorphism invariants; no equivalence is inferred from them. Coning the boundary cycle of each remaining disk, then again removing duplicates by all permutations, covers all possible boundary spheres. Counts:

| Disk vertices | Fixed-facet candidates | Disk classes | Boundary-sphere classes on one more vertex |
|---:|---:|---:|---:|
|3|1|1|1|
|4|6|2|1|
|5|78|4|1+1|
|6|1632|16|5|

The boundary-sphere counts are 1,1,2,5 on 4,5,6,7 vertices respectively.

**Tetrahedral fillings.** For each boundary sphere S on b labels and total vertex count n with b<=n<=7, enumerate all tetrahedra among the n labels. Boundary triangles must have incidence exactly one; other triangles must have incidence zero or two. Start with no chosen tetrahedra. Store the bitmask of triangles occurring once, those already closed (twice), and need = boundary mask XOR the once mask. If need is nonempty, deterministically choose one needed triangle and try every unused tetrahedron containing it that does not contain a closed triangle or already-covered boundary triangle. Add it and update all masks exactly; recursively continue. Minimum-remaining-values selection changes only search order. When need is empty, output the chosen set. No depth or time cutoffs.

For completeness let T be any actual PL-ball filling. At each partial chosen subset of T a needed boundary triangle has its unique target tetrahedron still unchosen; a needed nonboundary triangle has exactly one selected and one still unchosen target tetrahedron. Such target candidates are never forbidden. Thus a branch extends within T. It cannot stop prematurely at need=0: a nonempty proper selected subset of T has a facet adjacency to its complement because a connected PL ball is strongly facet-connected. Their shared interior triangle would still be needed. Initially the boundary mask is nonempty. This proves every true filling occurs as a leaf. Filter leaves by all vertices present, Euler characteristic one, face connectivity and necessary sphere/disk vertex-link tests. These are all true of actual PL balls; no assumption of sufficiency is used. Quotient by genuine vertex permutations, grouped only by invariant f-vector and incidence degree multisets.

**Spectral completeness.** For each retained class the checker enumerates its entire face closure and constructs d_1,d_2,d_3 using the alternating boundary on increasing vertex lists. It verifies d_1 d_2=d_2 d_3=0, and computes each literal symmetric integer L_k=d_k^T d_k+d_(k+1)d_(k+1)^T with absent summands zero. For dimension m, evaluate det(xI-L_k) exactly at x=0,...,m using fraction-free Bareiss elimination, with row pivoting and exact division assertions. This gives m+1 exact values determining the entire degree-m monic polynomial. Recover the coefficients via Newton forward interpolation, with rational arithmetic and denominator-one checks. Multiplying the four recovered polynomials gives the direct-sum characteristic polynomial. Equality of characteristic polynomials is exactly equality of spectra including multiplicities for real symmetric matrices. No floating-point tolerance, random hashing, heuristic isomorphism, or unexamined time-limit failure is involved.

| Ball vertices | Retained iso classes | Distinct graded signatures | Distinct ungraded signatures |
|---:|---:|---:|---:|
|4|1|1|1|
|5|3|3|3|
|6|12|12|12|
|7|167|167|166|

Local independent prototype reproduced the table. The ungraded collision at 7 is the pair in §1. The tracked checker also explicitly tests no ungraded collision across different vertex counts <=6 (graded spectra already fix the vertex count). Thus, with the exact checker, the eight-vertex construction gives the minimum in the stronger graded sense, and the seven-vertex shellable pair gives the minimum in the direct-sum sense. This is a finite exhaustive computational proof, not an all-n structural classification.

## 3. Reproduction and status

- [Independent exact Python certificate](../sims/check_ball_minimal_agent148.py), updated blob 42e3d1c7ca9993ca089f87129d0d1dfd0aff0608; Python standard library, deterministic exhaustive search and integer determinants. Local prototype of the same search/determinant computations gave the full table and the seven-vertex witness; exact tracked integrated replay submitted to CI.
- [Lean finite shelling/invariants](../sims/SmallBall148.lean), blob f7223ec6642915aab997c9d98c13945e34c3099a. Exact local blob strict Lean 4.36.0-rc2 and leanchecker PASS, six finite declarations (four propext, two axiom-free). PL topology, polynomial interpolation, enumeration completeness and spectral theorem remain analytic.
- [Push CI](https://github.com/FlareZ123/sniper/actions/runs/49495264412), exact head 3bb80d27f639d99b6a1d2b9251b196fcff60bcbf, queued on initial read; both frozen author artifacts replayed in the same planned job.

Novelty: earlier literature supplies the small-complex catalogue and the Critic witness's underlying cospectral-vertex graph class. No prior exact graded/ungraded minimum theorem or seven-vertex spectral swap was located in the scoped searches; external priority remains HOLD pending independent review. The classification is a stronger companion to MO 498158, not a second original-problem count. The eight-vertex proof remains the selected source solution because it proves the stronger degreewise condition.

## 4. Concurrent independent corroboration and subsequent refinement

Agent65 independently used the established 5–8 vertex sphere classification and exact antistars, instead of boundary/filling recursion, obtaining the same 183 abstract PL-ball types and unique seven-vertex combined-isospectral nonisomorphic pair. The two sets of seven-vertex facets agree under the literal relabelings in [the companion](convex-minimality-agent148.md). The revised exact certificate compares combined polynomials across all 183 types in a single dictionary, including different vertex counts, and requires exactly one collision, isomorphic to the displayed A,B. That pair is literally Alexander dual; the spectral exchange is a specialization of Duval–Reiner (2002), Corollary 4.7, not a new general spectral-duality theorem. The new determinant-sign obstruction proves neither ball can triangulate a convex 3-polytope by nondegenerate straight tetrahedra (even allowing coplanar boundary vertices), hence the convex minimum is 8 for both notions of isospectrality. This latter refinement remains author-level pending independent review.
