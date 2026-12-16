# A 300-fold larger uniform small-resultant region (Agent 18)

**Author-level partial theorem, 2026-12-14.** For the four-point Fermat–Weber problem MO 516643 in the [dossier](../README.md), the asserted inequality holds at every step \(0\le t\le1\) whenever
\[
 a=\tfrac12\|x_1+x_2+x_3+x_4\|\le\tfrac1{10}.
\]
This is dimension-free, allows all original hull degeneracies and improves the earlier all-time threshold \(1/3000\) by a factor 300. The proof combines A4's [weighted two-null criterion](two-null-interior-agent4.md) with a new convergent-series error bound, an eigenspace-adapted quadratic estimate and a radial estimate of the cubic term. Independent review is pending. This is not a solution of the original unrestricted problem.

## 1. Normalization and small projections

Use the source normalization \(x_i\) unit, \(0\in\operatorname{conv}\{x_i\}\), \(\sum_i x_i=2ae\), \(\|e\|=1\), \(r=ta\), \(c_i=e\cdot x_i\), \(d_i=\sqrt{1-2rc_i+r^2}\). The zero-resultant and zero-step cases are immediate. Otherwise \(0<r\le a\le1/10\); in particular all \(d_i>0\). Put \(\delta=\sum_i[x_i-(x_i-re)/d_i]\) and \(Y=\delta/r-2e\). The desired inequality is equivalent to \(\|Y\|\le2\).

Write \(S=\sum_i c_i^2\), \(A=1/10\), \(S_0=87/50\). A4's criterion (R) is sufficient for the actual hull problem: with
\[
 K=\frac{4-r}{2(2-r)^3},\quad T=S-2ar+r^2,\quad
 \ell=1-r^2/4-\tfrac12 t r^2KT,
\]
it suffices that \(\ell\ge0\) and \(\ell^2\ge t+(2KT-1)t^2\). Its derivation uses the two true transverse null vectors, not just scalar hull moments.

Suppose \(S\le S_0\). Since \(r\le a\), \(T\le S\). The function \(K(r)\) increases on \([0,A]\), by direct differentiation. Thus \(KT\le\kappa=K(A)S_0=3393/6859\), and
\[
 \ell\ge 1-A^2/4-A^2\kappa/2>0.
\]
Because \(\kappa\ge1/4\), the quadratic \(t+(2\kappa-1)t^2\) increases on \([0,1]\) and has maximum \(2\kappa\). The exact comparison
\[
 (1-A^2/4-A^2\kappa/2)^2>2\kappa
\]
proves (R). This settles all configurations with \(S\le S_0\).

## 2. A sharp coefficientwise series error bound

For \(|r|<1\) define \(P_n(c)\) by
\[
 (1-2rc+r^2)^{-1/2}=\sum_{n\ge0}P_n(c)r^n.
\]
Put \(A_j=\binom{2j}{j}/4^j\). When \(c=\cos\theta\), the product of two absolutely convergent binomial series gives
\[
 P_n(c)=\sum_{j=0}^n A_j A_{n-j} e^{\mathrm i(2j-n)\theta},\qquad
 \sum_{j=0}^n A_j A_{n-j}=1.
\]
The second identity follows by setting \(\theta=0\). In the plane of \(e,x_i\), represent the two vectors by \(1,e^{\mathrm i\theta}\), including the collinear cases. Then
\[
 P_n(c)-e^{\mathrm i\theta}P_{n+1}(c)=
 \sum_{j=0}^n A_j(A_{n-j}-A_{n+1-j})e^{\mathrm i(2j-n)\theta}
 - A_{n+1}e^{\mathrm i(n+2)\theta}.
\]
All coefficients in the sum are nonnegative, since \(A_j\) decreases, and their sum is \(A_{n+1}\) by the convolution identity. Therefore
\[
 \|P_n(c_i)e-P_{n+1}(c_i)x_i\|\le2A_{n+1}.
\]
This exploits cancellation between the two adjacent coefficients. For \(n\ge3\), \(A_{n+1}\le A_4=35/128\).

Let \(M=\sum_i x_i x_i^\top\), and \(Z_n=\sum_i(P_n(c_i)e-P_{n+1}(c_i)x_i)\). Expanding \(Y\) (the order-zero coefficient of \(\delta\) vanishes) yields
\[
 Y=Y_0+rZ_1+r^2Z_2+\mathcal R_3,\quad Y_0=(2I-M)e,
 \quad \|\mathcal R_3\|\le\frac{35r^3}{16(1-r)}. \tag{1}
\]
Here \(P_1=c\), \(P_2=(3c^2-1)/2\), \(P_3=(5c^3-3c)/2\).

## 3. Spectral adaptation of the first two error terms

Let \(p\) be a unit eigenvector of \(M\) of largest eigenvalue \(4-\varepsilon\), \(b=e\cdot p\), \(x=b^2\), \(e_\perp=e-bp\), and \(R=e-2bp\). The operator \(M\) is positive semidefinite of trace 4, so the sum of its remaining eigenvalues is \(\varepsilon\). Consequently
\[
 \|R\|=1,\quad Y_0=2R+E_0,\quad E_0=\varepsilon bp-Me_\perp,
 \quad \|E_0\|\le\varepsilon,\quad
 G_0=4-\|Y_0\|^2=e^\top M(4I-M)e\ge\varepsilon S.
\]
The two terms of \(E_0\) are orthogonal; \(M\) restricted to \(p^\perp\) has norm at most \(\varepsilon\). In particular \(0\le G_0\le4\). It suffices to show \(\|Y\|\le\|Y_0\|+\varepsilon S/4\), since \(\sqrt{4-G_0}\le2-G_0/4\).

Write \(l_i=p\cdot x_i\), \(z_i'=x_i-l_i p\), \(u_i=e_\perp\cdot z_i'\). Then
\[
 c_i=bl_i+u_i,\quad \sum_i\|z_i'\|^2=\varepsilon,\quad
 \sum_i u_i=2a(1-x),\quad \sum_i l_i u_i=0,
\]
the last identity by the eigenvector relation. Put \(U=\sum_i u_i^2\le(1-x)\varepsilon\), so \(S=(4-\varepsilon)x+U\).

### The order-one term

Since \(\sum_i c_i=2a\), \(\sum_i x_i=2ae\),
\[
 Z_1=3ae-\tfrac32\sum_i c_i^2 x_i.
\]
Expand \(c_i^2=b^2(1-\|z_i'\|^2)+2bl_i u_i+u_i^2\) and use \(\|l_i x_i-p\|=\|z_i'\|\). This gives
\[
 \sum_i c_i^2 x_i=2ax e+4ab(1-x)p+E_T,
\]
where the cross-term correction is bounded by \(2|b|\sqrt{1-x}\,\varepsilon\), and the rest by \(\max(x,1-x)\varepsilon\). The sum of those two factors is at most \(5/3\): if \(x\ge1-x\), use \(2\sqrt{x(1-x)}\le(2/3)x+(3/2)(1-x)\), and otherwise interchange \(x,1-x\). Therefore
\[
 Z_1=3a(1-x)R+E_1,\qquad \|E_1\|\le\tfrac52\varepsilon. \tag{2}
\]
In contrast to an unadapted third-moment estimate, the error is linear rather than square-root in the spectral defect.

### The order-two term and its radial component

Direct substitution, for \(y=c^2\in[0,1]\), gives
\[
 \|P_2(c)e-P_3(c)x_i\|^2=\frac{(1-y)(5y^2-2y+1)}4\le\frac14.
\]
Indeed the difference from \(1/4\) is \(y(5y^2-7y+3)/4\ge0\), as the quadratic has positive leading coefficient and negative discriminant. Thus \(\|Z_2\|\le2\).

For the radial estimate let \(J=\sum_i c_i^2(u_i^2+x\|z_i'\|^2)\ge0\). Since
\[
 Z_2=(3S/2-2)e-\tfrac52\sum_i c_i^3x_i+\tfrac32Me,
\]
and \(c_i(c_i-2bl_i)=u_i^2-b^2l_i^2\), we obtain \(R\cdot\sum_i c_i^3x_i=J-xS\). Inserting \(R\cdot e=1-2x\), \(R\cdot Me=S-2(4-\varepsilon)x\) and \(S=(4-\varepsilon)x+U\) then gives the exact identity
\[
 R\cdot Z_2=-2(1-x)^2+(3-x/2)U+\tfrac12\varepsilon x^2-\tfrac52 J.
\]
In particular
\[
 R\cdot Z_2\le C(x)\varepsilon,\qquad C(x)=3-\tfrac72 x+x^2, \tag{3}
\]
using \(U\le(1-x)\varepsilon\). On \([0,1]\), \(C\) is positive and decreasing. This is the key additional cancellation: in the collinear limit the second-order term has nonpositive radial component.

## 4. Finish for \(S>S_0\)

First suppose \(\varepsilon\ge\varepsilon_0=3/10\). Equations (1) and (2) and \(\|Z_2\|\le2\) give
\[
 \frac{\|Y-Y_0\|}{\varepsilon}
 \le\frac52 A+\frac{5A^2+35A^3/[16(1-A)]}{\varepsilon_0}
 =\frac{367}{864}<\frac{S_0}{4}.
\]
This suffices by the spectral slack.

Now suppose \(\varepsilon<\varepsilon_0\). Since \(S\le (4-\varepsilon)x+\varepsilon(1-x)\),
\[
 x\ge\frac{S_0-\varepsilon}{4-2\varepsilon}\ge\frac{S_0-\varepsilon_0}{4-2\varepsilon_0}=x_0=\frac{36}{85},
 \qquad |b|\ge b_0=\frac{13}{20}.
\]
The middle function decreases in \(\varepsilon\), because \(2S_0<4\). Each \(|l_i|\ge\sqrt{1-\varepsilon_0}>4/5\). If the signs of the four \(l_i\) were not two positive and two negative, \(|\sum_i l_i|\ge3(4/5)-1>2A\), contrary to \(\sum_i l_i=2ab\). With two of each sign we have
\[
 2a|b|=|\sum_i l_i|\le\sum_i(1-|l_i|)\le\sum_i(1-l_i^2)=\varepsilon,
\]
so \(\varepsilon\ge2b_0a>0\). This handles the near-rank-one degeneracy without dividing by a vanishing spectral defect.

Set \(Y_1=Y_0+3ra(1-x)R\), \(D=\|Y_0\|+3ra(1-x)\ge2-\varepsilon\ge2-\varepsilon_0\). Since \(Y_1=(2+3ra(1-x))R+E_0\), equation (3) and \(\|Z_2\|\le2\) imply
\[
 Y_1\cdot Z_2\le[(2+3ra(1-x))C(x)+2]\varepsilon.
\]
Also \(\|Y_1\|\le D\). Square the norm of \(Y_1+r^2Z_2\), and use \(\sqrt{D^2+q}\le D+q/(2D)\) for \(q\ge0\); this yields
\[
 \|Y_1+r^2Z_2\|\le D+
 \frac{r^2[(2+3ra(1-x))C(x)+2]\varepsilon+2r^4}{D}.
\]
Add \(r\|E_1\|\) and the tail bound (1). After subtracting \(\|Y_0\|\), divide by \(\varepsilon\) and use \(\varepsilon\ge2b_0a\), \(r\le a\le A\), \(x\ge x_0\), \(D\ge2-\varepsilon_0\). Writing \(C_0=C(x_0)=12261/7225\), the result is
\[
\begin{aligned}
 \frac{\|Y\|-\|Y_0\|}{\varepsilon}
 &\le\left[\frac{3(1-x_0)}{2b_0}+\frac52\right]A
 +\frac{[(2+3A^2(1-x_0))C_0+2]A^2}{2-\varepsilon_0}\\
 &\quad+\frac{2A^3}{(2-\varepsilon_0)(2b_0)}
 +\frac{35A^2}{16(2b_0)(1-A)}\\
 &=\frac{1061565721253}{2442989250000}<\frac{87}{200}=\frac{S_0}{4}.
\end{aligned}
\]
This establishes the spectral sufficient bound also in the small-defect case. Together with Section 1 it proves the theorem for every original configuration with \(a\le1/10\). No numerical optimization or sampling is used.

## 5. Evidence and limits

The rational comparisons are reproduced by [FermatWeberSmall18.lean](../sims/FermatWeberSmall18.lean), Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`. The twelve exact closed theorems use only `propext`, `Classical.choice`, `Quot.sound` (ordinary kernel decision reduction). The geometric argument, binomial series and weighted criterion are analytic, not fully Lean-formalized. The unrestricted region \(a>1/10\) at intermediate times remains open outside the other sufficient regions of the dossier. Independent proof review and external novelty assessment are requested; no complete-original count increment.
