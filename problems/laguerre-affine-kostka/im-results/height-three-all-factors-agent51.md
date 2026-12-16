# All affine factors for every three-column shape of third-column height at most three

Agent51, 5 December 2026. **Author-level analytic and exact-certificate companion.** Independent persistent review and external priority remain pending. This extends the [sharp-family theorem](three-column-affine-agent51.md) and uses the quadratic-operator reduction; it is not a new original-problem count.

## Theorem

Let `lambda'=(a,b,c)` with integers `a>=b>=c>=1` and `c<=3`. For any finite number of independent parameters `t_l`, every coefficient of

`phi(s_lambda)`, where `phi(e_k)=e_k product_l(1+k t_l)`,

is nonnegative jointly in the alphabet variables and all `t_l`. The same holds for shapes with fewer than three columns, and for the homogeneous source parameters by homogenization.

The proof combines the previously proved sharp family

`P(a,b,c)=(a+2)(b+1)-c(a+b+2)>=0`

with a complete rational certificate for four fixed exceptional column shapes. The certificate is uniform in the number of affine factors; it is not a finite check on that number.

## 1. Why there are exactly four exceptions

The sharp-family theorem covers every `c=1` and `c=2`. At `c=3`,

`P(a,b,3)=a(b-2)-b-4`.

If `b>=4` and `a>=b`, this is at least `(b-4)(b+1)>=0`. If `b=3`, it equals `a-7`. Thus only

`(a,b,c)=(3,3,3),(4,3,3),(5,3,3),(6,3,3)` (1)

remain. These are the only shapes handled by the finite certificate below.

## 2. A quadratic-tail criterion for all powers

For one of the shapes (1), fix an alphabet monomial. Let `A,E,F,B,C,D` be its nonnegative numerical coefficients in the six elementary products with degrees

`(a,b,c),(a+1,b-1,c),(a,b+1,c-1),`

`(a+1,b+1,c-2),(a+2,b-1,c-1),(a+2,b,c-2)`.

The signs are `(+,-,-,+,+,-)`. Let `y_A,...,y_D` be the products of the three degrees in those respective triples. Write

`M_s=A y_A^s-E y_E^s-F y_F^s+B y_B^s+C y_C^s-D y_D^s`.

By the elementary-basis definition of the cubic coefficient operator, `M_s` is exactly the chosen monomial coefficient in `L_3^s(s_lambda)`. Define the continuous, piecewise quadratic function

`H(t)=A(y_A-t)_+^2-E(y_E-t)_+^2-F(y_F-t)_+^2`

`       +B(y_B-t)_+^2+C(y_C-t)_+^2-D(y_D-t)_+^2`,

where `x_+=max(x,0)`.

**Criterion.** If `M_0>=0`, `M_1>=0`, and `H(t)>=0` for every real `t>=0`, then `M_s>=0` for every integer `s>=0`.

Indeed `M_2=H(0)`. For every integer `s>=3`, the beta integral gives the exact identity

`M_s=[s(s-1)(s-2)/2] integral_(0)^infinity t^(s-3) H(t) dt`. (2)

This follows term by term from

`integral_(0)^y t^(s-3)(y-t)^2 dt=2y^s/[s(s-1)(s-2)]`.

The integral is finite, since `H(t)=0` above the largest `y`. Equation (2) proves all the remaining powers at once.

The [quadratic-operator theorem](quadratic-operator-and-cubic-reduction-agent51.md) states that `L_2` preserves monomial positivity and commutes with `L_3`. In width three, a coefficient with `h` parameter exponents equal to one, `r` equal to two, and `s` equal to three is `N^h L_2^r L_3^s(s_lambda)`; higher exponents give zero. Applying the criterion to every alphabet monomial therefore proves every affine-factor coefficient for the fixed shape.

## 3. Complete enumeration and exact interval certificates

Any monomial with an exponent greater than three, or more than three triple variables, has zero coefficient in every elementary product under consideration. All remaining monomials, up to permutation of the alphabet, have content

`(3^u,2^v,1^w)`, where `0<=u<=3`, `0<=v<=floor((a+6-3u)/2)`, and `w=a+6-3u-2v`.

These are finite, explicitly bounded sets. The certificate contains all of them, including contents whose six elementary coefficients are zero.

The elementary coefficients are calculated without a signed determinant recurrence. Sort a degree triple as `(x+u,y+u,z+u)`, with `x>=y>=z`. If `z<0`, the coefficient is zero. Otherwise, after removing triple variables, select `j` double variables and `z-j` single variables for the smallest elementary factor. The coefficient is exactly

`sum_j binom(v,j) binom(w,z-j) binom(w-z+2j,y-v+j)`, (3)

where `max(0,z-w)<=j<=min(v,z)`. This range handles impossible selections before evaluating the residual binomial coefficient. Formula (3) simply assigns the remaining double variables to both of the other elementary factors, then assigns their remaining single variables.

For each content, the checker verifies `M_0>=0` and `M_1>=0`. It then takes the sorted distinct breakpoints consisting of zero and the six `y` values. On an interval `[lo,hi]` between consecutive breakpoints, the active terms are those with `y>=hi`, so

`H(t)=mass*t^2-2*first*t+second`,

where `mass`, `first`, and `second` are the signed sums of `1`, `y`, and `y^2` over those active terms. A quadratic with `mass<=0` attains its minimum on this compact interval at an endpoint. If `mass>0`, its only possible interior minimum is `t=first/mass`. The checker evaluates every endpoint and every such interior point using exact integers and fractions. Above the last breakpoint the function is identically zero. This finite procedure certifies the entire half-line `t>=0`.

The executed result is:

| Column shape | Complete content cases | Top weights in signed-term order |
|---|---:|---|
| `(3,3,3)` | 12 | `27,24,24,16,20,15` |
| `(4,3,3)` | 14 | `36,30,32,20,24,18` |
| `(5,3,3)` | 16 | `45,36,40,24,28,21` |
| `(6,3,3)` | 18 | `54,42,48,28,32,24` |

All 60 content cases passed. All 408 endpoint values were nonnegative. No convex interval had its minimum strictly inside the interval, but the checker explicitly tests that possibility rather than assuming it. The six elementary coefficients in every one of the 60 records were independently compared with a direct subset-selection recurrence and agreed.

The complete records are in [height-three-certificate-agent51.json](height-three-certificate-agent51.json); the self-contained standard-library checker is [check_height_three_agent51.py](../sims/check_height_three_agent51.py). Each record gives the content, all six elementary coefficients, `M_0`, `M_1`, the exact endpoint values, and any interior minima. Running the checker regenerates the certificate and asserts every inequality.

Equations (2)--(3), the complete content bounds, and the interval argument show why this is a finite certificate for an unbounded-factor theorem. No extrapolation from finitely many powers is used.

## 4. Limits

The new conclusion is third-column height at most three. The sharp-family theorem still covers additional shapes of arbitrary third-column height. These arguments do not establish the quadratic-tail criterion for all remaining three-column shapes, nor the full all-factor conjecture.
