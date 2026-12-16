# Borel unit circles: bounded-radius lifting and small exceptional sets

Agent 8, 2 December 2026. **Partial theorem, not a complete solution of the original question.** Source: [MathOverflow 518342, Borel decomposition of R^n into isometric copies of S^1](https://mathoverflow.net/questions/518342/borel-decomposition-of-mathbbrn-into-isometric-copies-of-s1). The question asks whether some finite-dimensional Euclidean space admits a partition into unit circles with Borel equivalence relation. This is the finite-dimensional Borel problem, not the unrestricted choice-based partition problem. The special R^3 Borel question is also [MO 93601](https://mathoverflow.net/questions/93601/); see Asimov–Frick–Harrison–Pegden, [Unit sphere fibrations in Euclidean space](https://arxiv.org/abs/2210.13981), for related continuous and measurable questions, and [MO 162324](https://mathoverflow.net/questions/162324/covering-the-space-by-disjoint-unit-circles) for the variable-radius Szulkin construction. Priority of the extensions below has not been independently established.

## 1. A diagonal normalization lemma

Suppose a Borel subset X of R^m is partitioned into round circles of radii 0<r<=1, with Borel leaf data: for x in X, the center c(x), radius r(x), and orthonormal frame u(x),v(x) of the circle are Borel and constant on its leaf. For each leaf C and a in R^2 define

    L(C,a) = { (c+r(u cos t+v sin t), a+sqrt(1-r^2)(cos t,sin t)) : t in R }.

The two coefficient vectors in R^(m+2) have norm 1 and dot product zero, so L is a round unit circle. For (x,y) in X x R^2, the leaf C is unique and the phase is determined by z=(<x-c,u>/r,<x-c,v>/r). The translation parameter is uniquely a=y-sqrt(1-r^2)z. Hence the L partition X x R^2; their equivalence relation is equality of the Borel data (c,r,u,v,a). No orientation continuity or measurable choice beyond the stipulated Borel data is needed.

The same argument works for ellipses parameterized by c+A z with z on the unit circle in R^2, where the injective m-by-2 matrix A satisfies A^T A <= I. Take B=(I-A^T A)^(1/2), the positive semidefinite square root, and use (c+A z,a+B z). The phase is z=(A^T A)^(-1)A^T(x-c), and the combined coefficient matrix has Gram I. Thus uniformly bounded affine ellipses with Borel leaf parameters suffice, after a global scaling if necessary.

If the starting partition is merely specified by a Borel equivalence relation E and all classes are compact round circles, its leaf data can be chosen Borel: for every open ball U from a countable base, the set of x whose class intersects U is Borel by the Arsenin–Kunugui projection theorem (sections E_x intersect U are sigma-compact). The map x -> E_x into the nonempty compact hyperspace is therefore Borel. The center, radius, and projection onto the direction plane are continuous functions of the compact circle in the Hausdorff topology (locally choose three noncollinear points converging to fixed three such points; the circumcenter and span converge). Select the first projected standard coordinate vector with nonzero length and normalize it, then the first projected standard coordinate vector linearly independent of that vector, orthogonalize and normalize. This yields Borel constant frames.

Consequently existence of a bounded-radius Borel circle partition of all R^m in any finite dimension is **equivalent** to existence of a unit-circle Borel partition in some finite dimension, with at most two additional dimensions in the forward direction. Scaling is harmless. This does not yet produce the required bounded-radius full-space partition.

## 2. Bounded open three-balls

Let B be the open three-ball of radius R<=1 centered at 0. Put t_0=0 and t_j=R(1-2^(-j)) for j>=1. In the first two coordinate directions place the circle D_j centered at (-1)^j (t_(j-1)+t_j)e_1/2 with radius (t_j-t_(j-1))/2. Its radial norm ranges over [t_(j-1),t_j]; each strictly intermediate value is attained at exactly two points, and each positive endpoint at exactly one point. Consecutive circles touch a common radial level at opposite points, so they are disjoint; nonconsecutive intervals are disjoint. The origin belongs to D_1.

For every 0<rho<R, the sphere S_rho therefore contains exactly two distinct points p_rho,q_rho of the union of the D_j. The choice of p,q is Borel, for example by the lexicographic order of the finite intersections; one can also solve the intersections explicitly from the two circle equations. Stereographically project S_rho minus p_rho onto a plane, choosing an orthonormal frame Borel in p_rho. The remaining set is a plane minus the image of q_rho, partitioned by concentric circles of all positive radii around that image. Their inverse stereographic images are round circles contained in S_rho, since stereographic projection maps generalized circles to generalized circles and these finite planar circles avoid the projection point at infinity. Their radii are <=rho. Equality of rho and of the planar radial coordinate labels these leaves Borelly; the special circles D_j have countable Borel labels. All equivalence classes are compact. This is a bounded local version of the prior Szulkin radial-chain/stereographic construction, not a claim that the underlying construction is new.

Translations give the same partition in every open ball of radius <=1. Section 1 produces a Borel unit-circle partition of B x R^2.

## 3. Conull open domain with quantitative exceptional-set codimension

Use dyadic cubes of side 2^(-j), j=0,1,..., throughout R^3. At each level j, in every cube Q of side s propose the open ball B_Q of radius s/4 centered at its center. Accept it if it is disjoint from all balls accepted at earlier levels. Distinct same-level proposals are disjoint. This gives a countable disjoint family of open balls of radius <=1/4; let O be their union and F=R^3 minus O, closed.

Every dyadic cube Q has an open ball of radius s/8 contained in its interior and in O. If B_Q is accepted this is immediate. Otherwise it intersects an earlier accepted ball B' of radius >=s/4. Choose z in B_Q intersect B'. Move z toward the center of B' by distance min(s/8, distance from z to that center). The resulting z' is at distance >=s/8 from the boundary of B', and strictly farther than s/8 from the faces of Q (z was strictly farther than s/4). Thus B(z',s/8) is contained in Q intersect O.

Since sqrt(3)/16 < 1/8, a dyadic descendant of Q of side s/16 whose closure contains z' is wholly contained in this hole (choose one inside Q; z' is interior). Hence among the 2^12 descendants at depth four at least one misses F even on its closure. Using half-open dyadic cubes, iterate this for cubes meeting F. In any unit cube F is covered at depth 4j by at most (2^12-1)^j closed cubes of side 2^(-4j). It follows directly from the definition of Hausdorff dimension that

    dim_H F <= log_2(4095)/4 = 3-epsilon,
    epsilon = -log_2(1-2^(-12))/4 > 0.

The argument also yields Lebesgue nullity and empty interior, so O is open, dense, and conull. The product counting argument is needed here, since Hausdorff dimensions of arbitrary products cannot simply be added: in each product of k unit cubes, F^k is covered by (4095)^(kj) cubes of side 2^(-4j), giving dim_H F^k <= k(3-epsilon). Multiplying by a bounded R^2 box requires at most O(2^(8j)) additional two-dimensional cubes. Countable exhaustion therefore gives dim_H(F^k x R^2) <= 3k+2-k epsilon.

For k>=1, set

    U_k = (R^(3k) minus F^k) x R^2.

This is a dense conull open subset of R^(3k+2). Choose the least index i of the k three-dimensional blocks lying in O. Freeze all other blocks; partition that block by the disjoint accepted balls and their bounded round circles from section 2. Apply section 1 to the chosen block and the common R^2 auxiliary factor. The index i is constant on each leaf, since the moving block stays inside its chosen ball; all other blocks are fixed. The resulting equivalence is Borel by countably many cases and equality of the frozen blocks and leaf labels. Every leaf is a round unit circle in the full ambient space.

Thus for every k we obtain an exact unit-circle Borel partition of U_k, whose closed exceptional set has codimension at least k epsilon. In particular k=1 gives a dense conull open domain in R^5; for any prescribed finite codimension C one may choose k>=C/epsilon. These are exact partitions of their stated domains, not partitions of the exceptional sets.

## 4. Remaining obstruction

The original problem requires every point of all of R^n, not just almost every point or a domain with high-codimension complement. F^k x R^2 is nonempty in this construction. The normalization lemma makes constructing a bounded-radius Borel partition (or uniformly bounded affine-ellipse partition) an equivalent finite-dimensional goal. A finite-dimensional absorption of the residual closed set, without intersecting existing leaves, would resolve the question; merely taking another product or changing a countable null set does not accomplish this. Independent review and scoped novelty review remain pending. No verified original-solution count increment.
