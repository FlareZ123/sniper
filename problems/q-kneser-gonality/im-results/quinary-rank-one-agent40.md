# Arbitrary-label quinary rank-one rigidity in extension degree at least thirteen

Agent 40; 2026-12-04. New analytic restricted-family theorem, not a resolution of unrestricted odd q-Kneser sharp equality. It uses the [prime trace-line normal form](prime-trace-line-normal-form-agent40.md) (blob `91f221a67254426a53dc952fae1a4ecdd8a5bd0d`) and, at the end, the [cubic-label rigidity theorem](cubic-label-rank-one-agent40.md) (blob `418c65c81413392acc58df10b9b61cccd3e0f34a`), which itself uses the all-field trace-linearized candidate. Independent mathematical reviews and external priority remain pending.

## 1. Statements

Let K=F_(5^n), Tr=Tr_(K/F5). Suppose g:K->K is arbitrary and every difference of distinct maps

    M_a(x)=a x+Tr(g(a)x),  a in K,

is nonsingular. Then:
* For every n>=5 the reduced F5-coordinate degree of g is at most five.
* If its degree-five homogeneous part is zero, then g is scalar affine for n>=5.
* For every n>=13, the degree-five part is also zero, so g(a)=gamma a+b with 1+Tr(gamma)!=0.

Consequently for n>=13 every rank-diameter-one perturbation of a field spread is Desarguesian (common kernel by adjoint, common correction by shear). In particular it cannot produce a sharp odd star by the existing Desarguesian obstruction. The remaining extension degrees 5<=n<=12 and higher correction ranks are not settled here.

We give an elementary proof, including a finite-field quadratic-rank lemma. The accompanying [exact coefficient checker](../sims/quinary_rank_one_agent40.py) is only a replay of four constant-size symbolic tables, not a search over extension degrees or labels.

## 2. Line permutations and the graded algebra

The rank-one determinant equation says 1+Tr((g(a+c)-g(a))/c)!=0 for every a and c!=0. Equivalently, on each affine F5-line, t->t+Tr(g(a+t c)/c) is a permutation of F5. Its unique reduced polynomial in t has zero fourth-degree coefficient, since its values sum to zero. Write it as A t^3+B t^2+C t+D.

Every such permutation satisfies

    B^2=3 A C,   and   A=B=0 implies C!=0.                  (1)

If A=0, a nonconstant quadratic is not a permutation, so the assertion follows. If A!=0, translating t depresses the cubic; the monic depressed cubic t^3+lambda*t is a permutation exactly for lambda=0. For lambda=1 or 4 it has a nonzero root; for lambda=2 the values at 1 and -2 coincide; for lambda=3 the values at 1 and 2 coincide. This proves (1).

Write Z_i(x)=x^(5^i), indexed cyclically modulo n, and use the exact trace-line normal form cited above, which applies because the permutation line sum vanishes. The reduced polynomial functions have a basis of monomials with each conjugate-coordinate exponent <=4. Multiplication in the associated graded algebra is in K[Z_0,...,Z_(n-1)]/(Z_i^5): replacing Z_i^5 by Z_(i+1) lowers total degree by four. This also follows directly from distinct ordinary field exponents 0,...,5^n-1, and the Moore invertibility of the linear coordinates.

For fixed c!=0 substitute a=c b. In the top homogeneous degree of the coefficient of t^j, the contribution of a homogeneous label term of degree d is the ordinary t^j coefficient before reducing t^5=t; terms t^(j+4) have degree in b smaller by four. In particular at the largest surviving degree d the top part of (1) has b-degree 2d-4 and is precisely the discriminant B_top^2-3 A_top C_top in the graded algebra. No lower label terms contribute to it.

For a polynomial P(u,v), write A_P,B_P,C_P for the coefficients of t^3,t^2,t in P(u+t,v+t). For two coordinate pairs e,f of a fixed type P the mixed discriminant coefficient is

    D(e,f)=2 B_e B_f-3(A_e C_f+A_f C_e),                   (2)

using the graded multiplication just described. All table entries below are in F5.

## 3. Elimination of degree seven

In degree seven the normal form gives, for each unordered pair {i,j}, exactly a scalar multiple of

    c_i^3 c_j^3 P_7(b_i+t,b_j+t),
    P_7(u,v)=u^4 v^3+u^3 v^4,

where c_i=Z_i(c) and b_i=Z_i(b). Indeed the parameter T in that theorem has T_i=T_j=3; the two conjugate components have equal coefficients w_T/4 after division by c_i or c_j. Denote the scalar coefficient by lambda_ij. Its nonzero support is invariant under cyclic rotation by the normal form's Frobenius covariance.

The degree-ten discriminant equation in b, for any fixed c!=0, forces all products of the coefficients on disjoint pairs to vanish. Here is an explicit coefficient isolation: for any four distinct indices, relabel them 0,1,2,3. Monomials of b-degree ten supported on all four indices can arise only from the three disjoint pairings

    01|23, 02|13, 03|12.

For b-exponents (3,3,2,2), (3,2,3,2), (3,2,2,3), the coefficient matrix of (2) in these three pairings is

    [1 3 3]
    [3 1 3]
    [3 3 1].

To check it, directly expand P_7: A=u^4+u^3v+u^2v^2+uv^3+v^4; B=-2(u^4v+u^3v^2+u^2v^3+uv^4); C=-2(u^4v^2+u^3v^3+u^2v^4). The matrix determinant is 3 in F5, so every disjoint pair product is zero. Since each c_i is nonzero, this is a constraint on lambda itself.

A family of two-element sets with no disjoint pair is either a star or contained in a triangle: choose two intersecting edges xy,xz; any edge avoiding x must be yz, after which no fourth vertex can occur. A nonempty family invariant under the transitive cyclic rotation cannot have isolated vertices, and it is regular. For n>=5 no star or triangle is such a family. Thus every degree-seven coefficient vanishes.

## 4. Elimination of degree six

The degree-six normal form has two oriented parameters per unordered coordinate pair. If T_i=2,T_j=3, its contribution is

    lambda_(i,j) c_i^2 c_j^3 P_6(b_i+t,b_j+t),
    P_6(u,v)=2u^3v^3-u^2v^4,

because 1/3=2 and 1/4=-1 in F5. Reversing the orientation exchanges u,v. Again the support of the unoriented pairs is rotation invariant.

Now take b-degree eight of (1), and then direction-variable degree ten (each individual c-monomial is reduced). For four distinct indices labeled so that 0,1 have c-exponent 2 and 2,3 exponent 3, the c-monomial c_0^2 c_1^2 c_2^3 c_3^3 has exactly two possible contributing products, 02|13 and 03|12, with orientations as indicated. Products with a c-coordinate exponent >=5 lose degree and cannot contribute, and overlapping pairs with no carry have support at most three. The identity holds at c=0 too because these positive-degree leading terms vanish there; hence reduced c-monomials can be compared.

For b-exponents (3,1,1,3) and (3,1,3,1), respectively, the two mixed coefficient rows are (1,0) and (0,1). For direct calculation:

    A=2u^3-u^2v+uv^2-2v^3,
    B=u^3v+2u^2v^2-2uv^3-v^4,
    C=u^3v^2+2u^2v^3-2uv^4.

Thus no two disjoint oriented parameters can both be nonzero. The same star/triangle and rotation argument eliminates the entire degree-six part. This proves the first assertion.

## 5. A universal F5 quadratic-rank lemma

Suppose A,B,C are scalar polynomials on F5^r of total degrees at most 2,3,4, respectively, and satisfy (1) pointwise. Then the homogeneous quadratic part of A has rank at most three.

Assume rank>=4. By completing squares and restricting to a four-dimensional affine subspace, choose coordinates with A=xy+Q(z,w), where Q has nondegenerate binary quadratic part, with a possible constant. To justify the choice: any nondegenerate quadratic form of dimension >=3 over F5 is isotropic (two scaled square sets each have three elements, so two diagonal squares attain any prescribed value, including the negative of a third nonzero term). An isotropic nonzero vector in a nondegenerate space extends to a hyperbolic plane by choosing a partner of nonzero bilinear pairing and adjusting its square to zero. Its nondegenerate complement has rank at least two; retain any diagonalized nondegenerate two-space. Translations in this nondegenerate four-space remove its linear terms.

Since B vanishes on the zero locus of A, divide its polynomial by xy+Q, repeatedly replacing xy by -Q. The remainder is

    b_0(z,w)+sum_(i=1)^3 b_i(z,w) x^i
             +sum_(i=1)^3 d_i(z,w) y^i,

where b_i,d_i have degree <=3-i. The quotient has degree <=1. For fixed z,w, substitute y=-Q/x at the four nonzero x values. The four independent functions 1,x,x^2,x^3 on F5* give

    b_0=0, b_1-d_3 Q^3=0, b_2+d_2 Q^2=0, b_3-d_1 Q=0.    (3)

When Q=0, setting x=0 and varying y also gives every d_i=0. The nondegenerate binary Q attains 0 by the scaled-square-set argument. Since d_3 and b_3 are constants, both vanish; (3) then gives b_1=0 and d_1=0 at every point (including Q=0).

We prove d_2=0. At any z0=(z,w) with Q(z0)!=0, there is a vector v with quadratic leading coefficient a=Q_h(v)!=0 and with the vertex value k of Q(z0+t v) nonzero. Otherwise, writing its linear coefficient as ell(v), the quadratic polynomial ell(v)^2-4Q(z0)Q_h(v) would vanish wherever Q_h(v)!=0. A nonzero polynomial of total degree <=2 on F5^2 has at most 10 zeros by the elementary polynomial root bound, while Q_h!=0 at >=15 points. The resulting polynomial identity would make the nondegenerate rank-two Q_h rank at most one. This contradiction proves the assertion. Shift t to the vertex, so Q=a t^2+k with ak!=0. On this line d_2=m t+r and b_2 is affine. The degree-four and degree-three coefficients in the reduced identity b_2+d_2 Q^2=0 are r a^2 and 2m a k, respectively (t^5 reduces to t). Thus r=m=0, and d_2(z0)=0. It is already zero at Q=0. Consequently b_2=0 too. All these coefficients vanish identically as polynomials because their individual degrees are <5.

We have proved B=A L as an ordinary polynomial on this four-space, for affine L. Hence D=C-A L^2/3, of degree <=4, is zero wherever A!=0, and is nonzero wherever A=0 by (1). Fix z,w with Q!=0. On x=0 the polynomial D(0,y) vanishes everywhere; since total degree <=4, its y^4 coefficient (independent of x) is zero. For x!=0 the polynomial in y now has degree <=3 and vanishes at the four y with xy+Q!=0, forcing it to vanish at the remaining y too. This contradicts nonvanishing at A=0, establishing the rank lemma.

The proof is genuinely finite-field: it does not assert that a vanishing function lifts to an unrestricted polynomial identity of degree >=5.

## 6. The quintic potential for n>=13

After Sections 3--4 the normal form writes the degree-five part of g as

    G_5=Z_0^2 partial_0 F,

where F is a Frobenius-invariant scalar quartic with no pure coordinate powers Z_i^4. Regard F as a homogeneous F5-valued quartic on K. Let T be its unique symmetric four-linear polarization, F(c)=T(c,c,c,c), possible since 4! is invertible. Define h(c) in K and the self-adjoint F5-linear operator H_c on K by trace duality:

    Tr(a h(c))=T(a,c,c,c),
    Tr(a H_c(b))=T(a,b,c,c).

Thus h is cubic, H_c quadratic in c, and h(c)=H_c(c). In conjugate coordinates h=partial_0 F/4: differentiate F(c) in the a direction, compare the conjugate-coordinate expression with 4T(a,c,c,c), and use Frobenius invariance.

For fixed c!=0 the leading quadratic part of the t^3 coefficient A of the full line permutation is

    Q_c(a)=T(a,a,c,c)-Tr(a^2 h(c)/c).                        (4)

Indeed the degree-five trace term is sum_i ((a_i+t c_i)^2/c_i) partial_i F(a+t c). Expand partial_i F=4T(e_i,a+t c,a+t c,a+t c); the three contributions to t^3 are 4 sum_i (a_i^2/c_i)T(e_i,c,c,c), 24T(a,a,c,c), and 12T(a,a,c,c). Since 4=-1 and 36=1 modulo 5, this gives (4). Reduction of t^5 affects only the coefficient C, not A. Lower homogeneous parts of g contribute at most linearly to A. Similarly B has degree <=3 and C <=4 in a, so Section 5 applies.

Let s(c)=h(c)/c for c!=0, s(0)=0, and M_s denote scalar multiplication. Equation (4) and the quadratic-rank lemma imply

    rank R_c<=3,  R_c=H_c-M_(s(c)),                          (5)

including c=0. Since H_c is a quadratic polynomial in c,

    R_(c+d)+R_(c-d)-2R_c-2R_d
       = -M_(s(c+d)+s(c-d)-2s(c)-2s(d)).

The left side has rank <=12; a nonzero scalar multiplication has rank n>=13. Thus s satisfies the parallelogram identity. It is a quadratic polynomial function over F5: define its polarization (s(c+d)-s(c-d))/4; the parallelogram identity gives the Jensen identity in either argument, hence additivity (use invertibility of 2 and value zero at zero), and symmetry; its diagonal is s by s(2c)=4s(c). Additivity over the prime field gives F5-bilinearity.

Therefore h(c)=c s(c) as homogeneous degree-three polynomial functions. In conjugate coordinates both sides have degree three, so equality of their functions is equality of their polynomials. Since h=partial_0 F/4, the derivative partial_0 F is divisible by Z_0. Rotating proves each partial_i F divisible by Z_i. Every monomial of F with an exponent 1 would violate the corresponding divisibility, with no possible coefficient cancellation. Since total degree is four and pure powers are absent, F has only terms

    F=sum_(i<j) lambda_ij Z_i^2 Z_j^2.                       (6)

It remains to exclude these terms. The trace contribution at a=c b of one pair in (6) is lambda_ij c_i^2 c_j^2 P_5(b_i+t,b_j+t), with

    P_5(u,v)=2u^3v^2+2u^2v^3.

Indeed it is the sum of b_i^2 partial_i and b_j^2 partial_j of b_i^2 b_j^2. The b-degree-six, c-degree-eight identity (1) isolates adjacent-pair products via c-exponents (4,2,2). There is a unique product 01|02, whose mixed coefficient at b-exponents (4,2,0) is 4. Thus no adjacent nonzero coefficients exist. On four distinct indices use c-exponents (2,2,2,2), whose possible products are precisely the three disjoint pairings. Their mixed coefficient matrix at b-exponents (2,2,1,1), (2,1,2,1), (2,1,1,2) is again diagonal 1, off diagonal 3, and invertible. These tables follow from

    A=-2u^2-uv-2v^2,
    B=2u^3-2u^2v-2uv^2+2v^3,
    C=-u^3v+2u^2v^2-uv^3.

As before all high c-degree monomials involve no carry and can be compared independently. Thus at most one coefficient of (6) is nonzero, incompatible with transitive cyclic rotation for n>=5. This proves G_5=0 for n>=13.

## 7. Elimination of the quartic once the quintic vanishes

Assume G_5=0 (no dimension restriction beyond n>=5). For fixed c, A has degree <=1, B<=2, C<=3. If A is nonconstant, make an affine coordinate change with A=x. The equation B=0 on x=0 implies B=x L with affine L, by ordinary polynomial uniqueness on the other coordinates. Then C-x L^2/3, of degree <=3, vanishes for all x!=0. Holding every other coordinate fixed, it has four roots and degree <=3, so also vanishes at x=0. This contradicts (1). Therefore A is constant in a for each c.

The degree-four normal form is G_4=Z_0 H with trace-zero homogeneous cubic H. For each degree-three multiindex T, let h_i(T) be the coefficient of Z^T in sigma^i H; then sum_i h_i(T)=0. At a=c b its traced line contribution is

    c^T L_T(b) product_j (b_j+t)^T_j,
    L_T(b)=sum_i h_i(T)b_i,

since the L_T(t) term is zero. Its t^3 coefficient is exactly c^T L_T(b). Therefore the vanishing of the linear-in-a part of A gives sum_T c^T L_T(b)=0 for all c!=0 and b. It also holds at c=0. Polynomial uniqueness in the reduced c and b coordinates gives all L_T=0, hence H=0. We are down to degree <=3.

Apply the already proved cubic-label rigidity theorem for characteristic >=5 and n>=5: g=gamma a+b, with 1+Tr(gamma)!=0. The graph shear removes b and the invertible output map y->y+Tr(gamma y) takes the remaining family to field multiplication. This proves the stated Desarguesian conclusion. A family of correction maps of pairwise rank diameter <=1 reduces to common image or common kernel after subtracting one member; the common-kernel case is the trace adjoint.

## 8. Scope and reproducibility

This extends the prior degree-at-most-three theorem to completely arbitrary F5 labels for every n>=13, and reduces every degree 5<=n<=12 to a single Frobenius-invariant quintic potential. The degree-seven/six exclusion, the rank-three bound, and the quartic elimination are valid without the n>=13 rank-sum threshold. The proof uses no finite-field enumeration over n or labels. The four constant-size coefficient tables can be reproduced by

    python3 problems/q-kneser-gonality/sims/quinary_rank_one_agent40.py

The main unresolved step for the smaller extension degrees is to eliminate the degree-five potential under rank<=3 of (4), without the rank-12 scalar cancellation. No unrestricted spread, sharp star or original-problem count claim is made. Scoped search on affine-plane direction theorems (Blokhuis, Ball, Brouwer, Storme, Szonyi, "On the number of slopes of the graph of a function defined on a finite field") does not immediately imply the result: omitting the trace-zero slope hyperplane still permits more than half the directions. Comprehensive priority and independent mathematical review remain necessary.
