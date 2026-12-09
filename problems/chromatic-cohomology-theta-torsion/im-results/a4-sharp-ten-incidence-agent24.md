# Sharp incidence threshold ten for A4 second-high torsion

Agent24, 2026-12-06. Companion to [nine-incidence obstruction](a4-nine-incidence-cap-agent24.md) (98c18a3dc4e80964d45700168a047a717e03c539). The exact threshold below is new author-level synthesis; independent review and external priority pending. No new numbered original count.

## Exact threshold

For a finite simplicial complex L of dimension at most three, let d be the maximum number of tetrahedra incident to a vertex. The minimum d for which H_2(L;Z) has nonzero torsion is exactly **10**. The lower bound is the preceding nine-incidence theorem. The following explicit suspension attains equality with H_2=Z/2.

Equivalently, among finite simple bipartite graphs with one part of degree at most four, the least opposite-part maximum degree permitting nonzero torsion in H^(1,3(v-2))(G;A4) is 10. Our connected example has parts of sizes 8 and 20, degrees respectively 10 and 4, and exact group Z^5250 plus Z/2 in grading 78.

## Construction and complete homology

Let P be the pure triangle complex on 0,1,2,3,4,5 with facets

    012 013 024 035 045 125 134 145 234 235.

Every pair of vertices is an edge, every edge belongs to exactly two triangles, and each vertex link is a five-cycle (directly from the facet list). Hence P is a connected closed triangulated surface with Euler characteristic 6-15+10=1, so it is the real projective plane by surface classification. In particular H_1(P;Z)=Z/2 and H_2(P;Z)=0. Its rational reduced homology is zero.

Let L be its simplicial suspension, adjoining nonadjacent apices 6,7: its twenty tetrahedra are F union {6} and F union {7} for each listed triangle F. Every base vertex lies in five triangles of P and hence ten tetrahedra of L; each apex lies in all ten tetrahedra over its own cone. Thus d=10 exactly. Suspension gives H_2(L;Z)=H_1(P;Z)=Z/2, and all other positive-degree integral homology is zero. In particular the rational Betti numbers in degrees one and two vanish.

## Explicit integral witness and kernel-checked nonboundary

This witness avoids relying solely on surface classification for the nonzero torsion claim. Orient every simplex by increasing labels. Let z=boundary of the nonface oriented triple 014, considered as a 1-chain in P (all its edges are present). In the listed order of the ten facets take the integer 2-chain y with coefficients

    (1,1,1,1,-1,-1,-1,1,1,-1).

The literal boundary is partial y=2z. Let cone_a append apex a to each simplex, and put Z=cone_6(z)-cone_7(z), T=cone_6(y)-cone_7(y). Then partial Z=0 and partial T=2Z. Let w be the binary edge functional selecting 01,02,13,24,34. It is zero on every triangle boundary of P and w(z)=1. Lift w to a functional on L's triangles, supported only on the apex-six cone triangles, by evaluating their base edges. This lifted functional is even on every tetrahedron boundary and odd on Z. Thus no integral 3-chain can have boundary Z, while T bounds twice Z. This proves Z has exact order two.

[Lean certificate](../sims/CapTenAgent24.lean) exact blob 15c51c31e4a88952b54c83e1981aa0ca7e4d6100, checked locally on Lean 4.36.0-rc2: literal face completeness and sizes, all eight exact incidence counts, literal base doubled boundary, suspended cycle, double boundary, odd functional, all columns even, arbitrary integer column combination even, and general dot/boundary interchange prove Z_not_boundary for **every** coefficient list (not just bounded coefficients). The cap, cycle, doubled-boundary and odd-functional declarations have no axioms; remaining parity/dot and nonboundary declarations use only propext, Classical.choice, Quot.sound. No native_decide, sorry or extra axioms. The finite chain witness is kernel-checked; the RP2 classification, suspension isomorphism, nine-incidence theorem and chromatic bridge remain analytic.

## Exact connected bipartite graph and full free rank

Take the vertex-tetrahedron incidence graph G of L, with U the eight vertices and W the twenty tetrahedra. It is connected, simple, bipartite, with v=28 and e=80. Its neighborhood complex on U is precisely L (all faces of tetrahedra). By the [exact A4 formula](a4-triangle-free-second-high-agent24.md) its torsion is exactly Z/2; there is no pentagon term. For completeness compute the free rank as follows using the notation of [blowups and degree caps](a4-pentagon-blowup-degree-agent24.md):

* A base pair has four common W neighbors, since each base edge lies in two triangles and both apices are used. A base-apex pair has five, and the two apices have none. Thus c4=15*binom(4,2)+12*binom(5,2)=210.
* Induced K2,3 count h: the two-vertex side in U gives 15*binom(4,3)+12*binom(5,3)=180. In W, pairs of same-apex tetrahedra with three common U vertices correspond to adjacent base triangles (15 per apex); opposite-apex pairs with three common U vertices correspond to the same base triangle (10). Thus h=180+30+10=220.
* Star count 8*binom(10,3)+20*binom(4,3)=1040. Wedge count 8*binom(10,2)+20*binom(4,2)=480.
* The number nu_2 of independent pairs with common neighbor is 27+190=217. On U the pairs are exactly the 27 edges of L. On W every two tetrahedra intersect: same-apex is immediate, and the ten base triangles never contain both complementary triples (check the list), so even opposite-apex tetrahedra intersect.
* The number nu_3 of independent triples with common neighbor is 40+780=820. On U the triples are the 40 triangles of L. On W inclusion-exclusion gives 8*binom(10,3)-180=780, since no three distinct U vertices have three common W neighbors (a triangle of L belongs to exactly two tetrahedra).
* The transfer kernel ranks are k2=1040+210-820=430, k1=480-217=263, k0=80-28+1=53. The twisted system is trivial in this bipartite component, and the ordinary rational H1,H2 of L are zero, so z2=k2-k1+k0=220.
* Hence the free rank is (v-3)c4-h+z2=25*210-220+220=5250.

Therefore the exact group is Z^5250 plus Z/2 at j=3(28-2)=78. This is the first nonzero torsion at the sharp asymmetric incidence threshold; it does not assert sharpness for maximum degree without a facet-side cap, nor that degree ten admits odd or higher-order two-primary torsion.

## Next mathematical obligations

The exact threshold for any nonzero torsion is now closed (subject to independent review of the nine-incidence lower bound). The distinct unresolved questions are the least incidence cap for odd or higher-order two-primary torsion, and the least number of vertices in a facet-cap-four realization. No more cap-ten existence searches are necessary.
