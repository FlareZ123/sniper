# All-field rank-six double-defect exclusion and cubic norm–trace surjectivity (Agent 47)

2026-12-05, issue #3953. Author-level analytic companion, not a new source-original count. Independent review and wider priority pending. The rank-six unrestricted deep-hole conjecture remains open. This manuscript eliminates every previously unresolved tag with both adjacent and parity defects zero, in every prime power and both generator orientations. It also gives an independent image-family incidence curve and a general exact cubic norm–trace existence theorem.

## 1. Setup and statement

Let F=F_q, L=F_(q²), K=F_(q³), E=F_(q⁶), sigma:x↦x^q, x_i=x^(q^i) (indices mod 6), x*=x_3. Write N=N_(E/F). A projective tag p=(a,b,c,d) in PG(3,E) is covered when it is orthogonal to the coefficient vector of a monic three-space subspace polynomial

    P_R = sigma³ - U sigma² - V sigma - W,

i.e. d=Uc+Vb+Wa. Equivalently, the E-linear three-dimensional code of q-polynomials of sigma-degree at most 3 orthogonal to p contains a nonzero map of F-rank at most 3; this is exactly a non-deep-hole tag in the rank-six incidence reduction in [the prior manuscript](rank6-deep-holes-agent47.md). The same statement with sigma replaced by its inverse follows by the identical proof with the Frobenius orientation reversed (the subfields, norms and traces are unchanged).

Define the three defects

    theta = a a* - d d*,
    kappa = a^q d - b c^q,
    eta   = a^(q²) d - b^(q²) c.

A K-line already covers theta=0. The earlier [L-line curve](rank6-restricted-incidence-agent47.md) treats kappa; below we introduce the image-family curve treating eta.

**Theorem A (complete double-defect branch).** For every q, among projective tags with kappa=eta=0, the only deep holes are the two classical endpoints and the classical progression
    (1,b,b b^q,b b^q b^(q²)), b!=0, N(b)!=1.
In particular no new three- or four-support deep hole has kappa=eta=0. The existing all-q two-support theorem is sufficient for the sparse boundary, or it can be checked directly here. For full support, this theorem is proved below without a finite-field cutoff.

**Theorem B (norm–trace existence).** For the above E,K,L, let D∈K*, s∈L*. There exists B∈E with N_(E/K)(B)=D and Tr_(E/L)(B)=s except exactly when q is odd and D=N_(L/F)(s) (viewed in F*). In the exceptional equality case for even q there is precisely one solution, B=s. For s=0, write D=A e²+B_0 ef+C f² in the F-basis e²,ef,f² of K, where e,f is any F-basis of ker Tr_(K/F). A solution exists iff the binary quadratic A X²+B_0 XY+C Y² is irreducible over F or a nonzero scalar times a square of an F-linear form. In the irreducible case there are 2(q+1) solutions and in the square case q+1. Split distinct roots give zero. This last assertion concerns homogeneous factorization, so roots at infinity are included. For D=0, only the zero element has norm zero.

## 2. The image-family incidence curve

Let Y_L=ker Tr_(E/L). A three-space containing L can be obtained from P_L=sigma²-1 by adjoining one vector with image y!=0 in Y_L. Its normalized coefficients are U=y_1/y_0, V=1, W=-U. Indeed the monic annihilator is (sigma-U) composed with P_L.

If S=im(P_R) and P_S is its monic subspace polynomial, then P_S composed with P_R=sigma⁶-1: the composition is monic of degree 6 and vanishes on all E. Comparing coefficients of sigma⁰,sigma¹,sigma⁵ in the skew-polynomial ring gives

    W'=-1/W, V'=V/(W W^q), U'=-U*.

Thus for these R the image S has coefficients (-y_4/y_3, y_0/y_2, y_0/y_1). We use all scalar multiples of S, which are still F-three-spaces. Scalar multiplication changes coefficients by U'→lambda^(q³-q²)U', V'→lambda^(q³-q)V', W'→lambda^(q³-1)W'. Put x=lambda^(-1), and substitute x=y_1 z. The resulting incidence criterion for this family is the existence of y∈Y_L*, z∈E* satisfying

    y_4 (d z_3+c z_2) - y_0 (b z_1+a z_0)=0.            (I)

Over the algebraic closure, let u_j=y_(2j), v_j=y_(2j+1) for j mod 3; sum u_j=sum v_j=0. The Dickson matrix for (I) has row i supported on columns i,i+1,i+2,i+3 modulo 6, with entries

    -a_i y_i, -b_i y_i, c_i y_(i+4), d_i y_(i+4).

Its determinant D_I has bidegree (3,3) on P¹×P¹ (three even and three odd rows); its descent is the Weil restriction Res_(L/F) P¹. Existence of an F-point of its zero curve is equivalent to coverage by (I), since for rational y!=0 the Dickson determinant vanishes exactly when the F-linear map in z is singular. Scalar changes y by L* multiply the determinant by a nonzero factor. The determinant vanishes on the same six forced grid points as the previous L-line curve: P_j=(u_j=v_j=0), Q_j=(u_(j+1)=v_j=0). To see this, at P_0 rows 0 and 1 have supports {2,3} and {3,4}, respectively; rows 2 and 3 have supports {2,3} and {3,4}, respectively, so four rows use only three columns. At Q_0 rows 1 and 2 have supports {3,4} and {4,5}, and rows 3 and 4 have supports {3,4} and {4,5}; again four rows use three columns. Cyclic shifts give all six cases. At the missing grid point (u_0=v_1=0), take y=(0,-1,1,0,-1,1). Direct block determinant expansion gives

    D_I = -(a_1 a_4 - d_1 d_4)(a_2 d_0 - b_2 c_0)(a_5 d_3 - b_5 c_3)
        = -theta^q eta eta*.

The three missing values are conjugate. Consequently the prior (3,3) curve factorization obstruction applies to D_I also: when q>=64, theta eta!=0, and the tag is uncovered, D_I must have one of the two nonvertical geometrically reducible patterns M or T described in the prior manuscript. The image-family gives another independent necessary test, not yet a full exclusion of those two patterns.

If eta=0 and the tag has full support, let A_0=d sigma³+c sigma², B_0=b sigma+a and gamma=c/a^(q²). Then A_0=gamma sigma² composed with B_0. If B_0 is singular, (I) has a witness for every y. Otherwise, substituting w=B_0(z), equation (I) becomes gamma w^(q²-1)=y_0/y_4. The right side has relative norm N_(E/L)=1. Hilbert 90 therefore shows coverage iff N_(E/L)(gamma)=1. Also B_0 is singular iff N(b/a)=1. Thus the exact image-family noncoverage condition in the full-support eta=0 branch is

    N(b/a)!=1 and N_(E/L)(c/a^(q²))!=1.                 (2.1)

For comparison, if kappa=0 the previous L-line equation
    y_0(d x_3-b x_1)-y_1(c x_2-a x_0)=0
has d sigma³-b sigma=(b/a^q)(c sigma²-a)^q. Its analogous noncoverage condition is N(b/a^q)!=1 and N_(E/L)(c/a)!=1.

## 3. Norm–trace theorem B: nonzero trace

Over an algebraic closure of F, use the three even embeddings of E (indices 0,2,4), with coordinates X_i, and their partners under *=sigma³, with coordinates X'_i. For D_i the corresponding conjugates of D, the six norm and trace coordinates reduce to

    X_i X'_i = D_i  (i=1,2,3),
    sum X_i = s,  sum X'_i = s^q.

Here s is fixed by sigma². All X_i are nonzero. Eliminate X'_i and projectivize the three X_i. The resulting affine curve is the open subset of the projective plane cubic

    (X+Y+Z)(D_1 YZ+D_2 XZ+D_3 XY) - s s^q XYZ = 0       (3.1)

where XYZ(X+Y+Z) != 0. The isomorphism recovers X_i=s times its homogeneous coordinate divided by X+Y+Z, and X'_i=D_i/X_i.

Classify reducibility over the algebraic closure. Any reducible cubic has a line factor. No coordinate axis is a component, because D_i!=0. A line factor avoiding all three coordinate vertices must meet each coordinate axis at its unique nonvertex point on the cubic, namely the point with sum of coordinates zero. It must therefore be X+Y+Z=0, which cannot divide (3.1) since s s^q!=0. A line factor through a coordinate vertex cannot contain a second vertex (a coordinate axis). For instance through [1:0:0], its intersection with X=0 must be [0:1:-1], hence the line is Y+Z=0. Substitution in (3.1) gives

    (s s^q-D_1) X Y² + (D_3-D_2) X²Y.

Thus this line occurs iff D_1=s s^q and D_2=D_3. Since the D_i are conjugates in the cyclic cubic K/F, equality of any two forces D∈F. The same proof applies to the other vertices. Hence (3.1) is geometrically integral unless D=N_(L/F)(s).

In the integral case the original norm–trace affine curve, defined over F, has a smooth projective normalization over F of genus at most 1 (its geometric function field is that of an integral plane cubic). Hasse–Weil gives at least q+1-2 sqrt(q)>0 F-rational points. No point of the normalization lying over the omitted boundary can be F-rational. Indeed the omitted geometric points of (3.1) are exactly the three coordinate vertices and the three nonvertex points on X+Y+Z=0 with one coordinate zero. Frobenius squared cyclically permutes the even embeddings, fixing s and rotating the three coordinates, hence cyclically permutes each triple of omitted points without fixed points. This action is well-defined on the plane model under Frobenius squared, even though Frobenius itself exchanges primed and unprimed coordinates. A rational normalization point would have a Frobenius-squared-fixed image, impossible on the boundary. We therefore obtain an F-point of the affine norm–trace variety, i.e. B∈E with the required equalities. This argument also handles singular integral cubics; no smoothness assumption on (3.1) is needed.

In the equality case D=N_(L/F)(s), (3.1) is the union of the three distinct lines X+Y=0,Y+Z=0,Z+X=0. They are cyclically permuted by Frobenius squared. A rational solution must lie in their common intersection. In odd characteristic the three lines have no common projective point. In characteristic two their common point is [1:1:1], which lies in the open subset; the recovered X_i equal s/3=s and the partners equal s^q. It gives precisely B=s. This proves the claimed exact existence statement.

For s=0, the trace-zero space equals L⊗_F ker Tr_(K/F): the trace map on K remains surjective, and scalar extension is exact. Choose independent e,f in its two-dimensional F-space. The elements e²,ef,f² are independent over F since e/f has degree 3. The relative norm of alpha e+beta f (alpha,beta∈L) corresponds to the homogeneous binary quadratic

    N_(L/F)(alpha) X² + Tr_(L/F)(alpha beta^q) XY + N_(L/F)(beta) Y²
    = (alpha X+beta Y)(alpha^q X+beta^q Y).

Such a form has either a conjugate pair of distinct non-F-rational linear factors or a repeated F-rational linear factor. Conversely in both cases a scalar multiple is realized by surjectivity of L*/F* norm. Unique factorization gives exactly two possible projective L-linear factors in the irreducible case and one in the repeated case, and each factor can be scaled in q+1 ways to the desired norm. This completes theorem B.

## 4. Reduction of the double-defect branch to a cubic algebra

If a=0, the two defect equalities imply b=0 or c=0. If a!=0 but b=0, kappa=0 gives d=0. If a,b!=0 but c=0 then d=0. If a,b,c!=0, then d!=0. Thus every nonsparse double-defect tag has full support. The earlier all-q sparse result leaves only classical endpoints in this branch (the endpoint-only nonsparse-in-position pair (a,0,0,d) has nonzero defects when a,d!=0). Normalize a=1; from d=b c^q=b^(q²)c we get

    c=t b b^q, d=t b b^q b^(q²), t∈F*.

For t=1 this is the classical progression, covered iff N(b)=1 by the ordinary Gabidulin pencil criterion. Assume t!=1 and put n=N(b). The earlier L-line equation covers n=1 or t³ n=1, and K-lines cover t² n=1. It suffices to treat n!=1, t³ n!=1 (we need not assume the theta inequality below).

Set S=b^(-1) sigma (as an F-linear operator on E), A=S², m=n^(-1) so that S⁶=m I and A³=m I. The hyperplane code orthogonal to p consists of

    g_0 I+g_1 S+g_2 S²+g_3 S³,
    g_0+g_1+t(g_2+g_3)=0, g_i∈E.

It is spanned over E by T=S-I, AT, and A-tI. Since m!=1, S-I and A-I are invertible. Precompose by T^(-1); ranks are unchanged and the code becomes span_E(I,A,H), where

    H=(A-tI)(S-I)^(-1)=R(A)(I+S),
    R(A)=(A-tI)(A-I)^(-1)=r_0+c_0 A+c_0 A²,
    c_0=(1-t)/(m-1), r_0=1+c_0.

Here c_0!=0, and R(A) is invertible since t³!=m. The F-algebra F[A] is F[X]/(X³-m), and its scalar extension L[A] is L[X]/(X³-m): the independent L-linear monomials I,S²,S⁴ (each is a nonzero scalar multiple of a distinct q²-Frobenius map) prove minimal polynomial degree exactly 3. The coefficient conjugation bar:x↦x^q on L fixes A in this algebra, since S commutes with A and is semilinear on L.

We shall find B∈L[A] with

    B bar(B)=n R(A)²,  constant coefficient of B in (I,A,A²) equals u=-c_0.     (4.1)

Given B, define Z by bar(Z)=R(A)^(-1)B. Then Z bar(Z)=n I. The L-semilinear map J=Z S³ satisfies J²=Z bar(Z) S⁶=I. Galois descent for the quadratic extension L/F gives an F-three-dimensional fixed space of J (equivalently E=Fix(J)⊗_F L). This elementary descent holds also in characteristic two: choose lambda∈L with lambda+bar(lambda)=1 and express any vector as an L-linear combination of fixed vectors using v+Jv and lambda v+bar(lambda)Jv, or directly invoke finite-field Galois descent.

On Fix(J), H agrees with the L-linear map

    R(A)+R(A) S J = R(A)+R(A) bar(Z) A² = R(A)+B A².

The coefficient of A² is c_0+u=0; all other terms reduce to span_L(I,A) by A³=m. Therefore a nonzero element of span_E(I,A,H) vanishes on the fixed space. It is nonzero because the odd semilinear part R(A)S is invertible, whereas I,A are L-linear. (A nonzero map cannot be both L-linear and bar-semilinear.) It has rank at most 3, giving the desired coverage. It remains to construct B in all cubic algebra types.

## 5. Construction of B: separable cubic

First char F!=3. Let s_0=3u∈F*. If X³-m is irreducible over F, its extension to L is irreducible (the extension degrees 2 and 3 are coprime). In the field L[A]≅E, coefficient bar is the quadratic conjugation over K_0=F[A]≅K, and the trace to L of B is 3 times its constant coefficient because the roots have sum zero and sum of squares zero. The prescribed norm D=n R(A)² lies in K_0* and not in F: R(A) is not in F (c_0!=0), and if its square were in F, its degree over F would divide both 2 and 3. Theorem B with s=s_0 produces B satisfying (4.1).

If X³-m has a root alpha∈F, then either it splits completely over F or its other two roots beta,beta^q form a pair in L\F. Indeed their ratios to alpha are primitive cube roots of unity, which lie in L. Over L the algebra is the product of three copies of L by evaluation at the roots; sum of the three evaluations equals 3 times the constant coefficient. Write R_i for evaluations of R, all nonzero.

If all roots are in F, we require b_i∈L with N_(L/F)(b_i)=D_i=n R_i²∈F* and b_1+b_2+b_3=s_0. For any prescribed nonzero norm D, its circle in L has q+1 elements, so its possible traces have size at least ceil((q+1)/2) (each trace and norm determine at most two roots of a monic quadratic). Consequently the possible values of N(s_0-b_1)=s_0²+D_1-s_0 Tr(b_1) form a set of size at least ceil((q+1)/2). The possible values of N(b_2+b_3)=D_2+D_3+Tr(b_2 bar(b_3)) also form such a set because the products fill the norm-D_2D_3 circle. The two subsets of F intersect. Choose b_1 and a pair attaining a common norm, then multiply the pair by a norm-one scalar so that its sum equals s_0-b_1 (if the common norm is zero both sums are already zero). Interpolation gives B.

If alpha∈F and the pair beta,beta^q is non-F-rational, the first evaluation has norm D_1=n R(alpha)², and the other evaluations z,w must satisfy z bar(w)=C=n R(beta)². Thus w=bar(C)/bar(z). We need
    b_1 + z + bar(C)/bar(z)=s_0.
The possible norms of s_0-b_1 form a set of size at least ceil((q+1)/2) as above. As z varies in L*, writing v=N(z)∈F*, the possible norms of z+bar(C)/bar(z) are exactly

    v + Tr(C) + N(C)/v.

The element N(C)=n² N(R(beta))² is a nonzero square in F. The map v↦v+N(C)/v on F* has fibers precisely the pairs {v,N(C)/v} including fixed points. Its image has size (q+1)/2 for odd q (two fixed points), q/2 for even q (one fixed point). In both characteristics the two sets of norms have total size greater than q. Choose a common value and multiply z by a norm-one scalar to match the desired sum: z+bar(C)/bar(z) changes by that same scalar. This also handles zero norm, since zero is the only element of norm zero. Then interpolation gives B. This proves (4.1) in every separable case.

## 6. Construction of B: characteristic three

Now F is perfect, X³-m=(X-alpha)³, alpha∈F*. Put epsilon=A-alpha I, epsilon³=0. Write

    R=R_0+R_1 epsilon+R_2 epsilon², R_i∈F, R_0!=0.
    B=B_0+B_1 epsilon+B_2 epsilon², B_i∈L.

Choose B_0 with N_(L/F)(B_0)=D=n R_0². Set B_1=B_0 v with Tr(v)=h=2 R_1/R_0. The constant coefficient in the A basis must be u, so set B_2=(u-B_0+alpha B_1)/alpha². The coefficients of epsilon⁰ and epsilon¹ in B bar(B)=n R² are already satisfied. The coefficient of epsilon², after division by D, is exactly

    N(v) = (R_1/R_0)² + 2 R_2/R_0
           - (u Tr(1/B_0)-2+alpha h)/alpha².

As B_0 varies on its norm circle, the right side assumes at least (q+1)/2 values, since Tr(1/B_0)=Tr(B_0)/D and u!=0. Independently, v ranges over the q-element trace-h affine line, so its norm assumes at least ceil(q/2)=(q+1)/2 values (again trace and norm determine at most two elements). These sets intersect. Choosing the corresponding B_0,v solves (4.1), including the repeated-root algebra. This finishes theorem A for all prime powers.

## 7. Exact implications and scope

The previous all-q sparse proof and the new theorem together imply that an unknown rank-six deep hole must have at least three nonzero coordinates, theta!=0, and (kappa,eta)!=(0,0). For q>=64 the old L-line and new image-family determinants must each satisfy their restrictive M/T factorization alternatives whenever the corresponding defect is nonzero. The double-defect branch, including every t!=1 in the norm-compatible four-support family above, is completely closed. The remaining single-defect and nonzero-defect branches are not asserted solved. The general norm–trace theorem is self-contained apart from standard finite-field algebra, Galois descent, normalization/genus bound for a plane cubic, and Hasse–Weil. No finite computation is a proof premise. The proof does not claim independent priority or a complete original solution.
