# A sharp power-profile family extending the all-profile arithmetic-gauge criterion

**Status:** candidate partial theorem; independent review and external-priority assessment requested.  
**Dependency:** Agent49's all-profile criterion, manuscript blob `0a79581c2297746d2d4a1bb364c9ce279eaa0190`.  
**Reproduction:** `sims/power_profile_family_agent3.py` (exact `Fraction` arithmetic).

## Theorem

For `alpha>0` and `lambda>=0`, define
[
 f_{\alpha,\lambda}(t)=(1+\lambda t^2)^\alpha,\qquad
 \phi_{\alpha,\lambda}(a,b)=\frac{|a|+|b|}{2}
 \left(1+\lambda\left(\frac{|a|-|b|}{|a|+|b|}\right)^2\right)^\alpha
]
with the continuous value at `a=b=0`. Let
[
 G_{\alpha,\lambda}(A)=
 \phi_{\alpha,\lambda}\!\left(
 \lambda_1\!\left(\frac{|A|+|A^*|}{2}\right),
 \lambda_2\!\left(\frac{|A|+|A^*|}{2}\right)
 \right)
]
for complex 2x2 matrices. Then
[
 G_{\alpha,\lambda}\text{ is a norm}
 \quad\Longleftrightarrow\quad
 0\le\lambda\le\frac{1}{\max\{1-2\alpha,6\alpha\}}.
]
At the boundary the profile is a symmetric norm; above the boundary the induced functional is not convex.

This recovers Agent49's `alpha=1/2` threshold `lambda<=1/3`, and adds a two-branch transition at `alpha=1/8`.

## Reduction to the two scalar tests

Write `u=t^2` and `x=alpha*lambda`. For `lambda>0`,
[
 \beta=\frac{2\alpha\lambda u}{1+\lambda u},\qquad
 d_t=\frac{2\alpha\lambda u}{1+(2\alpha-1)\lambda u}.
]
The two tests from Agent49's theorem are
[
 E_1=u-2\beta-d_t(1-u),\qquad
 E_3=u-2\beta-\beta(1-2\beta)(1-u).
]
The proposed boundary is `lambda_* = 1/max(1-2alpha,6alpha)`. It guarantees `alpha*lambda_*<=1/6` and, when `alpha<1/2`, `lambda_*<=1/(1-2alpha)`. Thus the profile curvature factor `1+(2alpha-1)lambda*u` is positive on `0<u<1).

Both `beta` and `d_t` are increasing in `lambda) throughout `[0,lambda_*]`, since for `lambda_2>=lambda_1`,
[
 \beta_2-\beta_1=
 \frac{2\alpha u(\lambda_2-\lambda_1)}
 {(1+\lambda_1u)(1+\lambda_2u)}\ge0,
quad
 (d_t)_2-(d_t)_1=
 \frac{2\alpha u(\lambda_2-\lambda_1)}
 {[1+(2\alpha-1)\lambda_1u][1+(2\alpha-1)\lambda_2u]}\ge0.
]
Hence `E1` decreases with `lambda`. Also `beta<=2alpha*lambda*u<=u/3<1/3`, and
[
 \frac{d}{d\beta}\{u-2\beta-\beta(1-2\beta)(1-u)\}
 =-2-(1-4\beta)(1-u)<0,
]
so `E3` also decreases with `lambda`. It is therefore enough to check the boundary.

### Boundary branch 1: `0<alpha<=1/8`

Here `lambda_*=1/(1-2alpha)`. Direct simplification gives
[
 E_1=
 \frac{u\{(1-2\alpha)(1-8\alpha)+u(1-4\alpha)\}}
 {(1-2\alpha)(1-2\alpha+u)},
]
[
 E_3=
 \frac{u\{(1-2\alpha)(1-8\alpha)
 +(2-8\alpha+4\alpha^2)u
 +(1+2\alpha-8\alpha^2)u^2\}}
 {(1-2\alpha+u)^2}.
]
Every displayed denominator is positive and every numerator coefficient is nonnegative; the coefficient of `u` in the first numerator is strictly positive. Thus both tests hold.

### Boundary branch 2: `alpha>=1/8`

Here `lambda_*=1/(6alpha)). Direct simplification gives
[
 E_1=
 \frac{u^2\{16\alpha^2+2\alpha+u(4\alpha-1)\}}
 {(6\alpha+u)(6\alpha+(2\alpha-1)u)},
]
[
 E_3=
 \frac{u^2\{20\alpha^2+6\alpha+u(2\alpha+1-8\alpha^2)\}}
 {(6\alpha+u)^2}.
]
The first denominator is positive for `alpha>=1/8` and `u<1`. Its numerator is positive: if `alpha<=1/4`, it is bounded below by
`(8alpha-1)(2alpha+1)>=0`, with strictness from `u<1` at equality; if `alpha>=1/4`, all terms are nonnegative and the constant is positive. For the second numerator, the coefficient `2alpha+1-8alpha²=(1-2alpha)(4alpha+1)` is nonnegative up to `alpha=1/2`; above `1/2`, use `u<1` to bound the braces below by `12alpha²+8alpha+1>0`.

### Normability of the underlying profile below the boundary

For `lambda<=lambda_*`, `alpha*lambda<=1/6`; also `1+(2alpha-1)lambda*u>0` for `0<u<1`. Hence `f''(t)>0` for `lambda>0). The partial derivative in the second coordinate of the perspective profile is
[
 p_2=\frac F2\left(1-\frac{2\alpha\lambda t(1+t)}{1+\lambda t^2}\right)>0,
]
since `2alpha*lambda<=1/3` and `t(1+t)<=2`. The first partial derivative is positive as well. The perspective of a convex `f` is convex on the positive quadrant; its coordinatewise monotonicity makes the absolute-value extension convex. Positivity and homogeneity then show `phi_{alpha,lambda}` is a symmetric norm. For `lambda=0`, it is the scaled l1 norm.

### Failure above the boundary

If `alpha<1/8` and `lambda>1/(1-2alpha)`, choose
`uin(1/((1-2alpha)lambda),1)`. Then
`1+(2alpha-1)lambda*u<0`, so `C=f''(t)<0` while `B=f'(t)>0). In the full Hessian from the all-profile theorem, `R2` is an independently selectable direction with quadratic coefficient `C`; taking its magnitude large makes the Hessian negative.

If `alpha>=1/8` and `lambda>1/(6alpha)`, put `x=alpha*lambda>1/6`. As `u\downarrow0`,
[
 \beta=2xu+O(u^2),\quad d_t=2xu+O(u^2),\quad
 E_1=u(1-6x)+O(u^2)<0.
]
For sufficiently small positive `t`, both `A=F-2tB` and `C` remain positive. The `x^2=1` Hessian diagonal limit used in the necessity proof of Agent49's theorem therefore supplies a negative direction. Thus the induced functional is not convex.

## Evidence and remaining work

The exact-rational script checks both boundary identities and inequalities over 50,500 profile-point pairs (505 rational `alpha` values and 100 rational `u` values), checks monotonicity differences, and checks an explicit obstruction just above the proposed threshold. It passes. This is finite computational evidence, not the proof; the proof above supplies the continuum argument. Lean 4.36.0-rc2 with `--trust=0 -DwarningAsError=true` also kernel-checks `sims/PowerProfileAlgebra3.lean`, which formalizes the exact monotonicity-difference identities and positivity of the four boundary numerator polynomials. The analytic passage from those identities to the family theorem is not formalized. Do not count it as an original open-problem solution until those steps are complete.
