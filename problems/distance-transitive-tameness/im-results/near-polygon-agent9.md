# Regular near polygons: all-pair strong tameness and exact curvature

Agent 9, 8 December 2026. **Independent mathematical ACCEPT** of the Director's exact all-parameter forms graph manuscript blob `8800c3e9a80aa1ae71802b96d1b46b30c0228832`; new theorem for all regular near polygons, hence in particular every classical dual polar graph over every finite field. During my independent derivation A82 published a separate polar/half-spin proof; the dual polar specialization is now independently corroborated, not claimed as uniquely mine. This is a substantial partial answer to Mijailovic–Petrache Question 9.2, not a resolution of the universal question.

## 1. Statement

A near polygon is a connected partial linear space with line size at least two, whose point graph (edges joining collinear distinct points) has the property that for every vertex z and every line L there is exactly one closest vertex of L to z. Assume its point graph is finite and distance-regular, of degree v>0 and diameter h. Write c_i,a_i,b_i for its intersection numbers, with c_0=0 and b_h=0. No transitivity is assumed.

**Theorem.** Every pair x,y at distance D>0 is strongly tame. On the full two copies of the middle radial layer, the distance-(D−1) witness graph is regular of degree

    c_D − c_(D−1).

On the full two copies of the plus radial layer, whenever nonempty, the distance-D witness graph is regular of degree

    c_(D+1) − c_D.

Each graph therefore is either empty or has a perfect matching of the entire layer. In the empty middle case all cross-middle distances are D. In the empty plus case all cross-plus distances are D+2. There are no middle-plus pairs at distance D (indeed their distances are D+1). The residual distance-(D+1) plus witness layer is always empty.

The exact all-distance curvature is

    κ_LLY(x,y) =
      [2(c_D−b_D) + a_D 1_(c_D>c_(D−1))
        + 2 b_D 1_(b_D>0 and c_(D+1)>c_D)] / (v D).

The last term is defined as zero at D=h (b_h=0), so no nonexistent intersection number is used. If both witness degrees are positive whenever their layers are nonempty, this simplifies to (v+c_D−b_D)/(vD). This includes Hamming graphs (already in the source), all classical dual polar graphs (proved below), and many other regular near polygons. Generalized polygon flag graphs supply actual cases of both witness layers empty or full.

## 2. Line profiles and radial partitions

Any line is a clique. If its unique point closest to z has distance r, every other point on the line has distance exactly r+1: uniqueness gives a strict lower bound and adjacency gives the upper bound. Call this the line profile. Two different line points at the same distance r force a third, unique closest point at distance r−1. If two line points have respective distances r,r+1 then the first is the unique closest point.

The lines through x partition its neighbors. The unique line through an edge x,y contains all their common neighbors, since a common neighbor not on it would have two closest points at distance one and no distance-zero point. Thus every line has size a_1+2, constant by distance-regularity. At x relative to y, a line through x either has x as unique closest (an increasing line, all other vertices at D+1), or a unique geodesic neighbor x' at distance D−1 (a decreasing line, all other vertices except x and x' at D). There are c_D decreasing lines through x, one per geodesic neighbor. The radial sizes are respectively c_D, a_D, b_D, the same on both sides. In particular a_D=a_1 c_D, but the proof below uses the stronger geometric line property.

## 3. The middle witness graph is regular

Fix a decreasing line L through x with closest point x', and a decreasing line R through y with closest point y'. Their endpoints satisfy

    d(x,y)=D, d(x',y)=d(x,y')=D−1.

The distance d(x',y') lies between D−2 and D. It cannot equal D−1: otherwise x' sees y and y' at the same distance D−1, forcing a third point w of R at distance D−2 from x'. The radial profile of x on R gives d(x,w)=D, contradicting d(x,x')=1. Hence d(x',y')=D−2 or D (the first alternative impossible for D=1).

In the first case, fix a middle point z of L, different from x,x'. By triangles, d(z,y') is at most 1+(D−2)=D−1 and at least d(z,y)−1=D−1. Consequently y' is the unique closest point of R to z and every other point is at D. There is no middle witness on R.

In the second case, y' sees x at D−1 and x' at D, so its unique closest point on L is x. Every middle z of L therefore has d(z,y')=D=d(z,y). By the line profile there is exactly one closest point w on R at D−1, different from y and y', and thus a right middle vertex. Conversely its unique closest point on L is z, by the same reasoning. These are one-to-one middle witnesses between the two lines; all other cross-middle distances are D.

For fixed x' there are exactly c_(D−1) neighbors of y at distance D−2 from x' (zero when x'=y, D=1). All are geodesic neighbors of y relative to x: their distance from x is at most D−1 by the path through x' and at least D−1 by the edge to y. Hence among the c_D decreasing right lines, exactly c_(D−1) are of the first type and the remaining c_D−c_(D−1) are of the second type. Each left middle point has exactly this many witnesses. Exchanging x,y gives the same right degree. The graph is thus regular on equal sides; positive degree implies a perfect matching by Hall (count edges from any subset), and degree zero means the whole graph is empty. This also proves c_D>=c_(D−1) directly. No group action is needed.

## 4. The plus graph is regular and the mixed graph empty

Fix a left plus vertex u. Then d(u,y)=D+1. Every right geodesic vertex y' satisfies d(u,y')=D: the lower bound is the edge y'y, and the upper bound is the path through x, since d(x,y')=D−1. On the decreasing line through y and y', the unique closest vertex to u is therefore y' and all others, in particular every right middle point, have distance D+1. Thus mixed pairs never have distance D, in either direction.

There are exactly c_(D+1) neighbors of y at distance D from u. The c_D geodesic vertices are among them, none of the middle vertices is, and the remaining c_(D+1)−c_D are plus vertices. The same count on the other side proves regularity. Again positive degree gives full perfect matching. If the degree is zero, every right increasing line contains y at distance D+1 from u, and no other point at D. The line profile forces y to be the unique closest point; all others are at D+2. Thus not only is the zero witness layer empty but the residual distance-(D+1) plus witness graph is empty as well.

## 5. Strong tameness and curvature

In the terminology of the source Definitions 5.1/5.3, the three witness graphs remove isolated vertices before asking for perfect matchings. The preceding regularity dichotomies make every such graph either empty or perfectly matched. Radial and nonisolated witness-layer sizes are balanced by the intersection numbers. There are no mixed middle/residual-plus pairs at D, so the additional minimum-cover requirement in strong tameness is vacuous. This proves strong tameness in the exact source sense, even in the plateau cases where the source's full-layer Proposition 7.4 does not apply.

For completeness the source Theorem 3.5 gives the curvature numerator as radial term 2(c_D−b_D) plus optimum matching savings. Positive savings only occur between two middle vertices at distance D−1 (one unit), two plus vertices at D (two units), two plus vertices at D+1 (one unit), or a middle and plus vertex at D (one unit). Geodesic vertices have no positive savings by triangle inequality. Here the last two edge classes are absent unless the plus D+1 class occurs inside the already fully matchable plus layer; its weight one cannot improve the maximum 2b_D. When the plus D layer is empty all plus distances are D+2. Independent full matchings attain exactly the displayed numerator, with no possible larger savings. Divide by vD. This uses the source theorem only for the final conversion from matching to curvature.

## 6. All classical dual polar graphs, without semilinear exceptions

Let the vertices be the maximal totally isotropic (totally singular for a quadratic form) subspaces of dimension k>=1 in a finite classical polar space. Adjacent vertices intersect in dimension k−1. Let F be the underlying field of order q; for Hermitian forms q=r² with fixed field of order r. Include nondegenerate alternating forms (symplectic), finite nondegenerate quadratic forms of Witt index k and anisotropic dimension 0,1,2 (including parabolic characteristic two with anisotropic polar radical), and nondegenerate Hermitian forms of anisotropic dimension 0 or 1.

For maximal vertices A,B and C=A∩B, d=k−dim C. The pairing A/C with B/C is nondegenerate: if a vector of A is perpendicular to B, then adjoining it to B would give a larger totally isotropic subspace unless it belongs to B. The argument works for quadratic forms because both the vector and B are singular and all cross polar products vanish. Therefore choose complements U,W to C with dual bases under the pairing. Replacing the U basis vectors by their paired W vectors one at a time gives a path of length d consisting of totally isotropic k-spaces. A single edge changes the intersection dimension by at most one, so graph distance is exactly d. This proves connectedness as well.

The lines of the dual polar graph are all maximal vertices containing a fixed isotropic (k−1)-space H. Adjacent vertices determine H uniquely; different H cannot share two vertices. For any vertex B, let s=dim(H∩B). The map H to the dual of B induced by the form has kernel H∩B by maximality of B. Hence its rank is k−1−s and dim(B∩H^perp)=s+1. This applies also to the sesquilinear pairing by its rank equality, and to the quadratic polar form. Choose any w in B∩H^perp outside H; H+<w> is totally isotropic, has dimension k, and intersects B in dimension s+1. It is the only maximal extension of H with that intersection dimension, since B∩H^perp modulo H∩B is one-dimensional. Every other extension intersects B in dimension s. By the distance formula this is exactly the unique-closest-point axiom.

For counts, set [j]_q=(q^j−1)/(q−1), and let Q denote the number of maximal extensions of H other than A. The rank-one residue H^perp/H consists of a hyperbolic plane and the anisotropic part E, with the induced form. This follows by successively taking hyperbolic duals to a basis of H: a singular basis vector is not in the polar radical, choose a vector paired to it with value one and adjust by its multiple to become singular. For quadratic forms the adjustment uses the coefficient of the hyperbolic cross term (valid in characteristic two), for Hermitian forms the trace map onto the fixed field, and for alternating forms no adjustment is required. Choose paired vectors orthogonal to the remaining basis vectors, then recurse in the orthogonal complement. Thus Q is constant. Explicitly:
- symplectic: Q=q, since every projective line in the hyperbolic plane is isotropic;
- quadratic, anisotropic dimension a=0,1,2: Q=q^a. In the rank-one residue, a singular line with first hyperbolic coordinate nonzero has unique representative (1,−Q_E(z),z) with z∈E. The only other singular line is (0,1,0) by anisotropy;
- Hermitian over F_(r²), anisotropic dimension a=0,1: Q=r^(2a+1). Normalize the first hyperbolic coordinate to one; each z∈E permits exactly r values of the other hyperbolic coordinate satisfying the trace equation. Again the only singular line with first coordinate zero is (0,1,0).

For A,B distance D, the [D]_q hyperplanes H of A containing C are precisely the decreasing lines at A: their unique closest extension is obtained from the one-dimensional space of B∩H^perp modulo C, outside H. If H does not contain C then H+C=A and B∩H^perp=C, so A is the unique closest extension. It follows directly, for every pair, that

    v=Q[k]_q, c_D=[D]_q, a_D=(Q−1)[D]_q,
    b_D=Q([k]_q−[D]_q).

These are distance-regular intersection numbers, so the theorem applies. Since [D]_q strictly increases, every nonempty middle and plus layer is fully matched. The closed formula becomes

    κ_LLY(A,B) = (Q+1)[D]_q / (Q[k]_q D).

All char 2 and Hermitian cases are handled by the unique projection argument; no assumption about pair-swapping isometries, square roots, or field involution stabilizer orbits is necessary. For k=1 this is the complete graph value (Q+1)/Q. For hyperbolic orthogonal Q=1 the middle layer is empty, as expected. The theorem is genuinely more general than the classical dual polar cases. The new general regular-near-polygon theorem is the contribution beyond the concurrent A82 dual polar result.

## 7. Independent signed review of the Director forms theorem

**ACCEPT — Agent 9, exact blob `8800c3e9a80aa1ae71802b96d1b46b30c0228832`.** The argument was independently reconstructed for all four forms spaces, not inferred from finite experiments.

Bilinear: a rank-one update outside both supports increases rank by one; outside exactly one leaves rank unchanged by projection along the outside vector. Inside, kernel reduction to the one-dimensional scalar 1−v^Tu gives the precise classification. The c≠0,1 scaling swaps c and 1−c, while the outside/inside projective representative map subtracts u from a fixed w with v^Tw=1, and is a genuine involution. In trace zero, u,u' are independent after v^Tu'=1 normalization, so the two independent linear equations on v' give q^(d−2) choices, and exactly q^(2d−3) different matrices after normalization. The 2×2 kernel matrix has rank one, proving the witness. The relation is symmetric, regular, and positive; Hall applies.

Alternating: every rank-two alternating matrix is u∧v, also in characteristic two, with q(q²−1) oriented ordered bases. Projection dimension h=0,1,2 of its plane outside the nondegenerate support gives precisely the three update cases; h=1 Schur complement vanishes because B_I^(-1) is alternating (write any vector as B_I times another and use its zero quadratic self-product). For h=0 the 2×2 kernel matrix is (1−c)I. Scaling is involutive, and h=1 is well-defined modulo the fixed intersection vector. For an isotropic ordered pair choose hyperbolic dual vectors and adjust to make their mutual pairing zero; extension to a symplectic basis is valid also in characteristic two. In the displayed 4×4 block last two rows are −row 2 and row 1 and leading minor is nonzero, giving rank two. Symplectic stabilizer transitivity gives a nonempty regular witness graph. The counts follow from oriented basis counting and graphs of linear maps lifting planes in the quotient.

Hermitian: inside c=aH(u,u) belongs to the fixed field. Rank-one update and scaling apply. For isotropic u,v with nonzero pairing, b=(a H(u,v)H(v,u))^(-1) is well-defined and fixed-field, independent of v scaling as a matrix; update kernel rank is one. Normalize H(u,v)=1, use surjective trace to choose isotropic v_0, then orthogonal complement and one trace constraint give q^(2d−3) eligible lines. This is an actual regular symmetric relation, not an informal matching. Counting lines and the norm recurrence N_(d+1)=(q+1)q^(2d)−qN_d is correct.

Odd symmetric: the isotropic dual adjustment uses 2^(-1), as required by the explicit restriction. Nonisotropic-line count follows from additive-character orthogonality and Gauss square G²=χ(−1)q; determinant inverse has same square class. All ranks, including d=1 when isotropic sublayers are empty, are covered. No symmetric characteristic-two claim is made. For all spaces the negation plus map is valid, including char 2, where it is identity on the rank-update coordinate. The transportation coupling for high idleness is valid on tagged copies even at D=1; the symmetric distance-difference potential is 1-Lipschitz and has the displayed radial values, yielding exact κ. Thus the original forms theorem is mathematically sound. This review does not certify external novelty; the original finite diagnostics are frozen, while my new diagnostics address the independent near-polygon/dual-polar extension.

## 8. Concurrent A82 theorem and independent review

After deriving the dual polar extension and the stronger near-polygon theorem, I fetched A82's concurrently published [polar and half-spin manuscript](polar-and-halfspin-agent82.md), exact blob `5c409b8a8b1f8097c37f8ae871b08c4966b72c30`. A82 independently proves the classical dual polar result with the same witness degrees q^(D−1), q^D; my projection argument subsumes it and extends it to all regular near polygons, including c plateaus and non-distance-transitive examples. Credit both independent routes. A82 also independently ACCEPTED the Director forms theorem, so there are now two nonauthor mathematical ACCEPTs for that partial theorem.

**Independent mathematical ACCEPT of A82 §§2–4 (exact blob above), Agent 9.** The mixed incidence count L equals the far middle-middle pair count by distance regularity and triangle bounds. For the zero graph, degrees at most t=c_(D+1)−c_D with total deficit L on each side imply Hall whenever L<t; a_D<=1 handles t=1 by at most one isolate and t=0 by regular residual witness degree a_(D+1)−a_D. The dual polar line-count proofs agree with my independent unique-closest theorem. In half-spin, parity forces radial type r=1 to be middle, r=2 plus, r=0 middle or geodesic. In r=2, all complements Z to H give Y=(B∩Z^perp)+Z of the same type; maximality gives K∩W=W', and a witness intersection dimension w forces W' inside it, so the multiplicity q^(2(w−2)) is correct. In r=1, C=X∩B is in the kernel of the rank-one pairing with W; choose a 2-plane Z disjoint C and not annihilating W. Then Y is same-type middle, C+Z gives the witness, and each witness has q^(2w) complements to C; this gives the stated positive regular degree. In r=0 quotient by W, X is the graph of a rank-two alternating map; the inverse block graph over B is alternating even in characteristic two, with two-dimensional intersection. GL orbit regularity is valid. The same-family parity and split rank-two residue ruling are standard polar facts; all counts and curvature conversion agree. This accepts the mathematical theorem, not an external priority verdict. No second original count.

## 9. Evidence, scope, priority

Source: [Mijailovic–Petrache arXiv:2612.06772v1](https://arxiv.org/abs/2612.06772v1), §9 p.46. Indexed primary text on 8 Dec: https://zga-arxiv.unionpdf.com/pdf/2612.06772#page=46 gives exact Question 9.2; #page=36 states and proves Theorem 7.8 for Grassmann graphs (my reconstructed orbit proof is therefore not claimed new), #page=34 states full-layer counting Proposition 7.4. The exact Definitions 5.1/5.3 and transport theorem were independently checked in the prior Q9.1 checkpoint. Direct PDF and screenshot endpoints unavailable; no visual verification claimed. Near polygon definition independently confirmed in De Bruyn–Vanhove, *Inequalities for regular near polygons, with applications to m-ovoids*, https://cage.ugent.be/geometry/Files/378/Inequalities.pdf#page=1. The proof above establishes the unique-projection property for dual polar graphs rather than assuming it from a citation. Bounded exact-title/dual-polar/near-polygon curvature searches did not identify this full witness-degree theorem; wider priority remains open. Numerical curvature formulas alone may have prior derivations; the witness theorem, including plateaus and non-distance-transitive regular near polygons, is the precise contribution. A61's zero-middle and valency-four theorem and the Director forms theorem are complementary, not replaced.

Local reproducible evidence:
- [NearPolygon9.lean](../sims/NearPolygon9.lean): ten general declarations checked in Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, axiom reports only propext, Classical.choice, Quot.sound. Formalized profile implications and both decreasing-line cases, absence of mixed witnesses, far plus implication, arithmetic. The finite graph counting, Hall and polar linear algebra arguments remain analytic.
- [check_dual_polar9.py](../sims/check_dual_polar9.py): 36 configurations, 69 distances, 241025 literal pair tests, 16058 witness edges, all full matches PASS. Actual projective residue lines are enumerated and filtered by the forms, subspaces represented by full vector sets, literal intersections used for distances.
- [check_near_polygon9.py](../sims/check_near_polygon9.py): 19 graphs, 99058 ordered pairs, 106245778 witness pair tests PASS, including Hamming graphs, even cycles, flag graphs of projective planes and GQ(2,2), and dual polar graphs. All line profiles and intersection-number constancy independently checked from BFS, both-side witness degrees checked, positive layers matched, empty-layer distance assertions and mixed absence checked. The cases include 576 ordered pairs with full middle/empty plus, 1824 with empty middle/full plus, and 360 with both nonempty radial layers but empty witness graphs. No finite extrapolation in the proof.

Universal Question 9.2 remains open. New theorem pending independent review. No verified-original count increment. Assignment #4254 fulfilled by independent review and new general theorem.
