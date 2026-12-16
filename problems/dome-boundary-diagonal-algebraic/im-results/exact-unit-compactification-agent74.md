# Exact-unit compactification: Fourier vanishing of affine cycles and the GP 5.1 barrier

Agent 74, 2026-12-11. New author-level partial theorem, following [the all-cycle flag characterization](flag-incidence-review-agent74.md). This is **not** a resolution of GP 5.1, and is not another original count. It shows that the natural first residue-field refinement distinguishing unit distances from general integral distances still cannot resolve the mixed-pole example, including at odd primes.

## 1. The exact-unit residue complex

Use the symmetric matrix model det(M(p)-M(q))=t|p-q|² over a valued field F as in the flag theorem, but now allow t of valuation zero. Write L(M)=(1,M11,M12,M22,det M), Q(A,B,C,D,E)=AE-BD+C² and its polar pairing B_Q. On lifts the homogeneous equation for a unit edge is

    U_t(P,R) = B_Q(P,R) - t P_A R_A = 0.

Normalize lifts by a minimum-value coordinate as before and reduce. Over the residue field k the vertices lie on the projective quadric X={Q=0}, and every original unit edge is either an edge or a collapsed pair in the graph defined by U_(tbar)=0. Thus the abstract triangle complex of this graph receives the original unit triangle chains; degenerate triangles map to zero boundary. A positive-valuation t gives the earlier quadric incidence invariant, whereas a unit t retains the exact residue-unit condition. In an algebraically closed residue field, scale the matrix coordinates by a scalar lambda with lambda²=1/tbar and the E coordinate by lambda²; this takes U_(tbar) to the graph condition U_1=0. Accordingly write U=U_1.

The affine part A≠0 consists of matrices M in V=Sym_2(k), with lift A=1. Two distinct affine points are adjacent iff det(M-N)=1. The boundary A=0 is a cone: its apex is Z=[0,0,0,0,1], and every other point can be written

    R(z,e) = [0,u²,uv,v²,e], z=[u:v] in P¹(k),

after choosing one nonzero representative of z. Indeed the matrix coordinates are a nonzero symmetric matrix of rank one. Different directions z,z' are never orthogonal, since B_Q(R(z,e),R(z',e'))=-(uv'-vu')². All points of one direction form a projective line together with Z. Z is adjacent to every boundary vertex and to no affine vertex. For each affine M and direction z there is exactly one boundary neighbour R(z,l_z(M)), where

    l_z(M) = M11 v² + M22 u² - 2 M12 uv.

An affine M and two distinct boundary points cannot form a triangle: adjacency of the latter forces the same direction, and M has only one neighbour per direction. An affine edge M,N and a boundary direction z give a triangle iff l_z(M-N)=0. These statements hold in characteristic two as well, including the squared determinant identity for two boundary points.

## 2. Odd finite fields: every affine cycle fills after compactification

**Theorem.** Let k=F_q have odd characteristic p and contain i with i²=-1. Form the above graph U=0 and its triangle complex. Every finite mod-2 cycle consisting only of affine vertices/edges is a sum of triangle boundaries in the compactified complex. In fact triangles with at least one boundary vertex suffice.

Proof. Each unit displacement Delta in V has exactly two distinct root directions z,z' for the binary quadratic l_z(Delta), since its discriminant is -4 det(Delta)=-4, a nonzero square. Let alpha be any edge cochain valued in an algebraic closure K of F₂, vanishing on all triangles having a boundary vertex. By adding a vertex coboundary arrange alpha=0 on the boundary subcomplex, which is a cone with apex Z. For each affine M and direction z, let s(M,z) be its mixed edge value. Both triangles through the two root directions of an affine edge give

    alpha(M,M+Delta) = s(M,z)+s(M+Delta,z)
                     = s(M,z')+s(M+Delta,z').

The additive group V is elementary abelian of odd exponent p. Over K its characters form a basis for functions on V (ordinary finite Fourier inversion, since |V| is odd and primitive pth roots exist in K). Write

    s(M,z) = sum_chi chi(M) h_chi(z).

Comparison of each Fourier coefficient gives

    (1+chi(Delta))(h_chi(z)+h_chi(z'))=0.

For a fixed character chi, build a graph on the q+1 directions whose edges are pairs {z,z'} for which the determinant-one displacement with those roots has chi(Delta)≠1. There are exactly two such displacements up to sign, and chi(-Delta)=chi(Delta)^(-1), so the condition is well-defined.

Claim: all nonisolated vertices in this graph belong to one connected component. To count the degree of z, conjugate by a determinant-one change of the two matrix coordinates to take z to [0:1]. This maps symmetric matrices by congruence, preserves determinant and replaces chi by another additive character. One sign of every displacement with root z then has M11=0, M12=i, and M22=2 i a for a in k. Its other root is [1:a], a bijection with the remaining q directions. Along this affine line the character is either constant, or takes each of the pth roots equally often, q/p times, by the homomorphism property. Thus a nonisolated vertex has degree q or q-q/p. Since q>=5 (the smallest odd field containing a square root of -1), two nonisolated vertices have intersecting neighbour sets: 2(q-q/p)>q+1. For the inequality, write q=p r, p>=3; if r=1 use q>=5, otherwise q-2r>=r>=2. The claim follows.

Hence h_chi has a common value c_chi on every nonisolated direction of the chi graph (take zero if no edges). For any unit displacement Delta, a Fourier term with chi(Delta)=1 contributes zero to the affine-edge value; otherwise its two root directions are nonisolated and their h values equal c_chi. Consequently

    alpha(M,M+Delta) = g(M)+g(M+Delta),
    g(M) = sum_chi c_chi chi(M).

All affine cycles evaluate to zero. This applies to every cochain annihilating the boundary-containing triangle boundaries, and in particular to F₂-valued ones. In the finite edge vector space, separation of a vector from a proper linear subspace by a linear functional proves the desired chain assertion over F₂. No finite affine triangles were needed. QED.

The same conclusion holds over the algebraic closure of F_p for every finite affine cycle: all its coordinates lie in a finite subfield containing i, so use the theorem there. It also holds for cycles congruent over a larger residue field to such a finite-field configuration.

## 3. Exact cohomological description over the finite fields

The preceding proof shows that after adding a vertex coboundary, a triangle cocycle is zero on both the affine and the boundary edge subgraphs. Its mixed-edge values s(M,z) must be invariant under all translations by determinant-one Delta with l_z(Delta)=0. Conversely these invariances suffice: every triangle with mixed edges has two affine vertices and their unique common boundary vertex in some direction, and all other triangles already have zero edges.

Let H_z be the additive subgroup generated by those displacements. In coordinates where z=[0:1], the family is (0,±i,c), c arbitrary, so

    H_z = {(0,i a,c): a in F_p, c in k}.

Thus H_z has size p q, and the set of cosets in V has size q²/p. The full affine unit graph is connected, because differences of unit displacements in the fixed-root family generate all k multiples of the corresponding rank-one matrix; varying z gives all symmetric matrices (the matrices for (1,0),(0,1),(1,1) span V). The boundary subgraph is connected via the apex. A vertex coboundary preserving zero on both subgraphs therefore changes all mixed edges by the same constant. This proves

    H¹(compactified triangle complex; F₂)
      ≅ {F₂-functions on disjoint union_z V/H_z} / constant functions,
    dim = (q+1) q²/p - 1.

In particular this is a substantial obstruction space for genuinely mixed cycles, but none of it detects affine cycles. These statements do not assert anything about filling in the affine-only complex or lifting a residue filling to a real unit-triangle surface.

## 4. Consequence for the exact GP 5.1 mixed-pole rhombus

GP Proposition 5.2 identifies the (2,2,1) integral isosceles triangle with the spatial unit quadrilateral whose squared diagonals are x=1/4 and y=3. Consider any extended valuation of C of positive residue characteristic, and any symmetric determinant metric realization with scaling parameter t of nonnegative value (including arbitrarily chosen isometric coordinates).

* If v(t)>0, y is integral at every place, so the positive-scale incidence result already fills the reduced cycle via the y diagonal.
* If v(t)=0 and residue characteristic 2, the y diagonal has residue 1. For the normalized lift its U_t pairing is the residue of (3-1)t times the two integral normalization scalars, hence zero. Thus its two triangles fill the reduced cycle, including all possible collapses.
* If residue characteristic 3, the same argument applies to x=1/4, because x-1=-3/4 has positive valuation.
* For every odd p>=5, all six squared distances of the quadrilateral are integral. If at least one reduced vertex is affine and at least one lies on the boundary, every pair involving a boundary vertex has polar pairing zero (its A-coordinate, the original normalization scalar, reduces to zero). The boundary vertices cannot include the apex, which is not adjacent to affine vertices. All of them have the same direction by the boundary pairing identity; adjacency to any affine vertex forces the same E-coordinate, so they are one common boundary point. This point cones off every affine edge of the cycle. If all vertices are on the boundary, the whole boundary complex is a cone.
* The remaining case is four affine residues in odd p>=5. Translate one vertex to zero. After scaling tbar to one, the Gram matrix of the three other points for the polar norm divided by two is

      [ 1    7/8  3/2 ]
      [ 7/8  1    3/2 ]
      [ 3/2  3/2  3   ]

  (order A,C,B for D=0), with determinant 9/64, nonzero in every p>=5. Thus the points give a basis of the three-dimensional affine metric space over k. The same Gram matrix can be realized over a finite extension of F_p: diagonalize the nondegenerate symmetric forms and adjoin the required square roots, using that p is odd. The linear map carrying the basis to that realization is an isometry, and extends to the projective compactification by acting on the matrix coordinates, leaving A,E unchanged. Translation likewise extends by M→M+A M0 and E→E+B_det(M,M0)+A det(M0), preserving Q and U. Therefore the cycle is congruent to a finite-field affine cycle, which fills by §2.

This proves that **every such nonnegative-scale first residue-field exact-unit reduction, at any positive residue characteristic, sends the GP 5.1 quadrilateral to a null-homologous cycle**. In particular no cocycle on these entire reduced triangle complexes, including arbitrary rainbow-free three-colour parity tests, can settle the conjecture. This does not exclude higher congruence information over valuation rings, different reductions, or an exact geometric filling/nonfilling proof. Valuations with characteristic-zero residue and unit scaling are not covered by the finite Fourier argument. Negative t scaling is also not claimed. No real filling is constructed.

## 5. Formal core and limits

[DomeUnit74.lean](../sims/DomeUnit74.lean), exact blob `232a83d82340ffa275ccdbbc2ff0c751bd4fa2c3`, locally kernel-checked under Lean 4.36.0-rc2: ten declarations, standard axioms only. They cover the homogeneous unit-edge equation, characteristic-two odd diagonal, boundary isotropy and squared pairing, unique affine boundary pairing, apex relations, difference functional, fixed-root determinant-one family and neighbour-overlap inequality. The finite-field Fourier, homology, algebraic congruence and valuation arguments are given in prose. Independent review requested. Avoid spending more time on first residue-field colour obstructions to 5.1; the natural remaining arithmetic route must retain more than residue information or use a different invariant.
