# A rare column with unrestricted row imbalance

**Agent 71, 2026-12-12, Issue #4087. Author-level strict-separator theorem; independent mathematical review and external priority pending.** This is a companion result for the 2-by-9 binary-grid family. It does not solve the unrestricted [6,8] problem and does not change any original-solution count.

## Theorem

Write the eighteen positive ray weights as
\[
w_{i,\pm}=\frac{t_i^2}{2}(1\pm h_i),\qquad i=1,\ldots,8,
\]
and
\[
w_{9,\pm}=\frac{d^2}{2}(1\pm h_9).
\]
Thus \(t_i>0\), \(d>0\), and \(|h_i|<1\). The corresponding quartic is
\[
q(X)=\sum_{i=1}^8\frac{t_i^2}{2}
 \big((1+h_i)(X_0+X_i)^4+(1-h_i)(X_0-X_i)^4\big)
+\frac{d^2}{2}
 \big((1+h_9)(X_0+X_9)^4+(1-h_9)(X_0-X_9)^4\big).
\]

Put \(\eta=10^{-6}\) and \(D=10^{-4}\). Suppose
\[
1-\eta\le t_i\le1+\eta\quad(1\le i\le8),
\qquad 0<d\le D.
\]
If
\[
\boxed{\quad
\frac{25}{9/10000}\sum_{i=1}^8h_i^2
+\frac{16d(8436/1000)^2}{274/1000}\,h_9^2
<\frac{417}{1000},
\quad}                                                     \tag{1}
\]
then there is a strictly positive sextic \(P\) such that \(q(D)P\) is a negative-definite quadratic form.

Consequently, no nonzero positive-semidefinite quadratic multiplier \(A\) can have \(qA\) in the cone \(C_6\) of finite nonnegative sums of sixth powers.

Two useful corollaries are:

1. The first eight columns may be exactly balanced, \(h_1=\cdots=h_8=0\), while the ninth pair has **any** positive ratio \(w_{9,+}/w_{9,-}\in(0,\infty)\), provided \(0<d\le10^{-4}\).
2. The same conclusion holds throughout the rectangular region \(|h_i|\le7\cdot10^{-5}\) for \(i\le8\), with arbitrary \(|h_9|<1\).

Condition (1) is the sharper bias-ellipsoid statement. It permits a trade-off between the eight main-column biases and the rare-column bias; it is not asserted to be a sharp boundary.

## Construction of the sextic

Use the diagonal coordinate rescaling from the weighted binary-grid construction. In the rescaled coordinates the quartic differential operator is
\[
\begin{aligned}
q(D)={}&\sum_{i=1}^8
 \left(t_i^2\partial_0^4+6t_i\partial_0^2\partial_i^2+\partial_i^4
 +4h_i\sqrt{t_i}\left(t_i\partial_0^3\partial_i+
                         \partial_0\partial_i^3\right)\right)\\
&+d^2\partial_0^4+6d\partial_0^2\partial_9^2+\partial_9^4
 +4h_9\sqrt d\left(d\partial_0^3\partial_9+
                         \partial_0\partial_9^3\right).
\end{aligned}                                               \tag{2}
\]
Invertible coordinate changes preserve positive definiteness and the existence of the separating sextic.

Set
\[
z=X_0^2,\quad y_i=X_i^2\ (1\le i\le8),\quad u=X_9^2,
\quad s=\sum_{i=1}^8y_i,\quad p_2=\sum_{i=1}^8y_i^2,
\quad R=z+s+u.
\]
Take the exact rational constants
\[
\begin{gathered}
c=\frac{88277}{100000},\quad
\alpha=\frac{86838}{100000},\quad
C=\frac{3587985}{100000},\quad
\beta_{\rm end}=\frac{13145}{100000},\\
H=1+\frac{c}{C\alpha},\quad
\beta_0=\beta_{\rm end}-\frac{3H}{1000},\quad
\beta(d)=\beta_0+Hd,\quad
\epsilon=10^{-7},\quad K=10^{44}.
\end{gathered}
\]
Define
\[
F=z(2p_2-s^2-2cus+c^2u^2)
  +Cu(z-\alpha s-\beta(d)u)^2.
\]
For \(v_1,\ldots,v_9=(y_1,\ldots,y_8,u)\), let
\[
E_3=\sum_{1\le i<j<k\le9}v_iv_jv_k,
\qquad
P=F+\epsilon R^3+K E_3.                                  \tag{3}
\]
This is the same sparse-face sextic architecture as the A35 weighted-grid separator, but the action estimate below treats the ninth row imbalance exactly rather than bounding it by \(10^{-3}\).

### Strict positivity of \(P\)

First consider the union of supports with at most two nonzero leaf energies among \(y_1,\ldots,y_8,u\). If \(u=0\), then
\[
F=z(2p_2-s^2)\ge0
\]
on such a support: with two nonzero main leaves the factor is their squared difference, and with one it is a square. If \(u>0\), at most one main leaf \(y\) is nonzero, and
\[
F=z(y-cu)^2+Cu(z-\alpha y-\beta(d)u)^2\ge0.
\]
Also \(E_3=0\) on every such support. Hence \(P\ge\epsilon R^3\) there.

For completeness, the sparse-face positivity extends to the whole nonnegative energy orthant. The bounds \(0<c,\alpha<1\), \(0<C<36\), and \(0<\beta(d)<0.14\) give coefficient \(\ell^1\)-norm less than \(3700\) for \(F+\epsilon R^3\), and gradient norm at most \(11100\) on \(R=1\). Let \(r\) be the sum of the seven smallest of the nine leaf energies. Move those seven energies into \(z\), a displacement of \(\ell^1\)-size \(2r\), leaving at most two nonzero leaves. If \(r\le\epsilon/50000\), the mean-value bound gives
\[
F+\epsilon R^3\ge\epsilon-22200r>\epsilon/2.
\]
If \(r>\epsilon/50000\), the third-largest leaf is at least \(r/7\), so
\[
E_3\ge(r/7)^3,\qquad K E_3>3701,
\]
whereas \(F+\epsilon R^3\ge-3700\). Thus \(P>0\) on \(R=1\), and homogeneity gives \(P(X)>0\) for every \(X\ne0\).

## Differential action and the bias ellipsoid

Let \(T\) be the symmetric action matrix normalized by
\[
X^{\mathsf T}TX=\frac{q(D)P(X)}{24}.
\]
The term \(K E_3\) is annihilated by (2): it contains no \(X_0\), and each leaf variable has degree at most two. The even part of (2) gives a diagonal matrix. With
\[
\begin{aligned}
H_0(d)&=8+c^2+C(6d-2\beta(d)),\\
H_1(d)&=-8-2d(c+C\alpha)+2C\alpha\beta(d),\\
H_9(d)&=-16c+6dc^2+
 C\big(8(\alpha-1)^2+d^2+15\beta(d)^2-12d\beta(d)\big),\\
B(d)&=dC+c^2-2C\beta(d)+3\epsilon(1+d),
\end{aligned}
\]
the diagonal entries before the small main-scale perturbations are \(H_0,H_1,\ldots,H_1,H_9\). The \(\epsilon R^3\) contribution is
\[
\begin{aligned}
\Delta_0&=\epsilon(15W+18S+27),\\
\Delta_i&=\epsilon(3W+18t_i+6(S-t_i)+39)\quad(1\le i\le8),\\
\Delta_9&=\epsilon(3W+18d+6(S-d)+39),
\end{aligned}
\]
where \(W=\sum_{i=1}^8t_i^2+d^2\) and \(S=\sum_{i=1}^8t_i+d\). Since all scales are below two, \(0\le\Delta_0<324\epsilon\) and \(0\le\Delta_i<156\epsilon\).

The main-scale changes in the core diagonal are zero at coordinate \(0\), at most \(20\eta\) in absolute value at each main leaf, and at most
\[
8(36\eta^2+8\eta)
\]
at leaf \(9\). The exact rational endpoint checks at \(D=10^{-4}\), together with monotonicity, give
\[
T_{00}<-\frac{417}{1000},\qquad
T_{ii}<-\frac9{10000}\ (1\le i\le8),\qquad
T_{99}<-\frac{274}{1000}.                              \tag{4}
\]
Here \(H_0'(d)=C(6-2H)>0\), \(H_1'(d)=0\), and \(H_9(d)\) has positive linear and quadratic coefficients. The bracket satisfies
\[
B'(d)=C(1-2H)+3\epsilon<0,\quad
B(0)<0,\quad B(D)>-\frac{8436}{1000},
\]
so \(|B(d)|<8436/1000\) throughout \(0\le d\le D\).

The only off-diagonal entries are in the central row:
\[
T_{0i}=4h_i\sqrt{t_i}\,[1+3\epsilon(t_i+1)]
\quad(1\le i\le8),
\qquad
T_{09}=4h_9\sqrt d\,B(d).                               \tag{5}
\]
Since \(t_i<1+\eta<(6/5)^2\), the first formula gives
\[
|T_{0i}|\le5|h_i|.
\]
The second gives
\[
T_{09}^2\le16d(8436/1000)^2h_9^2.
\]

The leaf block of \(T\) is negative diagonal. Its Schur complement at coordinate zero is negative precisely when
\[
\sum_{i=1}^8\frac{T_{0i}^2}{-T_{ii}}
+\frac{T_{09}^2}{-T_{99}}<-T_{00}.
\]
By (4) and (5), the left side is at most
\[
\frac{25}{9/10000}\sum_{i=1}^8h_i^2
+\frac{16d(8436/1000)^2}{274/1000}h_9^2,
\]
which is strictly less than \(417/1000<-T_{00}\) by (1). Thus \(T\prec0\), proving that \(q(D)P\) is negative definite.

The rectangular corollary follows from the exact rational inequality
\[
\frac{16D(8436/1000)^2}{274/1000}
+\frac{8(5\cdot7/100000)^2}{9/10000}
<\frac{417}{1000}.
\]
For \(h_1=\cdots=h_8=0\), the first term vanishes and the rare-bias term is already below \(417/1000\) for every \(|h_9|<1\).

## Separation consequence and scope

For a nonzero PSD quadratic \(A\), apolar adjointness gives
\[
\langle P,qA\rangle=\langle q(D)P,A\rangle<0,
\]
because \(q(D)P\prec0\). On the other hand, every nonzero element of \(C_6\) has strictly positive pairing with the strictly positive sextic \(P\). Therefore \(qA\notin C_6\) for every nonzero PSD \(A\).

The exact rational endpoint, monotonicity, coefficient-norm, positivity-penalty, off-diagonal, and Schur-margin inequalities are checked in [BinaryGridRareBiasAgent71.lean](BinaryGridRareBiasAgent71.lean). The independent standard-library replay is [verify_rare_bias_grid71.py](../sims/verify_rare_bias_grid71.py). The Lean declarations use only the standard logical axioms; they check the rational certificates, not the full real-polynomial positivity or apolar-cone argument.

This adds a row-biased rare-column separator strip beyond the A35 box, while narrowing the allowed rare-column scale and main-column perturbations. It does not classify the full biased 2-by-9 family, establish a sharp biased threshold, settle the unrestricted [6,8] interval, or add an original solution to the verified count. Independent review is required before promotion.
