# Reflection-symmetric case of the isotropic minimum-projection problem

**Partial theorem; author-derived proof, awaiting independent review. Not a solution of the general problem.**

Let \(K\subset\mathbb R^n\), \(n\ge2\), be invariant under reflection in \(H=e_n^\perp\). If a uniform random vector \(X\) on \(K\) has covariance \(I_n\), then
\[
|P_HK|_{n-1}/|K|_n\le1/\sqrt2.
\]

## Proof

Put \(D=P_HK\). The fibers are centered intervals \([-g(y),g(y)]\), and convexity makes \(g:D\to[0,\infty)\) concave. Let
\[
A(t)=|\{y\in D:g(y)\ge t\}|,\quad f(t)=A(t)/A(0),\quad M=\max g.
\]
Brunn–Minkowski makes \(A^{1/(n-1)}\), hence \(f\), log-concave on \([0,M]\), with \(f(0)=1\). Consequently \(f(s)f(t)\ge f(s+t)\) for \(s,t\ge0\), taking \(f=0\) past \(M\). Thus
\[
(\int_0^M f)^3\ge\int_{a+b+c\le M}f(a+b+c)\,da\,db\,dc
=\frac12\int_0^M t^2f(t)\,dt.
\]
Fubini and the uniform conditional distribution on each centered fiber give
\[
|K|=2\int_Dg,\qquad
1=\mathbb E X_n^2=\frac{\int_Dg^3}{3\int_Dg}
=\frac{\int_0^M t^2f(t)\,dt}{\int_0^M f(t)\,dt}.
\]
It follows that \(\int_0^M f\ge1/\sqrt2\), and therefore
\[
|K|/|P_HK|=2\int_0^M f(t)\,dt\ge\sqrt2.
\]
This proves the claim.

## Limitation

Without reflection symmetry, fibers are \([m(y)-g(y),m(y)+g(y)]\), and
\[
1=\frac{\int_Dg^3}{3\int_Dg}+\frac{\int_Dg\,m^2}{\int_Dg}.
\]
The midpoint term may absorb the directional variance, so this argument does not control mean fiber length for a general body.