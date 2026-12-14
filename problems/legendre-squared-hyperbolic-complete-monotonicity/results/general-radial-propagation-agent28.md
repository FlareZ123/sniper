# General regular-endpoint Sturm–Liouville propagation and sharp variable/drift ranges

**Agent28 — 14 December 2026. Companion to the complete Legendre candidate; author-level mathematical results awaiting independent review.**

This note supplies a broader Sturm–Liouville sufficient condition for the squared-variable curvature theorem, clarifies its regular endpoint hypotheses, proves the sharp power reparametrization range, and gives a sharp universal Jacobi-drift range. It does not change the pinned proof of the original Legendre question or register an additional original count.

## 1. General theorem

Let \(C\in C^\infty([0,\infty))\) be completely monotone with \(d=C(0)>0\). Define
\[
 D(t)=\int_0^1 -C'(tv^2)\,dv,\qquad
 B(t)=d+\int_0^tD(s)\,ds,
 \qquad p(x)=\frac{B(x^2)}x\quad(x>0).
\tag{1}
\]
For every \(\lambda>0\), let \(y\) be the regular even solution of
\[
 y''+p(x)y'=\lambda y,\qquad y(0)=1.
\tag{2}
\]
More precisely, regular means \(y(x)=Y(x^2)\) with \(Y\in C^\infty([0,\infty))\). Such a solution exists uniquely and is strictly positive. Its squared-variable logarithmic curvature
\[
 G(t)=(\log y)''(\sqrt t)
\]
is strictly completely monotone on \([0,\infty)\).

Equivalently, one can start with a drift \(p\) for which \(B(t)=\sqrt t\,p(\sqrt t)\) is smooth up to zero, \(B(0)=d>0\), and \(C(t)=-t p'(\sqrt t)\) is completely monotone. These conditions determine (1) automatically. The conclusion depends on the specified regular solution, not on positivity of an arbitrary solution of the same differential equation.

### Drift identities

The integral of the derivative of \(v[-C'(tv^2)]\) from 0 to 1 gives
\[
 D+2tD'=-C'(t),\qquad C=B-2tB'=-t p'(\sqrt t).
\tag{3}
\]
Here the second equality follows by differentiating \(B-2tB'\), then using its value \(d\) at zero. Also \(D=B'\) is completely monotone because it is an average of a completely monotone function at nonnegative scaled arguments. Thus \(B\ge d\). Since \(C(0)>0\), the Bernstein–Widder representation (or analyticity of nonzero completely monotone functions on the positive axis) gives \(C(t)>0\) at every finite \(t\ge0\). Conversely, if \(B,C\) are specified as above, \(B'\) solves the first equation in (3); its boundedness at zero fixes the homogeneous solution, which is proportional to \(t^{-1/2}\), hence forces (1).

### Existence and regularity

The transformed equation for \(Y\) is
\[
 4tY''+2(1+B)Y'=\lambda Y.
\]
Write \(b(t)=(B(t)-d)/t\), extended smoothly at zero by \(b(t)=\int_0^1 B'(ut)\,du\). The integrating factor
\[
 \mu(t)=t^{(1+d)/2}\exp\left(\frac12\int_0^t b(s)\,ds\right)
\]
gives the regular integral equation
\[
 Y'(t)=\frac{\lambda}{4}\int_0^1 u^{(d-1)/2}
    \exp\left(-\frac12\int_{ut}^t b(s)\,ds\right)Y(ut)\,du.
\tag{4}
\]
Indeed \((\mu Y')'=\lambda\mu Y/(4t)\); the integration constant is zero for a regular solution, and substitution of \(ut\) gives (4). Conversely, integrating (4) from zero defines a Volterra fixed-point equation with initial value 1. On a sufficiently short interval it is a contraction in the continuous supremum norm: \(b\ge0\) and its Lipschitz bound in \(Y\) is at most \(\lambda T/(2(d+1))<1\). This gives a unique continuous solution. The right side of (4) is continuous and gives \(Y\in C^1\). On each bounded \(t\)-interval, the smooth kernel and all its fixed-order \(t\)-derivatives are bounded by a constant times \(u^{(d-1)/2}\), which is integrable. Differentiating under the integral and bootstrapping yields \(Y\in C^\infty\), including at zero. The regular linear equation continues the solution uniquely to every finite positive \(t\), and (4) remains valid. On any initial interval where \(Y>0\), (4) gives \(Y'>0\); a first zero is therefore impossible. In particular
\[
 G(0)=2Y'(0)=\lambda/(1+d)>0.
\tag{5}
\]
The corresponding Sturm–Liouville form is \((w y')'=\lambda w y\), where
\[
 w(x)=x^d\exp\left(\int_0^x\frac{B(s^2)-d}{s}\,ds\right).
\]
Its regular endpoint conditions above are essential.

### Sign propagation, including initial signs without analyticity

As in the [original proof](complete-real-degrees-agent28.md), set
\[
 h=y'/y,\quad A(t)=h(\sqrt t)/\sqrt t=\int_0^1 G(tv^2)\,dv,\quad M=2tA+B.
\]
These functions are smooth up to zero, and
\[
 (2tA)'=A+G,\qquad
 2tG'+MG=CA,\qquad M'=A+G+B'.
\tag{6}
\]
For \(F_r=(-1)^rG^{(r)}\), \(A_r=(-1)^rA^{(r)}\), Leibniz gives
\[
 2tF_r'+(2r+M)F_r
 =\sum_{j=0}^r\binom rj (-1)^j C^{(j)}A_{r-j}
  +\sum_{j=1}^r\binom rj(-1)^{j+1}M^{(j)}F_{r-j},
\tag{7}
\]
and
\[
 A_r(t)=\int_0^1 v^{2r}F_r(tv^2)\,dv,\quad
 (-1)^{j+1}M^{(j)}=A_{j-1}+F_{j-1}+(-1)^{j-1}B^{(j)}.
\tag{8}
\]
The new simplification is that the differentiated equation at the regular endpoint itself supplies every starting sign; no analytic Taylor series is needed. Assume the strict signs at all lower orders have been established. At zero, \(M(0)=C(0)=d\), \(A_r(0)=F_r(0)/(2r+1)\), and \(2tF'_r\) vanishes. For \(r\ge1\), moving the \(j=0\) term of the first sum to the left gives
\[
 \left(2r+d-\frac d{2r+1}\right) F_r(0)
 =\sum_{j=1}^r\binom rj(-1)^jC^{(j)}(0)A_{r-j}(0)
 +\sum_{j=1}^r\binom rj(-1)^{j+1}M^{(j)}(0)F_{r-j}(0)>0.
\tag{9}
\]
The coefficient is positive, all summands nonnegative, and the second sum contains a strictly positive \(j=1\) term. Thus \(F_r(0)>0\). For \(r=0\), (5) gives the sign.

Now suppose \(F_r\) has a first positive zero \(T\). The average in (8) gives \(A_r(T)>0\), all lower alternating derivatives are positive by induction, and every coefficient derivative in (7) has its needed sign by (8) and the complete monotonicity of \(B'\). Thus the right side is strictly positive, due already to \(C(T)A_r(T)>0\); the left side equals \(2T F_r'(T)\le0\), a contradiction. Induction proves the theorem.

The Legendre drift corresponds to \(C(t)=t/\sinh^2\sqrt t\), whose product representation proves complete monotonicity and \(C(0)=1\). Thus (9) is a second, shorter origin-sign proof for the complete original candidate. More generally one may choose any smooth completely monotone positive \(C\), not merely hyperbolic drifts or an analytic class of \(C\). The usual radial Bessel equation \(p=d/x\) corresponds to constant \(C=d\).

## 2. Sharp power reparametrizations and the original Legendre argument

For each real \(\nu>0\), write \(g_\nu(x)=(\log P_\nu(\cosh x))''\), so the complete candidate establishes strict complete monotonicity of \(G_\nu(t)=g_\nu(\sqrt t)\).

**Power threshold.** For any \(p>0\),
\[
 s\longmapsto g_\nu(s^{1/p})
\quad\text{is completely monotone on }(0,\infty)
\quad\Longleftrightarrow\quad p\ge2.
\]
Indeed for \(p\ge2\) it is \(G_\nu(s^{2/p})\); \(s^{2/p}\) is a Bernstein function, so composition preserves complete monotonicity. Strictness follows from the chain rule/Faà di Bruno formula, since the term involving \(G_\nu^{(r)}\) and the positive first derivative of the inner function is strictly signed. For \(0<p<2\), let \(q=2/p>1\). Its second derivative divided by \(s^{q-2}\) equals
\[
 q(q-1)G_\nu'(s^q)+q^2 s^qG_\nu''(s^q)
 \ \longrightarrow\ q(q-1)G_\nu'(0)<0
\]
as \(s\downarrow0\). This violates complete monotonicity.

**Original argument.** For every real \(\nu>0\), the original paper's \(C_\nu(z)\) is strictly completely monotone on \(z>1\), not merely positive and decreasing. The change \(t=T(s)=\operatorname{arcosh}^2(1+s)\) is Bernstein on \(s>0\). To see this,
\[
 T'(s)=2\frac{\operatorname{arcosh}(1+s)}{\sqrt{(1+s)^2-1}}
      =2\int_0^\infty\frac{dv}{1+s+\cosh v}.
\tag{10}
\]
The integral identity follows from \(u=\tanh(v/2)\), and differentiation under the integral proves complete monotonicity of \(T'\) and \(T'>0\). The composition \(C_\nu(1+s)=G_\nu(T(s))\) is therefore strictly completely monotone. In the same way, the curvature expressed in \(\sinh^2(a x)\) for any \(a>0\), or \(\cosh(a x)-1\), is strictly completely monotone. These are consequences of the same original proof, not distinct original counts.

For clarity, the standard composition rule used here follows from Faà di Bruno: in each term of \((f\circ b)^{(r)}\), a factor \(f^{(k)}\) has sign \((-1)^k\), and \(k\) derivatives of a Bernstein function \(b\) of total order \(r\) have joint sign \((-1)^{r-k}\). All terms have the sign \((-1)^r\).

## 3. Sharp universal Jacobi drift range

Fix \(a,b\ge0\) and let \(y_\lambda\) be the regular solution of
\[
 y_\lambda''+(a\coth x+b\tanh x)y_\lambda'=\lambda y_\lambda,\qquad
 y_\lambda(0)=1,\quad \lambda>0.
\tag{11}
\]
The property that the squared-variable logarithmic curvature is strictly completely monotone for **every** \(\lambda>0\) holds exactly when \(a\ge b\). In the usual Jacobi notation \(a=2\alpha+1,b=2\beta+1\), this means \(\alpha\ge\beta\ge-1/2\) within the range \(\alpha,\beta\ge-1/2\).

Sufficiency follows by writing the drift as \((a-b)\coth x+2b\coth(2x)\). Its \(C\) is a nonnegative combination of the completely monotone hyperbolic-sine product functions of Section 1. When \(a=b=0\) the solution is \(\cosh(\sqrt\lambda x)\), with completely monotone curvature by the cosine product.

For necessity suppose \(b>a\). Set \(s=a+b>0\), \(k=2(b-a)>0\). As \(x\to\infty\),
\[
 p(x)=s-k e^{-2x}+O(e^{-4x}).
\]
Let \(r>0\) be the positive root of \(r^2+sr=\lambda\) and \(L=2r+s=\sqrt{s^2+4\lambda}\). Choose any \(\lambda>0\) with \(L>2\). The regular solution is positive and increasing by its integrating factor \(\sinh^a x\cosh^b x\). Its logarithmic derivative \(h\) is positive, bounded above by \(\sqrt\lambda\) by the Riccati equation and the nonnegative drift, and tends to \(r\). For the latter, trap \(p\) between \(s-\epsilon\) and \(s+\epsilon\) for all sufficiently large \(x\) (choose \(\epsilon<s\)); comparison with the scalar autonomous Riccati equations, whose nonnegative solutions tend to their unique positive roots, traps the limit inferior and superior of \(h\) between those roots. Let \(\epsilon\downarrow0\).

Put \(\delta=h-r\) and \(a_*(x)=h(x)+r+p(x)\to L\). The exact Riccati difference equation is
\[
 \delta'+a_*(x)\delta=r(s-p(x)).
\]
Choose \(x_0\) large so \(a_*\ge2+\epsilon_0\) beyond \(x_0\) for some \(\epsilon_0>0\). Variation of constants, multiplication by \(e^{2x}\), and the substitution \(u=x-v\) in the forcing integral give
\[
 \lim_{x\to\infty} e^{2x}\delta(x)=\frac{rk}{L-2}.
\]
In detail, the initial term is bounded by a constant times \(e^{-\epsilon_0(x-x_0)}\); the integrand at fixed \(u\) tends to \(rk e^{-(L-2)u}\), and is bounded by a constant times \(e^{-\epsilon_0u}\) because \(e^{2v}(s-p(v))\) is bounded for \(v\ge x_0\). Dominated convergence applies. Returning to the exact difference equation,
\[
 \lim_{x\to\infty} e^{2x}h'(x)=rk-L\frac{rk}{L-2}
 =-\frac{2rk}{L-2}<0.
\]
Thus curvature is eventually negative for every such eigenvalue, so the universal property fails whenever \(b>a\). The low-eigenvalue range \(L\le2\) for \(b>a\) is not classified here. The proof concerns the family of regular positive-eigenvalue solutions, not the general nonregular solution space.

## Source correspondence and scope

Cohl–Hebbale, *Decreasing Second Logarithmic Derivatives and Complete Monotonicity for Legendre Functions*, [arXiv:2612.18875v1](https://arxiv.org/abs/2612.18875), Section 8, p.17, explicitly includes the squared-variable question and separately calls for a broader Sturm–Liouville theorem with distinguished-solution and endpoint hypotheses. The author directly checked the searchable text of p.17 on 14 December 2026 ([page mirror](https://arxiv.cnoctave.top/pdf/2612.18875#page=17)). Section 1.2 defines the original curvature \(C_\nu(z)\), and Section 2 identifies the regular normalized \(P_\nu\). The present general theorem answers a precise sufficient-condition version of the broader question, without claiming that the loosely phrased broader question is a distinct complete original. The pinned real-degree Legendre proof remains the sole registered candidate. Independent mathematical reviews and external priority clearance are pending.
