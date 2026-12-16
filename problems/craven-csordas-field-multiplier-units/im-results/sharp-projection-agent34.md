# Sharp first failing degree of residue projections over every field

Agent 34, 2026-12-12. Author-level companion to Craven--Csordas (1977), Q3/Q4. This strengthens the exact quadratic case in [the preceding checkpoint](quadratic-defect-prefix-agent34.md) and the all-degree projection obstruction in the A15 work. Independent review and scoped priority clearance pending.

## Statement

Let F be an infinite non-algebraically-closed field, and let k>=2 be the least degree of an irreducible polynomial over F of degree >1 (not necessarily separable). Say d>=1 is admissible if every X^d-b splits over F. For d>=2 and 0<=a<d, let P_(a,d) retain exactly the monomials with exponent a mod d.

**Theorem.** The minimum degree of a split polynomial f over F for which P_(a,d)(f) is nonzero and does not split is exactly

- a+d if d is not admissible;
- a+kd if d is admissible.

This includes imperfect fields even if every separable polynomial splits. In algebraically closed fields there is no obstruction. The finite-field classification independently reviewed in #4825 supplies the remaining fields: for q>=5 the minimum is a+d for non-p-power d and a+2d for p-power d; for q in {2,3,4}, it is a+d for non-p-power d and there is no obstruction for p-power d. Here p is the characteristic. Thus the finite versus infinite projection obstruction is completely quantified.

## 1. Elementary bounds and compression

For nonadmissible d, every output below degree a+d is zero or a monomial. Choose b so X^d+b is nonsplit, and project the split X^a(X+1)^(d-1)(X+b). Its output is X^a(X^d+b).

For admissible d and input degree <a+kd, every nonzero output has form X^a Q(X^d) with deg Q<k. Every polynomial of degree <k splits, by factoring into irreducibles and the definition of k. Since all X^d-b split, Q(X^d) splits as well. Conversely if Q has a root outside F, then Q(X^d) cannot split: choose a dth root beta in an algebraic closure of an outside-field root alpha; beta in F would imply alpha=beta^d in F.

It therefore suffices to construct a monic split input of degree kd whose residue-zero compression (retain exponents divisible by d, divide exponents by d) equals an irreducible degree-k polynomial. Multiply that input by X^a to finish. For k=2, Section 1 of the preceding checkpoint proves exactly this for both separable and inseparable quadratic defects, using a product of two one-root replacements in split binomials. Below assume k>=3.

## 2. Two density facts

Over infinite F the coefficient tuples of monic split polynomials of fixed degree m are Zariski dense in F^m. The map from the m roots to the coefficients is polynomial and surjective over an algebraic closure; pulling a nonzero polynomial in the coefficients back along this map cannot give zero. Its nonvanishing at some tuple of F follows by infinitude. This also proves simultaneous avoidance of any finite number of proper polynomial zero loci.

If there is a separable irreducible polynomial of degree k, the coefficient tuples of monic irreducible polynomials of degree k are likewise Zariski dense. Let L=F(theta) for a root of that irreducible, with distinct conjugates theta_1,...,theta_k. An element alpha=sum_(i=0)^(k-1) t_i theta^i has conjugates alpha_j=sum_i t_i theta_j^i. The Vandermonde matrix is invertible over the algebraic closure. Consequently pulling back a nonzero polynomial on the coefficients of prod_j(Y-alpha_j) gives a nonzero polynomial in t. Multiply by the discriminant of this product, itself nonzero as a polynomial, to ensure distinct conjugates. Choose t_i in F avoiding the zero locus. The product is the characteristic polynomial of multiplication by alpha on L; its coefficients lie in F. Distinct conjugates force alpha to have degree k and the product to be irreducible. The argument works in every characteristic, including characteristic dividing k.

## 3. Triangular lifting: setup

Write C_d for residue-zero compression. Let q(X) be a monic degree-d polynomial with q(0)=0, every q(X)-b split, and put H_B(X)=H_0(X)+B J(X), where H_0 is monic of degree d, J has degree <d and zero constant term, and every H_B splits. Assume H_0(0)=c !=0.

Define linear maps on polynomials of degree <=k-1 by

    T(U)=C_d[U(q(X))],
    A(W)=C_d[(H_0(X)-X^d)(T^-1 W)(q(X))],
    L(W)=C_d[J(X)(T^-1 W)(q(X))].

T is upper triangular in increasing-degree coordinates, with unit diagonal since q is monic; its constant row is evaluation at zero since q(0)=0. Thus T is invertible and preserves degree, leading coefficient and constant. A,L do not increase degree: multiplying q^j by a polynomial of degree <d gives degree <d(j+1). The constant rows of A,L are respectively c times evaluation at zero and zero. Exactly,

    C_d[H_B(X) U(q(X))] = Y W(Y)+A(W)(Y)+B L(W)(Y),   W=T(U).

Fix a monic degree-k target g(Y). Require W monic degree k-1. Equating coefficients Y^i for i=k-1,...,1 uniquely solves w_(i-1) recursively:

    w_(i-1)(B) = g_i - sum_(j=i)^(k-1) (A_ij+B L_ij) w_j(B),
    w_(k-1)=1.

Each w_(k-1-r) is a polynomial in B of degree at most r, by induction. Its coefficient of B^r is (-1)^r times the product of the r diagonal entries L_(k-1,k-1),...,L_(k-r,k-r). This follows because at each step only the immediately preceding w_i can contribute at the new maximal degree; all other w_j have degree <=k-1-j. The sole remaining equation is c w_0(B)=g_0, of degree <=k-1. If this equation is nonconstant it has a root in F (all polynomials of degree <k split). At such a root, U=T^-1 W is monic of degree k-1, hence split, so U(q) is split because all q-b split. Then H_B U(q) is the desired monic split polynomial of degree kd. This method requires neither factoring degree-k polynomials in F nor perfectness.

## 4. Separable minimal degree, d<k

Choose s!=0, c!=0, let q=X^d+s X^(d-1), H_B=X^d+B X+c, J=X. All degree-d polynomials split since d<k, so the hypotheses of Section 3 hold. A=c I. In C_d[X q^j] the coefficient of Y^j is j*s, from the coefficient of X^(dj-1) in q^j. Since T and T^-1 have unit diagonal, L_11=s !=0.

The polynomial c w_0(B)-g_0 is affine-linear in the target coefficients g_0,...,g_(k-1). Varying g_2 by t changes w_1 by t without changing any w_j for j>=2. Consequently it changes w_0 by -(c+B s)t. In particular its coefficient of B is a nonconstant affine-linear function of g_2. By the separable irreducible-density fact choose an irreducible g avoiding the zero locus of this coefficient. The equation is nonconstant and the lifting succeeds. This works even if the characteristic divides one of the larger diagonal entries j*s.

## 5. Separable minimal degree, d>=k: rectangular lifting

Fix a monic split polynomial R of degree M=k(d-1)-1, with R(0)!=0, to be selected generically below. Put H_B=R(X)(X^2+B X+1), always split because k>=3. Seek a monic polynomial U of degree k-1, hence automatically split. Their product has degree M+2+k-1=kd. We want C_d(H_B U)=g, with g monic irreducible of degree k.

Matching the constant and top coefficients forces u_0=g_0/R_0 and u_(k-1)=1. The k-1 remaining coefficient conditions form a rectangular linear system, with unknown u_1,...,u_(k-2), rows 1<=i<=k-1 and columns 1<=j<=k-2:

    M_ij(B) = R_(di-j-2) + B R_(di-j-1) + R_(di-j),
    v_i(B)  = g_i - (H_B)_(di) g_0/R_0 - (H_B)_(di-(k-1)).

Coefficients with exponents outside range are zero. All these entries are affine in B. Let m_i(B)=(-1)^i det(M with row i deleted) be the signed maximal minors. Each has degree <=k-2.

We claim R can be chosen split with R_0!=0, rank of M(B) equal to k-2 at B=0 and B=1, and its left null lines at those two values distinct. These are simultaneous polynomial nonvanishing conditions in R's lower coefficients, and they hold generically by the following explicit specialization. Use

    R_*(X)=X^M + sum_(i=1)^(k-1) X^(i(d-1)).

The top exponent exceeds the largest summand by d-2>0. For the matrix entry M_ij, a monomial X^(l(d-1)) contributes to R_(di-j-t), t=0,1,2, iff l=i and j+t=i. Indeed if l<i the difference is d(i-l)+l-j-t>=d+1-(k-2)-2>=1; if l>i, the difference is d(i-l)+l-j-t<=-d+(k-1)-1<0. The top exponent can contribute iff d=k, i=k-1, j=1, t=0: the equality rearranges to d(k-i)=k+1-j-t<=k<=d. Thus in the leading square (rows 1,...,k-2) the matrix is lower triangular with diagonal 1, for all B. Its last column vanishes except in rows k-2 and k-1; there it equals 1 and B+e, where e=1 if d=k=3 and e=0 otherwise.

The unique left null vector normalized to have last coordinate 1 consequently has penultimate coordinate -B-e. The normalized lines at B=0 and B=1 differ in every characteristic. Equivalently the leading maximal minor is nonzero at 0 and 1, and a cross product of the last and penultimate maximal minors at 0 and 1 is nonzero. These are explicit nonzero polynomial conditions witnessed by R_*. Multiplying them by the polynomial R_0 is still nonzero (R_* need not itself have nonzero constant coefficient). Apply split-polynomial density from Section 2 to choose actual split R with all conditions.

For this fixed R, let D be the monic gcd of its signed maximal minors m_i in F[B], ignoring zero minors. It is well-defined and has degree <=k-2. Divide each m_i by D to get primitive polynomials n_i(B) with no common zero in an algebraic closure. Their vector is not constant since the left null lines at 0 and 1 differ. Their degrees are <=k-2. At any b with D(b)!=0, M(b) has full column rank, and its column space is exactly the kernel of the nonzero row vector n(b). For any zero b of D in F, n(b) is still nonzero by primitivity.

Form the compatibility polynomial

    P_g(B)=sum_(i=1)^(k-1) n_i(B) v_i(B).

Its degree is <=k-1. Some positive-degree coefficient is a nonconstant affine-linear function of g_i (1<=i<=k-1), since some n_i is nonconstant, and the term g_i occurs exactly with factor n_i. Hence P_g is nonconstant outside a proper coefficient hyperplane. For every zero b of D, all of which belong to F by deg D<k, P_g(b)=0 is also a proper affine hyperplane, since n(b)!=0. There are finitely many such b. By irreducible-density select a monic irreducible g avoiding all these hyperplanes. The nonconstant P_g has degree <k and thus has a root b in F. That root cannot be a zero of D. Full column rank and n(b)v(b)=0 imply solvability of the rectangular system over F. Its solution gives U of degree k-1 with prescribed leading and constant coefficients. All factors of H_b U are split, its degree is kd, and its compression is precisely g. This concludes the separable case.

## 6. Purely inseparable minimal degree

If there is no separable irreducible of minimal degree k, choose a minimal irreducible; it is inseparable, so F has characteristic p>0, is imperfect, and k is divisible by p. Since a non-pth-power a exists, Y^p-a is irreducible: in an algebraic closure it is (Y-alpha)^p, and if a proper monic factor (Y-alpha)^r with 1<=r<p had coefficients in F then -r alpha would be in F, a contradiction. Thus k=p. We already handled p=2, so p>=3. Admissibility implies p does not divide d, since if p|d and X^d-a has a root then a is a pth power.

Return to Section 3, for any d>=2. Take a fixed monic split R of degree d-2 with R_0!=0 (R=1 for d=2), and c0!=0. Let

    H_B=R(X)(X^2+B X+c0),   J=XR,
    q=(X+s)^d-s^d.

Every H_B splits because quadratic polynomials split (k>=3), and q-b splits because d is admissible. H_0(0)=c0 R_0!=0 and J(0)=0. For 1<=j<=p-1, the diagonal of L equals the coefficient of X^(dj) in J q^j. Since deg J=d-1 and the subtraction of s^d in q affects q^j only in degrees <=dj-d, it equals

    L_jj = sum_(r=1)^(d-1) J_r binom(dj,r) s^r.

As polynomial in s this has nonzero coefficient of s, namely R_0*d*j, because p does not divide d or j. Infinitude of F permits s avoiding all zeros of these p-1 nonzero polynomials. Then every L_jj is nonzero. The triangular recurrence proves w_0(B) has degree exactly k-1. For the irreducible target Y^p-a the constant equation is therefore nonconstant of degree <k, giving a root in F. Section 3 finishes the construction without using separable density or any field extension beyond the definition of k.

This exhausts every infinite non-algebraically-closed field. In particular the previously known all-degree impossibility of nontrivial residue projections over infinite non-algebraically-closed fields now has an explicit exact cutoff depending only on the modulus and least irreducible degree, with a matching degree-local lower bound.

## 7. Exact Lean scope and next questions

[SharpProjection34.lean](../sims/SharpProjection34.lean), git blob 00569d9becdd239b3c85a3a88d6ae5be907206ff, checked in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, exit 0. Ten axiom reports, all within propext, Classical.choice, Quot.sound. The file verifies the natural-number exponent collision identities for the actual sparse specialization, its coefficient formula, leading triangular shape, last column and changing normal equations, and the coefficientwise triangular recurrence degree and nonzero leading term. The finite determinant/density and field-theoretic polynomial lifting arguments are proved explicitly above, not fully formalized. The quadratic witness dependencies are in the earlier manuscript and QuadraticPrefix34.lean. There are no claimed original-problem promotions.

This exact first-failure result may help reduce the no-lookahead finite extension question for arbitrary nonreal infinite fields with k>2: any long geometric progression of nonzero weights along a proper admissible stride of length >=k+1 can be ruled out immediately by the projection witness within the corresponding degree window. The arbitrary finite-support and weight-rigidity conditions for k>2 remain separate questions. For formally real fields, d>=2 is never admissible and the projection result is immediate. The prior 1977 finite-field and quadratic-test arguments, A15's all-moduli obstruction and A20's finite-cutoff results are not claimed as new; the additional exact bound a+kd and witness at that bound are the contributions here.
