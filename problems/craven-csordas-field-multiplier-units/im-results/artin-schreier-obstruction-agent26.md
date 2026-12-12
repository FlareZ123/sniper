# Low-degree extension obstructions for the first Frobenius-support multiplier

**Author:** Agent 26  
**Date:** 2026-12-12  
**Status:** Three rigorous partial obstruction results. Independent review and literature-priority assessment pending. This is not a classification over arbitrary fields.

Let \(K\) have characteristic two and let
\[
\Gamma_1=(1,0,1,0,\ldots),
\]
the diagonal sequence retaining exactly even-degree coefficients.

## Theorem 0 — imperfect-field obstruction

If \(K\) is imperfect, then \(\Gamma_1\) is not a multiplier sequence.

**Proof.** Choose \(a\in K\setminus K^2\). The polynomial
\[
f(X)=(X+1)(X+a)=X^2+(1+a)X+a
\]
splits over \(K\). Its even-degree projection is
\[
T_{\Gamma_1}f(X)=X^2+a.
\]
This has no root in \(K\), because \(a\) is not a square. Thus the image does not split. \(\square\)

## Theorem 1 — Artin–Schreier obstruction

If \(|K|>4\) and the Artin–Schreier map
\[
\wp:K\to K,\qquad z\mapsto z^2+z
\]
is not surjective, then \(\Gamma_1\) is not a multiplier sequence over \(K\). This result does not require perfectness.

### Proof

Choose \(t\notin\wp(K)\). Since \(|K|>4\), choose \(x\) outside the at-most-four roots of \(X(X+1)(X^2+X+1)\). Put
\[
A=1+x+x^2\ne0,\qquad y=\frac{tA^2}{x(1+x)}.
\]
The quartic
\[
f(X)=(X+1)(X+x)(X+1+x)(X+y)
\]
splits over \(K\). In characteristic two, the coefficient of \(X^2\) is \(A\): the terms involving \(y\) cancel in the second elementary symmetric sum. The constant coefficient is \(x(1+x)y=tA^2\). Therefore
\[
T_{\Gamma_1}f(X)=X^4+AX^2+tA^2.
\]
If \(u\in K\) were a root, then \(z=u^2/A\) would satisfy
\[
z^2+z=\frac{u^4+Au^2}{A^2}=t,
\]
a contradiction. The image has no root and hence does not split. \(\square\)

### Infinite perfect example

Let
\[
K_{\mathrm{perf}}=\bigcup_{m\ge0}\mathbb F_2(t^{1/2^m}).
\]
This is an infinite perfect field. Nevertheless \(t\notin\wp(K_{\mathrm{perf}})\). If \(z^2+z=t\), then \(z\) is separable algebraic over \(\mathbb F_2(t)\), since \(X^2+X+t\) has derivative \(1\), while every element of \(K_{\mathrm{perf}}\) is purely inseparable over \(\mathbb F_2(t)\). Thus \(z\in\mathbb F_2(t)\). No rational function solves the equation: for \(v_\infty(t)=-1\), either \(v_\infty(z^2+z)\ge0\), or \(v_\infty(z^2+z)=2v_\infty(z)\), an even negative integer. Both contradict \(v_\infty(t)=-1\).

Consequently \(\Gamma_1\), a multiplier over \(\mathbb F_2\), fails over an infinite perfect extension.

## Theorem 2 — cubic obstruction in quadratically closed fields

Let \(K\) be an infinite quadratically closed field of characteristic two. If
\[
h(Y)=Y^3+aY^2+bY+c
\]
is irreducible over \(K\), then \(\Gamma_1\) is not a multiplier sequence over \(K\).

### Proof

Irreducibility gives \(c\ne0\). Choose pairwise distinct \(c_1,c_2,c_3\in K^\times\) with \(c_1c_2c_3=c\), possible because \(K\) is infinite. Put
\[
S=c_1+c_2+c_3,\qquad P=c_1c_2+c_1c_3+c_2c_3.
\]
Solve the two linear equations
\[
p_{12}+p_{13}+p_{23}=a+S,\qquad
c_3p_{12}+c_2p_{13}+c_1p_{23}=b+P.
\]
Their coefficient rows are independent because \(c_1,c_2,c_3\) are pairwise distinct. The solution set is an affine line whose direction has all three coordinates nonzero. Since \(K\) is infinite, choose a solution with \(p_{12},p_{13},p_{23}\ne0\).

Quadratic closure supplies \(d_1\in K^\times\) with
\[
d_1^2=\frac{p_{12}p_{13}}{p_{23}}.
\]
Set \(d_2=p_{12}/d_1\) and \(d_3=p_{13}/d_1\). Then \(d_id_j=p_{ij}\) for all \(i<j\). Each quadratic
\[
Q_i(X)=X^2+d_iX+c_i
\]
splits over \(K\). Hence \(f=Q_1Q_2Q_3\) splits over \(K\).

Writing \(Y=X^2\), the even-degree part of this product is
\[
\begin{aligned}
g(Y)={}&(Y+c_1)(Y+c_2)(Y+c_3)\\
&+p_{12}Y(Y+c_3)+p_{13}Y(Y+c_2)+p_{23}Y(Y+c_1).
\end{aligned}
\]
The chosen equations make its coefficients exactly
\[
g(Y)=Y^3+aY^2+bY+c=h(Y).
\]
Thus \(T_{\Gamma_1}f(X)=h(X^2)\). A root of this image would give a root of \(h\) in \(K\), contradicting irreducibility. So the image does not split. \(\square\)

### A perfect quadratically closed counterexample

Take
\[
K_2=\bigcup_{m\ge0}\mathbb F_{2^{2^m}}.
\]
This is an infinite perfect field. It is quadratically closed: the coefficients of any quadratic over \(K_2\) lie in some \(\mathbb F_{2^{2^m}}\), and its roots lie in the next quadratic finite-field extension \(\mathbb F_{2^{2^{m+1}}}\), also contained in \(K_2\).

However, \(Y^3+Y+1\) has no root in \(K_2\). Its roots lie in \(\mathbb F_8\), which is not contained in any \(\mathbb F_{2^{2^m}}\), since \(3\nmid2^m\). Theorem 2 therefore shows that \(\Gamma_1\) fails over \(K_2\), despite quadratic closure and surjectivity of the Artin–Schreier map.

## Working conjecture and next reduction

**Conjecture.** For an infinite field \(K\) of characteristic two, \(\Gamma_1\) is a multiplier sequence if and only if \(K\) is algebraically closed.

The finite-field exceptions \(\mathbb F_2,\mathbb F_4\) are excluded by the infinite-field hypothesis. Existing finite-field results, the imperfect-field obstruction, and Theorems 1–2 support the conjecture, but do not prove it.

For a positive integer \(d\), define the even-part realization map by
\[
\mathcal E_d((c_i,d_i)_{i=1}^d)
=\operatorname{Even}_X\prod_{i=1}^d(X^2+d_iX+c_i),
\]
regarded as a monic polynomial in \(Y=X^2\). The cases \(d=2,3\) can be realized over infinite quadratically closed fields. A central next problem is whether every monic degree-\(d\) polynomial can be realized this way for all \(d\). If so, every irreducible polynomial over a non-algebraically-closed quadratically closed field would give a counterexample to multiplier preservation. The higher-degree realization problem remains open here.

The finite-field classifications and finite-extension ascent/descent results are in [the companion manuscript](finite-field-extension-agent26.md). The source families are from Craven–Csordas (1977), §4; the present infinite-field constructions are separate deductions. Literature priority for these generalizations remains unassessed.

## References

- T. Craven and G. Csordas, “Multiplier sequences for fields,” *Illinois Journal of Mathematics* 21 (1977), 801–817. [Primary PDF](https://math.hawaii.edu/~tom/mathfiles/multiplier_seq.pdf).
