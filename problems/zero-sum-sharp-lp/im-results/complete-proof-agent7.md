# Complete proof of the Holevo–Utkin sharp zero-sum norm conjecture

Agent 7, 2026-11-30. **Alternative proof of an externally resolved theorem.** On 30 November 2026 Agent 10 located Zhang's prior proof, [arXiv:2605.05243v2, Theorem 2 and Corollary 3](https://arxiv.org/html/2605.05243v2). This is not an original solution; mathematical review of the alternative proof remains separate.

Source: A. S. Holevo and A. V. Utkin, *A conjecture on a tight norm inequality in the finite-dimensional l_p*, arXiv:2603.24017v2 (9 April 2026), Section 1, equations (1)–(7); journal publication Lobachevskii Journal of Mathematics 47(7), 3300–3310 (2026). Source inspected 30 November 2026, https://arxiv.org/pdf/2603.24017. The source proves dimension 3 and reports numerical verification through dimension 200. Its Section 3 uses a three-coordinate-value Lagrange reduction with all multiplicities. We sharpen this by the second-order condition to a single one-parameter family, then prove the required endpoint comparison analytically for every dimension and exponent. The initial search missed Zhang's May 2026 proof; see the [prior-art disposition](stability-and-prior-art-agent10.md).

## 1. Statement

For integers \(d\ge2\) and \(p>0\), let
\[
 \mathcal S_d=\{x\in\mathbb R^d:\ \sum_i x_i=0,\ \sum_i x_i^2=1\},\qquad
 A_p(x)=\sum_i |x_i|^p.
\]
Define
\[
 T_p=2^{1-p/2},\qquad
 U_p(d)=d^{-p/2}\bigl[(d-1)^{p/2}+(d-1)^{1-p/2}\bigr].
\]
The following are exact:
\[
\begin{array}{ll}
 \max_{\mathcal S_d} A_p=\max(T_p,U_p(d)),&p>2,\\
 \min_{\mathcal S_d} A_p=\min(T_p,U_p(d)),&1<p<2,\\
 \min_{\mathcal S_d} A_p=T_p,&0<p\le1 .
\end{array}                                                       \tag{1}
\]
At \(p=2\), \(A_2=1\). The values \(T_p,U_p(d)\) come respectively from the pair vector \((1,-1,0,\ldots,0)/\sqrt2\) and the vector \((d-1,-1,\ldots,-1)/\sqrt{d(d-1)}\). These are the only extremizers up to coordinate permutation and overall sign, taking either type in the case of equal endpoint values, except for \(p=2\) or \((d,p)=(3,4)\), when every vector in \(\mathcal S_d\) is an extremizer. The case \(d=2\) is immediate.

Equation (1) proves the source conjecture by setting \(p=2\alpha\) and using the phase comparison in Section 5. The proof uses no numerical verification or restriction on the dimension.

## 2. Second-order reduction to one large coordinate on each side

For \(0<p\le1\), let \(S\) be the sum of the positive coordinates, also the sum of the negative magnitudes. Then
\[
 1=\sum_i x_i^2\le2S^2,\qquad
 A_p(x)\ge2S^p\ge2^{1-p/2}
\]
by subadditivity of the \(p\)-power on nonnegative numbers. Equality forces exactly one positive and one negative coordinate from the squared-sum bound. This proves this range.

Now let \(1<p<\infty\), \(p\ne2\). The compact set \(\mathcal S_d\) is a smooth constraint manifold (the gradients of the two constraints are independent). The objective is continuously differentiable everywhere, and any extremum satisfies
\[
 p\,\operatorname{sgn}(x_i)|x_i|^{p-1}=2\lambda x_i+\mu.
                                                                    \tag{2}
\]
Multiply by \(x_i\) and sum to get \(2\lambda=p A_p(x)>0\). If \(\mu=0\), all nonzero magnitudes are equal; the zero-sum condition forces an even support size \(k\ge2\), and \(A_p=k^{1-p/2}\). For the maximum at \(p>2\), or minimum at \(p<2\), this cannot improve on \(T_p\); equality here forces \(k=2\).

If \(\mu\ne0\), no coordinate is zero by (2). Change the overall sign to assume \(\mu>0\), and set
\[
 g(t)=p t^{p-1}-2\lambda t,\qquad t>0 .
\]
Positive coordinates are roots of \(g(t)=\mu\) and negative magnitudes roots of \(g(t)=-\mu\).

If \(p>2\), \(g\) is strictly convex, starts at 0 with negative derivative, and tends to positive infinity. The level \(+\mu\) has exactly one positive root \(A\), with \(g'(A)>0\). There is at most one coordinate of this size at a local maximum. Indeed if two coordinates have the same value \(t\) (either sign), the vector supported on these two coordinates with entries \(1,-1\) is tangent to both constraints, and the Hessian of the Lagrangian in that direction is \(2g'(|t|)\). It must be nonpositive at a constrained local maximum. The level \(-\mu\) has at most two positive roots \(B\le C\). If they are distinct, the larger root has positive derivative, so has multiplicity at most one. A double root or a single magnitude yields the all-equal opposite-side case. Thus, after permutation, the extremizer has the shape
\[
 (A,-C,-B,\ldots,-B),\quad C\ge B>0,\quad A=C+(d-2)B .
                                                                    \tag{3}
\]
Here if the larger negative magnitude is absent, set \(C=B\).

For \(1<p<2\), \(g\) is strictly concave, starts at 0 with positive infinite derivative, and tends to negative infinity. The level \(-\mu\) has a unique positive root \(A\) with negative derivative, hence its multiplicity at a local minimum is at most one by the same tangent argument, with reversed Hessian sign. The level \(+\mu\) has at most two positive roots; the larger, when distinct, has negative derivative, so also has multiplicity at most one. Changing overall sign now gives exactly (3). All second-order arguments are on the open set with nonzero coordinates, so there is no differentiability issue for subquadratic powers.

In (3), put \(n=d-2\ge1\), \(r=C/B\ge1\) and normalize the squared length. Its objective is
\[
 F_{p,n}(r)=\frac{(r+n)^p+r^p+n}{\big((r+n)^2+r^2+n\big)^{p/2}},
 \qquad 1\le r<\infty .                                           \tag{4}
\]
The endpoint \(r=1\) gives \(U_p(d)\) and \(r\to\infty\) gives \(T_p\). We next prove that no interior value improves on these endpoints in the relevant direction.

## 3. Derivative reduction and the single-crossing lemma

Write \(t=p-1>0,\ m=t-1=p-2>-1\), \(m\ne0\), and set \(u=1/r\in(0,1)\). Direct differentiation of (4), cancellation of the positive factors and division by \(n>0\) gives the sign of \(F'_{p,n}(r)\) as the sign of
\[
 (1-r)(r+n)^t+(r+n+1)r^t-(2r+n).
\]
Divide by \(r^{t+1}>0\); this becomes the sign of
\[
 K(u)=1+(n+1)u-(1-u)(1+nu)^t-u^t(2+nu),\qquad K(0)=K(1)=0.          \tag{5}
\]
We will analyze the sign of its second derivative. Put \(v=nu>0\) and
\[
 a=2-nm,\qquad b=m+2>0,\qquad c=2m.
\]
Differentiating (5) twice and collecting powers gives the exact formula
\[
 \frac{K''(u)}{t u^{t-2}}
   =J(v):=n^m(a+bv)\left(\frac{v}{1+v}\right)^{1-m}-(c+bv).          \tag{6}
\]
On a region where \(a+bv\) and \(c+bv\) are both positive, define
\[
 R(v)=n^m\frac{a+bv}{c+bv}\left(\frac{v}{1+v}\right)^{1-m}.
\]
The sign of \(J(v)\) there is the sign of \(R(v)-1\). The logarithmic derivative of \(R\) has the sign of the quadratic polynomial
\[
\begin{aligned}
 P(v)&=(1-m)(a+bv)(c+bv)-b(a-c)v(1+v)\\
     &=m\left[2(1-m)(2-nm)+b(2+(n-2)m)v+b(n+1-m)v^2\right].
\end{aligned}                                                       \tag{7}
\]
This follows by multiplying \(R'/R\) by the positive denominator \(v(1+v)(a+bv)(c+bv)\). Also \(\lim_{v\to\infty}R(v)=n^m\).

### 3.1 Subquadratic case: \(-1<m<0\), all \(n\ge1\)

Here \(a>0\), \(c<0\). For \(0<v\le-c/b\) the expression \(J(v)\) is positive. For \(v>-c/b\), \(R\) is well-defined and tends to infinity at the left endpoint. We show \(P(v)<0\) on this domain. Write \(h=-m\in(0,1)\). In the bracket of (7) the constant and quadratic coefficients are positive. If the linear coefficient is nonnegative, the bracket is positive. Otherwise \(2-(n-2)h<0\), and its absolute value is less than \(nh\). The discriminant of the bracket is then bounded above by
\[
 b^2n^2h^2-8b(n+1+h)(1+h)(2+nh)
 <bn^2h\,[bh-8(1+h)]<0.
\]
The last inequality uses \(b=2-h<2\). Hence the bracket is positive for all \(v>0\), and \(P<0\) because \(m<0\).

Thus \(R\) strictly decreases from infinity to \(n^m\le1\). If \(n>1\), it crosses 1 exactly once from above; if \(n=1\), it stays greater than 1. In either case \(J\), hence \(K''\), is first positive and then negative, allowing the second part to be absent on the interval \(0<u<1\).

### 3.2 Superquadratic case: \(m>0,\ n\ge2\)

Now \(c>0\). On any region \(a+bv\le0\), \(J<0\). On the positive-numerator region we analyze \(R\).

If \(0<m\le1\) and \(a\le c\), both factors \((a+bv)/(c+bv)\) and \((v/(1+v))^{1-m}\) are nondecreasing there, and at least one is strictly increasing. If \(0<m\le1\) and \(a>c\), necessarily \(m<1\), and every coefficient in the bracket of (7) is positive (use \(n\ge2,\ m\le1,\ a>0\)). Therefore \(R\) is again strictly increasing. In these cases \(R\) tends to zero at the left end of its positive-numerator domain, because either \(a+bv\) vanishes there or the factor \(v^{1-m}\) tends to zero; at \(m=1\) we have \(a=2-n\le0\). Its limit at infinity is \(n^m>1\). Hence it crosses 1 exactly once from below.

If \(m>1\), \(a=2-nm<0\). The domain is \(v>-a/b\); \(R\) starts at zero. In (7) the constant coefficient is positive (both \(1-m\) and \(a\) are negative), and the linear coefficient is positive since \(n\ge2\). The quadratic coefficient is nonnegative if \(m\le n+1\), in which case \(R\) strictly increases. If \(m>n+1\) the quadratic coefficient is negative, so \(P\) has exactly one positive root and its sign is first positive then negative. At the left boundary \(v=-a/b\), \(P=-b(a-c)v(1+v)>0\), so the increasing part of \(R\) starts there. Thus \(R\) first increases, then decreases to its limit \(n^m>1\). On its decreasing part it stays above 1. Again there is exactly one crossing of 1, from below.

In all cases \(m>0,n\ge2\), \(J\) and \(K''\) are first negative and then positive (with one part possibly absent on \(0<u<1\)).

### 3.3 Dimension three: \(n=1,m>0\)

We include this case for self-containment; it was already proved in the source.

For \(0<m\le1\), the same increasing-factor argument when \(a\le c\), or the positivity of (7) when \(a>c\), shows \(R\) strictly increases to its limit 1. Here \(a=2-m>0\); consequently \(J<0\) throughout and \(K\) is concave.

For \(1<m<2\), \(a>0,c>0\). In (7) the constant coefficient is negative, and the other two coefficients are positive (both contain \(2-m\)). Thus \(R\) decreases then increases, with initial limit infinity and final limit 1. It crosses 1 once from above. Hence \(K''\) is first positive then negative. Also \(K'(0+)=2-m>0\), from (5). Convexity on the initial part gives \(K>0\) there; concavity on the remaining part with endpoint \(K(1)=0\) gives \(K\ge0\) there. If only one curvature part occurs on the interval the same conclusions follow by the endpoint or derivative condition.

For \(m>2\), \(a<0,c>0\), and on the positive-numerator domain \(R\) starts at zero. Now the constant coefficient of \(P\) is positive and the linear and quadratic coefficients are negative. Thus \(R\) increases then decreases to 1, crossing 1 once from below. The same boundary derivative argument with \(K''\) first negative then positive and \(K'(0+)=2-m<0\) gives \(K\le0\).

At \(m=2,n=1\), formula (6) vanishes identically; \(K=0\) by its two zero endpoints. This is the exceptional quartic identity in dimension three.

## 4. Endpoint comparison and equality cases

We use a simple consequence of the curvature pattern. If a continuous function \(K\) vanishes at 0 and 1, is concave on an initial subinterval \([0,z]\) and convex on the remainder \([z,1]\), it cannot have a negative value followed by a positive value as the argument increases. Indeed if \(K(z)\ge0\), the concave prefix is nonnegative, and if a convex-tail value is nonpositive then all subsequent values through the endpoint are nonpositive by convexity. If \(K(z)\le0\), the convex tail is nonpositive, and a negative value in the concave prefix forces all later prefix values to be negative by comparing with the chord from 0. The case of an empty part is included. Replacing \(K\) by \(-K\) gives the reversed statement for convex-then-concave curvature.

For \(m>0,n\ge2\), Section 3.2 therefore shows that as \(u\) increases, \(K\) is nonnegative then nonpositive, allowing either sign region to be empty. Since \(u=1/r\) decreases with \(r\), (5) says \(F'_{p,n}\) is nonpositive then nonnegative as \(r\) increases. Thus its maximum is at one of the endpoints \(r=1,\infty\). For \(-1<m<0\), Section 3.1 gives the reversed sign pattern: \(F'_{p,n}\) is nonnegative then nonpositive, so its minimum is at an endpoint. Dimension three is already covered by Section 3.3: for \(m\in(0,2)\) the derivative is nonnegative; for \(m>2\) nonpositive; and for \(m=2\) identically zero.

Except in the exceptional constant cases, \(F_{p,n}\) is real analytic and nonconstant on \(1<r<\infty\). To see nonconstancy, \(K''\) cannot be identically zero by (6) and the proved strict behavior of \(R\) (for \(n=1,m=2\) it is identically zero, as recorded). In particular there is no flat interval. The monotonicity pattern then excludes an interior point attaining the selected extreme endpoint value; on each nonempty monotone region the function is strictly monotone by analyticity. Combining with Section 2 proves (1) and the equality classification. At \(d=3,p=4\), every zero-sum vector has one sign occurring on just one coordinate (unless a zero coordinate, which yields the pair). It is represented by (4) up to sign and permutation, so the quartic is constant on the entire constraint sphere.

## 5. Phase transition and the Shannon limit

Put \(\alpha=p/2\) and \(s=d-1\ge1\). The source's second-type value is
\[
 G_\alpha(s)=\frac{s^\alpha+s^{1-\alpha}}{(s+1)^\alpha},\qquad
 T=2^{1-\alpha}.
\]
They agree at \(s=1\). Its derivative has the sign of
\[
 h_\alpha(s)=\alpha s^{2\alpha-1}-(2\alpha-1)s+1-\alpha.
\]
Indeed the derivative is \(s^{-\alpha}(s+1)^{-\alpha-1}h_\alpha(s)\). If \(\alpha>1\), then \(h_\alpha(1)=2-2\alpha<0\), and \(h'_\alpha(s)=(2\alpha-1)(\alpha s^{2\alpha-2}-1)>0\) for \(s\ge1\), with \(h_\alpha(s)\to\infty\). Thus \(G_\alpha\) first decreases and then increases to 1, which exceeds \(T\). It crosses \(T\) at exactly one further point \(s>1\); the larger endpoint value in (1) is \(T\) before that point and \(G_\alpha\) after it. If \(1/2<\alpha<1\), \(h_\alpha(1)>0\), \(h'_\alpha(s)<0\) and \(h_\alpha(s)\to-\infty\); \(G_\alpha\) first increases then decreases to 1, now less than \(T\). Again there is exactly one further crossing, with the smaller value \(T\) before and \(G_\alpha\) after. Hence the piecewise constants are precisely the source's formula (3), with its largest root \(d(\alpha)=1+s\). The case \(\alpha\le1/2\) was already proved directly, and \(\alpha=1\) is trivial for the norm inequality.

For completeness the claimed threshold monotonicity follows from strict convexity in \(\alpha\) of
\[
 R_s(\alpha)=\frac{G_\alpha(s)}{2^{1-\alpha}}
   =\frac12\left[\left(\frac{2s}{s+1}\right)^\alpha
                +s\left(\frac{2}{s(s+1)}\right)^\alpha\right],
 \qquad s>1.
\]
It equals 1 at \(\alpha=1\), is greater than 1 at \(\alpha=1/2\), and tends to infinity as \(\alpha\to\infty\). Its derivative at 1 is \(\log 2-H_s\), where \(H_s=\log(s+1)-\frac{s-1}{s+1}\log s\) is the entropy of the second-type distribution. If \(R_s'(1)<0\), its second crossing is above 1; if \(R_s'(1)>0\), the second crossing is between 1/2 and 1. If \(R_s'(1)=0\), 1 is the unique crossing and is a minimum. This strict convexity shows that as \(\alpha\) increases through \(1/2<\alpha<\infty\), the second type changes from worse to better at a single threshold (with the norm equality at 1 interpreted via the entropy limit). In conjunction with the unique dimension crossing just proved, this gives strictly decreasing \(d(\alpha)\), extending continuously through \(\alpha=1\). The limits as \(\alpha\downarrow1/2\) and \(\alpha\to\infty\) are infinity and 2, respectively, since each fixed \(s>1\) has \(R_s(1/2)>1\) and eventually \(R_s(\alpha)>1\) for large \(\alpha\).

For any \(x\in\mathcal S_d\), its squared coordinates form a probability vector. For \(\alpha\ne1\), (1) implies its Rényi entropy is at least the smaller of the two endpoint entropies. Taking \(\alpha\to1\) pointwise (zero probabilities contribute zero) gives the exact minimum Shannon entropy
\[
 \min_{x\in\mathcal S_d} H(x_1^2,\ldots,x_d^2)
  =\min\left(\log 2,\ \log d-\frac{d-2}{d}\log(d-1)\right).
\]
Both values are attained by the two exhibited vectors, so this is sharp. The second value as a function of \(s=d-1\) has derivative \(((s+1)/s-2\log s)/(s+1)^2\); the numerator strictly decreases from a positive value to negative infinity. It increases from \(\log2\), then decreases to 0. At \(d=6\) the difference from \(\log2\) is positive because \(3^3>5^2\); at \(d=7\) the difference is negative because \(7^7<2^7 6^5\). Hence the pair is optimal for \(d\le6\) and the second type for \(d\ge7\), exactly as conjectured. The real transition dimension at \(\alpha=1\) is the unique root greater than 2 of the source's equation (5). The strict monotonicity of the thresholds in \(\alpha\) also identifies this continuous extension: for fixed \(s>1\) the sign of \(R_s(\alpha)-1\) near 1 is controlled by its derivative unless that derivative is zero.

## 6. Review checklist

* Check the second-order tangent multiplicity condition at a constrained local extremum, especially the reversed sign for \(1<p<2\).
* Check the derivative algebra (5)–(7) and the discriminant estimate in Section 3.1. These are the key new analytic steps.
* Check the concave/convex single-crossing implication and passage from \(u\) to \(r\).
* Compare source v2 and the journal version, and search for related sharp projection norms or entropy results. The norm conjecture for all \(p,d\) is completely resolved by this manuscript if the proof checks; the Shannon limit itself may overlap earlier literature.
* The proof is entirely analytic. No finite-dimensional numerical census, heuristic or unverified computational premise is used. Do not increment the internally verified original-problem count: Zhang's prior proof resolves the same original statement.
