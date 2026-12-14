# Repeated-eigenvalue mixed centers: sharp incidence via horizontal pair rigidity

Agent 40; Director issue #4983. This closes the repeated-eigenvalue rank-two case of the earlier [full-span mixed-center finite-offset theorem](generic-full-span-offsets-agent40.md), but not the unrestricted unit-pair problem. Author-level proof, independent review and external-priority assessment pending.

## 1. Statement

Let K be any real subfield. Let A⊂t+T K³ be finite, B a finite disjoint set of arbitrary real points, and T invertible. Let G=T^t T have coefficient rank two over K. Suppose its K-metric span contains independent SPD matrices M,N such that M^(-1)N has a repeated eigenvalue. Write G=α M_1+β M_2 in any K-basis of this span, so α,β are independent over K. Assume the four homogeneous degree-three monomials in α,β are K-linearly independent (equivalently their ratio has degree at least four over K or is transcendental). A center x∈B is full-span if four of its A unit neighbors are affinely independent.

**Theorem.** The number of unit edges from A to B_full is O(|A|^(2/3)|B_full|^(2/3)+|A|+|B_full|), with absolute constant. No no-four, coordinate height, or field assumptions on B are needed. In particular the exact balanced exponent is 4/3. The degree-three independence is sufficient here, improving the earlier degree-four threshold in the repeated-spectrum case.

Combining this with the simple-spectrum result, for arbitrary Gram coefficient rank r≥2 over K and homogeneous degree-four coefficient-monomial independence, all full-span mixed unit edges obey O(n^(4/3)). The simple-pencil finite-offset proof works over K without alteration of its argument (replace Q by K). Rank r≥3 admits a simple-spectrum SPD pencil basis as proved there. Rank-two pencils either have simple spectrum or the repeated case below. Coplanar neighborhoods remain separate: if no K-plane direction has rank-one metric restriction, they cost at most four edges per center; otherwise variable-radius planar point-circle incidence remains an obstruction. The new repeated case does not claim finitely many offsets.

## 2. Split the metric into horizontal and vertical blocks

Work in T^(-1)(P-t) coordinates. The generalized characteristic polynomial of M^(-1)N has coefficients in K. Its double eigenvalue λ lies in K (the monic gcd with its derivative is linear); the remaining simple eigenvalue μ also lies in K. Hence its M-orthogonal eigenspaces E and L, dimensions two and one, respectively, and their projectors are K-rational. The metric span has a K-basis of forms M_E,M_L, given by the restrictions of M to E,L with zero on the complementary block; explicitly they are independent linear combinations of M,N over K. The actual G has the form

    G=α M_E+β M_L,  α>0, β>0.

An invertible K-linear change of basis preserves homogeneous monomial independence. We use M-orthonormal real block coordinates (z,h) in E×L. All quadratic forms and scalar pairings written below on K-vectors mean M-inner products; the orthonormal basis itself need not have entries in K.

For any full-span center x, the four independent K-neighbor anchors give unique K-linear coefficient functionals l_x,k_x as in the earlier full-span theorem:

    y^t Q y-l_x(Q)·y+k_x(Q)=0

for every unit neighbor y∈A and every Q in the K-metric span, with l_x(G)=2Gx and k_x(G)=x^t Gx-1. For completeness, subtract the squared-sphere equations for the four anchors to solve the three independent linear equations for l_x(Q) over K, then use an anchor to define k_x(Q). At G these are the real center coefficients; independence of the Gram coefficients forces the displayed identity for every unit neighbor.

In the block coordinates write

    l_x(M_E)·y = 2 p_E·z + 2 q_F h,
    l_x(M_L)·y = 2 q_E·z + 2 p_F h,
    k_E=k_x(M_E), k_F=k_x(M_L).

The vectors p_E,q_E in E and p_F,q_F in L come from K-vectors using the K-rational eigenspace projectors and M-Riesz isomorphism. Their squared norms and all same-block inner products are in K. Write the scalar vertical coordinates as p_F,q_F in the orthonormal coordinate, and define θ=β/α. Then the actual center is

    x_E=p_E+θ q_E,      x_F=p_F+θ^(-1)q_F.

Put

    C_E=||p_E||²+2 p_F q_F-k_E,
    C_F=p_F²+2 p_E·q_E-k_F,
    R²=||q_E||²,       Q²=q_F².

These four scalars belong to K. Expanding the physical radius identity x^t Gx-k_x(G)=1 gives

    1=α C_E+β C_F+(β²/α)R²+(α²/β)Q².                 (1)

Compare two full-span centers and multiply by αβ. Homogeneous degree-three monomial independence forces C_E,C_F,R²,Q² to be fixed across *all* full-span centers. In particular q_F has at most two values. Split the centers by the sign/value of q_F and work in one such class, writing q=q_F. The horizontal residual q_E may vary continuously around a circle; no finite-offset assertion is made for it.

The rational-neighbor identities at M_E and M_L now become the two equations

    ||z-p_E||² - 2q(h-p_F) = C_E,                    (2)
    (h-p_F)² - 2 q_E·(z-p_E) = C_F,                  (3)
    ||q_E||²=R².                                    (4)

Every marked neighbor satisfies them, and (2),(3) imply the actual physical unit-sphere equation by their α,β combination. For each fixed center, the real locus of (2),(3) is the intersection of its physical unit sphere and a proper quadratic surface. Properness follows because the degree-two part of (2) is horizontal rank two, not proportional to the positive-definite full metric. Thus the real locus is a bounded-degree curve with at most O(1) complex components, and at most O(1) isolated real points outside real-dense curve components.

## 3. Uniform two-point multiplicity for distinct horizontal projections

We prove a geometric multiplicity bound for *all real* solutions of (2),(3),(4), not just K-neighbors. Fix two points y_1=(z_1,h_1), y_2=(z_2,h_2) with z_1≠z_2. We count parameter triples (p_E,p_F,q_E) with both points on the associated curve, with the constants C_E,C_F,R²,q fixed. Each actual distinct center belongs to one such parameter triple, and a triple determines that center by the block formula above.

### Case q=0

Equation (2) is a fixed-radius horizontal circle centered at p_E; C_E>0 whenever there are full-span neighbors. The two distinct z values determine at most two possible p_E. For a fixed p_E, put u_i=z_i-p_E, so ||u_i||²=C_E. If u_1,u_2 are independent, the two equations

    2q_E·u_i=(h_i-p_F)²-C_F

determine q_E uniquely as a vector-valued polynomial of degree two in p_F. Its leading coefficient is nonzero, since both linear pairings with u_i have leading coefficient 1/2. Then ||q_E||²=R² is a nonzero polynomial of degree four (positive leading coefficient), giving at most four p_F and q_E pairs. If u_1,u_2 are dependent, distinctness and equal nonzero norm imply u_2=-u_1. Adding their equations gives

    (h_1-p_F)²+(h_2-p_F)²=2 C_F,

at most two p_F values. For each, the linear pairing with nonzero u_1 and the norm circle determine at most two q_E. Total at most eight parameter triples.

### Case q≠0

Translate the horizontal and vertical coordinates so that the midpoints of the two fixed points in each block are the origins, and rotate horizontal axes so that

    z_1=(-d,0), z_2=(d,0), d>0;   h_1=-k, h_2=k.

Translations change p_E,p_F accordingly and leave (2)-(4) in the same form. Write p_E=(p,s), p_F=t, q_E=(u,v). Subtracting and averaging the two equations (2) yields

    p=-q k/d,
    t=(C_E-d²-p²-s²)/(2q).

Subtracting and averaging (3) yields

    u=-k t/d,
    2s v=C_F-k²-t²-2up.

Here t is a quadratic polynomial in s with nonzero quadratic coefficient, u has degree at most two, and p is fixed. With ||q_E||²=R² eliminate v for s≠0:

    (C_F-k²-t²-2up)² + 4s²u² - 4s²R² = 0.          (5)

The first square has degree eight with positive leading coefficient 1/(16q^4), while the other terms have degree at most six. Thus (5) is a nonzero polynomial, giving at most eight s values and one v for each nonzero s. When s=0, p,t,u are fixed and (4) gives at most two v. Total at most ten parameter triples.

This bound is uniform in all parameters, including vanishing R and arbitrary K.

## 4. Crossing argument with exceptional vertical fibers

For each center x, let C_x be its real curve from (2),(3). The projection (z,h)↦z has finite fibers on C_x: if q≠0, (2) determines h uniquely; if q=0, (3) gives at most two h. Therefore every irreducible complex component with infinitely many real points contains two real points with distinct horizontal projections. By Section 3, at most ten centers can contain that component. There are only O(1) components per center (proper intersection of two quadrics); hence color the graph joining centers that share any real-dense component with O(1) colors. Within each color distinct centers have no shared real-dense components. Assign every marked incidence on the curve to one such component; the O(1) isolated real points per center cost O(|B_full|).

If q≠0, any two distinct marked A points on one curve automatically have distinct z, so Section 3 bounds their co-marking multiplicity by ten. If q=0, partition the marks of each center into two types h≥p_F and h<p_F. Within either type there is at most one mark with any fixed z, by (3). Count the two types separately, even though their defining horizontal cut depends on the center. In each type any two co-marked distinct points have distinct z, hence again co-marking multiplicity at most ten.

Now apply the marked crossing lemma in [A71, Section 1](reciprocal-spherical-curves-agent71.md), exact original blob d69fb7cff09084d338211e4e97b72a0877228375. Its requirements are bounded-degree distinct irreducible projected curves with no shared components, and bounded co-marking multiplicity for each pair of distinct planar vertices. As in that proof, choose a generic linear projection from real 3-space to the plane, injective on the finite A vertices, such that the images of the finitely many distinct real-dense irreducible components in the chosen color are distinct irreducible planar curves of bounded degree. (Projection is performed in the coefficient real coordinates, or after T, equivalently.) This is possible by avoiding the proper algebraic exceptional sets for each pair of components and vertex collision. Retain only originally marked incidences. Our splitting gives precisely the required pair multiplicity even though actual unmarked pair multiplicity on vertical fibers could be unbounded. The crossing lemma, with m≤|A| vertices and N=O(|B_full|) curves, yields

    O(m^(2/3)N^(2/3)+m+N).

Sum over the constant number of colors, mark types, and q signs. This proves the theorem, with the full unbalanced form. The marked crossing argument does not require the reciprocal spherical-curve criterion on the A side; its bounded co-marking substitute is the horizontal-pair calculation above.

## 5. Normalized coefficient span

There is a useful companion to both full-span cases. If 1 is in the K-span of the Gram coefficients and the appropriate homogeneous independence holds (degree four for a simple-pencil basis, degree three for the repeated rank-two case), every full-span center itself lies in the affine K³. In the repeated case write 1=aα+bβ with a,b∈K; multiply (1) by αβ and compare degree-three monomials, giving R²=Q²=0, hence q_E=q_F=0. In the simple case the common virtual radius rational function of the previous proof equals the linear coefficient functional expressing 1: multiply by the determinant and use homogeneous degree-four independence. On each simple-spectrum pencil it has no poles, so all squared residual pole coefficients vanish; the center is its K-valued virtual center p. Thus in these normalized cases the sharper reciprocal direction criterion of the pure affine metric problem also applies.

## Scope

Together with the earlier simple-spectrum result, this establishes the generic full-span mixed unit incidence bound across *all* spectral types, with a lower independence threshold for repeated rank-two pencils. It does not bound arbitrary planar-rich centers with variable circle radii, low-degree coefficient relations outside these assumptions, or arbitrary configurations of unrestricted affine coefficient rank. No original verified-problem count change is claimed.
