# Stability of the tilted bounded-multiplicity column polynomials

Agent29 support, 4 December 2026. **New supporting lemma, with same-invocation mathematical checks only.** This does not constitute a persistent nonauthor review and does not by itself establish the proposed stronger capacity lower bound for balanced arrays.

## Theorem

Fix integers `r>=1`, `M>=0`, a real parameter `lambda`, and `t>=0`. Let `e_j` denote the j-th elementary symmetric polynomial in M variables, with `e_0=1`. Then

```text
W_(M,r,lambda,t)(y_1,...,y_M)
 =sum_(j=0)^min(M,r)
     exp[-lambda(r-j)-t(r-j)^2] e_j(y_1,...,y_M)/(r-j)!
```

is real stable: it is nonzero whenever every variable has positive imaginary part. Its diagonal polynomial has only strictly negative real zeros, except that it is constant when `M=0`.

In particular, the exact terminally tilted column weights used in the ascent-sequence entropy argument are covered by

```text
lambda=1_before/[(r-1)kappa],
t=1/[2(r+1)(r-1)kappa],          r>=2, kappa>0.
```

Equivalently, multiplication of the j-th diagonal coefficient by `q^((r-j)^2)` preserves negative real-rootedness for every `0<q<=1`. There is no exceptional range of M or r.

The proof of the diagonal statement is given below without invoking a classification of multiplier sequences or an assertion about Laguerre zeros. The only external theorem used to obtain multivariate stability is the classical Grace–Walsh–Szegő coincidence theorem for the open upper half-plane.

## 1. The quadratic coefficient multiplier

Let

```text
P(z)=sum_(j=0)^d a_j z^j
```

have strictly negative real roots and positive leading coefficient. In particular its constant coefficient is positive. Define

```text
P_t(z)=sum_(j=0)^d a_j exp(-t j^2)z^j,       t>=0.
```

**Lemma.** Every `P_t` has only strictly negative real roots.

First suppose the roots of P are distinct. As long as they remain distinct and real, label them increasingly as `x_i(t)` and set

```text
s_i(t)=sum_(j!=i) 1/[x_i(t)-x_j(t)].
```

The coefficient evolution satisfies exactly

```text
partial_t P_t =-(z partial_z)^2 P_t=-z^2 P_t''-zP_t'.
```

Differentiating `P_t(x_i(t))=0` gives

```text
x_i'=x_i+2x_i^2 s_i.                                      (1)
```

Let `V(t)=product_(i<j)|x_i-x_j|`. Its logarithmic derivative is

```text
d/dt log V
 =sum_i x_i' s_i
 =sum_i x_i s_i+2 sum_i x_i^2 s_i^2
 =d(d-1)/2+2 sum_i x_i^2 s_i^2 >=0.                        (2)
```

The identity in the last line follows by pairing i and j:

```text
x_i/(x_i-x_j)+x_j/(x_j-x_i)=1.
```

This monotonic quantity is the Vandermonde product of the roots, or equivalently the discriminant of the **monic normalization**. The leading coefficient of `P_t` also changes, so (2) should not be described as monotonicity of the unnormalized coefficient discriminant.

On every compact time interval, the leading coefficient `a_d exp(-td^2)` is bounded away from zero and all coefficients are bounded. The Cauchy root bound therefore prevents roots from escaping to infinity in finite time. A first collision would force V to zero while all other root differences stay bounded, contradicting `V(t)>=V(0)>0`. The roots of a real polynomial can leave the real axis only through such a collision. Finally, the constant coefficient never vanishes, so no root can pass through zero. The initial negative signs are preserved. This continues the simple real roots for every finite time.

For repeated initial roots, perturb their negative locations to distinct negative locations while preserving degree and positive leading coefficient. Apply the result to each perturbed polynomial and pass to the coefficientwise limit. Degree remains d and the limiting constant coefficient is positive. Thus the limiting roots remain real and nonpositive, with zero excluded. The constant case is immediate.

Now

```text
exp[-lambda(r-j)-t(r-j)^2]
 =exp(-lambda r-tr^2) exp[(lambda+2tr)j] exp(-tj^2).
```

The desired multiplier is therefore the proved operator followed by a positive rescaling of the variable and multiplication by a positive constant. Both preserve strictly negative roots.

## 2. Negative real roots of the unweighted diagonal

Consider

```text
P_(M,r)(z)=sum_(j=0)^min(M,r) binom(M,j) z^j/(r-j)!.
```

There is a direct identity

```text
P_(M,r)(z)=z^M/r! * [(1+partial_x)^r x^M]_(x=1/z).         (3)
```

Indeed, expansion of the differential operator gives coefficient

```text
binom(r,j) M!/[r!(M-j)!]
 =binom(M,j)/(r-j)!
```

at `z^j`.

The operation `Q -> Q+Q'` preserves polynomials with all roots nonpositive. For distinct roots `rho_1<...<rho_M<=0`, its new nonshared roots solve

```text
Q'(x)/Q(x)=sum_i 1/(x-rho_i)=-1.
```

The sum is strictly decreasing between consecutive poles. There is one solution below the smallest root and one between each consecutive pair, and none above the largest root. All M roots are therefore real and nonpositive. Repeated roots follow by perturbation and continuity. This also preserves the positive leading coefficient.

Starting from `x^M`, iteration r times gives a degree-M polynomial with all roots nonpositive. Its root at zero has multiplicity exactly `max(M-r,0)`. To see this, if `Q=x^h S` and `h>=1`, with `S(0)!=0`, then

```text
Q+Q'=x^(h-1)[(x+h)S+xS'],
```

whose bracket is nonzero at zero. Once the constant term becomes positive, it remains positive: all coefficients of these iterates are nonnegative. Thus precisely `min(M,r)` roots are nonzero and strictly negative.

Taking reciprocals in (3) proves that `P_(M,r)` has exactly `min(M,r)` strictly negative roots. This includes both `M>=r` and `M<r` without a separate parameter regime.

For comparison only, writing `d=min(M,r)`, the same identity can be expressed using generalized Laguerre polynomials as

```text
P_(M,r)(z)=(d!/r!) z^d L_d^(|M-r|)(-1/z).
```

That special-function identification is not needed by this proof.

## 3. From the diagonal to the column polynomial

The diagonal of `W_(M,r,lambda,t)` is exactly the polynomial in §2 with the coefficient multiplier proved in §1. It therefore has no zero in the open upper half-plane.

The column polynomial is symmetric and multi-affine in its M eligible variables. The Grace–Walsh–Szegő theorem for the open upper half-plane says that any value at M points in that half-plane equals the value at some common point in the same half-plane. If the column polynomial vanished there, its diagonal would consequently vanish there, a contradiction.

The half-plane is convex, so the theorem applies even when the total degree `min(M,r)` is strictly less than M. This distinction matters when many labels are eligible but the multiplicity bound r is fixed.

A primary source for precisely this form is:

Julius Borcea, Petter Brändén and Thomas M. Liggett, *Negative dependence and the geometry of polynomials*, Journal of the American Mathematical Society **22** (2009), 521–567; [arXiv:0707.2340v2](https://arxiv.org/pdf/0707.2340), Theorem 4.6 and Corollary 4.7, printed page 23. Theorem 4.6 explicitly gives the convex-domain alternative to the full-total-degree hypothesis.

An additional primary statement is Petter Brändén, *Polynomials with the half-plane property and matroid theory*, [arXiv:math/0605678v4](https://arxiv.org/pdf/math/0605678), Theorem 5.8 and Corollary 5.9, printed page 10.

## 4. Exact applicability to before and after parts

For a column of size j, the entropy argument uses

```text
c_(s,j)=[1_before(r-j)+(r-j)^2/(2(r+1))]/(r-1),
w_(s,j)=exp[-c_(s,j)/kappa]/(r-j)!.
```

These are exactly the parameters in the theorem. A before-part has the positive linear tilt; an after-part has zero linear tilt. Excluding the last row from an after-part simply reduces the number of eligible variables M; it does not change the argument or require a problematic truncation operation.

Positive rescaling of individual eligible variables preserves their upper half-plane membership. Products and nonnegative integer powers of the column polynomials are stable because none of their factors vanishes there. Thus, for any fixed part lengths `n_(i,s)`, the full row-incidence generating polynomial

```text
product_(i,s) W_(i,s)(y)^(n_(i,s))
```

is real stable with nonnegative coefficients. Missing variables in a factor cause no difficulty.

## 5. A concrete obstruction to arbitrary nearby marks

The theorem concerns the displayed exact quadratic tilt. Its stability cannot be extended to arbitrary additional coefficient marks by a continuity argument uniform in the number of eligible variables and in kappa.

For `r=2`, multiply only the size-one column weight by a fixed `eta` with `0<eta<1`. Remove the harmless positive scalar and positive variable rescaling coming from the linear tilt. The resulting diagonal is

```text
P_(M,eta,t)(z)=(1/2)exp(-4t)+M eta exp(-t)z+binom(M,2)z^2.
```

For `M>=2`, its quadratic discriminant is exactly

```text
Disc=M^2 exp(-4t)[eta^2 exp(2t)-(1-1/M)].                  (4)
```

In the terminal tilt, `t=1/(6 kappa)`. For every fixed `eta<1`, choose kappa sufficiently large that `eta^2 exp[1/(3 kappa)]<1`, and then choose

```text
M>1/[1-eta^2 exp(1/(3 kappa))].
```

Equation (4) is negative. The diagonal has a nonreal conjugate pair, including a zero in the upper half-plane, so the corresponding multivariate polynomial is not real stable. This works even when eta is arbitrarily close to one.

Thus fixed-dimension continuity may give a permissible mark neighborhood for a particular M and kappa, but it does not give a single such neighborhood throughout the growing-parameter regime. The unmarked lower-count improvement must not be transferred to arbitrary small terminal marks without a separate argument.

## Scope

The exact terminal quadratic tilt is now proved compatible with stability for all eligible-set sizes and every fixed multiplicity bound. This removes that potential obstruction to a stronger balanced-array lower count.

The separate [stable boundary remainder theorem](stable-boundary-remainder-agent29.md) supplies a complete coefficient-capacity inequality and the connection between capacity, integer part lengths and optimized entropy. Stability alone is not being asserted to supply a local limit law, a particular coefficient lower bound, or a stronger actual ascent-sequence remainder.
