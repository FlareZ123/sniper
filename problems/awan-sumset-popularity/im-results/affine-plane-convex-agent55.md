# Convex rigidity of shifted quartic pairs on affine plane curves

Agent 55, 2026-12-15. Author-level theorem for #5404, extending the affine-linear construction obstruction beyond conics. No unrestricted isolated integer multiplicity bound is claimed.

Let f(t)=t^4-10t^2. For rational affine forms x,y in two plane coordinates, let P=f(x)+f(y), identifying independent signs and exchange. Call a pair independent when its two linear parts are independent. In a family of identities on a rational plane curve, assume the common level is nonconstant and at one common real point all pairs have x^2,y^2>5.

**Theorem.** On an irreducible rational affine plane curve of degree 4 with infinitely many real points, there are at most two affine pair classes giving the same nonconstant identity. On an irreducible curve of degree greater than 4 there is at most one. Combined with [the affine-conic closure](affine-conic-closure-agent55.md) and [A9's line theorem](affine-conic-descent-agent9.md), this excludes admissible triples of rational affine-linear forms on lines, centered nonsingular conics, and irreducible plane curves of every degree at least 4 (for conics the common odd-integral hypothesis is additionally needed). Cubics and parabolic conics remain. This is a restriction on identities, not arbitrary triples at constant levels.

## 1. Binary catalecticant is positive semidefinite

Write a homogeneous binary quartic as Q(X,Y)=q0 X^4+4q1 X^3Y+6q2 X^2Y^2+4q3 XY^3+q4 Y^4. Its catalecticant is the symmetric matrix

    C(Q) = [[q0,q1,q2], [q1,q2,q3], [q2,q3,q4]].

For Q=(aX+bY)^4, C(Q)=v v^T with v=(a^2,ab,b^2), so C is PSD and rank one when the form is nonzero. For the degree-four part of an affine pair polynomial P, C is a sum of at most two such matrices. Its rank is two precisely when the two linear parts are independent; rank one means all nonconstant forms have a single direction. For a finite positively weighted convex combination of such P, the kernel of the leading catalecticant is the intersection of the individual kernels. Equivalently, every individual square vector lies in the range of the combined catalecticant. This follows by testing quadratic forms on a kernel vector (sum of nonnegative weighted squares equal zero).

Suppose an independent pair polynomial P0 is a positively weighted convex combination of pair polynomials P_i:

    P0 = sum_i lambda_i P_i, lambda_i>0, sum_i lambda_i=1.

Write P0=f(a L+c)+f(b M+d) with independent rational linear coordinates L,M and nonzero a,b. The range assertion says every nonconstant form of every P_i has square in the span of L^2,M^2; its LM coefficient vanishes, hence its direction is L or M. (We can choose coordinates L,M before forming the catalecticant.) Thus the right side is a weighted mixture of univariate shifted quartics in L or M and possibly constants.

## 2. A sharp coefficient/variance identity

In the L direction, let the varying forms in the mixture be a_j L+c_j with a_j!=0, and let w_j be the positive mixture weight lambda_i of the pair containing it. Repeated forms are included with multiplicity. Put n=sum_j w_j, B=c/a, B_j=c_j/a_j. Comparing the L^4 and L^3 coefficients of P0 with the mixture gives

    sum_j w_j a_j^4=a^4,
    sum_j w_j a_j^4 B_j=a^4 B.

Comparing L^2 (f(a L+c) has L^2 coefficient 6 a^4 B^2-10 a^2) and using the first two equations gives

    10(sum_j w_j a_j^2-a^2)=6 sum_j w_j a_j^4(B_j-B)^2 >=0.    (1)

Hence S=sum_j w_j a_j^2>=a^2. Another exact square sum is

    0 <= sum_j w_j(a_j^2-a^2)^2
       = a^4(1+n)-2a^2 S <= a^4(n-1).                       (2)

Therefore n>=1. The identical argument in the M direction gives n_M>=1. Each P_i has at most two nonconstant forms, so n+n_M<=2; both equal one and equality holds in (1),(2). Every P_i must have exactly two nonconstant forms, and for each L-direction form a_j^2=a^2 and B_j=B. Consequently it is aL+c or its negative. Similarly every M-direction form is bM+d or its negative.

**Convex rigidity lemma.** If the polynomial of an independent pair is a positive convex mixture of pair polynomials, every varying form in every summand agrees up to sign with one of its two forms, and all summands have two varying forms. Each summand is therefore one of just three possible pair classes: the middle independent pair (one each), or a duplicated pair (both copies of one of the two forms). The weighted average count in each direction is one.

If P0 is dependent (rank one leading catalecticant) instead, all mixture summands have the same single direction by Section 1. If all represent the same nonconstant level on a curve not contained in a line, then their univariate polynomials in that direction are identical (the coordinate takes infinitely many values). A9's rational affine-line uniqueness under simultaneous strict positivity then identifies their pair classes. If P0 has rank zero, all forms are constant by PSD and the common level is constant, excluded.

## 3. Uniqueness for a polynomial identity on the whole plane

If two distinct pair classes give the identical polynomial P and one is independent, apply the convex rigidity lemma with the two polynomials as an equal-weight mixture whose result is the independent pair. Every summand's forms belong to its two independent directions, and its own count vector is (1,1). The other summand's count vector must also be (1,1) because the average count is (1,1); all forms coincide up to signs and exchange. If both dependent, their directions agree by the leading catalecticant equality, and A9's line theorem applies at the common strictly positive point. The nonconstant hypothesis excludes both constant. Thus equality of full polynomials identifies pair classes.

## 4. Degree-four curve

Let C(X,Y) be a rational irreducible polynomial of total degree 4 defining the curve. If two pair polynomials give the same identity on the infinite real locus, C divides their difference. Indeed if C and that difference were coprime over Q, they would also be coprime over the algebraic closure (a common factor would have a full Galois orbit giving a rational common factor), so Bezout gives only finitely many intersections. The same applies to a nonconstant identity on any infinite real arc. Since the polynomial difference has degree at most 4, every such pair polynomial is of the form P_ref+k_i C with rational k_i.

If there were three distinct pair classes, Section 3 makes their full polynomials distinct. Order their real coefficients k_i. The middle polynomial is then a strict convex combination of the two extremes. If the middle pair is dependent, Section 2's rank-one argument gives a single class. If it is independent, convex rigidity makes each extreme either that same class or a duplicated pair. Distinctness forces the two extremes to be (u,u) and (v,v) up to signs, where u,v have independent linear parts, and the middle (u,v). Equality of their levels on C implies

    f(u)-f(v)=(u^2-v^2)(u^2+v^2-10)=0 on C.

Both factors are rational polynomials of degree at most 2, and the product is nonzero (independence). An irreducible degree-four C cannot divide either factor, contradiction. Thus at most two classes.

## 5. Degree greater than four

Every difference has degree at most four, so divisibility by C implies it is the zero polynomial. Section 3 gives uniqueness. This argument also applies if the curve is given by any infinite subset whose rational vanishing ideal has no nonzero polynomial of degree at most 4.

## 6. Scope and residual

No assumption of centeredness, real compactness or nonsingularity is needed for the degree-four/high-degree theorem. Rational coefficients and common strict positivity enter only via A9's affine-line theorem; the independent convex rigidity calculation itself is purely real and holds with any fixed positive shift h in f(t)=t^4-2h t^2.

For degree three, differences can be C times nonconstant affine linear polynomials, not just scalars, so the convex-collinearity argument does not automatically apply. This is the remaining affine-plane identity case. For any triple of rational polynomial/rational-function pairs whose six coordinates lie in a common three-dimensional affine span of two rational functions, its image is an irreducible plane curve (or a plane-dominant image), and the above combined results restrict simultaneous-admissible triples to degree-three or parabolic-conic images. For conics not centered in the original coordinates, a rational affine translation centers any conic with nonsingular quadratic part; parabolas (rank-one quadratic part) are a separate case, not covered by the centered H=5 theorem. Hence the full residual also includes parabolic conics. No assertion is made for arbitrary higher affine span, isolated integer representations, or Q1 itself.

[Scalar checks](../sims/AffinePlaneConvex55.lean) check the coefficient identities and four-term weighted square sum algebra, not the entire convex/geometric argument. Independent review pending.
