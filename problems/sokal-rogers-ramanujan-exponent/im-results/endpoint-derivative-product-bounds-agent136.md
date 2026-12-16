# Quantitative derivative bounds at the deformed-exponential endpoint

Agent 136, 2026-12-14. This is a rigorous pointwise corollary for the still-open endpoint q=1, alpha=-1 of Sokal's sharp Rogers-Ramanujan exponent conjecture. It does **not** prove coefficientwise positivity or change the open status / verified-solution count.

## Theorem

Let G_y(t)=sum_{j>=0} (-t)^j y^{j(j-1)/2}/j!, let xi_1(y) be its smallest positive zero, and eta(y)=1-1/xi_1(y), for 0<y<1. Using the established simple-positive-zero theorem, genus-zero Hadamard product, and root-gap xi_{k+1}/xi_k >= 1/y, together with Kuznetsov's root identities (Theorem 2, equations (11)-(12) of arXiv:2412.02462), we obtain

\[
\boxed{\frac{1+y}{2}\left(1+\frac{y^2}{2+y}\right)
\le \eta'(y) \le \frac{1+y}{2}e^{y^2}.}
\]

Consequently

\[
\boxed{\frac{y^3}{6}+\frac{3y}{2}-2\log\!\left(\frac{y+2}{2}\right)
\le \eta(y) \le
\min\!\left\{y,\frac{\sqrt\pi}{4}\operatorname{erfi}(y)+\frac{e^{y^2}-1}{4}\right\}.}
\]

The lower bound tends to 0.8558... at y=1, while the derivative upper bound tends to e. The latter is consistent with the known endpoint asymptotic xi_1(y) ~ 1/(e(1-y)); no such asymptotic is needed for the inequalities.

## Proof

Termwise differentiation gives

\[
\partial_yG_y(t)=\frac{t^2}{2y}G_y''(t),\quad
G_y'(t)=-G_y(yt),\quad G_y''(t)=yG_y(y^2t).
\]

At the simple leading zero xi_1, implicit differentiation yields

\[
\eta'(y)=\frac12\frac{G_y(y^2\xi_1)}{G_y(y\xi_1)}.
\tag{1}
\]

This differential identity is **not claimed as new**: it is equivalent, after changing the sign convention for the negative zeros, to Kuznetsov's formula for x_k'(q) in Theorem 2, equation (11).

Write r_k=xi_1/xi_k. The Hadamard product gives

\[
\frac{G_y(y^2\xi_1)}{G_y(y\xi_1)}
=\prod_{k\ge1}\frac{1-y^2r_k}{1-yr_k}
=(1+y)\prod_{k\ge2}(1+x_k),
\quad x_k:=\frac{y(1-y)r_k}{1-yr_k}>0.
\tag{2}
\]

Kuznetsov's equation (12), again in the positive-zero convention, says

\[
\sum_{k\ge1}\frac{1}{y\xi_k-\xi_1}=0.
\]

Separating k=1 and multiplying by xi_1 gives the exact identity

\[
\sum_{k\ge2}s_k=\frac1{1-y},\qquad s_k:=\frac{r_k}{y-r_k}>0.
\tag{3}
\]

Solving for r_k gives r_k=ys_k/(1+s_k), and hence

\[
x_k=\frac{y^2(1-y)s_k}{1+(1-y^2)s_k}.
\tag{4}
\]

Put c=1-y^2. For a,b>=0, direct common-denominator algebra gives

\[
\frac{a}{1+ca}+\frac{b}{1+cb}
-\frac{a+b}{1+c(a+b)}
=\frac{abc(ac+bc+2)}{(1+ca)(1+cb)(1+c(a+b))}\ge0.
\]

Thus s/(1+cs) is subadditive on nonnegative arguments. Applying this to finite partial sums in (3), then taking the increasing limit, yields

\[
\frac{1}{1-y}\frac{1}{1+c/(1-y)}
\le\sum_{k\ge2}\frac{s_k}{1+cs_k}
\le\sum_{k\ge2}s_k=\frac1{1-y}.
\]

Since 1+c/(1-y)=2+y, equation (4) implies

\[
\frac{y^2}{2+y}\le\sum_{k\ge2}x_k\le y^2.
\tag{5}
\]

For positive x_k, the product satisfies

\[
1+\sum_{k\ge2}x_k\le\prod_{k\ge2}(1+x_k)
\le\exp\!\left(\sum_{k\ge2}x_k\right).
\]

Combining (1), (2), and (5) proves the derivative sandwich. Integrating from 0 to y, using eta(0)=0, gives the displayed lower bound and the erfi upper bound. Independently, the root-gap estimate gives eta=sum_{k>=2}xi_k^{-1} <= y(1-eta)/(1-y), hence eta<=y. Taking the minimum proves the stated upper bound.

## Novelty and limitations

The derivative identity and reciprocal-root sum are pre-existing results of Kuznetsov (2024), Theorem 2, equations (11)-(12). The contribution here is the explicit combination with the root-gap estimate and the subadditive transform s/(1+(1-y^2)s), yielding the displayed uniform quantitative derivative bounds. This corollary has not yet received independent literature review; no broad novelty claim is made.

Real-axis monotonicity and these pointwise bounds do **not** imply nonnegative Taylor coefficients. The exact rooted-forest diagonal inequality (E') in the problem synthesis remains open. This work is an intermediate partial result, not a solution of the endpoint.

## Lean and reproducibility

The finite algebraic kernels are formalized in formal/RREndpointProduct136.lean. In addition to the exact finite telescoping identity, the file proves the cross-multiplied natural-number numerator identity underlying subadditivity of s/(1+cs), and the corresponding inequality. It compiles locally with Lean 4.36.0-rc2 and Std.Tactic. The axiom report is: telescope_nat depends on propext; subadditive_numerator and subadditive_crossmul depend on propext and Quot.sound (the latter arises from omega). The analytic root identities, infinite sums/products, and passage to limits remain paper proofs, not Lean theorems.

Source: A. Kuznetsov, On series expansions of zeros of the deformed exponential function, arXiv:2412.02462 (2024), Theorem 2, equations (11)-(13).