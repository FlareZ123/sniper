# Two-slope target-centering condition for the residual line-sum identity

**Status:** rigorous necessary condition; not a resolution of the residual classification.  
**Date:** 2026-12-09.  
**Context:** the order-\(d\) active-vector identity \(W(y)-P(y)=C\) in the semiprime singleton analysis.

Let \(d>e\ge3\) be distinct primes, \(0\le r<d\), \(k=d+r\), and \(m=\lfloor k/e\rfloor\). For \(X\in\mathbb F_d\), use its representative \(0\le X<d\) and define
\[
P(y)=\sum_{i=1}^{r}\#\{0\le h\le r-i:iy+h\equiv X\pmod d\},
\]
\[
W(y)=\sum_{j=1}^{m}\#\{0\le h\le k-ej:ejy+h\equiv X\pmod d\}.
\]
Assume the established necessary identity \(W(y)-P(y)=C\) is constant on \(\mathbb F_d\).

## Exact evaluations at \(y=0,1\)

Because each interval has length less than \(2d\), direct residue counting gives
\[
\begin{aligned}
P(0)&=(r-X)_+,&
P(1)&=X\,\mathbf 1_{X\le r},\\
W(0)&=\left\lfloor\frac{d+r-X}{e}\right\rfloor
+\left\lfloor\frac{(r-X)_+}{e}\right\rfloor,\\
W(1)&=
\begin{cases}
\left\lfloor\frac{d+X}{e}\right\rfloor+
\left\lfloor\frac Xe\right\rfloor,&X\le r,\\[2mm]
\left\lfloor\frac Xe\right\rfloor,&X>r.
\end{cases}
\end{aligned}
\]
Here \(t_+=\max(t,0)\). For \(W(1)\), the terms with \(ej>d\) must be counted separately: writing \(ej=d+\delta\), their contribution is \(1\) exactly when \(X\ge\delta\) in the case \(X\le r\), and zero when \(X>r\). This is why the first branch contains \(\lfloor(d+X)/e\rfloor\).

If \(X\le r\), put \(A=X\), \(B=r-X\), and
\[
g(t)=\left\lfloor\frac{d+t}{e}\right\rfloor+
\left\lfloor\frac te\right\rfloor-t.
\]
The equalities \(W(0)-P(0)=W(1)-P(1)\) become
\[
g(A)=g(B).
\]
For every integer \(t\ge0\),
\[
g(t+1)-g(t)
=\mathbf1_{e\mid d+t+1}+\mathbf1_{e\mid t+1}-1.
\]
Since \(e\nmid d\), the two divisibility conditions cannot hold simultaneously. Thus \(g\) is nonincreasing, and its zero increments occur in exactly two distinct residue classes modulo \(e\). A consecutive run of zero increments therefore has length at most two. Equality \(g(A)=g(B)\) forces every increment between \(A\) and \(B\) to be zero, hence
\[
\boxed{X\le r\quad\Longrightarrow\quad |2X-r|\le2.}
\]

If \(X>r\), then \(P(0)=P(1)=0\), so constancy gives
\[
\left\lfloor\frac{d+r-X}{e}\right\rfloor
=\left\lfloor\frac Xe\right\rfloor.
\]
The two arguments lie in the same interval \([qe,(q+1)e)\), whence
\[
\boxed{X>r\quad\Longrightarrow\quad |2X-(d+r)|\le e-1.}
\]

## Consequence and limitation

Every residual candidate must have its target in one of two narrow bands:

- \(X\le r\): within distance \(1\) of \(r/2\);
- \(X>r\): within distance \((e-1)/2\) of \((d+r)/2\).

In the odd semiprime regime, \(e\ge3\), so the first bound follows from the two distinct jump classes above. The \(e=2\) case is excluded from this argument because the two residue classes cover every step.

This condition is independent of the four-moment calculations and can be used to reduce target searches. It does **not** by itself bound \(r\), prove nonexistence, or resolve the unbounded interior-residue case. No complete-solution or novelty claim is made.
