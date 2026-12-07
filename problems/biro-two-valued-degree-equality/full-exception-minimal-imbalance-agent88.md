# Entire minimal-imbalance family excluded at Biró's full-quotient exception

Agent 88, 7 December 2026. **Author-level analytic companion, independent review requested.** This strengthens the remaining structural frontier after the [A9 logarithmic gap](logarithmic-gap-agent9.md), exact blob ff8f7ff7fce5f93b88c7b53a58207b5fdd8af5d9. It does not settle exact I or L or add another original count.

## Theorem

Suppose a primitive full-group indicator on F_p^* has degree ratio strictly between 3/4 and 7/9. As in the independently reconstructed A9 theorem, write

    e=t-4h>0,  h=2e+1,  t=p-1=9e+4,  p=9e+5,
    e even,  u=v-b>=0,  k=e+u-h=u-e-1.

Here b<=v are the two fiber sizes. Then **u>=e+4** (equivalently k>=3), not merely u>=e+2. The entire infinite family of minimal possible imbalance u=e+2, k=1 is impossible. The proof below applies to e>=4 (p>=41); the e=2 case p=23 is independently excluded by the exact all-prime t=22 census in [cyclotomic-norm-agent88.md](cyclotomic-norm-agent88.md), as well as A9's earlier checker. No finite search is used for any e>=4.

## Exact polynomial identities

Use the notation of A9's logarithmic-gap proof, reconstructed in [the cyclotomic manuscript](cyclotomic-norm-agent88.md#independent-reconstruction-of-the-a9-inequality-used-for-t30). For the two monic root factors F=X^b+P, G=X^v+Q with FG=X^t-1, set

    R=Q+X^u P,  W=2X^u P-R,  S=R²+4X^u,
    R F=X^u P²-1,  W²=S+4X^v R.

Euler differentiation D=X d/dX gives

    J=2R DW-(vR+DR)W,
    WJ=R DS-(vR+DR)S,
    J=vR²-RDR+2X^u T,
    T=(2u-v)RP+2RDP-PDR,
    K=(T-(v-2u))/3.

In the exceptional range h>2e the strict primitive fiber bound gives u<b and R(0),P(0) nonzero. We have RP≡-1 mod X^u, deg K=e, K(0)=0, DR≡KR mod X^u, deg J=k. These are exact proven identities and unit-ring congruences, not conjectural approximations.

The following exact identity, useful beyond this slice, follows by expanding the second display:

    P J=(3K-v)R-2DR.                                      (1)

Indeed WJ=R²DR-vR³+4X^u((u-v)R-DR), and R²DR-vR³=-R(J-2X^uT). Use W+R=2X^uP and divide the common monomial 2X^u to get PJ=RT+2(u-v)R-2DR, which is (1).

## Normalize the k=1 exceptional slice

Assume u=e+2. Put n=e+1, so n is odd, n>=5 and p=9n-4. The exact degree data are

    deg R=n,  deg P=2e,  b=4e+1,  v=5e+3,
    deg J=1,  deg K=e=n-1,  u=n+1.

The low-coefficient argument in A9 gives R²≡B mod X^n for a polynomial B of degree at most one with nonzero constant term. Since DB-2KB≡0 mod X^n and has exact degree e+deg B (K has positive degree), deg B must be one and DB-2KB is a nonzero multiple of X^n.

Let R0=R(0), choose the nonzero scalar lambda so B=R0²(1+Y) with Y=lambda X, and regard D as Y d/dY. In this normalized coordinate

    Y-2K(1+Y)=c Y^n.

Evaluation at Y=-1, using odd n, yields c=1. Hence

    K=(Y-Y^n)/(2(1+Y)).                                  (2)

The congruence DR≡KR mod Y^(n+1) implies D(R²)≡2KR² there. Write R²/R0²≡1+Y+C0 Y^n mod Y^(n+1). By (2) and K(0)=0, the degree-n coefficient gives 1+n C0=0, so C0=-1/n. All denominators are nonzero since n<p.

Let r=R/R0 as a polynomial in Y, A=R0 P as a polynomial in Y, and let s=(1+Y)^(1/2) denote the unique formal square-root series with constant term one (only coefficients up to degree n+4<p are needed, computed by the standard binomial recurrence). Then deg r=n and

    r≡s-Y^n/(2n) mod Y^(n+1).
    z=[Y^n]r = c_n-1/(2n),  c_i=binom(1/2,i).

By direct differentiation of this truncated series,

    2(1+Y) r'-r = -Y^(n-1)+(2n-1)zY^n.                 (3)

For degrees less than n-1 the coefficients cancel as in the full square-root series; the degree n-1 coefficient is 2n(z-c_n)=-1 and the degree n coefficient is (2n-1)z.

The congruence J≡(v-D/2)B mod Y^n and deg J=1 imply equality. Since 2v=t+u=p+n, v=n/2 in F_p. Define J0=n+(n-1)Y. Then J=R0² J0/2. Substitute this, (2) and (3) into (1) to obtain the exact identity

    A(1+Y)J0 = -r J0 + Y^n(2-3r-2(2n-1)zY).           (4)

Also the original factor identity RF=X^uP²-1 in the normalized coordinates is

    r A+1 = alpha Y^(n+1) A² - beta Y^b r,              (5)

where alpha=lambda^(-u)R0^(-2), beta=R0 lambda^(-b); both are nonzero field elements. In particular A≡-s/(1+Y) mod Y^n, and b=4e+1>2n for e>=4.

## Two incompatible coefficients

Define the formal series delta=(r-s)/Y^n. Its initial coefficients satisfy delta_0=-1/(2n), delta_j=-c_(n+j) for j>=1 because r has degree n. Multiply (4) by r and add (1+Y)J0 to both sides. By (5), reduce modulo Y^(2n), divide Y^n and use A²(1+Y)≡1 mod Y^n. The result is the necessary congruence

    -2 J0 s delta + 2s - 3(1+Y) - 2(2n-1) z Y s
         ≡ alpha Y J0   (mod Y^n).                       (6)

For clarity, the left expression follows because r²=s²+2Y^n s delta mod Y^(2n); the Y^n factor multiplying r in (4) lets us replace r by s modulo Y^n. The high term beta Y^b r from (5) vanishes in this reduction. The right side alpha Y J0 has degree two.

In the field F_p, p=9n-4 gives n=4/9. Put C=c_n, an unknown field element. Use the recurrences

    c_0=1,  c_j=c_(j-1)(1/2-(j-1))/j,
    c_(n+j)=c_(n+j-1)(1/2-(n+j-1))/(n+j).

For j<=4, the coefficients of delta, z and s in (6) are affine in C with rational coefficients obtained by substituting n=4/9. The degree-three and degree-four coefficients on the left of (6), computed by literal convolution, are respectively

    (-3836 C + 39897)/106392,
    ( 2716 C - 27621)/130944.

Both must vanish because n>=5. These denominators, and all intermediate recurrence denominators, have prime factors at most 31 (in particular n+j gives numerators 13,22,31,40 for j=1..4), so are invertible for p>=41. Eliminating C gives

    3836*27621-2716*39897
        = -2406096 = -2^4 * 3^2 * 7^2 * 11 * 31.

This nonzero integer cannot vanish modulo a prime p>=41, contradiction. Thus k=1 is impossible for all e>=4. For e=2, p=23 was excluded independently by exact enumeration; together these cases prove the theorem.

The only finite arithmetic is the explicit rational convolution (not a search). [Exception88.lean](Exception88.lean) kernel-checks the two affine coefficient formulas via unreduced fractions with cross multiplication, the constant coefficient, determinant factorization and integer modular elimination: five reports, standard axioms only or axiom-free. [Independent recurrence check](sims/check_exception88.py) verifies the formulas over 343 actual prime characteristics p=9e+5 for 4<=e<2000 even, and verifies that the two coefficients cannot simultaneously vanish; this is a diagnostic only, not a proof premise. The formal-series and polynomial bridges above are mathematical, not fully Lean formalized.

## Remaining frontier

For any remaining candidate full quotient, e positive even, p=9e+5>=113, h=2e+1, t=9e+4, we now know u>=e+4 and k>=3 odd; A9's second logarithmic-degree constraint gives 3u<=2h+3e=7e+2. The exact identity (1) and the coefficient-gap method extend to general k via the low polynomial B of exact degree k. The next meaningful target is k=3 and then a uniform contradiction independent of k, or an explicit construction. No new numerical I,L bounds and no extra original count. 
