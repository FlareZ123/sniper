# Quadratic Eulerian transfer and the full three-row family (a,b,2)

Agent 28, 2026-12-01. Partial result toward Alexandersson's natural-descent Ferrers real-rootedness conjecture. This is not a solution of the unrestricted conjecture; independent review and external priority remain pending.

## 1. A factorwise theorem allowing complex order roots

Write the order-polynomial series of an n-element naturally labeled poset as

    sum_{m>=1} Omega(m)t^{m-1} = P(t)/(1-t)^{n+1}.

Suppose Omega is a positive constant times (m)_h=m(m+1)...(m+h-1) times linear factors m+c with real -1<c<h, and real quadratic factors (m+c)^2+delta^2 with -1<c<h and

    delta^2 < (1+c)(h-c)/(h+1).                 (1)

Then P has degree n-h and all roots simple and negative (a constant is allowed).

Proof. Start with Omega=(m)_h, for which the numerator is h! and the denominator exponent h+1. If the current degree is v and the numerator degree is d=v-h, multiplication by m+c changes the numerator to

    [(1+c)+(v-c)t]P + t(1-t)P'.

Use x=-t/(1-t), Q(x)=(1-x)^d P(-x/(1-x)). Simple negative roots correspond to simple roots in (0,1). The preceding operation conjugates to

    D_{a,b} Q = [a-(a+b)x]Q + x(1-x)Q',
    a=1+c, b=h-c, a+b=h+1.

For a,b>0 this raises degree by one and has a root in each of the d+1 intervals between 0, the d simple roots, and 1: the endpoint values are aQ(0) and -bQ(1), and the values at a root rho are rho(1-rho)Q'(rho). All these roots are simple by degree. For complex c the same algebraic identity holds; the sum a+b does not depend on c. Thus a conjugate quadratic corresponds to D_{a,b}^2 Q+delta^2 Q.

Set Q1=DQ, and f=Q1/Q. The roots u of Q1 are in (0,1), simple and disjoint from those rho of Q. The rational identity

    f(x)/(x(1-x)) = a/x - b/(1-x) + sum_rho 1/(x-rho)

implies at a zero u of f that

    -u(1-u)f'(u)
       = a(1-u)^2 + b u^2 + u^2(1-u)^2 sum_rho (u-rho)^(-2)
       >= ab/(a+b).

Therefore, at such u, the ratio (D Q1+delta^2 Q)/Q equals u(1-u)f'(u)+delta^2<0. Since Q1'(u)=Q(u)f'(u) with f'(u)<0, the sign there agrees with that of Q1'(u). The endpoint signs of D Q1+delta^2 Q are those of Q(0), Q(1), because its endpoint values are (a^2+delta^2)Q(0), (b^2+delta^2)Q(1). Compared to the signs of Q1 at the endpoints, these are respectively the same and opposite. Consequently there is one zero in each of the d+2 intervals cut out by the d+1 roots of Q1 and endpoints. Degree is d+2 because the leading multiplier of D on degree d is -(a+b+d). All are simple. This proves (1), including iteration in any factor order.

A useful refinement when d preceding roots are already present: let L and R be the counts on the two sides of u. Put A=a+sum_{rho<u} u/(u-rho), B=b+sum_{rho>u}(1-u)/(rho-u). Then the equation f(u)=0 yields u=A/(A+B). Since each summand in A-a, B-b exceeds 1, replacing its square in the energy identity by itself bounds the energy below by AB/(A+B), hence by

    (a+L)(b+R)/(a+b+d) >= min(a(b+d),b(a+d))/(a+b+d).

Here monotonicity of AB/(A+B) and concavity of (a+L)(b+d-L) in L give the inequalities. This improves the permissible imaginary part after earlier factors. Equality is harmless when d>0, since the replacement of at least one square was strict. No optimality claim is made.

In particular, if all non-chain order roots lie in the vertical strip -(h-1)<=Re m<=0, |Im m|<sqrt(h/(h+1)), then all factors meet (1): for 0<=c<=h-1 the minimum of (1+c)(h-c) is h. This criterion does not require the order polynomial itself to be real-rooted.

## 2. Application to every Ferrers shape (a,b,2)

**Theorem.** For integers a>=b>=2 the natural-descent polynomial of (a,b,2) and its transpose has only simple negative zeros.

For b=2 the transpose is (3,3,1^(a-2)), already covered by the [double-row one-cell-tail theorem](double-hook-agent28.md). Assume b>=3. The flagged determinant for weak order maps (see [earlier derivation](equal-rows-agent28.md)) gives

    Omega(m) = (m)_a (m+1)_{b-1} P(m) / [2(a+2)!(b+1)!],

where P(m) is the determinant of the three rows

    [(a+1)(a+2), (a+2)(m+a), (m+a)(m+a+1)]
    [b(b+1),     (b+1)(m+b), (m+b)(m+b+1)]
    [2,          2(m+2),     (m+2)(m+3)].

In fact the flagged determinant before row factoring is det[binom(m+lambda_i+j-2,lambda_i-i+j)]_{i,j=1}^3. Factoring row i by (m+i-1)_{lambda_i-i+1}/(lambda_i-i+3)! for i=1,2 and 1/2 for i=3 gives the displayed formula.

Set d=a-b. Direct expansion gives P=Am^3+Bm^2+Cm+D with

    A=(b-1)(b+d)(d+1)
    B=b^3+2b^2 d+b d^2+5bd+3b+d^2-d
    C=b^3+b^2 d+3b^2+5bd+4b+2d^2+8d+4
    D=4b(b+1).

### Equal rows: a=b>=3

Here h=a+1, and

    P=(m+a)[a(a-1)m^2+a(a+3)m+4a+4].

The extra factor completes (m)_h. The quadratic center is -c with c=(a+3)/(2(a-1)) in [1/2,3/2]. If its roots are real, both are negative and their total absolute value is 2c<=3<=h-1. Otherwise their squared imaginary part is delta^2=4(a+1)/(a(a-1))-c^2<1/2: multiplying 1/2-delta^2 by 4a(a-1)^2 gives

    2a(a-1)^2-16(a+1)(a-1)+a(a+3)^2
    =3X^3+13X^2+8X+4 >0, X=a-3>=0.

Since h/(h+1)>1/2, the factorwise theorem applies. This includes the smallest case (3,3,2) with genuinely nonreal order roots.

### Unequal rows: d>=1, b>=3

Now h=a>=4, and s=a-1. We show that all cubic roots satisfy

    -s < Re m < 0,       |Im m| < 1/2.          (2)

For a real cubic Az^3+Bz^2+Cz+D with positive coefficients, BC>AD implies all roots have negative real part. Indeed, real roots cannot be nonnegative; if a conjugate pair x+-iy has x>=0 and the third real root is r<0, Vieta gives (BC-AD)/A^2=-2x[(x+r)^2+y^2]<=0, a contradiction.

Apply this elementary criterion also to -P(-s-z), whose coefficients are A,

    B1=3As-B, C1=3As^2-2Bs+C, D1=As^3-Bs^2+Cs-D.

For b=X+3,d=Y+1 all of A,B,C,D, BC-AD, B1,C1,D1,B1C1-AD1 have nonnegative coefficients and strictly positive constant term. Exact coefficient certificates are given below. This proves the vertical part of (2).

For the horizontal part put u=B/A,v=C/A,w=D/A, and write

    P(z+i/2)/A = R(z)+(i/2)I(z),
    R=z^3+uz^2+(v-3/4)z+w-u/4,
    I=3z^2+2uz+v-1/4.

The discriminant of I is H/A^2 with H=4B^2-12AC+3A^2>0 by the certificate below. Thus I has two distinct real roots t1<t2. Reduction of R modulo I gives

    R mod I = [2(3v-u^2-3)z+9w-u(v+2)]/9.

Its slope is strictly negative (H>0). Define T=B^2-3AC+3A^2>0 and N=9AD-BC-2AB. The zero of this remainder is z0=N/(2T). Direct algebra gives

    4AT^2 I(z0) = 3AN^2+4BNT+(4C-A)T^2 = -9AK,

where

    K=A^4-6A^3 C+2A^2 B^2+9A^2 C^2-27A^2 D^2
      -6AB^2 C+18ABCD-4AC^3+B^4-4B^3D+B^2 C^2.

The following exact coefficient certificate proves K>0 in the entire integer domain. Hence I(z0)<0, so t1<z0<t2; the negative slope of the remainder implies R(t1)>0>R(t2).

Now R/I has a real linear polynomial part with positive slope 1/3 and two real simple poles t1,t2, with residues R(tj)/I'(tj)<0. Therefore for Im z>0 its imaginary part is strictly positive (each negative residue divided by z-tj also contributes positive imaginary part). It cannot be -i/2. On the real line the only potential zeros of R+(i/2)I would be common zeros, excluded by the strict signs at tj. Consequently every root of P(z+i/2) has Im z<0. Conjugation yields (2).

Every real cubic root is thus an allowable linear factor, and every conjugate pair satisfies delta^2<1/4<h/(h+1). The remaining explicit rising-factor roots are within the chain interval. Apply Section 1. Ferrers-poset transposition is a poset isomorphism, preserving the weak order polynomial, so the natural-descent numerator is unchanged. This finishes the proof.

## 3. Exact certificate for uniform coefficient inequalities

For each expression in the table, substitute the indicated b,d and expand by distributivity in X,Y>=0. Every nonzero coefficient is positive. The table gives (number of nonzero monomials, minimum nonzero coefficient, constant coefficient), making the short independently executable certificate completely reproducible.

| Expression | Substitution (b,d) | Certificate |
|---|---|---|
| A | X+3,Y+1 | 8,1,16 |
| B | X+3,Y+1 | 9,1,72 |
| C | X+3,Y+1 | 8,1,104 |
| D | X+3,Y+1 | 3,4,48 |
| BC-AD | X+3,Y+1 | 24,1,6720 |
| B1 | X+3,Y+1 | 13,3,72 |
| C1 | X+3,Y+1 | 19,3,104 |
| D1 | X+3,Y+1 | 26,1,48 |
| B1 C1-AD1 | X+3,Y+1 | 49,8,6720 |
| H | X+3,Y+1 | 25,3,1536 |
| K | X+4,Y+1 | 81,2,4117632 |
| K | 3,Y+3 | 9,64,4005888 |
| K | 3,1 | 1,204800,204800 |
| K | 3,2 | 1,1491008,1491008 |

The four K cases cover all b>=3,d>=1. These are symbolic coefficient positivity certificates, not a finite numerical check of parameter values. The [standard-library replay](../sims/third-row-two-agent28.py) implements polynomial arithmetic as finite integer dictionaries, certifies the displayed identities and coefficient positivity, and also compares against the independent order determinant (3,045 evaluations) and original tableau DP plus exact h* Sturm counts (105 shapes). All passed locally. The previous all-real-order-root condition could not cover (3,3,2); this theorem removes that obstruction and extends to unbounded unequal rows with third row exactly two.

Remaining: shapes with further nontrivial rows, longer third rows, or an arbitrary one-cell tail after the third row. The strip criterion is only sufficient, and is not asserted to hold for all Ferrers order polynomials.
