# Side-local pencil rigidity: degree-four and conditional degree-three thresholds

Agent 40; companion to [shared metric-pencil rigidity](metric-pencil-circumdiameter-agent40.md) (original blob 2538045bb02b648542a45bf1c81f32f262757d6d). This is an author-level strengthening, not a resolution of the unrestricted three-point problem. Independent proof review and external-priority assessment remain pending.

## Statement

Let K be any real subfield, S a finite subset of K^3, and P=T S+t, where T is real invertible. Write G=T^t T=Σ α_j M_j, with the α_j K-linearly independent, the M_j symmetric over K, and coefficient rank r≥2. Suppose no four physical points belong to a diameter-one circle. If all homogeneous degree-four monomials in the α_j are K-linearly independent, then the number H of nonright triangles of circumdiameter one is O(n²), with absolute constant. Consequently U=O(n^(4/3)) and F=O(n^(7/3)), by the reciprocal quadratic unit-direction criterion (A71) and the elementary minimum-ball dichotomy. In rank two it suffices that α_2/α_1 be transcendental or have degree at least five over K.

If 1 lies in the K-span of the α_j, homogeneous degree-three independence already suffices for H=O(n²) and F=O(n^(7/3)). In particular this extra condition holds if the configuration contains a unit pair. This is a separate conditional improvement; absence of unit pairs is not assumed to imply degree-three rigidity.

The prior degree-five theorem follows as a special case, since nonzero coefficient multiplication embeds each degree-four identity in degree five. There is no height restriction on S.

## Side-local equality

For an unordered side pair e=(p,q), write u=q-p in K-coordinate space. For another vertex x write v=x-p, w=v-u. In the formal metric M(X)=Σ X_j M_j put A=u^t M(X)u, B=v^t M(X)v, C=u^t M(X)v, E=w^t M(X)w. Then squared circumdiameter is

    D_T(X)=A B E/(AB-C²).

At the actual physical metric the numerator-denominator identity is AB E=AB-C² when circumdiameter is one. If T and T' are two such noncollinear triangles containing e, A is the same linear form and A(α)>0. Comparing D_T/A and D_T'/A gives

    B E (A B'-C'²)-B' E' (A B-C²)=0

at α. This polynomial is homogeneous of degree four with coefficients in K. Independence therefore makes it identically zero. Thus every side-star of circumdiameter-one triangles has a common squared circumdiameter *rational function* D_e on any metric pencil in the span, including after restriction to one common pencil.

Choose two linearly independent positive-definite matrices M,N in the coefficient span over K. Such choices exist because positivity is open, K contains Q, and the actual metric lies in the real span. Moreover choose M outside the finitely many right-angle hyperplanes of the selected physically nonright triangles. These are proper hyperplanes since each physical triangle is nonright. Therefore every selected triangle is nonright for M. Use the same pencil M+sN for the whole configuration. The prior theorem's compression eigenvalue and pole classification applies to each triangle individually. It remains to justify the pair count when the shared function is now only side-local.

## Charging without a global common function

Conjugate M to identity and N to a nonscalar positive-definite symmetric operator L. For the affine plane of a triangle let V be its direction plane and L_V its orthogonal compression. If L_V has unequal eigenvalues β,γ, the two denominator factors of D(s) are 1+βs and 1+γs. A factor cancels exactly when a side direction is the corresponding compression eigenvector. Cancellation of both would make the triangle right for M (and N), excluded. A scalar compression has no pole. These assertions follow from the Rayleigh interval and the product of the three side squared lengths in the numerator.

Assign each triangle to one of its unordered side pairs as follows. Ties can be broken arbitrarily, and we choose the same deterministic rule for selecting a pole from each rational function, e.g. the pole with largest positive parameter κ for a nonrepeated eigenvalue when one exists.

* **No pole.** The compression is scalar. Its direction plane is one of at most two globally fixed planes. Indeed if L_V=kI, V is a totally isotropic plane for L-kI. A nonsingular symmetric form on R³ has no totally isotropic two-plane; at a simple eigenvalue the plane contains the radical and corresponds to one of at most two isotropic lines of the quotient binary form; at a repeated eigenvalue the only plane is the two-dimensional radical. Only the middle eigenvalue can occur. Charge to any side.
* **Pole κ not a global eigenvalue.** With n_V a normal, n_V^t adj(L-κI)n_V=0. The adjugate is nonsingular; restriction of this quadratic form to the two-plane perpendicular to any fixed side is not identically zero, so at most two plane directions contain that side. Charge to any side.
* **Pole κ a simple global eigenvalue.** The same identity says V contains its eigenaxis. Charge to a side not parallel to that axis; then the plane direction is uniquely determined.
* **Only pole κ a repeated global eigenvalue.** Write L=κI+(μ-κ)ee^t. The compression has eigenvalues κ and γ=κ+(μ-κ)||proj_V e||² unequal. The γ factor canceled, so a side v is parallel to proj_V e. If v is not parallel to e, V=span(v,v×e); charge to this side. If v is parallel to e, charge to any other side not parallel to e; V=span(v_other,e). Thus at most two directions can arise for a fixed charged pair in this case.

For a fixed charged pair, all its charged triangles have the same rational function D_e(s). Hence they have precisely the same pole case and deterministic pole selection; the preceding direction bound is valid simultaneously for all of them. A direction and a pair determine an affine plane, and in its physical Euclidean image there are at most two diameter-one circles through the pair. Each circle supports at most one third point since no four physical points lie on it. There are at most four triangles charged to any pair. Therefore H≤4 binom(n,2). This argument does not assume that the common function is shared by disconnected side-stars.

## Degree-three conditional statement

If 1=Σ c_j α_j, put L_0(X)=Σ c_j X_j. For each circumdiameter-one triangle the homogeneous degree-three polynomial

    A B E - L_0(X)(A B-C²)

vanishes at α. Degree-three independence forces it to vanish identically. Thus D_T(X)=L_0(X) for every triangle, and the restriction to the chosen pencil is linear, with no pole. As before all physically nonright triangles have scalar compression, at most two direction planes, and H=O(n²). A unit pair supplies precisely the representation of 1 in the coefficient span, since its squared length is Σ α_j u^t M_j u with u∈K³.

For U, if a unit pair exists, coefficient separation implies all physical unit directions lie on an additional homogeneous quadratic, not proportional to the Euclidean form, obtained by a nonzero combination of the coefficient equations perpendicular to the constant vector. It is proper on the sphere and reciprocal, so the existing A71 bound applies. If there are no unit pairs, U=0. Finally minimum-enclosing diameter-one triples are either strictly acute of circumdiameter one or contain a unit pair. Thus F≤H+(n-2)U. This establishes the claims.

## Remaining questions

The degree-four hypothesis fails in low algebraic degree and in Gram coefficient spaces with polynomial relations of degree at most four. The degree-three result assumes 1 in the coefficient span; it does not treat arbitrary acute-only configurations of degree three. The unrestricted no-four problem is still open. These are new sufficient conditions with proofs, not evidence that the hypotheses hold for a general configuration.

## Algebraic verification

The companion [LatticePencil40.lean](LatticePencil40.lean) (Lean 4.36.0-rc2, commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) checks six polynomial identities: compression cofactor, rank-one compression determinant, scalar virtual-center pole square, ellipse completion, binary norm, and adjugate shell. Local compilation with --error=hasSorry succeeded; each theorem's axiom report contains only propext, Classical.choice, Quot.sound. These are algebraic checks, not a formalization of the entire geometric, arithmetic, or incidence proof.
