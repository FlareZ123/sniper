# Exact quinary height-four spectrum for every n >= 7

Author-level companion to AJNZ §5. For every integer n>=7,

    U_{1,n}(5) + U_{1,4}(5) is representable over F_(5^m) iff m>=2n.

The only quinary heights n>=4 not settled by this theorem are 4,5,6. The result is not the whole original question and does not add a counted original.

## Reduction

Use the [line-avoiding nonsplit-quadric transfer](elliptic-quadric-height-four-agent101.md) and [twisted-cover theorem](twisted-quadric-height-four-agent101.md). Write E=F25, F=F5. A smooth geometrically integral (d,d) curve over the algebraic closure, descending under conjugation and swap of the two rulings and having no E-points, provides the exact spectrum for n=2d-1,2d, d>=2. The Riemann-Roch argument and m>=2n obstruction are in that proof. The previously proved trace–norm family provides all positive d in 5N+6N, including every d>=20. Below 20 it provides 5,6,10,11,12,15,16,17,18. The new constructions provide d=4,7,8,9,13,14,19.

## A direct (4,4) curve

Represent E as F[w]/(w²+w+1), encode a+bw as a+5b, and use the following 3x3 matrix H, rows and columns indexed from 0:

    3   7   5
    21  4  15
    24 12   1

Let G(U,V)=sum H_ij U^i V^j with the natural bidegree-(2,2) homogenization, and take G(x²,y²)=0, of bidegree (4,4). The matrix is Hermitian under w→w^5, so the equation descends to the nonsplit quadric. The projective square-image in P¹(E) is

    {0,1,2,3,4,5,6,10,12,15,18,20,24,infinity}.

The literal check of all 196 pairs in this set gives no zeros of G.

Smoothness has a short exact certificate. In the V direction G=A(U)V²+B(U)V+C(U), with ascending coefficient lists A=[5,15,1], B=[7,4,12], C=[3,21,24]. Its discriminant D=B²-4AC is [8,22,22,0,19], derivative D'=[22,19,0,11], and

    D * [19,8,11] + D' * [8,8,8,11] = 1

as polynomials over E. Thus its discriminant is squarefree and has nonzero top coefficient. For finite U where the quadratic has distinct projective roots, its V derivative in some affine chart is nonzero. At a repeated root (including infinity), not all A,B,C can vanish because that would make D vanish to order at least 2. In a chart where the repeated root is finite and leading coefficient nonzero, completing the square shows that a simple discriminant zero gives nonzero U derivative. At U=infinity the homogeneous discriminant is nonzero. This proves G smooth everywhere, without a Groebner computation.

The four restrictions to U=0,infinity and V=0,infinity have discriminants 8,19,22,11, all nonzero; the four corner values are 3,5,24,1, all nonzero. Consequently G crosses each axis transversely and avoids the axis corners. Pull back along (x,y)→(x²,y²), a tame cover branching only along the four axes. Away from the axes the pullback is etale over G; on a single branch axis the derivative in the other coordinate stays nonzero by transversality. There are no intersections over axis corners. The pullback is smooth and still transverse to the axes, and has no E-points. Smooth positive bidegree forces geometric integrality by the component intersection formula a_i b_j+a_j b_i: disjoint components with total degrees positive in both rulings cannot exist.

In particular another pullback along (x,y)→(x²,y²) gives d=8, preserving smoothness and point avoidance. More generally the same argument applies to h(x),h(y) with h=z^k if 5∤k, h=z^k+z otherwise; the latter has derivative 1, degree k and only possible branch value infinity. Both fix 0,infinity and all critical values are among those axes, so every positive multiple of d=4 works.

## Five further exact rational covers

Use f=P/Q defined over F and projective involution T(z)=(a z+b)/(c z-a). The following strings list polynomial coefficients **constant first**, with a digit for each coefficient in F. B is a homogeneous branch form B(Y,Z) of degree L=2d-2, represented by B(Y,1). Its leading zero terms are omitted when its degree is smaller than L.

|d|P|Q|(a,b,c)|B(Y,1)|
|--:|--|--|--|--|
|7|02322221|32401304|(0,1,3)|3123204144221|
|9|1422213411|2243444432|(1,0,1)|40342204420402224|
|13|20000342102021|0134434213|(2,1,2)|0302132211422230341422|
|14|214341442031411|2341413301114|(2,1,4)|32110000124024100013020313|
|19|00430403420213204441|42100242431224202244|(2,1,4)|0302014314201420043440134112310323343|

Each involution is invertible, has real F coefficients and hence bar(T)=T=T^(-1). For each row a full exact evaluation of the 26 points of P¹(E) gives two disjoint images f(P¹(E)) and T f(P¹(E)); see the supplied Lean rows for all projectively normalized image values (infinity encoded 25). It remains to exclude common branch values over the algebraic closure, not just over E.

The certificates have the following structure.

- Bezout coefficient polynomials give UP+VQ=1, and deg P=d>=deg Q. Thus the rational map has degree d and no base point, including infinity.
- W=P'Q-PQ' is nonzero. A supplied residue F0 and quotient J satisfy Q F0-P=WJ. If W vanishes at a finite point t, then Q(t) cannot vanish, because P,Q coprime. Its branch value is f(t)=F0(t). In particular all finite poles are simple.
- To show B(F0,1) divisible by W, start with r=0 and process the digits b_i of B from highest to lowest. Each supplied quotient and remainder satisfies r F0+b_i=W t_i+r_new. The final remainder is zero. Thus every finite critical value satisfies B=0.
- If the source infinity is critical, equivalently P_(d-1)Q_d-P_d Q_(d-1)=0, the supplied check evaluates B(P_d,Q_d)=0. This covers the remaining branch value.
- Put B^T(Y,Z)=B(-aY-bZ,-cY+aZ), using the adjugate matrix. A second Bezout identity shows B(Y,1),B^T(Y,1) have no common finite root. At least one has degree L, so they have no common infinity root either.

Consequently the branch sets of f and T∘f are disjoint globally. The fiber product f(x)=T f(y) is smooth, since at each point one of the maps is etale; its equation has bidegree (d,d) and no basepoint component. Positive bidegrees and smoothness imply geometric integrality as above. It descends under conjugation and ruling swap because T is an involution. The disjoint point images ensure no E-points. The geometric transfer therefore applies to each of the five degrees.

Together with the trace–norm family and d=4,8 above this covers every integer d>=4, and hence every n>=7. The proof does not assert nonexistence for n=4,5,6.

## Exact reproducibility

Two files, checked locally with Lean 4.36.0-rc2, ordinary kernel decide only:

- [QuinaryCurve101.lean](../sims/QuinaryCurve101.lean), blob e170c1e85dded83901d68e59d65eda10cfa884a7: eight declarations, irreducibility of the literal quadratic field modulus, Hermitian symmetry, discriminant, Bezout, axis and corner data, exhaustive square coverage and all 196 values.
- [QuinaryQuadric101.lean](../sims/QuinaryQuadric101.lean), blob 49a15b24666194ebec6b2fde416e1aa87601d214: 15 declarations, exactly three for each degree (image checks, branch-core and branch-disjoint certificates). Polynomial coefficients are packed base 65536; convolution and the sums of two products have raw coefficients strictly below the base, because each literal coefficient is <=4 and all lengths in these certificates are below 100. Thus integer multiplication plus digitwise mod 5 faithfully gives polynomial multiplication. The congruence check terminates after all digits, not after a potentially truncating prefix.

All 23 passed, standard Lean axioms only, no native_decide or sorry. An initially slow full homogeneous substitution was replaced by the equivalent short Horner congruence chain. The finite computations are kernel checked, their field and algebraic-geometric semantics and the Riemann-Roch transfer are mathematical prose. Independent mathematical review and scoped priority analysis remain necessary. No new original-problem count.
