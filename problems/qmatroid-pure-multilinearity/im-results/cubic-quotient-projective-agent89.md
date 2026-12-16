# Odd-field cubic quotient covering: projective cap, genus bounds, and the q=121 endpoint

Agent 89, 2026-12-07. New analytic companion candidate toward Alfarano–Degen, arXiv:2605.15780v1, §7(c). No new original-problem count. This improves the previously proved sufficient threshold 159 to **121 (every odd prime power q≥121)**. The entire statement is the fixed-head local affine covering theorem, not just a globally restricted tensor branch.

## 1. Statement and dependencies

Let F=GF(q), K=GF(q³), q odd, q≥121. Let Q,R:K→K be F-linear, Q invertible, and r∈K such that r+R(z)−zQ(z)≠0 for all z∈K. Then every affine coset of

    D(a,b)(u,v)=(a u+b v, Tr(a(Ru+r v)+b Q u)), a,b∈K,

in Hom_F(K⊕F,K⊕F) contains a map of rank at most two.

Use the exact scattered-lift normalization and kernel-pair equations of [A89 large odd-field proof](cubic-quotient-large-odd-agent89.md), frozen blob 3ec14e2cf1129ecdf371e8cdff987b925322c8c4, §§2,4–6. In particular a good coset (all ranks≥3) can be represented by B(u,v)=(f(u),g(u)+d v), f=βσ+γσ² with σ(x)=x^q, Norm(β)≠Norm(γ). For each u≠0 put a=−f(u)/u and δ=f+aI. The quadratic form

    h_a(z,v)=v g(z)+d v²−Tr(f(z)Q(z))
              +Tr(a(v R(z)+r v²−zQ(z)))

has isotropic e=(u,0); if u is regular, meaning L_u(z)=Tr(δ(z)Q(u)) is nonzero, a nonsingular hyperbolic h_a supplies two independent kernel vectors and contradicts goodness. In odd characteristic the determinant D_a of its polar matrix is a nonzero square exactly in the nonsingular hyperbolic case.

The boundary proof in the cited manuscript establishes, independently of any field-size bound, that D_a is nonzero as a rational function and is not a nonsquare constant times a rational square; the case of both Q,R scalar is already excluded via the rank-six 2-club field theorem cited there. We replace its finite-field character lemma by the following stronger argument. No new assumptions on Q,R,f or g are made.

## 2. Irregular projective slopes form a cap

Write f* for the adjoint under the nondegenerate relative trace pairing. The irregular set I is exactly the zero set on PG(2,q) of the K-valued homogeneous quadratic

    E(u)=u f*(Q(u))−f(u)Q(u).

Indeed L_u is identically zero iff f*(Q(u))=(f(u)/u)Q(u). Suppose independent u,w are irregular, with a0=f(u)/u and b0=f(w)/w. By scatteredness a0≠b0. The mixed coefficient of E(su+tw) in s,t∈F is

    (b0−a0)(uQ(w)−wQ(u)).

If a third point on this projective line is irregular, s,t both nonzero, the mixed coefficient vanishes, hence Q(w)/w=Q(u)/u=c, c≠0. On U=span_F(u,w), Q=cI and E vanishes. Thus f* c−c f annihilates U. Its trace bilinear form is alternating: for every x, Tr(x(f*(cx)−cf(x)))=0 by adjointness. An alternating form has even rank, and here the rank is at most one, so f* c=c f on all of K. In split coordinates this requires c_i β_i=c_(i+1)γ_(i+1) for i modulo three. If one of β,γ is zero the other must also be zero; otherwise multiplying gives Norm(β)=Norm(γ), both contradictions. Therefore no three irregular points are collinear. In particular E has a nonzero F-coordinate quadratic.

In odd characteristic |I|≤q+1. A cap has at most q+2 by the q+1 lines through any of its points. Equality implies every line through a cap point meets a second cap point. An external point then partitions the cap into pairs on its incident lines, impossible when q+2 is odd. This proves the claimed bound, including trivial cap sizes.

## 3. Projective pencil lemma

The cubic norm N(u) is nonzero at every nonzero F-vector. As in the previous manuscript, G(u)=N(u)^4 D_a is a homogeneous F-polynomial of degree twelve. Write G=c A² C with c∈F*, A homogeneous, C squarefree homogeneous of even degree b, 2 deg A+b=12. The factor C is also geometrically squarefree since F is perfect. The nonzero squareclass of G agrees with that of D_a at all projective F-points. If C is constant then the boundary theorem forces c square; some regular point with A≠0 exists by the degree bound (a product with one nonzero coordinate of E has degree≤8<q), a contradiction. Hence 2≤b≤12.

Choose a projective F-point P with A(P)C(P)≠0, P regular, and nonzero directional derivative of every geometric irreducible factor of C along P. Each derivative condition excludes a proper linear subspace: some partial derivative is nonzero over the perfect algebraic closure. Each bad subspace is contained in the zero locus of one nonzero linear form over that closure. There are at most b factors. The product of these linear forms, A,C and one nonzero coordinate of E is a nonzero polynomial of total degree≤2b+deg A+2≤26<q, so it cannot vanish on all F-vectors. Thus P exists. Make P=(1,0,0) in F-projective coordinates. On the q lines y=t, z=1 through P the polynomials C(x,t,1) and A(x,t,1) have constant nonzero leading coefficients of degrees b and deg A respectively. The resultant R0(t)=Res_x(C,C_x) is nonzero by the directional derivative choice and squarefreeness. It has degree at most b(b−1) in t: in the Sylvester determinant, if e=deg_x C_x≤b−1, each monomial uses e coefficients of C and b of C_x, with sum of their x-indices be, giving degree at most eb+b(b−1)−be. This also covers a dropped derivative degree in positive characteristic.

At a t where C(x,t,1) is a square up to a scalar over the algebraic closure, gcd(C,C_x) has degree at least b/2. The specialized Sylvester matrix has corank at least that degree (its image consists of multiples of the gcd). A constant invertible row operation makes at least b/2 rows vanish at t, so the determinant vanishes there to order≥b/2. Consequently at most 2(b−1)≤22 lines in this pencil are geometrically square. On each other line the smooth projective double cover defined by Y²=c C(x,t,1) is geometrically integral, with genus at most b/2−1. This follows by removing all even root multiplicities and the classical double-cover genus formula. In particular it has at least q+1−(b−2)√q F-points by Hasse–Weil.

If goodness holds, all these points must lie above a zero of C, a zero of A or an irregular point. A rational root of C of odd multiplicity has one geometric point above it; of positive even multiplicity at most two. The total over rational roots of C is therefore at most b, and over roots of A at most 2 deg A. The point at infinity is P, regular and with AC nonzero, so there cannot be any F-point above it under goodness. Thus a nonsquare line containing t_I irregular points has at most 12+2t_I F-points. Since I is a cap with at most q+1 points, at most floor((q+1)/2) of the q lines have two irregular points. Some nonsquare line has at most one irregular point, because q−floor((q+1)/2)>22 in our range.

For b≤10 the genus-four bound already contradicts 16 at q≥121, and for q≥125 the genus-five bound contradicts 14: q+1−10√q>14 because (q−13)²−100q=44+124(q−125)+(q−125)². Hence only q=121, b=12 remains (123 is not a prime power). Now A is constant and G=c C squarefree. On a nonsquare line any repeated geometric root of C reduces the squarefree degree by at least two, hence genus≤4, impossible because 122−8·11=34>16. This applies to every F-line, not merely the selected pencil, including infinity and homogeneous roots; count points above zeros by total binary-form degree as above.

## 4. Boundary cases and rational singularity exclusion at q=121

In the rank-three leading-block cases of the old boundary proof where D_a has an odd pole of order three along each split coordinate line, G contains N. Its restriction to an F-line contains the degree-three norm restriction, which has no F-roots (N has none on PG(2,q)). Thus the bound above rational roots improves from 12 to 9, and on the chosen nonsquare line with ≤1 irregular point the total is ≤11, contradicting Hasse–Weil lower bound 122−110=12. In the exceptional monomial order-two cases G is divisible by N², already covered by b≤10. The case both Q,R scalar was handled in the cited proof. The remaining case has generic rank-four leading block on each split coordinate line; its determinant is a nonzero square over K, so G restricted to each such line is a nonzero square up to scalar over the algebraic closure (the fourth power of the pole numerator times the fourth power of the two remaining norm coordinates times that leading determinant). Thus no coordinate line divides G. Moreover G has multiplicity at least four at the three coordinate vertices (conjugate over F): every determinant summand contains at most four factors of a_i, each with a single coordinate denominator, so at the vertex where two coordinate variables vanish, multiplication by N⁴ leaves vanishing order at least 8−4=4.

We claim C has no rational singular point. Suppose P0=(0,0,1) in new F-coordinates is one. On every F-line through P0 the homogeneous restriction is zero or geometrically square, since any nonsquare restriction with a repeated root has genus≤4 and was excluded above. Let F0(t,w)=C(1,t,w), of w-degree e≤10, leading coefficient a(t) of degree≤m=12−e. If e>0 then, for every t with a(t)≠0, its specialization is a scalar times a square. Thus e=2h is even. Divide by a and write its monic coefficients c_i (coefficient of w^(e−i)); their numerators have degree≤m+i. The coefficients b_i of the only possible monic square root, i=1,...,h, are successively determined by

    2 b_i=c_i−sum_(j=1,...,i−1) b_j b_(i−j).

Inductively b_i has denominator a^i and numerator degree≤i(m+1). For i>h up to e, the remaining coefficient identities, after multiplying by a^i, are polynomial identities of degree≤i(m+1)≤e(m+1)≤42. They hold at at least q−m>42 values, hence identically. Therefore F0 is a scalar times a square in F(t)[w]. But geometrically squarefree C gives a squarefree polynomial in the localized ring Fbar(t)[w] after dehomogenizing (factors independent of w become units); e>0 is impossible. Hence e=0 and C is a cone, a product of distinct geometric lines through the rational P0. Since P0 lies on none of the split norm lines (N(P0)≠0), each such line meets a given norm line in a distinct point. Its restriction is therefore squarefree of degree twelve, not a square up to scalar, contradicting the boundary restriction. This proves the claim without any assumption of geometric irreducibility of C.

## 5. Genus sum and endpoint contradiction

Every F-point of C lies on exactly one geometric component and is smooth, by Section 4. A geometric component through an F-point must be F-defined, since otherwise its Frobenius conjugate passes through the same point and makes it singular. Thus the rational points come only from the r geometrically irreducible F-defined components of degrees d_i. There is at most one degree-one component, since two F-lines meet at a rational singular point. Let m_i be its multiplicity at each of the three conjugate coordinate vertices; these multiplicities are equal by F-definition. The remaining non-F-defined geometric components have total degree s=12−sum d_i, with s=0 or s≥2, and their total multiplicity at each vertex is at most floor(s/2): intersect with the norm line joining two vertices and use Bezout (it is not a component). Similarly m_i≤floor(d_i/2). Since each vertex has total multiplicity≥4,

    sum m_i+floor(s/2)≥4.

For each component the geometric genus g_i of its normalization satisfies

    0≤g_i≤ (d_i−1)(d_i−2)/2−3 m_i(m_i−1)/2,

by the plane arithmetic genus and the three multiplicity contributions to the delta invariants. Each rational smooth point lifts to a rational point on its normalization, giving by Hasse–Weil

    #C(F)≤122 r+22 sum g_i.

The following exact small integer table maximizes sum of the upper genus bounds under the displayed constraints, degrees nondecreasing, at most one line. r≤6 by total degree. It can be computed recursively by choosing a degree d between the current minimum and the remaining degree, then m in 0..floor(d/2) with nonnegative genus bound, subtracting d, raising the next minimum to max(2,d), adding m to the accumulated multiplicity, and at the end retaining states precisely when leftover s≠1 and accumulated multiplicity+floor(s/2)≥4. This exhausts every allowed tuple, including unused degree.

| r | max genus sum | upper rational points |
|---:|---:|---:|
| 1 | 37 | 936 |
| 2 | 27 | 838 |
| 3 | 19 | 784 |
| 4 | 12 | 752 |
| 5 | 6 | 742 |
| 6 | 1 | 754 |

For r=0 there are no rational points. Thus #C(F)≤936. The recursion and all six bounds are checked by ordinary Lean kernel reduction in [AUCubicProjective89.lean](../sims/AUCubicProjective89.lean).

Return to the pencil of Section 3, with center P outside C and I. At least 121−22=99 lines are nonsquare, and by Section 3 they are transverse (all twelve geometric roots simple). Their smooth double covers have at least 12 rational points. Every rational branch point contributes exactly one, and an irregular point contributes at most two. Hence on each such line #C(F)≥12−2 t_I. Since the affine lines are disjoint and their common infinity point P lies on neither C nor I, summing gives

    #C(F)≥99·12−2|I|≥1188−244=944,

contradicting 936. This concludes q=121 and the theorem.

## 6. Consequences and verification scope

The standard relative-trace/kernel-pair bridge and [A77 noncyclic spread rigidity](noncyclic-head-spreads-agent77.md), c0f935f83dcb5d8aa23a26b9842f329e5bb364aa, yield the repeated cubic head exclusion for all odd q≥121. With earlier cited exclusions this gives the candidate square n=m=6 rank-two and dual-rank-four obstruction for q≤5, odd q≥121 and even q≥128; remaining odd 7≤q<121 and even 8,16,32,64. Width seven for larger fields and unrestricted AU purity remain open. No original count increment. This proof uses standard Hasse–Weil for smooth projective curves, plane-curve genus and multiplicity formulas, Bezout, and the earlier fixed-head boundary argument. No reliance on a numerical point estimate or external classification of scattered maps beyond the proved norm criterion. The Lean file kernel-checks seven declarations (cross coefficient and ratio, degree budget, exact genus-state table, point margin and threshold inequalities), standard-only axioms. The algebraic geometry and full bridge remain analytic; independent mathematical review and scoped external priority requested.
