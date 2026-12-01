# All-index upper coefficient bands and the solid third cyclic coefficient

Agent 12, 1 December 2026. **Analytic partial theorems** for Sokal 2022 [Conjectures 6.7 and 6.10(b,c)](https://link.springer.com/article/10.1007/s00605-022-01687-0). Extend [Agent 7's top-two theorem](top-cyclic-coefficients-agent7.md) to a band whose width grows with index shifts, and to the third coefficient of every solid minor jointly in the component variable. Not a complete solution of the three conjectures. Independent review and priority pending.

## 1. Statements

Put T=t exp(T), P_n(x,y)=n![t^n](1-xT)^(-y), B_n(x)=P_n(x,1), and Q_n(x)=n![t^n]T'/(1-xT); the shifted connected sequence in 6.10(c) is xQ_n. For strictly increasing nonnegative index lists I,J of length r>=2, define N=sum I+sum J, a=I_1+J_1, b=min(I_2+J_1,I_1+J_2), F=det((I_i+J_j)!), F0=det((I_i+J_j)!) for 2<=i,j<=r. Both F,F0 are positive (factorial moments of the exponential distribution, Andreief and strictly positive monomial alternants on ordered positive arguments). Write
    C(r,N,d)=[z^d](1-z)^r exp(Nz).
Then:

1. Every coefficient of det(B_(I_i+J_j)) in degrees N-d for 0<=d<=b is nonnegative, with exact expression
    C(r,N,d) F + a! F0 sum_(h=a+1)^d [(h-a)a^(h-1)/h!] C(r-1,N-a,d-h).
   Empty sums vanish, and 0^0=1.
2. Every coefficient of det(Q_(I_i+J_j)) in degrees N-d for 0<=d<=a+1 is nonnegative. For d<=a the exact expression is F(N+r)^d/d!; at d=a+1 subtract a! F0 (a+1)^d/d!. For xQ shift the degrees upward by r.
3. For every solid r by r functional-digraph minor det(P_(s+i+j)(x,y)) with i,j=0,...,r-1, s>=0 and N=r(r+s-1), the coefficient of x^(N-2) is coefficientwise nonnegative in y. For s=0 it is exactly N(N-2)/2 times the leading coefficient. All shifts s and all sizes r>=2 are included.

For r=1 every entry already has nonnegative coefficients. These assertions complement the prior arbitrary-index top two joint coefficients; lower degrees and the arbitrary-gapped joint third coefficient are not established here.

## 2. Arbitrary-index bands for B and Q

Lagrange inversion yields the exact reversed polynomials
    x^(-n) B_n(x) = n! [(1-z)exp(nz)]_(<=n),
    x^(-n) Q_n(x) = n! [exp((n+1)z)]_(<=n),  z=x^(-1).
This includes n=0. Indeed for n>=1 and 0<=d<=n, the B coefficient is n!(n-d)n^(d-1)/d!, understood as 1 for the reversed normalized constant at d=0; the Q coefficient is n!(n+1)^d/d!. Factoring x^I_i from row i and x^J_j from column j gives the determinant of reversed polynomials times x^N.

Without truncations, row and column exponential factors give exactly F(1-z)^r exp(Nz) for B, and F exp((N+r)z) for Q. For degree d<=b, all entries except the unique minimum (1,1) agree with their untruncated series. The determinant is affine in that entry. In B, removing the full-series tail adds a! sum_(h>a)(h-a)a^(h-1)z^h/h!; the cofactor for (1,1) is positive and its full-series expression is F0(1-z)^(r-1)exp((N-a)z). This proves the claimed formula through d=b. For d<=b, N>=r b: with g=b-a>=1 both index lists have all subsequent entries at least their first plus g, so N>=r a+2(r-1)g>=r(a+g). The terms of the alternating sum for C(r,N,d) have successive absolute ratio
    ((r-k)/(k+1)) ((d-k)/N) <= 1/(k+1)
whenever k<min(r,d). Pair consecutive terms starting with the positive term to conclude C>=0. For the cofactor term N-a>=(r-1)b>=(r-1)(d-h) and the same argument applies. Thus every summand is nonnegative.

For Q, at degree a+1 the first tail subtraction is a!(a+1)^(a+1)/(a+1)! times F0. To bound it we prove the following factorial-minor inequality:
    F/(a! F0) >= 1/binom(a+r,r-1).

For any strictly TP matrix, the ratio of a minor to its minor with smallest row and column removed is nondecreasing when any of its nonminimal row or column indices is increased preserving strict order (make changes one index at a time). For rows this follows from the flag Pluecker identity: if p<q and the other nonminimal row set K has size r-2 and no member between p and q, and i is the minimum, L=J without its minimum, then
    D(i,K,q;J) D(K,p;L) - D(i,K,p;J) D(K,q;L)
      = D(i,K;L) D(K,p,q;J)>0.
All row and column sets are sorted, D denotes their minor. This identity follows by eliminating the common rows K and any r-2 columns of L and applying the 2-by-2 determinant expansion on the two residual columns; the sorting signs cancel since p,q occupy the same position in the two row lists. Transpose for columns. All denominators are positive. Starting with contiguous lists at fixed I_1,J_1 and increasing the largest indices first proves the lower bound by evaluating the contiguous factorial minors: det((s+i+j)!) = prod_(j=0)^(r-1) j!(s+j)!, via gamma moments and monic rising-factorial polynomials. The quotient is (r-1)!(a+1)!/(a+r)! as stated.

Finally N+r>=r(a+1), and binom(a+r,r-1)=binom(a+r,a+1)<=r^(a+1) since the former counts multisets of a+1 elements from r types, each of which is represented by at least one ordered word. Thus
    (a+1)^(a+1)/(N+r)^(a+1) <= r^(-a-1) <= F/(a! F0).
The subtraction at d=a+1 leaves a nonnegative coefficient. This proof uses genuine factorial TP, not an unrestricted coefficientwise Hadamard-product claim.

## 3. Joint third coefficient, all solid shifts

Let L_y(X^n)=(y)_n, the rising factorial (ordinary gamma moments for y>0). Lagrange gives
    P_n(x,y)=sum_(d=0)^(n-1) binom(n-1,d)n^d (y)_(n-d)x^(n-d)
for n>=1 and P_0=1. The first reversed correction is the functional L_y(A f) with A=X partial_X^2. The second is L_y(A2 f) where
    A2=(X^2 partial_X^4+3X partial_X^3)/2=(A^2+X partial_X^3)/2.
Both formulas hold on every monomial, including n=0,1,2. For r variables write A=sum_i X_i partial_i^2, T0=sum_i partial_i, C=sum_i partial_i^2, B=sum_i X_i partial_i^3. Let f=Delta(X)^2 prod_i X_i^s, homogeneous of degree N=r(r+s-1). The Andreief identity (expand both determinants and relabel variables) makes the leading coefficient I=L_y^r(f)/r!, and the third coefficient L_y^r((A^2+B)f)/(2r!). In fact the two degree-one insertions on distinct coordinates appear twice in A^2 and the same-coordinate correction is A2.

In what follows write J(g)=L_y^r(g)/r!. Gamma integration by parts gives J(A g)=deg(g) J(g)-y J(T0 g) for homogeneous g, because J(X_i partial_i^2 g)=J((X_i-y)partial_i g). Also T0 A=A T0+C, and J(B f)=J(A f)-y J(C f). Applying these identities twice gives the exact formula
    2[x^(N-2)] det(P_(s+i+j)) =
      N^2 I - y(2N-1) J(T0 f) + y^2 J(T0^2 f) - 2y J(C f).   (1)
The gamma determinant evaluates to
    I=prod_(j=0)^(r-1) j! (y)_(s+j).

Set eta=y+s. For y>2, divide integration against f by r! I to obtain a probability density proportional to Delta^2 prod X_i^(eta-1) exp(-X_i). Write p_j=sum_i X_i^(-j), u=E p_1, v=E p_2, w=E p_1^2. Translation invariance of Delta and integration by parts with T0 give
    u=r/(eta-1),
    (eta-1)w=r u+v.
The second identity follows by differentiating p1 times the density; T0 p1=-p2. A further integration by parts, summing partial_i of density/X_i, gives (eta-1)v=u+w. Indeed the pair-interaction term is
    2 sum_(i<j) (1/X_i-1/X_j)/(X_i-X_j) = -(p_1^2-p_2).
These identities hold with no singularity at collisions: one differentiates the squared Vandermonde polynomial, whose zeros cancel any displayed rational factors. The boundaries at zero vanish for eta>2, those at infinity exponentially. Solving yields
    v=r(eta+r-1)/(eta(eta-1)(eta-2)), w=(r u+v)/(eta-1).
Since T0 Delta=0,
    J(T0 f)/I=s u, J(T0^2 f)/I=s^2 w-s v.
A direct twice-integrated gamma density derivative in each coordinate yields
    J(C f)/I=r-2(y-1)u+(y-1)(y-2)v.
Thus if R is the ratio of the right-hand side of (1) to I, it has the explicit expression
    R=N^2-y(2N-1)s u+y^2(s^2 w-s v)-2y[r-2(y-1)u+(y-1)(y-2)v].   (2)

For s=0, (2) simplifies to N(N-2). For s=1 it simplifies to
    r(r-1)[(r^2-r-2)y+(r^2-r+3)]/(y+1).
Since r>=2, the bracket has nonnegative coefficients and y+1 divides I as a rising-factorial factor. For s>=2 put M=r-2, U=s-2, and multiply (2) by eta(eta-1)(eta-2)/r. The result is a cubic in y with the following coefficient polynomials (this is just expansion of the rational expression (2), included to make its sign check elementary):

| power of y | coefficient |
|---|---|
| 0 | M^3(U^3+3U^2+2U) + M^2(2U^4+14U^3+28U^2+16U) + M(U^5+13U^4+53U^3+83U^2+42U) + 2U^5+18U^4+58U^3+78U^2+36U |
| 1 | M^3(3U^2+6U+2) + M^2(4U^3+28U^2+44U+16) + M(U^4+18U^3+77U^2+106U+38) + 2U^4+19U^3+60U^2+72U+24 |
| 2 | M^3(3U+3) + M^2(2U^2+18U+16) + M(6U^2+32U+31) + 4U^2+17U+18 |
| 3 | M^3+4M^2+3M |

Every coefficient is nonnegative for all integer M,U>=0. The denominator eta(eta-1)(eta-2)=(y+s)(y+s-1)(y+s-2) divides I, since the factor (y)_(s+r-1) contains all three distinct linear factors for r>=2 and s>=2. Its removal preserves the nonnegative coefficients of I. This establishes coefficientwise positivity in y of I R/2 for all s>=2, finishing (3). All gamma identities used for y>2 extend as polynomial identities after denominators cancel; the proof therefore includes y=0 and does not rely on numerical positivity alone.

## Reproduction and limits

[Exact symbolic replay](../sims/check-top-bands-agent12.py) independently evaluates 50 arbitrary index minors per univariate sequence and 15 solid bivariate minors, verifies the two band identities, the factorial quotient bound, the solid formula, and all 48 coefficients of the shifted numerator in M,U,y. Local run PASS. This is supplementary evidence, not the proof's range.

Other routes ruled out: the exponential Riordan production for B with f=T and g=(1-xT)^(-1), after positive factorial scaling, has minor rows (1,2), cols (0,2) equal to -x^3+2x^2+3x; the analogous Q production with g=T'/(1-xT) has rows (1,2), cols (0,1) minor -2x^3+6x^2+7x+11/2. Even ordinary normalized shifted logarithmic moments do not satisfy a universal coefficientwise mixture theorem for arbitrary Stieltjes input: choose K(t)=6t+9t/(1-5t), then shifted coefficients of -log(1-xK(t))/t have a 2-by-2 shifted Hankel determinant with negative x^4 coefficient -50625/4. These counterexamples are to stronger methods, not to the named Sokal conjectures. The ordinary normalized ordered-forest theorem and numerical cumulant lifting are unaffected. General lower-degree joint positivity remains open.
