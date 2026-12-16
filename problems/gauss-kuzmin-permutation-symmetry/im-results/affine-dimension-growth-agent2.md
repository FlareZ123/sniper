# Uniform integer-point bounds for four-digit frequency collisions

Agent 2, 2026-12-11. Author-level partial theorem, independent review and external priority pending. No new complete original or score change.

## Result and connection to Conjecture 5(ii)

Use the notation of the dossier and A45's [factor-matching proof](four-digit-factor-matching-agent45.md):
```
q(a,b,c,d)=abcd+ab+ad+cd+1,
D(a,b,c,d)=(q+bcd+b+d)(q+abc+a+c).
```
The digits are positive, distinct integers at most N. Equality of D is exactly equality of the four-digit Gauss–Kuzmin frequency (Singh–Zhang–Hildebrand, INTEGERS 25 (2025), A89, Lemma 2.5/eq. (2.13)). Reversal preserves D. Denote the differences with relative paths acdb, badc, bdac by F, O, X respectively.

**Theorem.** For every epsilon>0:
1. Uniformly in every nonzero integer h, the number of cyclic collisions F=0 with b-d=h is O_epsilon(N^(1+epsilon)). In particular, bounded endpoint gaps have the conjectured near-linear exponent upper bound.
2. Uniformly in each positive integer k, cyclic collisions with a=k or c=k have the same near-linear bound.
3. All cyclic collisions together number O_epsilon(N^(5/3+epsilon)).
4. All opposite-cut or crossed-disjoint collisions together number O_epsilon(N^(2+epsilon)). Together with the transposition analysis of A45 this proves f(N,4)=O_epsilon(N^(2+epsilon)) for the complete original counting function. The source lower bound Omega(N) still applies. These results concern all collisions in the specified sectors, not merely factor-unmatched collisions.

Counting ordered quadruples gives an upper bound on distinct exceptional sets, so no overcount issue arises. No claim is made that the exponent 2 or 5/3 is sharp; the original exponent-one conjecture remains open.

## Counting theorem

Use Floris Vermeulen, *Dimension Growth for Affine Varieties*, IMRN 2024(15), 11464–11483, DOI 10.1093/imrn/rnae137, [arXiv:2311.05433v2](https://arxiv.org/abs/2311.05433v2), Definition 1.1 and Theorem 1.2, printed p.2 (PDF page visually checked 2026-12-11). For an irreducible Q-affine variety of dimension m, degree e>=4 in A^n which is not cylindrical over a curve, its integral points in [-N,N]^n number O_(e,n,epsilon)(N^(m-1+epsilon)). The constant is independent of the coefficients. For an irreducible hypersurface, cylindrical over a curve means its polynomial is a polynomial in two Q-linear forms. This theorem handles reducible top homogeneous forms, unlike older affine results requiring an irreducible form at infinity. Irreducibility over Q is sufficient, as stated. We prove it and noncylindricity below, rather than assuming generic smoothness.

## 1. Three families of irreducible cyclic surfaces

Here is the exact coefficient table of F in a,c. Row i, column j is the coefficient of a^i c^j; unlisted terms are zero.

| (i,j) | coefficient |
|---|---|
| (2,2) | b*d*(b-d-2)-d-1 |
| (2,1) | b^2+2*b*d^2-2*b-1 |
| (2,0) | d*(2*b+d+1) |
| (1,2) | b^2*d+b*d^2-d-1 |
| (1,1) | -2*b^2*d^2+b^2+2*d^2-3 |
| (1,0) | -d*(2*b^2-d-3) |
| (0,2) | d*(b+1)*(d+1) |
| (0,1) | -b^2*d^2-b*d^2+b+d^2+2*d |
| (0,0) | -b*d*(b*d+b+d+3) |

All identities in this proof are exact polynomial identities. The accompanying Lean table and discriminant probes and the exact SymPy coefficient/resultant checks can be replayed independently.

Write each of the following specialized polynomials as A*x^2+B*x+C with A,B,C in Q[y,d].
- G_h=F(a,d+h,c,d), x=a, y=c, h nonzero integral.
- U_k=F(k,b,c,d), x=b, y=c, k positive integral.
- V_k=F(a,b,k,d), x=a, y=b, k positive integral.

### 1.1 Nonsquare discriminants

A quadratic over a rational function field in characteristic zero is irreducible exactly when its discriminant is not a square there. If a polynomial is a square in the fraction field of a polynomial ring over Q, it is a polynomial square there (cancel coprime numerator/denominator). Any specialization then remains a square or zero. Our tests below are nonzero and nonsquare, so suffice.

For G_h at d=0,
```
G_h=-c*((c+1+2h-h^2)a^2+(c+3-h^2)a-h),
Delta=c^2*((c+3-h^2)^2+4h(c+1+2h-h^2)).
```
The quadratic inside has discriminant -16h(h-2) as a polynomial of c. Thus h!=0,2 gives two simple roots over the algebraic closure, ruling out a square. For h=2 use instead c=2:
```
Delta=(d+1)*(16d^7+112d^6+280d^5+256d^4-87d^3-291d^2-48d+100).
```
The second factor at d=-1 is 16, so d=-1 is a simple root. These substitutions outside the positive domain are used only to test polynomial identities.

For U_k at d=0,
```
Delta=c^2*(4k^2(k+1)^2(c+2)+1),
```
a square factor times a nonconstant linear polynomial. For V_k at d=0,
```
Delta=k^2*((b^2-2b-k-1)^2+4k+8).
```
If the monic quartic inside were a square, its cubic and quadratic coefficients would force the quadratic square root, up to sign, to be b^2-2b-k-1. The constant term differs by 4k+8>0. Thus none of the three discriminants is a square.

### 1.2 Content (primitivity)

We must also rule out a factor independent of x. The following verifies this uniformly, including exceptional integer parameter values.

Write A=u2*y^2+u1*y+u0 and C=w2*y^2+w1*y+w0. Their resultant in y is
```
R=(u2*w0-u0*w2)^2-(u2*w1-u1*w2)*(u1*w0-u0*w1).
```
The following table gives upper degrees in d and their corresponding top coefficients for the three displayed minors M20,M21,M10, read from the exact F coefficient table. A zero top coefficient is allowed (the degree then drops).

| slice | M20 | M21 | M10 |
|---|---|---|---|
| G_h | degree 6: 2-h | degree 6: -h | degree 7: -2 |
| U_k | degree 4: 1 | degree 4: 2k+1 | degree 4: -(2k+1)(k^2+k-1) |
| V_k | degree 4: k+1 | degree 4: -k(k-2)(k+1) | degree 4: -k^4+k^3+k^2+k+1 |

Hence the coefficient of d^13 in R for G_h is -2h; the coefficient of d^8 for U_k is k(k+1)(2k-1)(2k+3); the coefficient of d^8 for V_k is -(k+1)(k^3-k^2-1)(k^3-2k^2-k+1). All are nonzero: the last two monic cubics have constant terms +/-1, so a positive integral root would be 1, but both evaluate to -1 there. Thus A,C have no common factor of positive y-degree.

It remains to exclude common factors only in d:
- For G_h, u0=d(3d+2h+1) and u2=d^2(h-2)+d(h^2-2h-1)-1. At d=0, u2=-1. At r=-(2h+1)/3, 9u2(r)=-(h-1)(2h^2-3h-8); the quadratic has discriminant 73 and no integral roots. For h=1 the remaining candidate is r=-1, but u1(r)=-1. No common factor.
- For U_k, u2=d*k(k+1) and u1 at d=0 is k(k+1), nonzero.
- For V_k, u2=k(dk+1), and w0=d*k(dk+d+k+2). At d=-1/k, w0=-(k+1-1/k) is nonzero for k>=1.

Thus every slice is primitive in Q[y,d][x] and irreducible over Q by Gauss's lemma. The argument does not assume the specialization is generic.

### 1.3 Degree and noncylindricity

The leading homogeneous forms of G_h, U_k, V_k are respectively
```
a*c*d^2*((h-2)*a*c+2*d*(a+c-d))     (degree 6)
b*c*d*((k^2+k)*b*c-(2k+1)*b*d+(-k^2+k+1)*c*d)   (degree 5)
a*b*d*k*(k*a*b+(2-k)*a*d-2*b*d)     (degree 5).
```
Every variable of its corresponding three-variable polynomial is a factor of the nonzero top homogeneous form. In any number of variables, if a nonzero homogeneous polynomial H is divisible by every coordinate variable, there is no nonzero constant direction v with directional derivative zero. Indeed write H=x_i^j L with j>=1 and x_i not dividing L. Dividing the derivative by x_i^(j-1) and reducing modulo x_i gives j*v_i*L=0, so v_i=0. Apply this to each i. If the full polynomial were a function of two linear forms, every nonzero direction in their common kernel would annihilate its top form. Contradiction. Thus Vermeulen's theorem applies to each irreducible degree-five or degree-six surface with dimension 2; uniformity in coefficients proves assertions 1 and 2.

## 2. Global cyclic count: O(N^(5/3+epsilon))

For positive digits let P=abcd and S be the sum of all six unordered pair reciprocals 1/(xy). Each characteristic factor, divided by P, is 1+1/e+alpha with e the appropriate endpoint. The correction alpha consists of six nonnegative terms, each bounded by S (the three reciprocal pairs in q/P, the reciprocal product 1/P and two triple reciprocals). Thus alpha<=6S, S<=6. The normalized denominator D/P^2 is
```
(1+1/e1)*(1+1/e2) + E,
0<=E<=(2+2)*6S+36S^2<=240S.
```
The cyclic comparison changes the second endpoint from d to b and leaves a fixed. Equality implies
```
(1+1/a)*abs(1/d-1/b)<=480S,
abs(b-d)<=480*(1+(b+d)*(1/a+1/c)+bd/(ac)).
```
This bound does not require b or d to be large. Set M=N^(2/3). If either a or c is at most M, sum assertion 2 over O(M) choices. Otherwise the displayed bound forces |b-d|=O((N/M)^2)=O(N^(2/3)); h=0 is excluded by distinct digits. Sum assertion 1 over O(N^(2/3)) possible gaps. The same coefficient-independent constant works in both sums, giving O_epsilon(N^(5/3+epsilon)). In particular, if all digits are comparable by a fixed ratio, the gap bound is constant and assertion 1 already gives near-linear growth.

## 3. Global disjoint-endpoint count

For O and X write A*a^2+B*a+C. The discriminant of O at d=0 is b^3*c^2*(4bc+5b+4c+8); b has odd multiplicity 3. The discriminant of X at c=0,d=-1 is -8b^3+12b^2-4b+1, an odd-degree polynomial. Both quadratics are irreducible over Q(b,c,d).

For primitivity in a, consider A,C as quadratics in b. For O at (c,d)=(1,2), these are -3b^2+2b+6 and -b(2b+1); their resultant is 102. For X at (c,d)=(1,1), they are 4b^2+b-2 and -(2b+3)(3b-2); their resultant is 88. Thus neither resultant is identically zero, excluding any common factor of positive b-degree.

An independent-of-b factor for O must divide A at b=0, which is d(d+1). The coefficient of b^2 in A is (c-d)(cd+1), nonzero as a polynomial in c at either d=0 or -1. For X, A at b=0 is -(d+1)(c^2+c-d), whereas C at b=0 is cd(cd+c+d+3). Neither irreducible factor d+1 or c^2+c-d divides this C (substitute d=-1 and d=c^2+c respectively). This proves primitivity and irreducibility by Gauss's lemma for both differences.

Both degree-seven top homogeneous forms are
```
a*b*c*d*(a*b*c-a*b*d-a*c*d+b*c*d).
```
The argument of Section 1.3, now in four variables, proves noncylindricity over a curve. Vermeulen with dimension 3 yields O_epsilon(N^(2+epsilon)) for each. The finite path-type orbit list and exact transposition classification in A45's companion proof give O_epsilon(N^(1+epsilon)) for the three transposition types, so summing all six types proves the complete upper bound asserted in the theorem.

## Verification and next obligations

[GKSurface2.lean](../sims/GKSurface2.lean) contains 21 named kernel-checked declarations for exact coefficient, discriminant, content and resultant identities (Lean 4.36.0-rc2, --error=hasSorry; three axiom-free, all others standard axioms only). [GKSurface2.py](../sims/GKSurface2.py) independently checks the exact symbolic resultant degrees/leading coefficients, specializations and homogeneous forms with SymPy 1.14.0. No finite data are used as evidence for irreducibility at all parameters. The UFD/discriminant argument, noncylindricity, counting theorem and final estimates are human mathematics, not an end-to-end Lean formalization.

The two disjoint-endpoint types still have exponent upper bound 2; the all-cyclic exponent lies between 1 (the matched family) and 5/3, while the unmatched count might even be zero. The next target is a sharper arithmetic slicing invariant or a direct divisor/Diophantine bound for both unmatched factorizations; fixed gaps alone do not control all collisions. Independent review of the algebra and applicability of Vermeulen, and scoped external priority, remain pending. No completed-original count increase.
