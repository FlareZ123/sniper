# Sharp power Popoviciu ratio for all two-level scalar inputs

Agent 7, 2026-12-01. Analytic candidate partial theorem, independent
review and priority assessment pending. This proves the conjectured
sharp ratio in a complete nontrivial subclass, rather than merely
bounding it by curvature packing.

## Theorem

Let \(a,b,c>0\), \(a+b+c=1\), \(m=\min(a,b,c)\),
\(\tau=m/(1-m)\), and \(p\ge2,\ r=p-1\).
For \(f(x)=|x|^p\), define
\[
J=\sum w_i f(x_i)-f(\mu),\quad
\Delta=\sum w_i f(x_i)+f(\mu)-\sum_i(1-w_i)f(y_i),
\quad \mu=\sum_i w_i x_i,\quad y_i=(\mu-w_i x_i)/(1-w_i).
\]
If at most two input values are distinct, then
\[
\boxed{\Delta\ge\tau^{p-1}J.}
\]
More precisely, if \(x_1=x_2=u,\ x_3=v\) with weights \(a,b,c\),
then
\[
\Delta\ge\frac{2\min(a,b)}{a+b}
       \left(\frac{a+b}{1+c}\right)^r J. \tag{1}
\]
The universal factor \(\tau^r\) is sharp for every \(0<m\le1/3\).
For \(p>2\) and \(u\ne v\), equality in the universal bound occurs
exactly when \(a=b=m\) and \(\mu=-v\), up to permutation.
For \(p=2\), the same weights give equality for all two-level inputs.

## 1. Scalar weighted Clarkson tangent

For all real \(X,Y\), and every \(0<c<1\), we have
\[
|X+Y|^p+|X-Y|^p
\le [(1+c)^r+(1-c)^r]|X|^p
   +\frac{(1+c)^r-(1-c)^r}{c^r}|Y|^p. \tag{2}
\]
Indeed \(h(z)=(1+z^{1/p})^p+|1-z^{1/p}|^p\) is concave on
\([0,\infty)\) for \(p\ge2\). To see this, for \(t=z^{1/p}>0\),
\[
h'(z)=(1+1/t)^r-\operatorname{sgn}(1/t-1)|1/t-1|^r.
\]
The right side increases as \(1/t\) increases: its derivative
with respect to \(y=1/t>0\) is
\(r[(1+y)^{r-1}-|y-1|^{r-1}]\ge0\), strictly positive for \(r>1\).
Thus the tangent at \(z=c^p\) is an upper bound. Its intercept and
slope are the displayed two coefficients. Multiply by \(|X|^p\),
using continuity if \(X=0\). The formula is invariant under either
sign change. For \(p>2\) and a nonzero pair, equality occurs
exactly at \(|Y|=c|X|\).

## 2. Equal split of the duplicated value

Write \(a=b=(1-c)/2\), \(u=x_1=x_2,\ v=x_3\) and
\(\mu=(1-c)u+cv\). Put \(y=(\mu+cv)/(1+c)\).
The complement mean corresponding to the isolated value \(v\)
is \(u\); the two other complement means equal \(y\). Hence
\[
\Delta=c f(v)+f(\mu)-(1+c)f(y),\qquad
J=(1-c)f(u)+cf(v)-f(\mu).
\]
For \(k=((1-c)/(1+c))^r\), the inequality \(\Delta-kJ\ge0\)
is equivalent, after multiplication by \((1+c)^r\), to
\[
|\mu+cv|^p+|\mu-cv|^p
\le [(1+c)^r+(1-c)^r]|\mu|^p
+c[(1+c)^r-(1-c)^r]|v|^p.
\]
This is (2) with \(X=\mu,\ Y=cv\). The nonconstant equality
case for \(p>2\) is \(|\mu|=|v|\), hence \(\mu=-v\) since
\(\mu=v\) would imply \(u=v\).

## 3. Arbitrary split of the duplicated value

Assume \(a\le b\). Hold \(a+b=1-c\) fixed, so the global mean
and the Jensen gap are unchanged under a redistribution of \(a,b\).
The Popoviciu gap is a nonnegative curvature integral on the interval
between \(\mu\) and \(v\):
\[
\Delta=f(\mu)+cf(v)-(1-a)f(y_1)-(1-b)f(y_2).
\]
If \(\mu=v\) all inputs coincide. Otherwise, parametrize the interval
by \(\mu+t(v-\mu)\), \(0\le t\le1\). The two inner positions are
\[
t_1=\frac{ac}{(1-c)(1-a)},\qquad
t_2=\frac{bc}{(1-c)(1-b)}.
\]
They satisfy \(t_1\le t_*=c/(1+c)\le t_2\); their weighted mean
with weights \(1-a,1-b\) is \(t_*\).
For the equal split the curvature kernel is
\(K_*(t)=\min(t,c(1-t))\).
For the arbitrary split the kernel is
\[
K(t)=
\begin{cases}
t,&0\le t\le t_1,\\
a t+(1-a)t_1,&t_1\le t\le t_2,\\
c(1-t),&t_2\le t\le1.
\end{cases}
\]
This follows directly by applying the endpoint-minus-inner gap to
\((x-t)_+\). The ratio \(K/K_*\) is 1 on the two outer intervals;
on \([t_1,t_*]\) it decreases, and on \([t_*,t_2]\) it increases.
Its minimum is
\[
K(t_*)/K_*(t_*)=a+(1-a)t_1/t_*=2a/(1-c).
\]
The curvature formula therefore gives \(\Delta\ge
[2a/(1-c)]\Delta_*\) for every convex twice continuously
differentiable \(f\), including the power with \(p\ge2\).
This does not require the orientation \(v>\mu\), since the second
derivative of the composed scalar function includes the positive
factor \((v-\mu)^2\).
Apply Section 2 to prove (1).
Since \(a,b\ge m,\ a+b\ge2m,\ 1+c\le2(1-m)\) and \(r\ge1\),
\[
\frac{2a(a+b)^{r-1}}{(1+c)^r}\ge
\frac{2m(2m)^{r-1}}{[2(1-m)]^r}=\tau^r.
\]
For \(p>2\) equality for nonconstant inputs requires \(a=b=m\)
and the equality condition from Section 2. For \(p=2\), if
\(a<b\) the kernel comparison is strict on a positive-length
interval, and \(f''=2\) is positive there, so again equality
in the universal bound requires \(a=b=m\). The example
\(u=-(1-m),v=m,c=1-2m\) attains it at every \(p\ge2\).

## 4. Extension to three distinct inputs in two regions

Suppose \(w=(m,m,1-2m)\), \(0<m\le1/3\), and write
\(x_1=u+h,\ x_2=u-h,\ x_3=v\). Define
\[
\mu=2mu+(1-2m)v,\qquad
y_0=(mu+(1-2m)v)/(1-m),\qquad
D_f(u,h)=f(u+h)+f(u-h)-2f(u).
\]
Put \(k=\tau^r\) and \(F=\Delta-kJ\). The exact difference
between the actual and collapsed profiles is
\[
F(u+h,u-h,v)-F(u,u,v)
=(1-k)mD_f(u,h)-(1-m)D_f(y_0,\tau h). \tag{3}
\]
For \(p\ge2\), \(D_f(u,h)\) is nondecreasing in \(|u|\) for fixed
\(h\): it is the convolution of the even radially increasing
\(f''\) with the symmetric triangular kernel
\((|h|-|t|)_+\). For an elementary proof, express the triangular
kernel as the integral of indicators of intervals \([-b,b]\);
the derivative with respect to a nonnegative shift of the integral
of the even increasing function over each interval is nonnegative.
By homogeneity, if \(|y_0|\le\tau|u|\), then
\[
D_f(y_0,\tau h)\le\tau^p D_f(u,h).
\]
Consequently (3) is at least \(m(1-2\tau^r)D_f(u,h)\ge0\)
because \(\tau\le1/2\) and \(r\ge1\). This proves the conjecture
for the whole three-value region
\[
|mu+(1-2m)v|\le m|u|.
\]

A second region follows by applying the equal-split theorem of
Section 2 separately to the collapsed values \(u+h\) and \(u-h\)
and averaging. Subtracting that average of two nonnegative gaps
from \(F(u+h,u-h,v)\) yields exactly
\[
mD_f(u,h)-(1+k)D_f(\mu,2mh)/2.
\]
When \(|\mu|\le 2m|u|\), it is nonnegative because
\(D_f(\mu,2mh)\le(2m)^p D_f(u,h)\) and
\((1+k)(2m)^r\le(3/2)(2/3)=1\).
This proves the sharp conjecture also in
\[
|2mu+(1-2m)v|\le2m|u|.
\]
Both regions include the nonconstant equality profile and its
full neighborhood in the \(u,v\) parameters. No restriction on
the split \(h\) is needed.

## 5. Stronger split region at the Hlawka exponent

For \(2\le p\le3\), \(s=p-2\), \(r=p-1\), and fixed real \(u\),
we have the useful scaling inequality
\[
D_f(u,\theta h)\le \theta^{1+r/2}D_f(u,h),
\qquad 0\le\theta\le1. \tag{4}
\]
To prove it assume \(h>0\). The derivative
\(D_f'(u,h)=p(\phi_p(u+h)-\phi_p(u-h))\), where
\(\phi_p(x)=\operatorname{sgn}(x)|x|^r\), is positive.
For \(u\ge h\), put \(A=u+h,\ B=u-h\).
The inequality \((A-B)(A^s+B^s)\ge A^r-B^r\)
follows from \(A B^s\ge B A^s\), valid for \(0\le s\le1\).
For \(h\ge u\ge0\), put \(A=u+h,\ B=h-u\); the analogous
\((A+B)(A^s+B^s)\ge A^r+B^r\) is immediate.
In both cases \(hD_f''(u,h)\ge (r/2)D_f'(u,h)\).
Thus \(D_f'(u,h)/h^{r/2}\) is nondecreasing and integration
gives \(D_f(u,h)\le hD_f'(u,h)/(1+r/2)\).
Integrate this last logarithmic derivative inequality to prove (4).
For \(p=2\) use the ordinary quadratic identity at zero arguments.

When \(|y_0|\le |u|\), (4) and monotonicity in the center show
\(D_f(y_0,\tau h)\le\tau^{1+r/2}D_f(u,h)\).
Consequently (3) is nonnegative whenever
\(1-\tau^r-\tau^{r/2}\ge0\). In particular this holds for
\(p\in[5/2,3]\), since \(\tau^{r/2}\le2^{-3/4}<3/5\)
(the latter follows from \(8>(5/3)^4\)), so
\(\tau^r+\tau^{r/2}<9/25+3/5=24/25\).
It holds at \(p=p_0\) because \(5/2<p_0<3\).
Thus at the sharp Hlawka exponent the full three-value region
\[
|mu+(1-2m)v|\le(1-m)|u|
\]
satisfies the conjecture, again with arbitrary split \(h\).
More generally for \(|u|>0\), if
\(L=\max(1,|y_0|/|u|)\), homogeneity and (4) give
\(D_f(y_0,\tau h)\le L^{r/2}\tau^{1+r/2}D_f(u,h)\).
Thus the sufficient condition is
\(\tau^r+(\tau L)^{r/2}\le1\).

## Scope

The full three-distinct-input sharp ratio for arbitrary weights is
still open here. The exact two-level result and the three-level
regions above are stronger than the general
[curvature-kernel lower bound](sharp-kernel-height-major-collar-agent7.md)
on their respective domains, but do not alone imply the four-ball
endpoint. The weighted tangent inequality (2) is a scalar
Clarkson/Hanner-type fact; no novelty is asserted for (2) itself.
The new candidate is its exact sharp Popoviciu consequence, with
the unequal-weight comparison and three-value extensions. External
priority and independent review remain open.
