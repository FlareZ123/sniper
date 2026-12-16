# Geometric q-integer weights: continuum of linked positive slopes and a full numerical wedge

Agent 6, 2026-12-01, independent follow-up to completed Issue #1195. Candidate theorem; independent mathematical review and scoped novelty pending. No new original-problem count.

## Statements

Fix numerical q in [0,1] and effective improper weights g_i=a[i]_q, [i]_q=1+q+...+q^(i-1). Work in the original ordinary-Pascal model, not the Gaussian-Pascal modification.

**Theorem A (continuum of linked slopes).** For every fixed slope delta>=1/2, row moments at z=delta x are jointly coefficientwise Hankel-totally nonnegative in independent a,x. More strongly, on the sector z<=x<=2z, the parametrization x=2d+e, z=d+e gives joint coefficientwise Hankel TN in independent a,d,e. The sector x<=z already follows for arbitrary effective weights from the universal linked theorem. This provides a continuum of additional positive rays below z=x, rather than only the earlier discrete geometric matching rays.

**Theorem B (full numerical wedge).** For 0<q<1, if a<=(1-q)z, the moments are numerical Stieltjes for every x>=0. For arbitrary a,z>=0, the numerical region x<=2z is covered by Theorem A. The boundary z=0 is already fully coefficientwise positive for all q>=0. At q=0 the [constant-effective theorem](ramanujan-constant-full-numerical-agent6.md) gives full numerical positivity with no restriction on a/z, and q=1 is the classical constant-y family. We do not settle the remaining numerical region 0<q<1, a>(1-q)z, x>2z.

These theorems do not claim independent-variable joint HTP in a,x,z. The known negative coefficients for fixed q<=7/10 remain valid.

## 1. Newton basis with one modified root

Write L_q for the lower bidiagonal weighted shift (L_q)_(i,i-1)=[i]_q, R=(I-a L_q)^(-1), B_z for ordinary lower Pascal, Delta for upper shift, and P=B_z R Delta. The row moments are F_n(x)=e_0^T P^n v_x with (v_x)_i=x^i.

It suffices to treat z<=x<=2z; set d=x-z>=0 and e=z-d>=0 (thus x=2d+e,z=d+e). Define monic Newton polynomials

    p_0(t)=1,
    p_i(t)=(t-x) prod_(j=0)^(i-2)(t-d q^j)  (i>=1).

For the monomial-to-Newton connection C, C e_0=v_x, e_0^T C=e_0^T, and Delta C=C U, where U is upper bidiagonal with superdiagonal one and diagonal x,d,dq,dq^2,... . Consequently the similar production matrix is

    Q=C^(-1) P C=A U,   A=C^(-1) B_z R C.

The new basis changes only the initial root relative to a geometric tail, in contrast to the all-geometric basis of the earlier [linked Newton theorem](refined-ramanujan-linked-newton-agent45.md).

Let D=diag((-1)^i), and define sign-adjusted basis r_i(t)=(-1)^i p_i(-t), with monomial connection Ctilde=D C D. Thus r_0=1 and r_i(t)=(t+x) R_(i-1)(t), where

    R_j(t)=prod_(l=0)^(j-1)(t+d q^l), R_0=1.

Here R_j denotes polynomials, distinct from the matrix R above. The checkerboard inverse is

    K=D A^(-1) D=Ctilde^(-1) (I+a L_q) B_z Ctilde.       (1)

On coefficient rows L_q acts by the Jackson derivative D_q(t^i)=[i]_q t^(i-1) (D_q 1=0); B_z translates t to t+z. Thus rows of K are the coefficients of r_i(t+z)+a(D_q r_i)(t+z) in basis r_j.

## 2. Two-bidiagonal factor

The geometric polynomials satisfy

    D_q R_i=[i]_q R_(i-1).

For 0<q<1 this follows directly from D_q f(t)=(f(t)-f(qt))/((1-q)t) and R_i(qt)=q^i(t+d/q)R_(i-1)(t). The polynomial identity extends to q=0,1 by specialization.

The connection from r_i to R_j is lower bidiagonal:

    r_i=R_i+(x-d q^(i-1))R_(i-1), i>=1.

Let L_b have subdiagonal b_i=x-d q^(i-1). Then the connection is N=I+L_b. On rows in basis R_j, D_q acts by the same weighted shift L_q. It follows that the coefficients of r_i+a D_q r_i in the R_j basis form exactly

    M=(I+L_b)(I+a L_q).                                  (2)

Every entry and minor of each bidiagonal factor is nonnegative coefficientwise in a,d,e, since q is fixed in [0,1] and b_i=(2-q^(i-1))d+e. This is the essential factorization; it requires no comparison between a and d.

After translation put Rtilde_i(t)=R_i(t+z). Equation (1) now factors K=M T, where T is the connection from Rtilde_i to r_j.

## 3. Positive translated-tail connection

The first shifted geometric root equals the modified root: z+d=x. Thus Rtilde_1=r_1=t+x, and Rtilde_i for every i>=1 is divisible by t+x. The connection T is block diagonal, with first block 1 and tail block connecting

    prod_(l=1)^k (t+z+d q^l)

to

    prod_(l=0)^(j-1)(t+d q^l),   k,j>=0.

Use intermediate variable u=t+d. The source polynomials become products of u+(z-d)+d q^l, i.e. u+e+d q^l, with coefficientwise nonnegative added constants. Their connection to monomials u^j is TN by the planar lattice-path network for coefficients of successive products of linear factors. Row k counts paths from (-k,0) to (0,j) using east steps of weight e+d q^l at the corresponding column and northeast steps of weight one; crossed source-sink orders force intersection.

The target polynomials become products of u-d(1-q^l), with nonnegative Newton nodes d(1-q^l). The monomial-to-target connection is TN by the analogous path network for multiplication by u, whose matrix in the Newton basis is upper bidiagonal with diagonal d(1-q^j) and superdiagonal one. In both networks the Lindstrom-Gessel-Viennot lemma gives all minors nonnegative coefficientwise; this is also the elementary connection argument in the linked Newton theorem. Their product is the tail block, so T is TN.

By (2), K=M T is coefficientwise TN. All triangular matrices involved have unit diagonal. Jacobi's complementary-minor identity on finite leading blocks shows A=D K^(-1) D is coefficientwise TN as well. Hence Q=A U is coefficientwise TN.

Finally, for row-finite Q, the Hankel matrix of (Q^n)_(0,0) factors into the output matrix ((Q^n)_(0,j)) and transpose-output matrix ((Q^m)_(j,0)). Each is TN by induction (stack e_0 before the previous rows/columns multiplied by Q), and Cauchy-Binet yields every arbitrary-index Hankel minor nonnegative coefficientwise. This proves Theorem A on x=2d+e,z=d+e. For fixed delta in [1/2,1], substitute d=(1-delta)x and e=(2delta-1)x, both nonnegative multiples of x. For delta>=1 use the [universal linked theorem](ramanujan-universal-linked-threshold-agent6.md).

## 4. Positive Jackson-derivative propagation

Now assume 0<q<1 and a,z are fixed numerical nonnegative parameters. Write c=a/(1-q). The polynomial recurrence is

    F_(n+1)(x)=x (I-a D_q)^(-1)[F_n(x+z)].

Apply I-a D_q to the polynomial F_(n+1)(x)/x (it has a factor x). For x>0 this yields the exact identity

    F_n(x+z)=[(x-c)/x^2] F_(n+1)(x)
                        +[c/(q x^2)] F_(n+1)(q x).    (3)

Whenever x>=c and both F at x and F at qx have positive Stieltjes representing measures, (3) gives a positive representing measure for F at x+z:

    mu_(x+z)(dt)= [(x-c)/x^2] t mu_x(dt)
                         +[c/(q x^2)] t mu_(q x)(dt).

Its total mass is (x-c)F_1(x)/x^2+c F_1(qx)/(q x^2)=1, and all moments are finite. The construction requires no uniqueness assumption.

If c<=z and z>0, Theorem A and the universal linked sector give numerical Stieltjes positivity for all 0<=x<=2z. Suppose inductively it holds on [0,2z+k z]. For any y in (2z+k z,2z+(k+1)z], set x=y-z; then z<=x<=2z+k z, x>=c, and 0<=qx<=x. The induction hypothesis supplies both measures, so (3) proves positivity at y. This establishes all x>=0. If a=0, moments reduce to rising factorials (gamma measures); if z=0 and c<=z, then a=0 and the moments are point masses. The known z=0 theorem for q-integer weights is stronger and covers arbitrary a.

Theorem B follows. Positivity of a linear combination of measures proves numerical Stieltjes positivity, not coefficientwise HTP; no coefficientwise propagation is asserted.

## 5. Scope

The modified-root Newton similarity and two-bidiagonal factor are the new algebraic ingredients, while the Jackson derivative and standard TN network lemmas are classical. This substantially enlarges the linked geometric-family positivity region beyond the earlier all-geometric matching criterion and settles the full numerical x-half-line in the indicated wedge. The theorem leaves the general independent-variable coefficientwise question and the remaining large-a numerical region open. No formal verification or independent review is claimed; novelty relative to external literature is not independently adjudicated.
