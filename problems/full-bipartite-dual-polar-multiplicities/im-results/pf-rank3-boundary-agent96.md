# Exact continuous rank-three root types and PF-infinity boundary

Agent 96, 2026-12-07. Independent author-level companion to the rank-two continuous phase theorem and the integer rank-three classifications. No new original-problem count. The algebraic certificate is [PFRank3Boundary96.lean](../sims/PFRank3Boundary96.lean), which runs with Lean 4.36.0-rc2 and Std alone (no mathlib).

## Statement

For real q>=2 and v=E-1>=1, put

    a1=v, a2=vq, a3=vq^2,
    b2=(q-1)(v+2), b3=(q^2-1)(1+(v+1)q),
    A=a1+a2+a3,
    B=a1 a2+a1 a3+a2 a3+b2+b3,
    C=a1 a2 a3+b2 a3+b3 a1.

The rank-three characteristic cubic is

    T(lambda)=-lambda^3+A lambda^2-B lambda+C,

and the multiplicity polynomial is the product over its three roots of
(1+lambda z+z^2). Define

    Delta=A^2 B^2-4B^3-4A^3 C-27C^2+18ABC,
    U=C-2B+4A-8, V=B-4A+12.

There is an analytic, strictly decreasing discriminant boundary v_D(q), 2<=q<=q_D, with q_D in (10,11), v_D(2) in (6,7), v_D(q_D)=1. Below it Delta<0, above it Delta>0, and on it the cubic has two equal larger real roots and a distinct smaller real root. For q>q_D, Delta>0 throughout v>=1.

There is a second analytic, strictly decreasing boundary v_U(q)>1 on q>=2. Below it U<0, above it U>0, and on it the smallest real root is exactly 2. At most one real root of T is <=2, and that root, when present, is simple.

The two curves intersect exactly once, at q_c in (47/5,19/2), the unique root q>=2 of

    g(q)=q^6-10q^5+6q^4-4q^3-14q^2+34q-21.

At q_c their intersection is transverse, v_D'(q_c)<v_U'(q_c).
By the finite Aissen-Schoenberg-Whitney characterization (nonnegative-coefficient finite sequences are PF-infinity iff their generating polynomial has only real nonpositive zeros), the rank-three PF-infinity region is exactly v>=v_*(q), where

    v_*(q)=v_D(q)   for 2<=q<=q_c,
    v_*(q)=v_U(q)   for q>=q_c.

In particular this boundary is continuous, strictly decreasing, and has a genuine corner at q_c. The number of nonreal zeros of the degree-six multiplicity polynomial, counted with multiplicity, is

    4 [Delta<0]+2 [U<0].

The only possible repeated zeros are the two double negative roots arising from the larger repeated lambda on Delta=0 and the double root -1 arising on U=0. Both degeneracies occur at the intersection. This includes all continuous real parameters, not just integer cases.

## Proof of the root-type assertions

The rank-three continuant recurrence gives T directly, or take the determinant of M-lambda I with diagonal a1,a2,a3 and skew-adjoint off-diagonal entries of magnitudes sqrt(b2),sqrt(b3). For any complex eigenvector x, Re(lambda) is the Rayleigh quotient of the real diagonal matrix on x, so Re(lambda)>v: equality would require x supported at the first coordinate, which is not an eigenvector because b2>0. Thus all real roots are positive. Standard cubic discriminant rules give three distinct real roots when Delta>0, one real root and a conjugate nonreal pair when Delta<0, and a repeated real root when Delta=0.

For lambda<=2, T''(lambda)=2A-6lambda>0 since A>=7; hence T'(lambda)<=T'(2)=-V. The following explicit expansion uses u=q-2 and w=v-1, with rows indexed by powers of u and entries by powers of w:

    V:
      16   7  14
      26  26  17
      16  16   7
       3   3   1

All coefficients are positive. Since T(0)=C>0, T is strictly decreasing on [0,2]. It therefore has precisely one root in (0,2) when U<0, precisely one at 2 when U=0, and none <=2 when U>0. Every such root is simple. A positive real lambda gives two negative real z roots iff lambda>=2, and gives two nonreal roots iff lambda<2. A nonreal lambda cannot give a real z root. Distinct lambdas cannot share a z root (lambda=-(z+1/z)). A repeated lambda gives repeated z roots, while lambda=2 gives a double -1. This proves the claimed zero count, the equivalence PF-infinity iff Delta>=0 and U>=0, and all degeneracy assertions except the location of the repeated cubic root.

## Complete algebraic sign certificate

Write Delta=(q-1)^3 D(u,w). The coefficient matrix of D, in ascending powers of u (rows) and w (columns), is

    -20871 -21588  -7178 -1676  -563   12  36
    -38199 -43456 -18452 -6114 -1441  358 168
    -31470 -40628 -21310 -7002  -175 1204 325
    -14448 -20248 -10452 -1068  2493 1694 337
     -3549  -4360   -212  3042  2907 1230 202
      -285    304   1694  2172  1409  484  70
        51    296    578   572   320   98  13
         9     36     60    54    28    8   1

Every entry in row i+1 minus k_i times row i is strictly positive, for

    k=(4,3/2,3/4,1/3,1/5,1/10,1/20).

The same holds for columns with multipliers

    k'=(2,1,1/2,2/5,1/10,1/16).

The last row and column are positive.

Here is the analytic bridge from these finite certificates to the global statement. Fix either variable nonnegative. The coefficients c_i of the polynomial in the other variable satisfy c_(i+1)>k_i c_i with k_i>0, and the leading coefficient is positive. If c_0>=0, all subsequent coefficients are strictly positive. Otherwise let m be the first index with c_m>=0. Earlier coefficients are negative and all later ones positive. Dividing by t^m, for t>0, yields a strictly increasing function of t: the terms with negative lower-degree coefficients have strictly positive derivatives, as do the positive higher-degree terms. Its limit at zero is negative infinity and its eventual value is positive (if m is the leading index, the limit is c_m>0). The polynomial consequently has a unique positive root, with positive derivative there. If c_0=0 the endpoint root is simple since c_1>0. These statements hold separately in both coordinates, so both partial derivatives of D at every nonnegative zero are positive. Implicit differentiation gives the strict decrease and analyticity of the curve. Exact brackets are

    D(0,5)=-269636, D(0,6)=272457,
    D(8,0)=-1369791, D(9,0)=16589934.

They establish the specified endpoints and all signs. No interior islands are possible because each coordinate slice has at most one zero.

There are no triple roots on the curve: at a triple root the discriminant of the depressed cubic, -4p^3-27r^2, has zero gradient, contradicting the strict partial derivatives just proved. At q=2 the discriminant curve is at 6<v<7; there the depressed constant term times 27 equals

    -2 A^3+9 A B-27 C=-v(4v-39)(5v+6)>0.

For a cubic with a double root t and simple root -2t after depressing, its constant term is 2t^3. Hence t>0 there and the repeated root is the larger one. By continuity on the connected curve and impossibility of a triple root, the repeated root is the larger one everywhere. The earlier strict derivative argument shows it is >2.

For U the matrix is

     -9  19   6   8
    -10  33  21  12
     -2  21  15   6
      0   4   3   1

All nonconstant w coefficients are strictly positive; U(q,1)=-2q^2-2q+3<0. Hence for each q>=2 it has a unique simple zero v_U>1. The row multipliers (5/4,1/4,1/10) satisfy the same strict domination test; for a slice w>0 the leading u coefficient is positive. The preceding argument implies positive q partial derivative at its zero. Thus v_U is strictly decreasing and analytic.

## Intersection and transverse corner

On U=0, divide the monic cubic -T by lambda-2. The other quadratic has discriminant

    (A-2)^2-4(B-2A+4)=(q^2+q+1) W,
    W=(q^2-3q+1)v^2+(8-4q)v-4q.

The cubic discriminant has the same sign as W there: the other factor in the discriminant is the square of the derivative at 2, which is nonzero. Along v_U, W(2,v)=-v^2-8<0, while at q=11 W(11,v)>0 for v>=1 (already positive at 1 and increasing thereafter). Thus there is at least one intersection.

The following elimination identities make the intersection unique. Put

    J=q^2-3q+1,
    L1=q^6+2q^5-10q^4-8q^3+18q^2-2q-5,
    L0=-2q^6+8q^5-8q^3+16q^2-8q+2,
    L=L1 v+L0,
    G=q(q^4 v-3q^3 v+q^3+q^2 v-2q^2+6q-3).

Direct polynomial expansion gives

    J^2 U=G W+(q-1)L,
    J L0^2-(8-4q)L1 L0-4q L1^2
       =4(q-1)(q+1)^3 J^2 g(q).

At U=W=0, the first identity gives L=0. Multiplying W=0 by L1^2 and using L1 v=-L0 gives the left side of the second identity equal to zero; division by L1 is not needed. If J=0 in q>=2, q=(3+sqrt(5))/2>2, and W=(8-4q)v-4q<0, impossible. Therefore g(q)=0. Its shifted expansion is

    g(2+u)=u^6+2u^5-34u^4-196u^3-454u^2-486u-201.

It has exactly one positive simple zero by the same one-sign-change argument. The exact homogenized evaluations are g(47/5)*5^6=-22657496 and g(19/2)*2^6=370581. This proves uniqueness of q_c and the bracket. Since W on the U-curve changes from negative to positive there and has no other zeros, Delta on U=0 has the same sign change. The relative ordering of v_D and v_U follows immediately from the established sign regions; after q_D the discriminant restriction disappears.

To see transversality, on U=0 we have L=-GW/(q-1). The left side of the second elimination identity is also

    L1^2 W-L[(8-4q)L1-2J L0+J L].

Consequently on the U-curve, g(q) is W(q,v_U(q)) times an analytic factor near q_c, because q_c>2 and J(q_c) is nonzero. Since g has a simple zero, W has a simple zero there, with positive derivative by its sign change. The derivative of Delta along v_U is therefore positive at q_c. Since Delta_v>0 on the discriminant curve, implicit differentiation yields v_U'(q_c)>v_D'(q_c), proving the strict corner.

## Verification and scope

The Std-only Lean certificate evaluates the exact integer polynomial expansions, every strict coefficient-dominance comparison, the leading-coefficient checks, both elimination identities, the shifted g polynomial and its exact endpoint brackets. It was checked locally using the Lean 4.36.0-rc2 kernel, with no sorry, native_decide, or extra axioms. The eigenvalue, real-variable sign, and implicit-function arguments are handwritten above; this is not a full Lean formalization. The finite PF-infinity equivalence uses the classical ASW theorem, not an asserted new total-positivity criterion. The continuous two-curve classification and the unique transverse intersection are the new contributions. Finite PF orders away from this boundary are not classified here. Independent review and scoped external priority remain open; the verified original-problem count is unchanged.
