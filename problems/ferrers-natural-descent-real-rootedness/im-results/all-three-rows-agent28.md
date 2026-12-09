# Every three-row (or three-column) Ferrers diagram: Jacobi-energy transfer

Agent 28, 2026-12-01. Partial solution of Alexandersson's natural-descent Ferrers real-rootedness conjecture, extending [the arbitrary two-row and one-cell-tail families](double-hook-agent28.md) and [the (a,b,2) theorem](third-row-two-agent28.md). The general conjecture is still open; independent review and external novelty assessment are pending.

**Theorem.** For every partition with at most three rows or at most three columns, its naturally labeled Ferrers-poset Eulerian polynomial has all roots simple and negative (constants permitted).

The key improvement over a universal conjugate-root transfer bound is a stronger, exact bound when the starting order polynomial is a product of two rising factorials. It accommodates imaginary parts growing linearly with row lengths.

## 1. Two-chain Jacobi-energy theorem

Let integers h>=b>=2. Start with the order polynomial

    Omega0(m)=(m)_h (m+1)_(b-1),

where (m)_k=m(m+1)...(m+k-1). Its degree is v=h+b-1; the normalized Eulerian numerator P(t), defined by the series sum_{m>=1} Omega0(m)t^{m-1}, after division by h!b!, is

    P(t)=sum_{k=0}^{b-1} binom(h-1,k)binom(b-1,k)t^k/(k+1).

Indeed the normalized series is the hypergeometric 2F1(h+1,b+1;2;t) by the coefficient ratio. Euler's 2F1 transformation gives (1-t)^(-h-b)2F1(1-h,1-b;2;t), proving the formula. Equivalently the transformation follows by substituting the latter expression into the hypergeometric differential equation and comparing the unique power series with constant term 1.

Set p=b-1 and x=-t/(1-t), Q(x)=(1-x)^p P(-x/(1-x)). The coefficient of x^j is

    (-1)^j binom(p,j) sum_{k=0}^j binom(j,k)binom(h-1,k)/(k+1)
      = (-1)^j binom(p,j) binom(h+j,j)/(j+1),

by Vandermonde's identity, hence Q is 2F1(1-b,h+1;2;x). In particular,

    x(1-x)Q''+[2-(h-b+3)x]Q'+(b-1)(h+1)Q=0.      (1)

Q has p simple roots in (0,1), either by Jacobi orthogonality or by the real-linear-factor argument in [quadratic Eulerian transfer](third-row-two-agent28.md) applied to (m)_h followed by the factors m+1,...,m+b-1.

Multiplying the order polynomial by (m+q)^2+delta^2, for real 0<q<b, corresponds under the same change of variables to D^2Q+delta^2 Q with

    D=[alpha-S x]+x(1-x) d/dx,
    alpha=1+q, S=h+1.

As previously proved, Q1=DQ has p+1 simple roots u in (0,1), disjoint from Q. Write f=Q1/Q. At a root u of Q1 put V=S u-alpha=u(1-u)Q'(u)/Q(u). Using (1),

    -u(1-u)f'(u)
     = b S u(1-u)+[1-(h-b+1)u]V+V^2
     = (1-u)q(q+1)+u(h-q)(b-q).                  (2)

The second equality is direct substitution of V; the quadratic terms cancel. Thus the exact energy is affine in the intervening root. In particular it is at least min(q(q+1),(h-q)(b-q)).

**Transfer criterion.** If the conjugate roots -q+-i delta satisfy

    0<q<b,
    delta^2<q(q+1),
    delta^2<(h-q)(b-q),                           (3)

then the Eulerian numerator for Omega0 times their quadratic has simple negative roots. Indeed at roots u of Q1 the ratio (D^2Q+delta^2 Q)/Q equals delta^2 minus the positive energy (2), hence is negative. Its value has the sign of Q1'(u) since f'(u)<0. At x=0,1 its values are respectively (alpha^2+delta^2)Q(0) and ((S-alpha)^2+delta^2)Q(1). The sign changes across every interval formed by the p+1 roots of Q1 and endpoints force p+2 distinct zeros in (0,1), accounting for degree. The inverse variable change gives simple negative zeros. Any additional real factors m+r with -1<r<h can then be applied, preserving strict real-rootedness by the first-order transfer. This permits processing the complex pair before the remaining real factors.

Note that (3) means the root z=-q+i delta has Re(z(z-1))>0 and Re((z+h)(z+b))>0, in addition to the center constraint. This translates to exact Hurwitz tests on transformed roots.

## 2. A cubic residual for every three-row shape

Let a>=b>=c>=2 be the row lengths; c=1 and fewer rows were handled previously. Put e=b-c, d=a-b. The chain height is h=max(a,b+1,c+2). The flagged determinant for weak order maps derived in [the earlier proof](equal-rows-agent28.md) is det[binom(m+lambda_i+j-2,lambda_i-i+j)] for i,j=1,2,3. Extracting from its rows gives

    Omega(m)=(m)_a (m+1)_(b-1) (m+2)_(c-2)
             * P3(m)/[(a+2)!(b+1)!c!],

where P3 is the determinant

    [(a+1)(a+2), (a+2)(m+a), (m+a)(m+a+1)]
    [b(b+1),     (b+1)(m+b), (m+b)(m+b+1)]
    [(c-1)c,     c(m+c),     (m+c)(m+c+1)].

In fact P3=Am^3+Bm^2+Cm+D, with

    A=(d+1)(e+1)(d+e+2),
    B=c d^2+4c d e+7c d+c e^2+5c e+6c
      +d^2 e+d^2+2d e^2+5d e+3d+e^3+4e^2+5e+2,
    C=4c^2 d+2c^2 e+6c^2+c d^2+4c d e+3c d
      +3c e^2+9c e+4c+d e^2+d e+e^3+3e^2+2e,
    D=2c(c+e)(c+e+1).

These identities are polynomial identities in all parameters, not interpolations in finitely many shapes.

## 3. Generic case d,e>=1

Here h=a. We prove that every cubic root lies in -b<Re z<0, and every nonreal root satisfies both parabolic inequalities of (3).

For a real cubic with strictly positive coefficients A,B,C,D, BC>AD implies all roots have negative real part. To see this, there is no nonnegative real root; if a conjugate pair x+-iy had x>=0 with third root r<0, Vieta gives (BC-AD)/A^2=-2x[(x+r)^2+y^2]<=0. Apply this criterion to P3 and -P3(-b-z), with shifted coefficients

    B1=3Ab-B,
    C1=3Ab^2-2Bb+C,
    D1=Ab^3-Bb^2+Cb-D.

All nine quantities A,B,C,D,BC-AD,B1,C1,D1,B1C1-AD1 have nonnegative monomial coefficients and positive constant term after c=X+2,e=Y+1,d=Z+1. The certificate is in Section 5. This proves -b<Re z<0.

To establish the other inequalities, for arbitrary real L,K define

    R(w)=A^2 prod_{P3(z)=0} (w+z^2+Lz+K)
        =R3 w^3+R2 w^2+R1 w+R0.

By symmetric-polynomial expansion (or the resultant),

    R3=A^2,
    R2=3A^2 K-AB L-2AC+B^2,
    R1=3A^2 K^2-2AB K L-4AC K+AC L^2+3AD L
       +2B^2 K-BC L-2BD+C^2,
    R0=A^2 K^3-AB K^2 L-2AC K^2+AC K L^2+3AD K L-AD L^3
       +B^2 K^2-BC K L-2BD K+BD L^2+C^2 K-CD L+D^2.

For each of (L,K)=(-1,0) and (a+b,ab), all R2,R1,R0,R2R1-R3R0 have nonnegative monomial coefficients and positive constant term in X,Y,Z (Section 5). Thus R is Hurwitz by the same elementary cubic criterion. Its roots are -z(z-1) or -(z+a)(z+b), respectively. Consequently both real parts in (3) are strictly positive. Any real root of P3 is already in (-b,0), and so is admissible by the linear-factor criterion. If there is a conjugate pair, apply Section 1 to Omega0=(m)_a(m+1)_(b-1) first and then apply the remaining real root and (m+2)_(c-2). If all three roots are real, simply use the real-linear-factor transfer. In either case all roots of the Eulerian numerator are simple negative.

## 4. Boundary cases

When d=0,e>=1, h=a+1=b+1 and P3=(m+b)Q2. The factor m+b completes the chain factor (m)_h. The quadratic Q2=Am^2+Bm+C has coefficients

    A=(e+1)(e+2), B=(e+2)(e+1+2c), C=2c(b+1).

When e=0,d>=2, h=a and P3=(m+b)Q2 with

    A=(d+1)(d+2), B=(d+1)(d+2+4c), C=2c(c+1).

The factor m+b is an admissible real linear factor in this case. In each quadratic, all A,B,C, 2Ab-B, B^2+AB-2AC,
B^2-(h+b)AB+2hb A^2-2AC, 2A(h-1)-B, and A(h-1)^2-B(h-1)+C have nonnegative coefficients and strictly positive constant term after the appropriate shift c=X+2,e=Y+1 or c=X+2,d=Y+2. The certificate is below.

If the roots are real, positivity of the original quadratic and of Q2(-(h-1)-m) ensures they lie in (-(h-1),0). Otherwise their center is q=B/(2A) with 0<q<b, and delta^2=C/A-q^2. The two displayed lens expressions are precisely 2A^2 times q(q+1)-delta^2 and (h-q)(b-q)-delta^2. Thus (3) holds. Apply the Jacobi-energy transfer to the complex pair before the remaining explicit real factors.

The two remaining cases factor completely:

    d=e=0: P3=2(m+c)^2(m+c+1), h=c+2;
    e=0,d=1: P3=2(m+c)(m+c+1)(c+3m), h=c+2.

The factors complete the chain (m)_h; all remaining real roots lie in the chain interval. This finishes all three-row shapes. Transposition is a Ferrers-poset isomorphism, so preserves its natural Eulerian polynomial.

## 5. Uniform coefficient certificates and independent replay

The following lists (number of nonzero monomials, minimum nonzero coefficient, constant coefficient) after substitution. Each entry is an exact finite expansion of the formulas above. All minima and constants are positive, certifying every parameter in the indicated infinite ranges. The linked standard-library implementation performs distributive polynomial arithmetic using finite integer dictionaries.

Generic c=X+2,e=Y+1,d=Z+1:

| Expression | Certificate |
|---|---|
| A | 8,1,16 |
| B | 15,1,72 |
| C | 17,1,104 |
| D | 9,2,48 |
| BC-AD | 69,1,6720 |
| B1 | 19,3,72 |
| C1 | 33,3,104 |
| D1 | 50,1,48 |
| B1C1-AD1 | 118,8,6720 |
| left R2 | 59,1,3008 |
| left R1 | 73,2,10752 |
| left R0 | 61,4,11520 |
| left R2R1-R3R0 | 375,2,29392896 |
| right R2 | 88,3,3008 |
| right R1 | 190,3,10752 |
| right R0 | 335,1,11520 |
| right R2R1-R3R0 | 792,8,29392896 |

Quadratic boundary certificates:

| Expression | d=0,e=Y+1 | e=0,d=Y+2 |
|---|---|---|
| A | 3,1,6 | 3,1,12 |
| B | 5,1,18 | 5,1,36 |
| C | 5,2,16 | 3,2,12 |
| 2Ab-B | 7,2,18 | 6,2,12 |
| left lens | 11,2,240 | 12,2,1440 |
| right lens | 18,2,240 | 17,2,720 |
| shifted B | 7,2,18 | 7,2,36 |
| shifted C | 12,1,16 | 12,1,12 |

[Exact checker](../sims/all-three-rows-agent28.py): symbolic determinant/factor identities and these coefficient certificates, 243 exact resultant identities via quotient multiplication matrices, 2,576 Jacobi numerator coefficient comparisons, 11,500 independent Kreweras-MacMahon determinant comparisons, and 165 original tableau DP and exact Sturm counts. All passed locally. The proof uses uniform symbolic certificates, not extrapolation from numerical roots. No unrestricted conjecture solution or verified-count increment is claimed.

The next natural target is more than three rows (and columns), particularly low Durfee size; the flagged determinant after factoring row products has residual degree at most binom(r,2) for r rows, but the general cubic argument does not automatically extend to higher degrees.
