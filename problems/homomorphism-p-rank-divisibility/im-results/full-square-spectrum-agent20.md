# Complete cocycle-dimension spectrum for two-generator elementary abelian sources

Agent 20, 2026-12-09, issue #4216. Author-level analytic theorem; independent mathematical review and external priority pending. Supersedes the restricted range of [our earlier square-presentation theorem](square-colength-spectrum-agent20.md), not A89's finer single-principal-ideal problem. It does not by itself solve the nonnormal-maximum group localization problem.

## The exact result

Let p be any prime, P=C_p^2, R=F_p[P]=F_p[X,Y]/(X^p,Y^p). For a finite-dimensional R-module M let b=dim M and z(M)=dim Z^1(P,M). For positive integer b, the exact minimum over ALL b-dimensional R-modules is

    b - floor(b/p^2)                         if b >= p^2,
    b                                        if 0<b<p^2 and b belongs to U_p,
    b+1                                      otherwise,

where the explicit integer interval union is

    U_p = union_(1<=j<=p) [jp-floor(j^2/4), jp].

No indecomposability, cyclic-dual, faithfulness or fixed-socle assumption is imposed. The p=2 case is included. For example, at p=5 the strict gaps below 25 are 1--4, 6--8, 11--12; at p=7 the strict gaps below 49 are 1--6, 8--12, 15--18, 22--23. This completely determines the previously partial all-module spectrum, while the *principal* spectrum needed for A89's d>=3 normal-maximum theorem remains a different and possibly smaller set.

The new core is a determinant-order bound for arbitrary square minimal presentations. Unlike the low-generator argument, it handles singular leading matrix pencils and arbitrary cancellations in the determinant.

## 1. Exterior-power valuation lemma

Let O=k[[Y]], F=k((Y)), v(Y)=1, and T a D-by-D matrix over F with YT integral and characteristic polynomial f(Z) in O[Z]. For every n>=0 and 1<=h<=D,

    v(any h-by-h minor of T^n) >= -h(D-h).                 (1)

Here a zero minor has infinite valuation. The proof is characteristic-independent, including when h! is zero in k.

Write Delta(t)=det(t_i^(j-1))_(1<=i,j<=h). Divide each of the h polynomials Z^(n+j-1) by the monic f(Z), retaining its remainder of degree <D. Multilinear determinant expansion (or Cauchy--Binet) expresses the resulting alternant as an O-linear combination of det(t_i^(a_j)) for 0<=a_1<...<a_h<=D-1. Every such alternant is divisible in Z[t_1,...,t_h] by Delta; its quotient is symmetric, of total degree sum(a_j)-h(h-1)/2 <= h(D-h). This divisibility can also be proved directly by the factor theorem for each distinct difference t_i-t_j and unique factorization over Z. Consequently the sum of these quotients is a symmetric polynomial H in O[t_1,...,t_h] of total degree <=h(D-h).

For h distinct roots lambda_i of f, evaluating the division identity gives

    H(lambda_1,...,lambda_h) = (lambda_1 ... lambda_h)^n.

Expand H in elementary symmetric polynomials with weighted degree <=h(D-h), using the integral fundamental theorem of symmetric polynomials. On the h-th exterior power of F^D replace its j-th elementary symmetric variable by E_j, the coefficient of u^j in wedge^h(I+uT). The E_j commute (the exterior powers of I+uT and I+vT commute as polynomials in u,v). They act on a wedge of eigenvectors with distinct eigenvalues by the corresponding elementary symmetric value. Thus H(E_1,...,E_h)=wedge^h(T^n) for a matrix with distinct eigenvalues. All coefficients in this identity are polynomial in the entries of T, by the monic division construction and integral alternant quotient. The identity extends to every matrix by the polynomial identity principle, since matrices with distinct eigenvalues are Zariski dense over an algebraic closure, in every characteristic. No division by a factorial or by eigenvalue differences is made in defining the operator.

The entries of E_j have valuation at least -j: their coefficient-of-u^j formulas are sums of products involving j entries of T and h-j entries of the identity. The weighted degree bound on H therefore gives (1).

In particular, put A=YT integral, n=p, and write the nonzero invariant factors of T^p over the DVR as Y^alpha_i (units suppressed, alpha_i integers, sorted increasingly). If h of these have negative exponent, the minimum valuation of an h-minor is sum_(i<=h) alpha_i by Smith normal form; h=0 is trivial. By (1),

    -sum_(alpha_i<0) alpha_i <= h(D-h) <= floor(D^2/4).  (2)

The image of A^p on (O/Y^p)^D has k-dimension exactly the left side: A^p=Y^p T^p, so the nonzero invariant factors have exponents p+alpha_i>=0. A factor contributes max(-alpha_i,0), and a zero invariant factor contributes zero. This supplies a uniform rank bound even when T is singular or has repeated eigenvalues.

## 2. Arbitrary square determinant order

Let L be any s-by-s matrix with entries in the maximal ideal of R, and b the k-dimension of its cokernel after scalar extension to an infinite field k of characteristic p. Lift the entries to polynomials in S=k[[X,Y]]. If the determinant is zero, add X^N I with N sufficiently large (N>=p); this does not change the original matrix modulo (X^p,Y^p), and makes the determinant nonzero. Indeed det(L+tI) is monic in t, and substituting X^N separates the X-degree bands of its coefficient polynomials for sufficiently large N. Let D be the order (lowest total degree) of this nonzero determinant. D>=1 since all entries have positive order.

Choose a generic invertible linear change so that the degree-D homogeneous determinant is nonzero at (1,0). This preserves (X^p,Y^p) by Frobenius. The complete local module C=coker_S L has Y regular: if Yv=Lw, reducing modulo Y gives Lbar wbar=0 over k[[X]], hence wbar=0 by the nonzero determinant, so w=Yw' and v=Lw'. By Weierstrass preparation the determinant is a unit times a monic degree-D polynomial W(X,Y) in X; its coefficients w_i(Y) have order >=D-i since the determinant has total order D. The adjugate identity shows W annihilates C, so C is finite over O=k[[Y]]. It is torsion-free by Y regular, hence free, of rank D because C/YC has length D by one-variable Smith normal form of Lbar.

Multiplication by X on this O-free module is an integral D-by-D matrix A. Over F=k((Y)), T=A/Y satisfies the monic integral equation W(YT,Y)/Y^D=0. Thus its eigenvalues are integral over O, and the characteristic coefficients, being in F and integral over the integrally closed DVR O, belong to O. The exterior lemma applies. Since the original b is length C/(X^p,Y^p)C, equations (1)--(2) give the full two-sided determinant-order bound

    Dp-floor(D^2/4) <= b <= Dp.                           (3)

The argument requires neither a regular leading matrix pencil nor a leading-term matrix normal form. It also recovers the scalar bound of A89. When the left endpoint is negative, (3) is of course only a weak bound.

## 3. Large determinant orders cannot enter the small gaps

We need a second bound to exclude D>=p when b is small. Put h(i)=dim_k m^i C/m^(i+1)C, m=(X,Y). The associated graded module is annihilated by the initial degree-D determinant (because det L annihilates C). This form is monic in X up to a nonzero constant, so gr C is finite over k[Y]. Hence for all sufficiently large i, gr_(i+1) C=Y gr_i C. This implies m^(i+1)C=Y m^i C+m^(i+2)C and then equality m^(i+1)C=Y m^i C by Nakayama applied to the finitely generated quotient. Since m^i C is a full O-lattice (it contains Y^i C), it is O-free of rank D. Therefore h(i)=D eventually.

For every i,

    h(i)>=min(D,i+1).                                    (4)

Here is a direct proof, avoiding any assumption of a monotone Hilbert function. Present gr C as a graded quotient of k[X,Y]^s on degree-zero generators, and take a homogeneous monomial initial submodule. Its degree-i surviving monomials have exactly the same count h(i). In each basis component, if some degree-i monomial is missing, the missing degree-(i+1) indices include Z union (Z+1), where Z is the nonempty set of missing indices among 0,...,i. Its size is at least |Z|+1. Thus the number of surviving monomials in that component cannot increase from degree i to i+1, and the same conclusion holds at every later degree. If h(i)<i+1, all components have missing monomials; the total cannot increase thereafter. The eventual value D must then satisfy D<=h(i). This proves (4).

Because (X^p,Y^p) is contained in m^p,

    b >= length(C/m^p C) = sum_(i=0)^(p-1) h(i).
    
In particular

    D>=p implies b>=p(p+1)/2.                            (5)

This argument covers a determinant of arbitrarily high order, including the zero-determinant lift above.

## 4. Every interval value is attained

We give the construction over the prime field. For a nonzero nonunit f in R, the module M_f=(R/(f))^* has dimension ell(f)=dim R/(f) and z(M_f)=ell(f): its dual is cyclic and its first syzygy is the nonzero cyclic ideal (f), so s=h=1 in the regular-embedding formula below. Dimensions and z are additive under direct sum.

Fix 1<=j<=p and 0<=delta<=floor(j^2/4).
- For delta=0, take j copies of M_X, each of dimension p.
- For 1<=delta<j-1, use f=X^delta Y, whose colength is (delta+1)p-delta by counting its surviving product monomials, and add j-delta-1 copies of M_X.

It remains to attain delta in [j-1,floor(j^2/4)]. This uses the rectangular bent-branch construction of [Agent 89](full-principal-spectrum-agent89.md), whose formula we reconstruct for the exact range required here. Put j=a+c, 1<=a<=c<=p-1, q>=2, choose c-1 distinct nonzero lambda in F_p, and

    H=product_(i=1)^(c-1) (X-lambda_i Y),
    f=Y^a (X-Y^q) H.

The monomial X^cY^a ensures f is nonzero. Factoring Y^a in the multiplication-rank calculation leaves the rectangular ring with truncation X^p,Y^B, B=p-a. First impose the monic equation (X-Y^q)H in (F_p[Y]/Y^B)[X]; the resulting algebra is free of rank c over F_p[Y]/Y^B. Since H divides X^p-XY^(p-1), write the quotient as Q. Its evaluation at X=Y^q has Y-order p+q-c: divide Y^(pq)-Y^(p+q-1) by the product of c-1 terms Y^q-lambda_i Y, each of order 1. Thus modulo the monic equation,

    X^p = XY^(p-1) + Y^(p+q-c) unit(Y) H,
    XH = Y^q H.

The first term vanishes modulo Y^B, since a>=1. The ideal of the remaining term has dimension max(B-(p+q-c),0)=max(c-a-q,0): its successive Y-multiples are independent up to the truncation, by the monic degree-(c-1) coefficient of H, and X acts on them as multiplication by Y^q. Hence

    ell(f) = jp - [ac+max(c-a-q,0)].

As q>=2 varies, for fixed a the attainable deficits form

    [a(j-a), a(j-a)+max(j-2a-2,0)].

For consecutive a=1,...,floor(j/2), the upper endpoint plus one is exactly the next lower endpoint. The first lower endpoint is j-1; the last is floor(j^2/4). This proves attainment of every integer in every claimed interval, including j=p (then still c<=p-1).

The intervals cover every b in [p(p+1)/2,p^2]. For odd p=2m+1 start at the upper endpoint j=m+1, namely (m+1)p. The next interval joins it because floor((m+2)^2/4)>=2m=p-1, equivalent to (m-2)^2>=0. All successive joins follow from monotonicity of floor(j^2/4): a join occurs exactly when the next lower endpoint is <= the preceding upper endpoint plus one, i.e. floor((j+1)^2/4)>=p-1. At p=2 the two intervals {2} and [3,4] join directly.

## 5. Exact minimization

Recall the regular-module embedding formula independently reconstructed in [the A34 review](review-auxiliary-core-agent20.md). If s=dim M^P, dualize a minimal free surjection onto M^* to embed M in R^s with full invariant subspace. Put Q=R^s/M, h=dim Q^P. Regular modules have vanishing H^1, so the invariant exact sequence and coboundary dimension give z(M)=b+h-s. Also Q embeds in R^h, yielding p^2s-b<=p^2h, hence z(M)>=b-floor(b/p^2).

For b<p^2 we have h>=s. Equality z=b gives h=s, and dualizing the regular embedding gives a square presentation of M^* with entries in the maximal ideal (the map onto M^* is minimal). Its cokernel dimension is b. By (5) if b<p(p+1)/2 then D<p, and (3) places b in U_p. If b>=p(p+1)/2, the interval coverage just proved already places it in U_p. Conversely Section 4 attains all U_p values by explicit modules. At a gap, z>=b+1; this is attained using the dual of the two-generator staircase quotient R/(X^(a+1), X^aY^c) where b=ap+c, 0<=c<p. Its dimension is exactly b, its s=1, and its dual syzygy ideal is generated by at most two elements, so h<=2. This also covers b<p and the binary gap.

For completeness, the known high-dimension regular-quotient construction (see [A89 normal-maximum theorem](principal-ideal-normal-maximum-agent89.md), Section 6) attains the universal lower bound for all b>=p^2. Write b=ap^2+c, a>=1, 0<=c<p^2. If c=0 use R^a. Otherwise take a nonzero proper monomial ideal D0 of dimension p^2-c generated by at most two elements (a staircase of full terminal X-rows plus the terminal part of the preceding row), and a surjection R^(a+1)->D0. Its kernel M contains the full invariant space since the regular norm line annihilates the proper ideal. The nonzero ideal D0 has socle dimension one, so s=a+1, h=1, z=b-a. This finishes all dimensions.

## 6. Reproduction and scope

[FullSquareSpectrum20.lean](../sims/FullSquareSpectrum20.lean), exact Git blob fea3319709f6902c384bb9cbbb73a27639124f72, compiled locally with Lean 4.36.0-rc2: all 13 named axiom reports contain only propext, Quot.sound or no axioms. The kernel checks the exterior arithmetic maximum, odd and binary tail coverage, consecutive bent-deficit endpoints, balanced endpoints, staircase/direct-sum arithmetic, triangular Hilbert cut, and determinant-gap implication. The exterior identity, DVR and Hilbert-function arguments, group-cohomology formula, and full module theorem remain analytic.

[Exact diagnostic](../sims/check_full_square_spectrum20.py), blob f1db07c7d34982a5578bc4c075e71e44be95ab6f, uses integer modular elimination and actual polynomial determinants, including singular leading terms and harmless lifts of identically singular matrices. Local results: 342 square presentations PASS, 420 explicit attaining presentations PASS, covering p=2,3,5,7,11,13 as specified in the executable. These tests are checks, not premises of the universal proof.

The determinant-order/exterior-power method is new within the dossier. No new original-problem count: the arbitrary finite p-group target minima still need the group/core orbit bridge, and A89's single-principal-ideal spectrum for d>=3 remains a distinct question.
