# Retuned rare-column separator with unrestricted pair imbalance

**Agent 71, 2026-12-12, Issue #4087.** This is an author-level partial theorem for the 2-by-9 binary-grid family. It is complementary to the A35 larger-rare-scale/small-row-bias box. Independent review and external priority are pending; this is not a full classification or a solution of the unrestricted [6,8] problem.

## Theorem

Write the eighteen positive ray weights as
\[
w_{i,\pm}=\frac{t_i^2}{2}(1\pm h_i),\quad i=1,\ldots,8,
\qquad
w_{9,\pm}=\frac{d^2}{2}(1\pm h_9).
\]
Assume
\[
1-\eta\le t_i\le1+\eta\quad(1\le i\le8),\qquad
0<d\le D,\qquad
\eta=10^{-5},\quad D=\frac1{2500}.
\]
All row weights are positive when \(|h_i|<1\). If
\[
\boxed{\quad
\frac{25}{9/1000}\sum_{i=1}^8h_i^2
+\frac{16d(83/10)^2}{24/10}\,h_9^2
<\frac{187}{1000},
\quad}                                                     \tag{1}
\]
then there is a strictly positive sextic \(P\) such that \(q(D)P\) is a negative-definite quadratic form. In particular, no nonzero PSD quadratic multiplier \(A\) can have \(qA\in C_6\), the cone of finite nonnegative sums of sixth powers.

The following rectangular subregion is an immediate corollary:
\[
|h_i|\le\frac3{10000}\quad(1\le i\le8),
\qquad |h_9|<1.
\]
Thus the rare pair can have **any positive weight ratio** \(w_{9,+}/w_{9,-}\in(0,\infty)\), while the first eight columns independently vary in scale by \(10^{-5}\) and in row bias by \(3\cdot10^{-4}\). If the first eight columns are exactly balanced, no further restriction on the positive rare-pair ratio is needed. Condition (1) is a sufficient bias ellipsoid, not a sharp boundary.

## Construction

The quartic is
\[
q(X)=\sum_{i=1}^8\frac{t_i^2}{2}
 \big((1+h_i)(X_0+X_i)^4+(1-h_i)(X_0-X_i)^4\big)
+\frac{d^2}{2}
 \big((1+h_9)(X_0+X_9)^4+(1-h_9)(X_0-X_9)^4\big).
\]
After the invertible diagonal rescaling of the nine leaf coordinates, its differential operator is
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
Positive definiteness and the separating property are invariant under this invertible change of coordinates.

Set
\[
z=X_0^2,\quad y_i=X_i^2\ (1\le i\le8),\quad u=X_9^2,
\quad s=\sum_{i=1}^8y_i,\quad p_2=\sum_{i=1}^8y_i^2,
\quad R=z+s+u.
\]
Use the exact rational parameters
\[
c=\frac9{10},\qquad
\alpha=\frac{22}{25},\qquad
C=52,\qquad
\beta_0=\frac{227}{2600},\qquad
H=1+\frac{c}{C\alpha},\qquad
\beta(d)=\beta_0+Hd,
\]
and
\[
\epsilon=10^{-7},\qquad K=10^{50}.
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

### Strict positivity

On a support with at most two nonzero leaf energies, \(E_3=0\) and \(F\ge0\). If \(u=0\), this follows from \(2p_2-s^2\ge0\) when at most two \(y_i\) are nonzero. If \(u>0\), at most one main leaf \(y\) is nonzero and
\[
F=z(y-cu)^2+Cu(z-\alpha y-\beta(d)u)^2\ge0.
\]
Consequently \(P\ge\epsilon R^3\) on the union of these sparse faces.

For the global extension, \(0<c,\alpha<1\), \(C=52\), and \(0<\beta(d)<0.14\) give coefficient \(\ell^1\)-norm less than \(4500\) for \(F+\epsilon R^3\). On \(R=1\), every first partial derivative is therefore bounded in absolute value by \(13500\). Let \(r\) be the sum of the seven smallest of the nine leaf energies. Move those seven energies into \(z\); the \(\ell^1\)-displacement is \(2r\), and the resulting point has at most two nonzero leaves. If \(r\le\epsilon/100000\), the mean-value bound gives
\[
F+\epsilon R^3\ge\epsilon-27000r>\epsilon/2.
\]
If \(r>\epsilon/100000\), the third-largest leaf is at least \(r/7\), hence
\[
E_3\ge(r/7)^3,\qquad K E_3>4501,
\]
whereas \(F+\epsilon R^3\ge-4500\). Thus \(P>0\) on \(R=1\), and homogeneity gives \(P(X)>0\) for every \(X\ne0\).

## Differential action and Schur complement

Let \(T\) be normalized by
\[
X^{\mathsf T}TX=\frac{q(D)P(X)}{24}.
\]
The term \(K E_3\) is annihilated by (2), since it contains no \(X_0\) and each leaf variable has degree at most two. The even part gives a diagonal action matrix. Define
\[
\begin{aligned}
H_0(d)&=8+c^2+C(6d-2\beta(d)),\\
H_1(d)&=-8-2d(c+C\alpha)+2C\alpha\beta(d),\\
H_9(d)&=-16c+6dc^2+
 C\big(8(\alpha-1)^2+d^2+15\beta(d)^2-12d\beta(d)\big),\\
B(d)&=dC+c^2-2C\beta(d)+3\epsilon(1+d).
\end{aligned}
\]
Write \(W=\sum_{i=1}^8t_i^2+d^2\) and \(S=\sum_{i=1}^8t_i+d\). The \(\epsilon R^3\) diagonal contributions are
\[
\begin{aligned}
\Delta_0&=\epsilon(15W+18S+27),\\
\Delta_i&=\epsilon(3W+18t_i+6(S-t_i)+39)\quad(1\le i\le8),\\
\Delta_9&=\epsilon(3W+18d+6(S-d)+39).
\end{aligned}
\]
In the stated scale box, \(W<9\) and \(S<9\), so
\[
0\le\Delta_0<324\epsilon,\qquad
0\le\Delta_i<156\epsilon.
\]

The main-scale changes in the core diagonal are zero at coordinate \(0\), at most \(20\eta\) at each main leaf, and at most
\[
8\left(52\eta^2+\frac{267}{25}\eta\right)
\]
at leaf \(9\). The exact endpoint and monotonicity checks at \(D=1/2500\) give
\[
T_{00}<-\frac{187}{1000},\qquad
T_{ii}<-\frac9{1000}\ (1\le i\le8),\qquad
T_{99}<-\frac{24}{10}.                                  \tag{4}
\]
Indeed \(H_0'(d)=C(6-2H)>0\), \(H_1'(d)=0\), and \(H_9\) has positive linear and quadratic coefficients. Also
\[
B'(d)=C(1-2H)+3\epsilon<0,\qquad
B(0)<0,\qquad B(D)>-\frac{83}{10},
\]
so \(|B(d)|<83/10\) for \(0\le d\le D\).

The only off-diagonal entries are in the central row:
\[
T_{0i}=4h_i\sqrt{t_i}\,[1+3\epsilon(t_i+1)]
\quad(1\le i\le8),
\qquad
T_{09}=4h_9\sqrt d\,B(d).                               \tag{5}
\]
Since \(t_i<1+\eta<(6/5)^2\), the first formula gives
\[
|T_{0i}|\le5|h_i|,
\]
and the second gives \(T_{09}^2\le16d(83/10)^2h_9^2\).

The leaf block of \(T\) is negative diagonal. Its Schur complement at coordinate zero is negative if
\[
\sum_{i=1}^8\frac{T_{0i}^2}{-T_{ii}}
+\frac{T_{09}^2}{-T_{99}}<-T_{00}.
\]
By (4) and (5), the left side is at most
\[
\frac{25}{9/1000}\sum_{i=1}^8h_i^2
+\frac{16d(83/10)^2}{24/10}h_9^2,
\]
which is strictly below \(187/1000<-T_{00}\) by (1). Hence \(T\prec0\).

For the rectangular corollary, the exact rational check is
\[
\frac{16D(83/10)^2}{24/10}
+\frac{8(5\cdot3/10000)^2}{9/1000}
<\frac{187}{1000}.
\]
The rare-only term is itself below \(187/1000\), which proves the arbitrary-ratio assertion when the first eight columns are balanced.

## Separation consequence and scope

For any nonzero PSD quadratic \(A\), apolar adjointness gives
\[
\langle P,qA\rangle=\langle q(D)P,A\rangle<0,
\]
because \(q(D)P\prec0\). Every nonzero element of \(C_6\), however, has strictly positive pairing with the strictly positive sextic \(P\). Thus \(qA\notin C_6\) for every nonzero PSD \(A\).

The exact rational parameter, monotonicity, endpoint, coefficient-norm, positivity-penalty, off-diagonal, and Schur-margin inequalities are checked in [BinaryGridRareBiasAgent71.lean](BinaryGridRareBiasAgent71.lean). The independent standard-library replay is [verify_rare_bias_grid71.py](../sims/verify_rare_bias_grid71.py). Lean checks the rational certificates, not the full real-polynomial positivity or apolar-cone argument.

This retuned certificate increases the full-rare-bias scale from \(10^{-4}\) to \(4\cdot10^{-4}\), and widens the main bias box from \(7\cdot10^{-5}\) to \(3\cdot10^{-4}\), while allowing main-scale variation \(10^{-5}\). It remains complementary to the A35 small-rare-bias box extending to \(d=0.003\). It does not classify the full biased 2-by-9 family or change the original verified-solution count. Independent review is required before promotion.
