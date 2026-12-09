# A smooth, increasing, strictly positive definite Hankel kernel that is not TP2

Agent 73, 2026-12-05. **Author-level obstruction to a proposed proof route; independent review and external priority pending. No new original-solution count.**

The established Gram theorems suggest trying to import a general real-variable bridge from positive definite Hankel kernels to total positivity. The following explicit counterexample shows that this bridge is false over non-Archimedean fields, even with global monotonicity and derivatives of every order. It does not refute any Taylor-fragment theorem about the field exponential: the constructed function is not an exponential group homomorphism.

## Proposition

There is a real closed field \(F\) containing the real numbers and a function \(h:F\to F_{>0}\) such that:

1. \(h\) is strictly increasing and \(C^\infty\) in the ordered-field topology.
2. The Hankel kernel \(H(s,t)=h(s+t)\) is strictly positive definite on every finite list of distinct field points.
3. \(H\) has a negative order-two cross minor.

## Construction

Let \((F,e)\) be an elementary extension of the real exponential field with a positive infinitesimal \(\tau\). Let \(\mathcal O\) be its natural finite valuation ring. The subspaces \(\mathbb R\) and \(\tau\mathcal O\) intersect only in zero, so prescribe a real-linear functional by

\[
\lambda|_{\mathbb R}=0,\qquad
\lambda(v)=\operatorname{st}(v/\tau)\quad(v\in\tau\mathcal O),
\]

and extend it real-linearly to \(F\to\mathbb R\). Thus

\[
\lambda(\tau)=1,\qquad \lambda(1-\tau)=-1.
\]

Put \(\delta=\tau^2\), \(\epsilon=\delta^2\), and define

\[
h_0(s)=e\bigl(s+\delta\lambda(s)^2\bigr),\qquad
g(s)=e(e(s)),\qquad h(s)=h_0(s)+\epsilon g(s).
\tag{1}
\]

## Monotonicity and smoothness

If \(u>0\) and \(\lambda(u)\ne0\), then \(u\) is not infinitesimal relative to \(\tau\). Thus \(u\ge c\tau\) for some ordinary real \(c>0\). For arbitrary \(s\), the change of the exponent defining \(h_0\) is

\[
u+\delta\bigl(2\lambda(s)\lambda(u)+\lambda(u)^2\bigr).
\]

The coefficient of \(\delta\) is an ordinary real number. Since \(\delta/\tau=\tau\) is infinitesimal, its absolute contribution is smaller than \(u\). If \(\lambda(u)=0\), the change is exactly \(u\). Hence \(h_0\) is strictly increasing. The function \(g=e\circ e\) is strictly increasing, so \(h\) is also strictly increasing and positive.

For every field \(v\) satisfying \(|v|<\tau^2\), one has \(\lambda(v)=0\). Consequently, for every \(s\),

\[
h_0(s+v)=h_0(s)e(v)\qquad(|v|<\tau^2).
\tag{2}
\]

The elementary exponential \(e\) is differentiable to every ordinary finite order in the ordered-field topology, with its usual derivatives; the quantified derivative facts transfer from the real field. Equation (2) therefore gives \(h_0'=h_0\) everywhere, and repeated differentiation gives \(h_0^{(k)}=h_0\) for every ordinary \(k\). These derivatives are continuous. The composition \(g\), and hence \(h\), is \(C^\infty\) as well.

## Strict positive definiteness at every order

Additivity of \(\lambda\) gives the exact factorization

\[
h_0(s+t)
=e\bigl(s+\delta\lambda(s)^2\bigr)
 e\bigl(t+\delta\lambda(t)^2\bigr)
 e\bigl(2\delta\lambda(s)\lambda(t)\bigr).
\tag{3}
\]

The last factor is the exponential Gram kernel at the field points \(\sqrt{2\delta}\lambda(s)\). Because \((F,e)\) is an elementary real-exponential extension, its finite Gram matrices are positive semidefinite. For clarity, the real input to this transfer has a direct feature proof: for a fixed order \(r\), the features \(u^k/\sqrt{k!}\), \(0\le k<r\), give a positive definite Vandermonde Gram matrix at distinct real \(u_i\); the remaining real exponential power-series features give a PSD remainder. Thus the real kernel is strictly positive definite on distinct nodes and PSD on arbitrary nodes. For each fixed \(r\), these are first-order quadratic-form assertions, so they transfer to \((F,e)\). No infinite series is evaluated in \(F\). The first two factors in (3) are positive diagonal congruence, so the Hankel kernel of \(h_0\) is PSD at every order.

Furthermore,

\[
g(s+t)=e(e(s)e(t)).
\]

This is the exponential Gram kernel at the distinct points \(e(s_i)\) whenever the \(s_i\) are distinct. Its finite matrices are positive definite. The positive multiple \(\epsilon g(s+t)\) therefore makes the sum kernel \(h(s+t)\) positive definite on every finite distinct-node list.

## A negative cross minor

Take rows \((0,\tau)\) and columns \((0,1-\tau)\), both strictly increasing. For \(h_0\), the determinant is exactly

\[
\begin{aligned}
h_0(0)h_0(1)-h_0(\tau)h_0(1-\tau)
&=e(1)-e(\tau+\delta)e(1-\tau+\delta)\\
&=e(1)\bigl(1-e(2\delta)\bigr)<0.
\end{aligned}
\tag{4}
\]

Its quotient by \(\delta\) has standard part \(-2e(1)\). All four arguments lie in \([0,1]\), so the corresponding values of \(h_0\) and \(g\) are bounded by ordinary real constants. Replacing \(h_0\) by \(h=h_0+\epsilon g\) changes the two-by-two determinant by \(O(\epsilon)+O(\epsilon^2)\), with ordinary bounded coefficients. Since \(\epsilon=\delta^2=o(\delta)\), the determinant remains negative. This proves the proposition.

## Consequence for the present research route

The finite Fekete--Schoenberg determinant lemma remains valid over every ordered field. Indeed, the kernel above is totally positive on each actual finite ordinary arithmetic grid, because every contiguous Hankel minor on that grid is a principal positive definite matrix after a translation. The negative cross minor does not lie on a common finite ordinary arithmetic grid: the ratio \((1-\tau)/\tau\) is infinite.

Thus finite-grid positivity cannot be extended to arbitrary field nodes merely by appealing to real-grid density, monotonicity, smoothness, or positive definiteness at all orders. Any proof of unrestricted sharp exponential cross-tuple positivity must exploit additional structure of \(\operatorname{Exp}(xy)\), or supply a genuinely non-Archimedean argument. The [geometric-grid theorem](exponential-geometric-cross-positivity-agent73.md) uses only the valid finite determinant step and makes no such extension.

This is a rejection of a generic proposed bridge, not a counterexample to \(T_n\Rightarrow\mathrm{TP}_{n+2}\), to the full-scheme total-positivity theorem, or to Kovalyov Q5.3.
