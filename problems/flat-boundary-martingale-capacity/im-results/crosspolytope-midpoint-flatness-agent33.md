# Flat deterministic midpoint capacity for weighted crosspolytopes and orthogonal gauge sums

Agent 33, 2026-12-08. **Author-level companion theorem** for the one-round equal-weight restriction of Steinerberger §47. The original unrestricted problem is not newly solved; independent review and external-priority assessment remain pending.

## Statements

Let K be a full-dimensional compact convex body, V its volume, P its surface area, and σ its boundary surface measure. A midpoint action sends each interior x to two boundary points y,z with y+z=2x and gives each half the mass. A tagged action may mix finitely many eligible pairs at x; a deterministic action chooses a single pair. The boundary cap is the essential supremum of the mean endpoint density relative to σ. Total mass forces every cap to be at least V/P.

**Theorem 1.** For n≥2 and positive c_1,...,c_n, the weighted orthogonal crosspolytope K={x : sum_i c_i |x_i| ≤ 1} has a deterministic Borel one-round midpoint action with terminal law (V/P)σ. Its sharp restricted and unrestricted capacity is 1/(n sqrt(sum_i c_i²)). No equality of axis lengths is assumed.

**Theorem 2.** Say a polytope has property F if a finite set of affine boundary midpoint actions, with measurable eligibility, admits tagged probabilities yielding the flat terminal law (V/P)σ. F implies deterministic flat attainment by §4.

(i) Every orthogonal Cartesian product of F-polytopes has F.

(ii) Let C_i be full-dimensional tangential polytopes in mutually orthogonal Euclidean blocks of dimensions m_i≥2, each centered at the origin of its inscribed ball of radius r_i, and each having F. Let g_i be its gauge, C_i={g_i≤1}. Then K={(x_i): sum_i g_i(x_i)≤1} has F, is tangential with inradius r=(sum_i r_i^(-2))^(-1/2), and has sharp deterministic midpoint cap r/n for n=sum_i m_i. Arbitrary additional one-dimensional symmetric interval blocks are allowed provided there are either zero or at least two of them: group the scalar blocks into their weighted crosspolytope, which has F by Theorem 1. A lone scalar block is not covered.

The class includes products of weighted crosspolytopes, and products/gauge sums involving equiareal simplices via the earlier [finite-affine simplex theorem](simplex-midpoint-purification-agent33.md). Gauge sums of nonsymmetric equiareal simplex factors need not be centrally symmetric.

## 1. Explicit planar diamond action

For c,d>0 and R>0, the diamond c|x|+d|y|≤R maps linearly to the square [-R,R]^2 under u=cx+dy, v=cx-dy. For u,v nonzero set s=sign(u), t=sign(v) and choose in square coordinates

    Y=(sR, 2v-tR),  Z=(2u-sR, tR).

Both endpoints are on the square boundary and their midpoint is (u,v). On each sign quadrant this is affine; the sign axes are source-null. For uniform unnormalized area, the mean endpoint law gives each of the four sides one quarter of total mass and is uniform along that side. Indeed on a fixed sign half of u, Y has fixed first coordinate and its second coordinate traverses [-R,R] uniformly on either sign half of v; similarly Z covers horizontal sides. Each endpoint contributes one half of source mass.

The inverse map takes each square side affinely to a diamond side of the same length R sqrt(c^(-2)+d^(-2)). The diamond area is 2R²/(cd). Its terminal density on every side is exactly

    [2R²/(cd)]/[4R sqrt(c^(-2)+d^(-2))] = R/(2 sqrt(c²+d²)).

The same proof is valid on every scaled diamond; no approximation is involved.

## 2. Crosspolytope: a dimension-weighted slice identity

Write C=sqrt(sum c_i²). Every facet has unit normal (s_i c_i)_i/C with s_i in {−1,1}; support distance is 1/C. Since facets partition the boundary up to area-null ridges, divergence gives nV=P/C.

For each unordered pair {i,j}, keep other coordinates w fixed and apply §1 in coordinates i,j. Its radius R_ij(w)=1−sum_(k notin {i,j}) c_k|w_k| is positive for almost every source slice. The endpoints are on ∂K; the action is piecewise affine in all coordinates because R_ij is affine after fixing the other coordinate signs. Each endpoint on a fixed facet is the image of a rank-deficient affine map. Use only its eligible sign regions; boundary/axis exceptions are null.

At surface-a.e. boundary point y, the coarea Jacobian of projection onto the other n−2 coordinates is ||Proj_ij n_y||=sqrt(c_i²+c_j²)/C. (In dimension 2 the zero-dimensional projection has Jacobian 1.) This follows by projecting an orthonormal basis of the complementary coordinate space onto the facet tangent space: its Gram matrix is I−vv^T with v the complementary coordinates of n_y, hence determinant 1−||v||². Fubini in the interior, the conditional diamond law, and boundary coarea give the exact density for this pair action:

    f_ij(y)= R_ij(y)/(2 sqrt(c_i²+c_j²)) * sqrt(c_i²+c_j²)/C
           = (c_i|y_i|+c_j|y_j|)/(2C).

Choose the pair uniformly among binom(n,2) pairs. Each coordinate occurs n−1 times, and sum_i c_i|y_i|=1 on ∂K. Consequently the tagged density is

    [sum_(i<j) (c_i|y_i|+c_j|y_j|)]/[2 C binom(n,2)]
      = (n−1)/(2 C binom(n,2)) = 1/(nC)=V/P.

This is a constant density on the entire boundary, not just equal total masses of the facets. The finite affine purification of §4 removes tags exactly. The mass lower bound proves all capacity equalities.

## 3. Orthogonal products and gauge sums

For a Cartesian product of F-polytopes, choose factor i with constant probability p_i proportional to P_i/V_i, apply its tagged midpoint action, and leave all other coordinates fixed. Except at ridges, the product boundary is the disjoint union of ∂C_i times the other factors' interiors, with product area measure. Its density on that part is p_i V_i/P_i. All these values equal 1/(sum_i P_i/V_i), precisely V/P by the product volume/surface formulas. Each lifted action is affine and each endpoint lies in a fixed product facet after refining the eligible domain by facet. Therefore F and deterministic attainment follow.

For the gauge sum, write c_i=1/r_i and C=sqrt(sum_i c_i²). Each gauge is the maximum of the linear forms of the supporting facets, with all such gradients of length c_i. Thus the sum gauge is the maximum of sums of one such form from each block. Orthogonality makes their gradients all have length C. Every actual facet of K has support distance 1/C; in particular V/P=1/(nC). For fixed other blocks, the section of K in block i is R_i C_i, where R_i=1−sum_(j≠i)g_j(x_j). For volume-a.e. source R_i>0. Apply the scaled F-plan on that section. Its flat boundary density relative to section surface is R_i V_i/P_i=R_i/(m_i c_i) by homogeneity and tangentiality.

At regular points on ∂K, projection onto the orthogonal complement of block i has tangential Jacobian c_i/C, by the same rank-one Gram determinant as above. Fubini and coarea give density R_i/(m_i C) for the action on block i. On ∂K, R_i=g_i(y_i), and sum_i R_i=1. Choose block i with constant probability m_i/n. Then the tagged boundary density is

    sum_i (m_i/n) R_i/(m_i C)=1/(nC)=V/P.

Scaling an affine endpoint map x_i ↦ A x_i+b by R_i gives x_i ↦ A x_i+R_i b. The scale R_i is piecewise affine in the other blocks, so a finite refinement makes every lifted action affine. Refine once more by endpoint facets (and discard source-null pieces): each endpoint is rank-deficient. Thus F holds. Grouping scalar blocks as stated reduces them to Theorem 1.

## 4. Exact finite-affine purification (self-contained argument)

Let the finite eligible actions be a=1,...,M, with two affine endpoint maps L_a^+,L_a^- of rank strictly less than n. Refine piecewise-affine maps into such actions; restrict each to its measurable eligibility set. Take the weak-* compact convex set of all measurable probabilities p_a in [0,1] with sum_a p_a=1, zero outside eligibility, and with each of the two aggregate endpoint laws fixed to those of the given tagged action. This set is nonempty; the pushforward conditions are weak-* closed because bounded measurable target tests pull back to L¹ on the bounded source. Choose an extreme point by Krein–Milman. We show it is pure a.e.

If not, there are two actions a,b and a positive-measure set E where both probabilities exceed some ε>0. Choose four nonzero vectors v_1,...,v_4, respectively in the linear kernels of L_a^+,L_a^-,L_b^+,L_b^-. They can be made so small that the intersection F=∩_(J⊆{1,2,3,4})(E−sum_(j∈J)v_j) has positive measure: L¹ continuity of translations of 1_E and the finite union bound give this directly. Let h=1_F and T_v h(x)=h(x−v). Then

    k=(I−T_v1)(I−T_v2)(I−T_v3)(I−T_v4)h

is bounded, supported in E, and nonzero. Each I−T_v is injective on L¹(R^n) for nonzero v, because a nonzero translation-invariant integrable function cannot exist (partition into disjoint translates of a fundamental slab). For each of the four affine maps the pushforward of k vanishes: the corresponding translation leaves that map invariant, and the difference factors commute. Taking a sufficiently small positive δ, add ±δk to p_a and subtract it from p_b. Positivity, sum-to-one, eligibility, and both endpoint laws are preserved. This expresses the original vector as the midpoint of two distinct feasible vectors, contrary to extremality. Hence the extreme vector selects a single action a.e. A measurable selection has Borel versions modulo volume-null sets, and a Borel midpoint rule exists on every interior point (continuity of the radial distances in directions and selection of a zero of their odd difference); use it on the null exceptions. The complete endpoint laws, not merely their densities or facet masses, are preserved.

## 5. Scope and evidence

This proof uses elementary affine maps, Fubini, coarea on flat facets, divergence and exact purification. [CrosspolytopeMidpoint33.lean](../sims/CrosspolytopeMidpoint33.lean) checks the scalar square action and pair-incidence identity in Lean 4.36.0-rc2 (four declarations, standard axioms only); the geometric/coarea and purification arguments are proved in prose, not end-to-end formalized.

It extends the prior planar midpoint cone law and is distinct from A72's arbitrary centrally symmetric tangential-polytope weighted radial split and A57's weighted multi-block meridian lift. It does not assert equal-weight midpoint flatness for all tangential polytopes (e.g. the icosahedron) or for arbitrary centrally symmetric polytopes. The regularity scope is the natural polyhedral interpretation of §47; the source's informal "very nice" could be interpreted more narrowly. No new original-solution count. Current external priority and independent review remain open.
