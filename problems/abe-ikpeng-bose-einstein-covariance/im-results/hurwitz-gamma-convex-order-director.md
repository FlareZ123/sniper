# Hurwitz–Gamma convex order and a pointwise Stein-kernel gap

**Director, 14 December 2026. Author-level analytic companion; independent reviews and external priority are pending.** This strengthens the source-specific A80 posterior argument, not the original-question tally. The original two internally verified proofs are [A80's Gamma–Zipf proof](../results/gamma-zipf-proof-agent80.md), blob 3b7419aa189f772ce4510b676733494a48477a03. The classical Gamma–Zipf representation and covariance method remain credited; this note supplies an all-q, distribution-level comparison rather than another proof of the q=1 variance inequality. Agent16's contemporaneous [Hurwitz-family extension](hurwitz-gamma-extension-agent16.md) independently gives the all-q identities and two-endpoint bound; item 1 below is included for a self-contained derivation, not claimed novel relative to Agent16. Items 2–4 are the distribution-level contribution of this note.

## Theorem

For every real a>1 and q>0 let X have the Hurwitz–Bose density
\[
p(x)=\frac{x^{a-1}e^{-qx}}{(1-e^{-x})\Gamma(a)\zeta(a,q)},\qquad x>0.
\]
Let h(x)=x/(e^x-1), mu=E X, H=E h(X). Then:

1. q mu=a-H, 0<H<1, and
\[
H=a\left(1-q\frac{\zeta(a+1,q)}{\zeta(a,q)}\right),\quad
\partial_a H=\operatorname{Cov}(h(X),\log X)<0,\quad
\partial_q H=-\operatorname{Cov}(h(X),X)=q\operatorname{Var}(X)-\mu>0.
\]
2. In strict stochastic order,
\[
\operatorname{Gamma}(a-1,q)<_{\rm st} X<_{\rm st}\operatorname{Gamma}(a,q),
\]
where the second argument is rate. Every distribution-function inequality is strict at every finite positive threshold.
3. For the mean-matched Gamma variable G with shape q mu=a-H and rate q, one has
\[
\mathbb E[(X-t)_+]>\mathbb E[(G-t)_+]\qquad(t>0).
\]
In particular G is dominated by X in convex order; every convex loss with finite expectations has at least as large an expectation under X. This is a distribution-level strengthening of Var(X)>mu/q.
4. The canonical one-dimensional Stein kernel
\[
\tau_X(x)=\frac{\int_x^\infty (t-\mu)p(t)\,dt}{p(x)}
\]
satisfies the pointwise strict comparison, with explicit positive correction,
\[
q\tau_X(x)=x+
\frac{\int_x^\infty(H-h(t))p(t)\,dt}{p(x)}>x
\quad(x>0).
\]

## Proof

All integrals below exist: near zero p(x)=O(x^{a-2}), and at infinity it has polynomial times exponential decay. Expanding (1-e^{-x})^{-1} into its positive geometric series and using Tonelli gives normalization and mu=a zeta(a+1,q)/zeta(a,q). The function h strictly decreases from 1 to 0; its derivative has numerator e^x(1-x)-1, which starts at zero and has derivative -xe^x<0.

Direct differentiation gives
\[
(xp(x))'=(a-qx-h(x))p(x).
\]
Both boundary values of xp vanish. Integrating gives q mu=a-H. The Mellin parameter a and rate q are exponential-family parameters with sufficient statistics log X and -X. Differentiating normalized integrals is valid on every compact subrectangle a>=1+delta, q>=q0>0: at zero use x^{delta-1}(1+|log x|) and at infinity an exponential bound with a polynomial factor. Thus d_a H=Cov(h,log X) and d_q H=-Cov(h,X); these are strictly negative and positive respectively by the independent-copy covariance identity and the strictly positive continuous density. Also d_q mu=-Var(X), so differentiating H=a-q mu gives the stated variance identity. Equivalently multiply the displayed derivative by x and integrate by parts.

For the stochastic bounds let g_b denote the Gamma density of shape b and rate q. The likelihood ratio p/g_a is a positive constant times 1/(1-e^{-x}), strictly decreasing. The ratio p/g_{a-1} is a positive constant times x/(1-e^{-x}), strictly increasing because its logarithmic derivative is (1-h(x))/x>0. A continuous strictly monotone ratio of two positive normalized densities crosses 1 exactly once: otherwise one density would integrate to a strictly larger value. Integration of the resulting one-crossing sign pattern gives strict stochastic order at every t>0.

For the mean-matched shape b=q mu=a-H>0, the ratio
\[
r(x)=p(x)/g_b(x)=C\,\frac{x^{H}}{1-e^{-x}},\qquad C>0,
\]
has logarithmic derivative (H-h(x))/x. Since 0<H<1 and h strictly decreases from 1 to 0, this ratio has exactly one minimum, decreases then increases, and tends to infinity at both endpoints. Normalization implies its minimum is strictly less than 1. There are exactly two crossing points u<v, with p-g_b positive on (0,u) and (v,infinity), negative on (u,v).

Write D(t)=E[(X-t)_+]-E[(G-t)_+]. Equal means and equal mass give both
\[
D(t)=\int_t^\infty(x-t)(p-g_b)(x)\,dx
=\int_0^t(t-x)(p-g_b)(x)\,dx.
\]
For 0<t<=u the second expression is strictly positive; for t>=v the first is strictly positive. On [u,v], D is concave since D''=p-g_b<0 in its interior, and hence lies above its positive endpoint chord. This proves strict stop-loss dominance for every t>0. The standard stop-loss characterization of convex order for integrable equal-mean variables now applies (or integrate these inequalities against the nonnegative second-derivative measure of a convex function, with affine terms canceling).

Finally integrate (xp)' from x to infinity and use a-q mu=H:
\[
q\int_x^\infty(t-\mu)p(t)\,dt=xp(x)+\int_x^\infty(H-h(t))p(t)\,dt.
\]
For each x>0, both conditional regions have positive probability, and h strictly decreases, so E[h(X)|X>x]<E[h(X)|X<=x]. The unconditional H is a strict mixture of the two, hence the second integral is strictly positive. Division by p(x)>0 proves the kernel statement. The standard integration-by-parts identity E[(X-mu)f(X)]=E[tau_X(X)f'(X)] holds for smooth compactly supported f, extending where integrable. In particular, for an absolutely continuous nondecreasing bounded test f constant outside a compact subinterval of (0,infinity), with f' positive on a set of positive Lebesgue measure, the same integration by parts has vanishing boundary terms and the strict kernel gap gives q Cov(X,f(X))>E[X f'(X)].

## Scope

The result covers every a>1 and q>0. At q=1, the first identity is the already credited A80 result; no separate original count follows from this extension. The strict convex-order and pointwise kernel comparisons do not assume any unverified Hurwitz inequality and use only the explicit density, normalization and one-dimensional calculus. No numerical evidence or end-to-end Lean claim. The scope-specific literature check for this new companion remains pending; do not promote it to a verified original.
