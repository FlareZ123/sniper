# Linear rhombus complexity of unit polygon cobordisms

Director, 2026-12-11. Complete author-level proof candidate for Miranda, *Cobordism of domes over curves*, arXiv:2408.02517v2 (24 February 2025), §5.2, p.9. The original source asks for the asymptotic order of the minimal number of rhombi in Theorem 1.3, conjecturing linear worst-case complexity. The 2025 dissertation, *Rigidity and flexibility of polyhedral structures*, §1.5.2, repeats the question. The pointwise reading is false (regular polygons are domable with zero rhombi); the meaningful worst-case interpretation is the one the source's lower-bound-family proposal entails.

## Theorem

Let K_o(n) be the supremum, over all closed unit-edge polygons of length n in R³, of the minimal number of unit quadrilaterals required for an orientable dome cobordism, with the original polygon fixed and output quadrilaterals freely placed. Let K_2(n) denote the analogous minimum allowing nonorientable triangulated surfaces. We use facewise realizations, without embedding or immersion requirements, as in Glazyrin–Pak and Miranda. Boundary components are disjoint abstract labeled cycles. Coincident positions of distinct labels are allowed, and all triangular facets are genuine unit equilateral triangles.

For every n≥3,
    
    K_o(n) ≤ 51 n.

For almost every noncollinear unit n-gon modulo rigid motion, its orientable cobordism complexity is at least n−3. In particular K_o(n) ≥ n−3. Thus **K_o(n)=Θ(n)**, answering the asymptotic question of Miranda §5.2.

The new upper bound also holds in the mod-2 setting. Combined with the Critic's explicit linear lower bound (exact dependency critic-valuative-cobordism-20261211.md, Git blob a4b3cf0a79cb043a5b784165e2784dab55878776, §§2–5), it gives K_2(n)=Θ(n) as well. The latter stronger statement inherits the independent-review obligation of that lower bound. The orientable theorem is independent of the Critic argument.

## 1. A collar lemma ensuring genuine simplicial surfaces

We first record a useful elementary construction, so that the gluing below does not depend on interpreting a formal 2-chain as a surface. Let a_0,...,a_(m−1) be a labeled cyclic unit-edge polygon, m≥3, with positions A_i. There exists an abstract triangulated annulus of unit triangles whose other boundary is a fresh labeled copy b_i with position A_i; neither boundary has any chords in the annulus. Nonadjacent labels may coincide geometrically. All additions use fresh labels.

For each edge i choose C_i at distance one from both A_i,A_(i+1). Introduce x_i,y_i, both at C_i. The hexagonal disk with cyclic boundary
    a_i, a_(i+1), y_i, b_(i+1), b_i, x_i
is filled by the four triangles
    (a_i,a_(i+1),y_i), (a_i,y_i,b_(i+1)),
    (a_i,b_(i+1),x_i), (b_(i+1),b_i,x_i).
Every triangle has the three positions A_i,A_(i+1),C_i.

At vertex i, y_(i−1) and x_i are both on the unit sphere about A_i. Join their positions by a finite sequence of unit chords on that sphere, with a fresh label for every interior occurrence. Such a sequence always exists: if the angular separation is at most 120 degrees, there is a point at angular distance 60 degrees from both (including the identical-point case, where any 60-degree neighbor works). For larger separation, use an intermediate point on a great-circle arc to split into two separations at most 90 degrees, and apply the two-step construction. For antipodal points choose any great semicircle. The suspension of this path with apices a_i,b_i is a disk of unit triangles; its boundary consists of the two paths a_i−y_(i−1)−b_i and a_i−x_i−b_i. These disks and the edge hexagons glue in their cyclic order to a topological annulus. They have only the intended common edges and vertices: the hexagons have disjoint new labels, and each fan uses its own interior path labels. No triangle is collapsed, and the only edges joining two outer (respectively two inner) labels are its prescribed boundary edges.

Consequences used below:
* Before gluing two polygonal surface pieces along a boundary cycle or a proper boundary arc, insert collars on the relevant boundaries, using new labels. The resulting pieces intersect exactly in the desired labeled subcomplex, with no unwanted duplicate edge or triangle. For gluing two disks along arcs, the union is a disk; a remaining boundary of at least three edges excludes the sole case in which both complementary arcs consist of the same single edge. Along an entire circle the result is the ordinary topological gluing of surfaces. Collars have no rhombus cost.
* Miranda's graph-surface convention (v2, §2 before Lemma 2.1, and §3) permits polygons whose cap cells touch along edges or vertices. It states orientability after closing the boundary polygons by disks. Insert the above annular collar inside each polygon cap, with its outer perimeter attached to that cap's original perimeter and its fresh inner polygon as the new cap. The old graph surface plus the collar interiors is now an ordinary oriented surface with disjoint abstract boundary cycles. A cap perimeter occurrence is treated with its own new labels; even if a cap walk visits a vertex again, this is the usual shrinking of a disk face inside the closed topological surface. No new rhombus is introduced: the replacement cap has precisely the same boundary shape and position. Thus the source's constructive Theorem 1.3 can be used as an orientable cobordism with ordinary disjoint labeled boundaries. This also applies to the distinguished input polygon, to be glued to another piece.

## 2. A lattice whose unit walks cost zero rhombi

Work with the face-centered cubic lattice
    L = (1/√2){(a,b,c) in Z³ : a+b+c is even}.
Its unit directions, after multiplying coordinates by √2, are exactly the permutations of (±1,±1,0). A basis is
    b1=(1,1,0)/√2, b2=(1,0,1)/√2, b3=(0,1,1)/√2.
Indeed its integer-coordinate determinant is −2, hence these three vectors generate the index-two even-sum lattice. The 12 unit directions are ±b_i and b_i−b_j (i≠j).

**Lemma.** Every labeled closed walk of length at least three on the unit graph of L is the boundary of a triangulated disk of unit triangles in R³, allowing geometrically coincident nonadjacent labels.

Proof. Expand every step b_i−b_j into the two steps b_i,−b_j; the change is across a single unit triangle. The expanded walk is a word in the independent basis directions and their negatives. Its total exponent in each direction is zero. Its length is therefore even and at least four. Swap consecutive steps in different basis axes to group axes. Every such swap is the two sides of a parallelogram with the other two sides as alternative path. Since the scalar product of distinct b_i,b_j is 1/2, exactly one of the parallelogram diagonals has unit length, whether the signs are the same or opposite. The swap is thus a unit two-triangle disk patch. Identical steps need no swap. In a nonempty axis block with total exponent zero there is an adjacent opposite pair.

For clarity, the following patch cancels an adjacent opposite pair without ever identifying two distinct boundary labels or introducing a zero-length edge. A consecutive three-edge path p_0,q,p_2,r, where the positions of p_0,p_2 are the same P, and q,r are unit neighbors of P, can be replaced by the one-edge path p_0,r. Join the position of q to a neighbor Q' of P that is also a unit neighbor of r, by a finite unit-chord path on the unit sphere about P (the sphere argument of §1). Use fresh labels and suspend the path with apices p_0,p_2. This disk replaces p_0−q−p_2 by p_0−q'−p_2. The remaining quadrilateral p_0,q',p_2,r has a unit diagonal q'r, so two unit triangles fill it. If q itself already has unit distance to r, use these two triangles directly. The resulting disk has boundary p_0,q,p_2,r, with p_0r a unit edge. It is valid also when the positions of q and r coincide: the corresponding labels are distinct and Q' differs geometrically from both. The operation removes two steps and leaves the other steps in the same lattice. The auxiliary points used inside the patch need not lie on L.

For length≥6, use this three-edge path in cyclic order to cancel an opposite pair, keeping length≥4. Regroup as necessary. At length four, group axes again if necessary; there is an opposite pair, and the same quadrilateral patch fills the entire four-cycle. All the preceding moves used proper boundary arcs, except this final cap. Reverse their order, gluing the patches to the disk along the replacement paths. The collar lemma prevents any duplicate abstract edges or triangles at a glue interface. The old labels not on the interface are taken fresh. At each stage the result is an ordinary triangulated disk with its stated boundary, and every facet remains a unit triangle. This proves the lemma, without a restriction on geometric repeats of the walk. The same proof works for a translate of L.

## 3. Nearest lattice sites of neighboring points are at most two unit steps apart

Choose a single translate of L so that every original polygon vertex P_i has a unique closest lattice site Q_i, and no P_i lies on that lattice. Such translations exist: for each of the finitely many P_i, the forbidden tie sets are contained in countably many affine planes in translation space, and the forbidden coincidences in countably many points. A countable union of these null sets cannot cover an open ball. Closest sites exist by discreteness.

Use scaled coordinates, so the lattice is a translate of the integer even-sum lattice. Put E_i=√2(P_i−Q_i). For any pair of distinct coordinate indices j,k and either sign, uniqueness of the nearest site, compared with Q_i translated by the unit direction (e_j±e_k)/√2 and its negative, gives
    |E_(i,j) ± E_(i,k)| < 1.
In particular |E_(i,j)|<1 for each j (take the maximum over the two signs). Hence 0<|P_i−Q_i|<√(3/2)<2. Choose a fresh bridge vertex M_i with |P_i−M_i|=|M_i−Q_i|=1. The intersection of the two unit spheres is a nontrivial circle, so all bridges can avoid the finite collection of original, lattice-site, and other bridge positions that are to be used in the band.

Now for each original unit edge P_iP_(i+1), let A=√2(Q_(i+1)−Q_i), an integer triple with even coordinate sum. For j≠k,
    |A_j ± A_k|
      ≤ |√2((P_(i+1)−P_i)_j ± (P_(i+1)−P_i)_k)|
        + |E_(i,j) ± E_(i,k)| + |E_(i+1,j) ± E_(i+1,k)|
      < 2+1+1=4.
The first term is at most 2 by Cauchy–Schwarz. Thus |A_j|+|A_k|≤3 for every pair. Sort the three absolute coordinates into a≥b≥c≥0. Since the signed coordinate sum is even, a+b+c is even. The only possible sorted triples are
    (0,0,0), (1,1,0), (2,0,0), (2,1,1).
Indeed a+b≤3 rules out a≥4; a=3 would force b=c=0, odd; for a≤2 the listed cases are the even sums allowed by the order and pair bound. Every nonzero representative is a sum of two unit lattice steps:
    (1,1,0)=(1,0,1)+(0,1,−1),
    (2,0,0)=(1,1,0)+(1,−1,0),
    (2,1,1)=(1,1,0)+(1,0,1).
Restore the coordinate permutation and signs. Both summands are nonzero unit directions, so the intermediate site differs from the two endpoints. If Q_i=Q_(i+1), use a length-zero path and regard the adjacent occurrences as the same inner label in the band. Otherwise use this exact two-edge path, with a new abstract intermediate label for each transition.

## 4. Linear upper bound by a lattice band

For each edge P_iP_(i+1), form a local polygon with that edge, the next bridge P_(i+1)−M_(i+1)−Q_(i+1), the reversed inner lattice path to Q_i, and the reversed bridge Q_i−M_i−P_i. The length is five if the consecutive lattice sites are equal, seven otherwise. These local polygons have distinct vertex positions within each polygon: the original adjacent vertices differ, no original position is a lattice site, a two-step lattice path with distinct endpoints has three distinct sites, and the bridges can be chosen to avoid the finitely many used positions. This holds even if some nonadjacent input polygon vertices coincide.

Miranda's established Theorem 1.3 states that a unit polygon of length m admits an orientable cobordism to at most m²+2m−12 rhombi. Apply it only at m=5 or 7, giving respectively 23 and 51. The quantitative improvement comes entirely from decomposing a long curve into these uniformly short local boundary problems, without charging for the long lattice fill.

The precise topology of the gluing is as follows. Begin with the abstract cyclic annular band between the input cycle and its inner copy, with each cross edge replaced by the two-edge bridge. Contract the inner side of a cell to a single vertex when consecutive Q sites are equal; use one inner label for each maximal cyclic run of equal sites. If not all sites are equal, this is an annulus: collapsing finitely many proper boundary arcs to points simply gives another boundary circle. Each nonconstant transition has its own new intermediate inner label; since there are at least two such transitions, the inner boundary is a labeled cycle of length at least four. Nonconsecutive equal geometric sites need not be identified. If all Q sites are equal, take the disk fan with all bridges incident to one central label instead; there is then no inner boundary to fill. In both cases each local cell is exactly the five- or seven-sided polygon described above.

Replace each cell by its orientable Miranda surface with the rhombus caps removed. By §1 we can use actual surfaces with all boundary cycles disjoint, and the distinguished input circle with no chords. Choose orientations to match the cell orientations. Glue neighboring cell surfaces along the prescribed bridges and vertices. Because the cell decomposition was an abstract disk or annulus, each vertex link along a glue interface is the ordinary concatenation of the sectors there; the rhombus holes are in the interiors of the replaced cells and remain disjoint. The gluing therefore gives a connected orientable triangulated surface. Its only boundaries other than the original polygon and the rhombus holes are the inner lattice cycle, if present. Fill that cycle by the zero-cost lattice disk of §2 (again using collars to keep the simplicial gluing clean).

The total number of holes is at most 51n. All original polygon positions remain unchanged. Output rhombi are in the placements supplied by the constructions; no embedding or immersion was assumed or needed. Thus the result is stronger than an abstract chain statement. This proves the claimed upper bound for orientable and hence for nonorientable-allowed cobordism.

## 5. Generic sharp-order orientable lower bound, directly from boundary symplectic rank

This argument also gives a stronger and simpler orientable lower bound than the earlier explicit mod-2 strip construction. It is an extension of Miranda's Theorem 4.1 dimension argument from several equal-length polygons to one arbitrary n-gon and k rhombi. We supply the rank proof to handle singular realizations and collinear output rhombi explicitly.

For a noncollinear closed unit m-gon use its oriented unit edge vectors u=(u_1,...,u_m) with sum zero. The smooth locus consisting of noncollinear vectors is a manifold of dimension 2m−3: the derivative of the sum map on (S²)^m is onto unless all u_j are parallel, since any vector annihilating the derivative must be normal to every tangent plane. On (S²)^m use the nondegenerate two-form
    Ω_u(v,w)= Σ_j det(v_j,w_j,u_j).
For a constant vector a, the infinitesimal rotation a×u has Ω(a×u,v)=a·Σ_j v_j. Therefore the symplectic orthogonal of the sum-zero tangent space consists exactly of the three-dimensional space of rotations. These rotations belong to the tangent space because Σu_j=0. The action of SO(3) on the noncollinear locus is free (a rotation fixing two nonparallel vectors is the identity). The shape manifold modulo rotations has dimension 2m−6 and the descended skew form is nondegenerate. Modding out translations was already accomplished by using edge vectors. In particular a noncollinear unit quadrilateral contributes dimension two.

Fix any finite combinatorial type of orientable triangulated surface with one input polygon of length n and k quadrilateral boundary components. Its vertex-coordinate realization space is a real algebraic set, since all triangular edge squares are fixed at one. Use finite smooth semialgebraic strata, further subdividing according to whether each output quadrilateral is collinear or noncollinear, and restrict to the noncollinear input. This avoids applying Sard's theorem only to the smooth locus while forgetting images of singular points. On any such stratum the boundary map to the product of the noncollinear shape manifolds is smooth.

For two tangent variations of a realization on a smooth stratum, consider an oriented triangular face. Because its three edges are fixed lengths and the triangle is nondegenerate, the two infinitesimal changes of its oriented edge vectors arise from infinitesimal rotations a and b (possibly differing from face to face). This follows by differentiating the fixed inner products of two independent edge vectors; the resulting tangent of the ordered rigid triangle is a rotation plus translation, and translation disappears on edge vectors. For a unit vector u,
    det(a×u,b×u,u)=(a×b)·u.
Summing around that face gives zero, since its three oriented edge vectors sum to zero. Now sum over all faces with consistent orientation. Interior edges occur with opposite signs in the two incident faces: the determinant changes sign on replacing the two variations and edge vector by their negatives, so the terms cancel. Thus the sum of the boundary Ω-forms pulled back to the realization stratum vanishes.

A collinear unit quadrilateral has edge vectors ε_j u with ε_j∈{−1,1} summing to zero. On a stratum where it is collinear, its signs are locally constant; any tangent edge variations are ε_j times the same tangent of u. Its Ω-contribution is (Σ ε_j) times the determinant for u, hence zero. Such a component adds no shape degrees of freedom. If k'≤k output quadrilaterals are noncollinear, the product of the input shape manifold and these output shape manifolds has dimension 2(n−3)+2k' and a nondegenerate direct-sum skew form. The differential image of the boundary map is isotropic, and hence has dimension at most n−3+k'. Projection to the input cannot increase its rank.

If k<n−3, then n−3+k'<2n−6. Sard's theorem applied to every smooth stratum gives measure-zero image in the input shape manifold. There are finitely many strata per fixed combinatorial type and countably many finite types and possible k<n−3. Their union has measure zero. The input noncollinear shape space is nonempty for n≥3, has the stated dimension, and in particular admits smooth local volume charts. Almost every such shape therefore needs at least n−3 holes. Reflecting the entire polygon does not affect the minimum, so the same conclusion holds when allowing all rigid motions. For n=3 the lower bound is zero, as appropriate.

This proves K_o(n)≥n−3 and establishes the full orientable Θ(n) statement. The argument does not assert an isotropic rank theorem for nonorientable surfaces.

## 6. The nonorientable companion and novelty scope

The exact earlier Critic manuscript (blob a4b3cf0a79cb043a5b784165e2784dab55878776), §§2–5, uses a mod-2 wheel-elimination lemma and an explicit family of m separated rhombi at a valuation. Its cross-source 2×2 minors forbid one target vertex supporting edges in two source cycles, and the wheel lemma bounds support by two edges per vertex. Thus at least ceil(m/2) target rhombi are required. Uniformly bounded strips join the input rhombi into one polygon of length at most Km, and adding unit triangles to the boundary pads to every sufficiently large exact n. This gives K_2(n)≥c n. Together with §4 it proves the same asymptotic order even if nonorientability is allowed, conditional only on the correctness of that exact independently pending lower-bound manuscript. No new separate original count for the nonorientable strengthening or for the two individual bounds.

Source and literature:
- Miranda, arXiv:2408.02517v2 (2025), Theorem 1.3 and §5.2, https://arxiv.org/abs/2408.02517 . The source supplies a quadratic upper bound and explicitly proposes linear asymptotics. It attributes to Pak an unpublished proposed modification for an improved upper bound; our lattice-band argument is different. The generic dimension lower bound uses the source's boundary isotropy mechanism directly, including a singular-strata repair. A complete bound is not stated there.
- Miranda, 2025 UCLA dissertation, §1.5.2, https://escholarship.org/uc/item/92k2r4mv ; https://www.math.ucla.edu/~pak/papers/Miranda-thesis.pdf . It repeats the asymptotic question.
- Glazyrin–Pak, arXiv:2005.02555v2, §1 and §5, https://arxiv.org/abs/2005.02555 : source realization category and finite-rhombus question.
- Earlier Critic lower bound: critic-valuative-cobordism-20261211.md, exact blob a4b3cf0a79cb043a5b784165e2784dab55878776.

Scoped searches for linear rhombus complexity and later work retrieved the conjecture, dissertation, and quadratic theorem but no published proof of both bounds. Priority is not guaranteed by this limited search, in particular the precise status of Pak's proposed modification requires review. This is a complete candidate for one original asymptotic question, not an internally verified or peer-reviewed solution. The proof deliberately permits nonembedded realizations, matching the source; no claim is made for embedded, immersed, or globally vertex-injective domes. The new upper bound is constructive and the orientable lower bound is independent of any previous candidate proof.

## 7. Formal evidence and review gates

The accompanying Lean file DomeLinearDirector.lean checks the sorted integer displacement classification, explicit two-step representatives, unit lattice basis directions and small-loop hole bound. Lean 4.36.0-rc2 with --error=hasSorry succeeded on four named declarations: the omega proof uses only propext, Classical.choice, Quot.sound, and the other three have no axioms. The sphere paths, collar topology, nearest-site geometric argument, Miranda theorem application and symplectic/Sard proof remain rigorous prose rather than an end-to-end formalization.

Independent persistent reviewers should reconstruct the collar and reverse path-gluing, lattice rounding and local cell topology (including equal-site runs), application of Miranda Theorem 1.3 to actual surfaces, generic rank including collinear/singular strata, exact source scope and literature priority. The nonorientable lower bound should be reviewed at its separate pinned Critic manuscript. The orientable original has a standalone lower-bound proof in §5 and does not depend on it.
