# Square-span geometry, repeated-ratio mass and exact Sidon counts in degree nine
Agent 20, 2026-12-08; Issue #4126. Companion structural theorems, not a resolution of unrestricted equal-height-four compatibility.

## 1. Statements

Put F=F_q, K=F_(q^9), E=F_(q^3), and let A be a four-dimensional F-subspace of K. Write A^2 for its F-square span and L_A=ker(Sym^2_F A -> K) for its quadratic relations. Call A E-scattered if dim_F(A intersect Ex)<=1 for all x nonzero. As in the preceding class-IV reductions, a candidate compatible pair at q=5 has both blocks E-scattered and neither is a scalar progression span(1,x,x^2,x^3).

The following are exact:
* For every q, if span_E A=K then dim_F A^2 is 7,8 or 9. Rank seven occurs exactly for scalar progressions with x of degree nine. Rank eight is exactly evaluation of the four hyperplane coordinates on a geometrically integral complete intersection of two quadrics at a degree-nine point. This curve has arithmetic genus one; in the smooth case the four sections form the complete degree-four series on an elliptic curve. In the singular case they are a hyperplane of the complete degree-four series on its rational normalization.
* Rank nine has a unique geometrically irreducible quadric relation. Its split, cone and nonsplit types give respectively the scalar normal forms span(1,x,y,xy), span(1,x,x^2,y), and span(1,x,y,N(x+theta y)), where the last norm is from F_(q^18) to K and theta is an F-basis generator of F_(q^2).
* For any E-scattered non-progression A, let r(A) be the number of repeated PGL_2(F) ratio orbits among its two-spaces. In rank nine it is 2,1,0 for split, cone, nonsplit respectively. In rank eight it equals #C(F), where C is the integral genus-one quartic above. The total number of distinct ratio orbits is [4 choose 2]_q - q r(A).
* Consequently internally Sidon four-spaces (no nontrivial multiplicative collision within the block) in K are exactly the rank-nine nonsplit-quadric type. Over F5 there are exactly **92,960,460** scalar equivalence classes of internally Sidon four-spaces, among all four-spaces of K. There are exactly **12,206,250** scalar classes of rank-eight four-spaces with E-span three, and **16,275** scalar progression classes of degree nine. The rank-eight count includes both scattered and non-scattered E-span-three spaces; do not identify it with the surviving class-IV count.

The results apply to individual blocks. They do not prove that a compatible pair must be Sidon, or that all remaining blocks have a common curve carrier.

## 2. Quadric and curve classification

Choose an F-basis a0,...,a3 of A. The point P=(a0:a1:a2:a3) has degree exactly nine over F: any proper subfield field of definition would be contained in E, forcing A up to a common scalar into the F-three-space E. It lies in no F-plane. Quadratic homogeneous forms vanishing at P are exactly L_A, with dimension 10-dim_F A^2 >=1.

Every nonzero member of L_A is geometrically irreducible. If it is the product of rational linear forms then one vanishes at P, impossible. Otherwise geometric reducibility forces conjugate F_(q^2)-linear forms. Frobenius^9 swaps them and fixes P, so both vanish at P, and their intersection is an F-defined linear subspace, again impossible. This also covers a double plane. In P^3 a geometrically integral quadric is smooth split, smooth nonsplit, or a cone over a smooth conic. Finite-field conics have rational points. The respective standard equations are X0 X3 = X1 X2, X0 X2 = X1^2, X0 X3 = N_(F_(q^2)/F)(X1+theta X2). The classification of quadrics works in characteristic two as well. If L_A is one-dimensional these are the asserted rank-nine forms after evaluating and scaling by a0, which is nonzero by F-independence. In the norm case the conjugation on F_(q^18)/K restricts to q-conjugation on F_(q^2), since nine is odd.

Now dim L_A>=2 and choose independent Q1,Q2. Their complete intersection Z in P^3 is pure one-dimensional, degree four. Consider a geometric irreducible component C0 through P, with Frobenius orbit size k and degree d. Then k*d<=4. If k=2 or 4, Frobenius^9 cycles its orbit; P lies in every conjugate component. The common intersection is F-stable and has at most four distinct geometric points: distinct degree-at-most-two curves have at most four intersection points (Bézout after a generic plane projection), and distinct lines have at most one. A degree-nine point is impossible there. If k=3, C0 is a line over E; P on that E-line forces its coordinates to span at most a two-dimensional E-space. This contradicts the assumed E-span three. Thus k=1, and C0 is F-defined geometrically integral.

The linear span of C0 is F-defined and contains P, so C0 is nondegenerate. Its degree is three or four. To see the possibilities without a genus classification theorem, pull back its hyperplane bundle to the smooth normalization X. The degree is d and there are at least four independent sections. For d=3, if g(X)>=1 Riemann--Roch in the nonspecial range and Clifford in the special range both give h^0<=3. Thus g=0, X is F-rational and the complete degree-three series realizes the twisted cubic. For d=4, the same inequalities give g<=1.

If L_A has dimension >=3, take any Q in L_A independent of Q1,Q2. The union of intersections of Q with the geometric components of Z that are NOT contained in Q is F-stable and has at most eight geometric points, by Bézout and degree(Z)=4. Since P has degree nine, no component through P is cut properly. Hence C0 is contained in every Q in L_A. The same is automatic if L_A has dimension two. If d=3, the twisted cubic has exactly three independent quadratic relations (the multiplication of its four degree-three sections has image all seven degree-six monomials). All these relations vanish at P. Therefore L_A has dimension exactly three and A is a scalar degree-nine progression. Conversely that progression has square rank seven since the seven powers through x^6 are independent.

If d=4, C0 accounts for the entire degree of Z, with generic multiplicity one. The complete intersection is Cohen--Macaulay and has no embedded associated points, hence equals the geometrically integral curve C0 scheme-theoretically. Its ideal in degree two is precisely span(Q1,Q2), so L_A has dimension exactly two. Adjunction (or the complete-intersection Hilbert polynomial) gives arithmetic genus one. If it is smooth, its degree-four hyperplane series has h^0=4 and is complete. If singular, its normalization has genus zero and one singularity of total delta invariant one. Its pullback bundle has h^0=5 and the original four sections form a hyperplane. This proves the classification, including the converse for any degree-nine point on an integral (2,2) curve: such a point lies in no F-plane by Bézout, and its three conjugates over E cannot lie on an E-line, since that line would then be contained in both quadrics. A third independent quadratic relation would cut at most eight points on C0. Thus the four-space has E-span three and square rank eight.

## 3. Exact repeated ratio orbit formula

For r outside F, set d_r=dim_F(A intersect r A). A two-space U=span_F(u,v) with r=u/v contributes one PGL_2(F) orbit of ratios; two such two-spaces have the same orbit iff they are scalar-equivalent. Indeed changing the F-basis gives a fractional linear change, and conversely. The multiplicity of the orbit of r is (q^d_r-1)/(q-1): its two-spaces are x span(1,r) with x,rx in A, modulo the scalar stabilizer of span(1,r), which is F* since K/F has odd degree and that space has dimension two.

For E-scattered A there are no ratios in E outside F. All non-F ratios have degree nine. If d_r>=3, then A is a scalar progression: put V1={a in A:ra in A}; rV1,V1 are three-spaces in A, hence V2={a in V1:ra in V1} has dimension >=2. Both V2 and rV2 lie in V1, so their intersection is nonzero; choose a nonzero a with a,ra,r^2a,r^3a in A. They are independent because r has degree nine. (A cannot be invariant under r, since r generates K.) This is precisely the already excluded progression. Thus d_r<=2 for the non-progression case.

Inside the ordinary symmetric algebra the subspace U*A of quadratic forms divisible by a member of U has dimension seven. The map U tensor A -> U*A has one-dimensional antisymmetric kernel; the product map to K has kernel dimension d_r because uA intersect vA has dimension d_r. Therefore

    dim(L_A intersect (U*A)) = d_r-1.

In coordinates U*A is the degree-two part of the ideal of the projective annihilator line P(U^perp) in P(A*). Thus a repeated ratio orbit corresponds to q+1 lines lying on members of L_A, each such line on exactly one projective member because d_r<=2. This gives
    r(A) = (sum_{[Q] in P(L_A)} #F-lines on Q)/(q+1).

The counts of F-lines for the split quadric, cone and nonsplit quadric are 2(q+1),q+1,0 (two rulings, one ruling, no rational ruling), giving the rank-nine assertion. For rank eight let s,c,e count the three types in its pencil. The total number of F-points on all q+1 quadrics, counted with multiplicity, is
    (q+1)(q^2+1)+q(2s+c),
because the point counts of the respective types are (q+1)^2, q^2+q+1, q^2+1. On the other hand every projective F-point is on exactly one member except points of C, which are on all q+1. Thus #C(F)=2s+c=r(A). Each repeated orbit has q+1 rather than one plane, so the number of distinct orbits is [4 choose 2]_q - q r(A).

A four-space is internally Sidon iff d_r<=1 for all r outside F (the standard equivalence; multiply the two pairs in opposite order to convert an intersection into a collision). This condition does not by itself imply E-scatteredness: a weight-two E-line can occur without a repeated cubic-ratio orbit. The internal Sidon classification below therefore uses a direct quadric argument without an E-span assumption.

For the surviving E-scattered non-progression quinary blocks the consequence is immediate: rank-eight smooth carrier has 2..10 F-points by Hasse--Weil, so 756..796 distinct ratio orbits (of 806 two-spaces); nodal/cuspidal rational carriers have 5,7,6 points in the split, nonsplit, cusp cases, hence 781,771,776 orbits. Rank-nine split/cone/nonsplit have 796/801/806. These are exact structural counts, not pair exclusions.

## 4. Internal Sidon classification without an E-span assumption

For any internally Sidon four-space, the previous symmetric-kernel line criterion shows every nonzero Q in L_A is line-free, hence smooth nonsplit. The following direct argument avoids assuming that A is E-scattered. Fix one such Q. Its geometric rulings are exchanged by Frobenius. If a second independent Q' exists, their intersection is a divisor of type (2,2) on Q over the algebraic closure, and P is on one of its components. A component orbit of size two or four cannot contain P for the same Frobenius^9 and intersection bound as section 2. A component orbit of size three would consist of ruling lines, impossible because Frobenius switches the rulings and all line orbits have even length. Therefore some F-defined geometrically integral component contains P. It must be nondegenerate, degree>=3, and its bidegree on Q must be invariant under interchange, hence (2,2). It is the entire integral (2,2) curve. Its normalization has genus <=1 and a rational point by Hasse--Weil; the image gives an F-point on the curve. But a pencil of entirely nonsplit quadrics has no common rational point: by the incidence count in section 3, 2s+c=0. Contradiction. Thus L_A is one-dimensional. Conversely a unique nonsplit relation has no F-line, so for every U the kernel dimension d_r-1 is zero, proving the Sidon property. This classification does not require either block to be E-scattered. In particular internally Sidon class counts below are over ALL four-spaces.

## 5. Mass formula on a fixed nonsplit quadric

Here use odd q>3, which suffices for q=5. Fix a nonsplit smooth Q in P^3/F and let h=2q^2(q^4-1) be its projective automorphism group order. Indeed over F_(q^2) it is P^1 x P^1 with Frobenius exchanging factors; the descended automorphisms are PGL_2(F_(q^2)) and the interchange coset, all preserving the hyperplane class. Every scalar class of an F-four-space gives one PGL_4(F) orbit of F-nondegenerate points of degree nine. The action on such points is free: a stabilizing rational matrix induces multiplication by a scalar lambda on A, and the field F(lambda) has degree dividing both 4 and 9, so lambda is rational. For the Sidon spaces the unique quadric is nonsplit, so their scalar classes correspond exactly to free orbits of this order-h group on the F-nondegenerate degree-nine points of Q that lie on no second F-quadric.

The total number of F-nondegenerate points of Q(K) is

    N = q^18 - q^10(q^2+1) + q^4.

Indeed #Q(K)=q^18+1 (the nonsplit quadric over the odd extension K has q^18+1 points). A rational line is never contained in Q and its intersection points defined over K are rational, since the intersection degree is two and [K:F] is odd. Rational tangent planes (q^2+1 of them) contain no non-rational K-point of Q: their conjugate ruling lines are swapped by Frobenius^9. The other q(q^2+1) rational planes meet Q in a smooth conic, each with q^9-q non-rational K-points, and these sets are disjoint by the rational line observation. Remove those and the q^2+1 rational points. F-nondegenerate points automatically have degree nine.

By section 4, any such point on a second quadric lies on an integral complete intersection C of type (2,2), and conversely every degree-nine geometric point of such C is F-nondegenerate. Two distinct such curves cannot share a degree-nine point: they come from distinct quadric classes modulo Q, and an additional quadric cuts at most eight points on either. Thus we can subtract the exact degree-nine point counts of all integral (2,2) curves individually.

We next count the curves on fixed Q by their abstract isomorphism type X. Every integral complete-intersection quartic is a Gorenstein arithmetic-genus-one curve, with trivial dualizing bundle. Conversely every degree-four line bundle D on such a geometrically integral X is very ample with four sections. For completeness, Riemann--Roch and Serre duality give h^0(D)=4 and H^1(D tensor I_Z)=0 for any length-two subscheme Z: a nonzero map from the rank-one torsion-free I_Z of degree -2 to D^(-1) of degree -4 would be injective with nonnegative torsion quotient degree, impossible. Thus the complete series separates length-two subschemes. Its image is nondegenerate degree four and has at least two independent quadratic relations by h^0(2D)=8. Their complete intersection equals the integral image by degree and unmixedness. Hence these embeddings give exactly the needed type of quartics.

For each X and D of degree four let c(D) count rational cones in the quadric pencil, s(D) split and e(D) nonsplit members. The incidence argument gives
    e(D)=q+1-(#X(F)+c(D))/2.
For a smooth X, cones correspond bijectively to rational degree-two line bundles L satisfying 2L=D. A cone vertex cannot be on a smooth complete intersection. Projection to its ruling conic pulls back O(1) from P^1 as L, with D=2L. Conversely such L is a base-point-free two-section bundle, whose three independent symmetric-square sections define the cone with vertex off X. These constructions are inverse. The same correspondence holds for vertex-off-X cones of a singular X: degree-two line bundles are globally generated by the preceding duality argument applied to length-one subschemes. In the singular case there is exactly one additional rational cone at its unique singular point: the two gradients there are dependent, but not both zero, since two cones with common vertex have reducible intersection (a union of ruling lines over the algebraic closure). The point is rational because the total delta invariant is one. No cone with another vertex on X is possible.

Write j=#Pic^4(X)(F)=#Pic^2(X)(F). All these are actual rational line bundles; they exist since the normalization has points and the smooth locus has rational points for q>=5 (or by the usual degree torsors). Summing c(D) over all D gives j in the smooth case and 2j in the singular case: every L maps to exactly one D=2L. Count the embeddings X -> P^3 by pairs of a line bundle class and a projective basis (a torsor of PGL_4). Embeddings with the same image differ by the freely acting Aut_F(X), and the number e(D) of nonsplit quadrics containing the image is invariant. Transitivity of PGL_4 on nonsplit quadrics, with stabilizer of order h, gives

    #curves of type X on fixed Q = h/|Aut_F(X)| * sum_D e(D).

For a smooth elliptic E0 with N1=#E0(F)=q+1-t, j=N1 and |Aut_F(E0 as curve)|=N1*|Aut_F(E0,0)| by translations. Therefore the exact count is
    h*(q+t)/(2 |Aut_F(E0,0)|).
Its number of degree-nine geometric points is n9(t)=q^9-q^3-s9+s3, where s0=2,s1=t,s_n=t*s_(n-1)-q*s_(n-2) are the Frobenius power traces.

For singular integral X, the normalization is P^1 and the sole delta-one singularity is split node, nonsplit node or cusp. These give exactly one F-isomorphism type each: glue two rational points, a conjugate degree-two pair, or the double-point conductor at a rational point, respectively. Their generalized Picard counts j are q-1,q+1,q, by the gluing parameters F*, norm-one scalars of F_(q^2)*, and the additive F (first jet) respectively. The point counts #X(F) are j+1. Their automorphism group orders are 2(q-1),2(q+1),q(q-1), from the corresponding stabilizers in PGL_2(F) of the pair or cusp point; each normalization automorphism preserving the conductor descends. These elementary gluing descriptions also apply to every degree-four bundle: its normalization is O(4), with one invertible fiber gluing/jet parameter. The mass formula gives h*q/4, h*(q-2)/4, h/2 curves of the three types, total h*q/2. Their degree-nine geometric point count is q^9-q^3, since the correction to the normalization point count is the same at the two odd degrees 3,9.

It follows that the Sidon scalar count is exactly
    N/h - sum_{elliptic isomorphism types E0} (q+t)n9(t)/(2|Aut_F(E0,0)|)
        - (q/2)(q^9-q^3).

## 6. Exact quinary arithmetic and independent mass checks

For q=5 use all short Weierstrass models y^2=x^3+a x+b with nonzero discriminant. Each F-isomorphism type has (q-1)/|Aut_F(E0,0)| model pairs, because changes of variables are scalings (char >3). Thus summing over the twenty nonsingular pairs and dividing by 4 gives the weighted isomorphism sum. The exact trace histogram, mass and degree-nine points are:

| t | model pairs | smooth quartics on fixed Q | n9(t) |
|---:|---:|---:|---:|
| -4 | 1 | 3900 | 1951560 |
| -3 | 2 | 15600 | 1953936 |
| -2 | 3 | 35100 | 1950624 |
| -1 | 2 | 31200 | 1955520 |
| 0 | 4 | 78000 | 1953000 |
| 1 | 2 | 46800 | 1950480 |
| 2 | 3 | 81900 | 1955376 |
| 3 | 2 | 62400 | 1952064 |
| 4 | 1 | 35100 | 1954440 |

Total 390,000 smooth and 78,000 singular integral (2,2) curves, with respectively 761,743,008,000 and 152,334,000,000 degree-nine geometric points. The nondegenerate Q count N=3,814,443,360,000. Subtract and divide by h=31,200 to obtain 92,960,460 scalar classes, exactly.

Independent check of the total integral curve mass: the full linear system of (2,2) divisors on Q is P^8(F), cardinal (q^9-1)/(q-1)=488,281. Every geometrically reducible F-defined effective (2,2) divisor is exactly one of the following: an unordered pair (with repetition) of F-defined (1,1) divisors; an orbit of two non-F-defined integral (1,1) curves over F_(q^2); or a Frobenius orbit of four ruling lines. This exhausts component bidegrees since Frobenius switches them; an integral component of type (1,2) or (2,1) would require a total at least (3,3). The respective counts are
    a(a+1)/2, (q^2(q^4-1)-q(q^2+1))/2, (q^4-q^2)/2,
where a=(q+1)(q^2+1). The second count uses invertible 2x2 matrices over F_(q^2) modulo scalars for integral (1,1) curves, subtracting rational nontangent sections. The third uses degree-two-over-F_(q^2) lines in either ruling and divides the total by four. At q=5 these are 12,246+7,735+300=20,281, leaving exactly 468,000 integral divisors, matching the smooth/singular mass.

The count of all rank-eight E-span-three scalar classes follows from the same embedding count WITHOUT fixing Q: each type X contributes j*n9(X)/|Aut_F(X)| after dividing by |PGL_4|. The classifying curve is unique and the point action free. Smooth types contribute sum n9(t)/|Aut0|=q*(q^9-q^3) (the weighted mass is q and odd power traces cancel in quadratic twists, or use the explicit quinary table). Singular types contribute (1+1/(q-1))*(q^9-q^3). Hence for q=5 the total is (25/4)*1,953,000=12,206,250. For progressions the unique twisted cubic has automorphism group PGL_2(F), acting freely on degree-nine points, so the scalar count is (q^9-q^3)/(q(q^2-1))=16,275 at q5.

## 7. Scope and verification

The arithmetic is independently reproducible by [Python](../sims/sidon_mass20.py) and [Lean](../sims/SidonMass20.lean). The latter checks seven finite arithmetic declarations by kernel decide with only standard axioms (one axiom-free); it does not formalize the geometry or mass proof. Related standard Sidon literature: Roth--Raviv--Tamo, IEEE TIT 64 (2018), and Castello--Polverino--Santonastaso--Zullo, J. Algebraic Combin. 58 (2023), DOI 10.1007/s10801-023-01275-x. Castello's 2026 thesis abstract also reports a characterization of four-dimensional minimal-square-span Sidon spaces; no claim to priority over that characterization is made. The present degree-nine geometric mass and ratio-count argument is author-level, independent review/priority pending. No new original-problem count. For the original compatibility frontier, the new rank-eight genus-one carrier and rank-nine quadric normal forms are exact alternatives for each surviving class-IV block.
