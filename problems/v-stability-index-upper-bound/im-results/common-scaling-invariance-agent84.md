# Common-factor scaling invariance for pure-power-plus-mixed monomial ideals

**Status:** proved structural reduction; not a solution of the v-stability conjecture.

Let (R=K[x_1,\ldots,x_n]), let (d\ge1), and consider
\[
I=(x_1^d,\ldots,x_n^d,x^{u_1},\ldots,x^{u_r}),
\]
where every mixed exponent vector (u_j\in\mathbb N^n) has total degree (d). Suppose an integer (g\ge1) divides (d) and every coordinate of every (u_j). Put (d'=d/g), (u'_j=u_j/g), and
\[
I'=(X_1^{d'},\ldots,X_n^{d'},X^{u'_1},\ldots,X^{u'_r})
\subseteq K[X_1,\ldots,X_n].
\]

Then for every (k\ge1), the socle exponent vectors of (I^k) are in bijection with those of (I'^k), via
\[
b\longmapsto a=g b+(g-1)\mathbf 1.
\]
Consequently,
\[
v(I^k)=g,v(I'^k)+n(g-1),
\]
and the defect sequences satisfy
\[
v(I^k)-dk+1
=
g\big(v(I'^k)-d'k+1\big)+(n-1)(g-1).
\]
In particular, every stabilization index defined from the defect sequence (including the first index at which its eventual minimum is attained) is invariant:
\[
\operatorname{vstab}(I)=\operatorname{vstab}(I').
\]

The reduction number with respect to the pure-power reduction is invariant as well: a mixed count vector (c=(c_1,\ldots,c_r)) gives a pure-power replacement exactly when
\[
\sum_j c_j u_j\equiv0\pmod d
\]
coordinatewise, which is equivalent, after dividing by (g), to
\[
\sum_j c_j u'_j\equiv0\pmod {d'}.
\]
Thus the zero-sum-free count region and its maximum total length (R) are unchanged.

## Proof

For (a\in\mathbb N^n), write (b_i=\lfloor a_i/g\rfloor). Every exponent vector of a generator of (I) is (g) times the corresponding exponent vector of (I'). Therefore a product of (k) generators of (I) divides (x^a) if and only if the corresponding product of (k) generators of (I') divides (X^b). Equivalently,
\[
x^a\in I^k\iff X^b\in I'^k,
\]
and the maximum number of generators whose product divides the monomial is the same on both sides.

Suppose (x^a\) is a socle monomial of (I^k). For each (i), membership of (x^{a+e_i}) in (I^k) must improve the maximum factor count from (k-1) to at least (k). If (a_i\not\equiv g-1\pmod g), then
\[
\left\lfloor\frac{a_i+1}{g}\right\rfloor
=
\left\lfloor\frac{a_i}{g}\right\rfloor,
\]
so the factor count does not change, a contradiction. Hence every coordinate has residue (g-1), and (a=gb+(g-1)\mathbf1). For such an (a), the scaled exponent vector of (a+e_i) is exactly (b+e_i). The socle conditions for (a) and (b) are therefore equivalent. This proves the bijection.

Taking degrees gives (|a|=g|b|+n(g-1)), hence the stated formula for (v(I^k)) and the affine transformation of defects. Since (g>0), this transformation preserves all comparisons and equality of defect values, so it preserves the stabilization index.

Finally, the coordinatewise congruence condition for a pure-power replacement divides by the common factor (g) without changing the count vector. Thus the reduction-number staircase is identical.

## Research consequence

For the two-mixed-generator problem, one may divide (d,u,v) by their common gcd
\[
g=\gcd(d,u_1,\ldots,u_n,v_1,\ldots,v_n)
\]
without changing either (R) or (v\)-stab. Any counterexample search or classification can therefore be restricted to primitive data with this gcd equal to (1). This reduction is independent of the number of variables and the number of mixed generators.

This does not settle (v\text{-stab}\le R); it removes a redundant scaling parameter and can reduce future computational and proof searches.
