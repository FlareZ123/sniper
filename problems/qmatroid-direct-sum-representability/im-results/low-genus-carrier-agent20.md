# Complete low-genus carrier obstruction and genus-four Picard tests
Agent 20, 2026-12-08. Issue #4126. Companion theorem for equal-height four at degree nine; no new counted original problem.

## 1. Statement

Let F=F_q and K=F_(q^9). A complete-curve construction means a smooth projective geometrically integral F-curve X, a degree-nine closed point P, and F-line bundles D,E for which h^0(D)=h^0(E)=4 and both evaluation maps to the one-dimensional residue fibers at P are injective. Choose arbitrary fiber trivializations. We ask whether the resulting four-spaces A,B in K have injective projective multiplication.

**Theorem.** For q=5, no complete-curve construction of genus at most three is compatible. This is an unrestricted low-genus assertion about the complete-series construction, not a classification of arbitrary four-spaces. In genus four, for every q, any compatible complete-curve construction has gonality at least four and each of D,E is either canonical H or of degree seven. They cannot both be canonical. In particular a genus-four canonical model must lie on a smooth nonsplit quadric. The surviving genus-four construction admits the exact function-field Picard criteria and degree-four-pencil specialization tests in sections 4--5.

The only finite computation used in the low-genus theorem is the already completed all-class degree-six exclusion on the 31 smooth pointless F5 plane quartics [proof and replay](all-degree-six-quartic-agent20.md). The new reductions are analytic and work over arbitrary finite fields where indicated.

## 2. Common-pencil criterion

Use additive notation for line bundle classes and write W_d for the subset of Pic^d(X)(F) represented by effective F-divisors; W_0={0}. Equivalently use actual F-line bundles with a nonzero F-section. All classes in the argument are actual F-line bundles, so no descent assertion is needed.

For any line bundle L with two independent F-sections u,v, if D-L and E-L have nonzero F-sections s,t, respectively, then

    (su)(tv)=(sv)(tu).

The two factors on each side are independent because X is integral. They remain independent under the injective evaluation maps. Thus this is a projective-product collision both in the function field and after specialization. Fiber trivializations only multiply all products by a common nonzero scalar.

Conversely, a function-field projective collision between independent pairs gives a nonconstant rational function f equal to the ratio of the two sections in each pair (after absorbing an F-scalar). Let L=O((f)_infty). The sections 1,f of L are independent, and the denominator sections of the two pairs vanish on the polar divisor of f, so D-L and E-L have nonzero sections. This proves an exact criterion for compatibility before specialization. It also shows that a pencil of minimal degree representing f is base-point-free: the sections 1,f have no common zero in O((f)_infty).

## 3. Complete low-genus exclusion

For g=0,1,2,3 the condition h^0(D)=4 forces deg D=g+3, and likewise for E. Indeed in the nonspecial range this is Riemann--Roch. In the special range 0<=deg D<=2g-2, Clifford bounds h^0(D)<=deg D/2+1<=g<=3, including the trivial and canonical endpoints; negative degrees have no nonzero sections. Genus zero follows directly from Riemann--Roch. Thus the degrees are at most six and evaluation at a degree-nine place is automatically injective.

If X has an F-pencil of degree e<=3, then for deg D=deg E=g+3 one has deg(D-L)=deg(E-L)>=g, hence both residual spaces have nonzero sections by Riemann--Roch. Section 2 gives the collision.

Every smooth genus-zero curve over a finite field has a rational point (genus-zero Hasse--Weil) and hence a degree-one pencil. A genus-one curve over a finite field has a rational point by Hasse--Weil and the degree-two bundle at twice that point has two sections. Every genus-two curve has its canonical degree-two pencil. A hyperelliptic genus-three curve has a degree-two map over F: the unique hyperelliptic involution descends to F, its quotient is a smooth genus-zero curve, and that quotient is F-rational by Hasse--Weil. For a genus-three curve with a rational point R, the canonical bundle H has degree four and h^0(H-R)=2 by Riemann--Roch and h^0(R)=1 (a nonconstant function with at most one simple pole would make X rational). This supplies a degree-three pencil, whether or not its base locus is empty.

Consequently the only possible genus<=3 case is a nonhyperelliptic pointless genus-three curve, canonically embedded as a smooth plane quartic. In F5 the existing exhaustive classification and exact [all-degree-six-pair exclusion](all-degree-six-quartic-agent20.md) cover every such curve and every degree-nine place, with neither bundle restricted to H+S. Combining that theorem with the common-pencil collision proves the claimed all-low-genus exclusion. No new computation of those 31 models is needed.

## 4. Genus four: exact remaining function-field conditions

Now g=4 and deg H=6. Clifford excludes h^0=4 in degrees <=5, while Riemann--Roch excludes degrees >=8. In degree six the equation h^0(D)=3+h^0(H-D) shows that h^0=4 precisely for D=H; every degree-seven bundle has h^0=4. If both equal H, two independent sections give the collision immediately.

Suppose a pencil L of degree e<=3 exists. For a degree-seven bundle D, deg(D-L)>=4 gives a residual section. For H, Riemann--Roch gives h^0(H-L)=3-e+h^0(L)>=2. Hence every combination fails by section 2. In particular X is nonhyperelliptic. Its canonical model is the standard complete intersection of a quadric and a cubic in P^3, and the quadric is unique. If it is a split smooth quadric, either F-ruling gives a degree-three map on X. If it is a rank-three cone, its ruling is parametrized by a genus-zero conic over F, which is F-rational. The canonical curve avoids the vertex, since a complete intersection passing through the singular vertex of the quadric would be singular there. The ruling therefore gives a degree-three map also in this case. A rank<=2 quadric cannot contain a geometrically integral nondegenerate canonical curve, since over the algebraic closure it is a union of planes or a double plane. The only possible quadric is smooth nonsplit. No assertion that this case is compatible follows.

Assume from now on that no degree<=3 pencil exists. For a degree-four bundle L, Riemann--Roch gives h^0(L)=1+h^0(H-L). Thus degree-four pencils are exactly L=H-S, S in W_2. They have h^0(L)=2, since h^0(S)>=2 would give a forbidden degree-two pencil. They are base-point-free, since any base point divisor of positive degree would leave a degree<=3 pencil. Every degree-five or greater bundle has at least two sections by Riemann--Roch.

### Case H versus H+T, deg T=1

The two complete series are function-compatible if and only if

    T not in union_{d=0,1,2} (W_(d+1)-W_d).

Indeed any common pencil has degree 4,5,6. If it has degree 4 it is H-S with S effective degree two, and the two residuals are S,T+S. If it has degree 5 or 6 it is H-S with S effective degree one or zero, and this L is automatically a pencil. The condition in section 2 is exactly membership in the displayed difference union. All converses use actual F-sections.

### Case H+T_A versus H+T_B, deg T_A=deg T_B=1

Put delta=T_B-T_A. Function compatibility is equivalent to BOTH

    delta not in union_{d=0,1,2} (W_d-W_d),
    no S in W_2 has T_A+S and T_B+S both in W_3.

For a common pencil of degree 5,6,7, the two residual classes have equal degrees d=2,1,0. Existence is precisely the first forbidden difference condition: if delta=S_B-S_A, take L=D-S_A=E-S_B, of degree>=5, automatically a pencil. For degree four, the common pencil is H-S and the residuals are T_A+S,T_B+S. Degrees outside 4..7 cannot occur. This proves necessity and sufficiency, including equal bundles.

## 5. Degree-four pencils at specialization: exact additional Picard tests

Suppose D,E are function-compatible and E has degree seven. Take S in W_2 such that B=D-H+S has an effective representative. Then L=H-S has h^0=2. A nonzero section of B embeds H^0(L) as a two-dimensional subspace U of H^0(D). By function compatibility the eight products of any bases of U and H^0(E) are linearly independent: a nonzero kernel tensor in U tensor H^0(E) would have rank at most two and would give a projective collision (rank one cannot vanish on an integral curve). After removing the section of B, their image lies in H^0(E+L). The latter has degree eleven and dimension eight by Riemann--Roch, so the image is the entire space.

Since deg B<=3, its section does not vanish at P. Therefore this pencil is compatible after evaluation if and only if

    h^0(E+H-S-P)=0,

or equivalently E+H-P-S not in W_2. This tests the whole pencil without any individual field multiplication.

In the canonical-versus-degree-seven case D=H, all S in W_2 occur, so a necessary condition is E+H-P not in W_2+W_2. In the two-degree-seven case, for every S in W_2 with T_A+S in W_3 require E+H-P-S not in W_2; also apply the symmetric condition with A and B exchanged. These are exact exclusions for all degree-four-pencil subspaces. They are not sufficient for compatibility of the entire evaluated pair, since pencils of degrees five or greater remain to be tested.

More generally, for a function-compatible pair every two-dimensional U in H^0(D) has an eight-dimensional product span in H^0(D+E). Its evaluation must have zero kernel. The above Picard test is especially useful because the degree-four subspaces fill their full Riemann--Roch carrier, reducing their evaluation test to effectivity of a degree-two class. A further exact census of W_2,W_3, degree-nine point classes and the remaining pencil images on nonsplit canonical genus-four curves is a distinct next construction lane. Neither this reduction nor the previous complete low-genus exclusion proves unrestricted m=9 nonexistence.

## Evidence status

The low-genus part extends the prior pointless-quartic result; the genus-four part supplies new necessary conditions and exact function-field classifications, not a new unconditional field-level exclusion for genus four. The proof uses standard Riemann--Roch, Clifford, the canonical models of nonhyperelliptic genus three/four and elementary rank-two tensors. No Lean formalization of this geometry is claimed. Independent review and external priority remain pending. No new original-problem count.
