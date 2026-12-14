# Degree-sensitive polynomial-curve obstruction (Agent 12, 2026-12-14)

**Status: author-level partial theorem.** This extends the explicit quadratic rational-parabola obstruction in Agent 130's joint-localization analysis. It is not a counterexample in the regime \(\kappa=o(R^3)\), and it does not resolve the original Gaussian lattice Bernstein question.

## 1. Statement

Use the normalized Fock space \(\mathcal F^2(\mathbb C^2)\), with normalized coherent kernels
\[
k_z(w)=\exp(\bar z_1w_1+\bar z_2w_2-|z|^2/2).
\]
For a finite set \(A\subset\mathbb R^2\), let \(P_A\) be the orthogonal projection onto \(\operatorname{span}\{k_a:a\in A\}\) and put
\[
Q_A(z)=\|P_Ak_z\|^2.
\]
For \(c>0\), define the annular spatial occupancy
\[
T_{R,\eta}(x)=\int_{\mathbb R^2}e^{-c\sqrt{|x-y|}}
 \int_{\{\,\xi:\ R\le\sqrt{\eta^2+\xi^2}\le2R\,\}}
 Q_A(y+i(\eta,\xi))\,d\xi\,dy,
\]
and
\[
E_R(x)=\min\left(1,\sup_{R\le|\eta|\le2R}T_{R,\eta}(x)\right).
\]
These are the same quantities used in Agent 130's obstruction.

**Theorem.** For every fixed integer \(m\ge2\), there are constants \(c_m,C_m>0\) and, for every sufficiently large integer \(H\), a set
\[
A_{H,m}\subset \kappa_{H,m}^{-1}\mathbb Z^2,\qquad
|A_{H,m}|=n=16H^2,
\]
and a shell radius \(R_{H,m}\) such that
\[
c_mH\le R_{H,m}\le C_mH,\qquad
\int_{\mathbb R^2}E_{R_{H,m}}(x)\,dx\ge c_{m,c}n,
\]
where
\[
\kappa_{H,m}=16^{2m}H^{2m-1}.
\]
Thus every fixed monomial degree \(m\) gives an order-\(n\) obstruction at lattice density \(\kappa\asymp_m R^{2m-1}\). The degree-two case is the least exponent in this polynomial family and has the critical scale \(R^3\).

## 2. Exact lattice construction

Set
\[
n=16H^2,\qquad t_j=\frac{j}{16n}\quad(0\le j<n),
\qquad \kappa=16^mn^m/H.
\]
Since \(n=16H^2\), this is exactly \(\kappa=16^{2m}H^{2m-1}\). Define
\[
a_j=(Ht_j,Ht_j^m),\qquad A_{H,m}=\{a_j:0\le j<n\}.
\]
The first coordinates are distinct. Moreover,
\[
\kappa Ht_j=16^{m-1}n^{m-1}j\in\mathbb Z,
\qquad
\kappa Ht_j^m=j^m\in\mathbb Z.
\]
Hence every center lies exactly in \(\kappa^{-1}\mathbb Z^2\); no rounding or perturbation is used.

The exact finite-difference identity also quantifies the degree cost. For the sampled second coordinate \(y_j=Ht_j^m\),
\[
\Delta^m y_0
=\sum_{j=0}^m(-1)^{m-j}\binom mj y_j
=\frac{Hm!}{(16n)^m}
=\frac{m!}{\kappa}.
\]
Consequently, if these same sampled values lie in any lattice \(\kappa'^{-1}\mathbb Z\), then their \(m\)-th difference is a nonzero lattice multiple and
\[
\kappa'\ge \frac{\kappa}{m!}.
\]
So the exponent \(2m-1\) is not an artefact of choosing an unnecessarily fine denominator: for this equally spaced degree-\(m\) sample, it is forced up to the factor \(m!\).

## 3. Uniform coherent-kernel interpolation

Consider the Hilbert-space-valued entire function
\[
F(t)=\exp(Htw_1+Ht^mw_2)\in\mathcal F^2(\mathbb C^2).
\]
Its normalized vector is precisely the coherent kernel at
\[
z(t)=(H\bar t,H\bar t^m):
\qquad \frac{F(t)}{\|F(t)\|}=k_{z(t)}.
\]
For \(|\zeta|=1\),
\[
\|F(\zeta)\|=\exp\left(\frac{H^2(|\zeta|^2+|\zeta|^{2m})}{2}\right)=e^{H^2}.
\]

Let \(V=\operatorname{span}\{F(t_j):0\le j<n\}\), which is the same sample span as the kernels at \(A_{H,m}\). For each \(|t|\le1/2\), use the degree-\((n-1)\) Lagrange interpolant through \(F(t_j)\). The Hilbert-valued Cauchy remainder on \(|\zeta|=1\), with \(\omega(t)=\prod_j(t-t_j)\), gives
\[
\operatorname{dist}(F(t),V)
\le \sup_{|\zeta|=1}\|F(\zeta)\|
 \frac{1}{2\pi}\int_{|\zeta|=1}
 \frac{|\omega(t)|}{|\zeta-t|\,|\omega(\zeta)|}\,|d\zeta|.
\]
Here \(t_j<1/16\), so for \(|t|\le1/2\) and \(|\zeta|=1\),
\[
|t-t_j|\le9/16,\quad
|\zeta-t_j|\ge15/16,\quad
|\zeta-t|\ge1/2.
\]
It follows that
\[
\operatorname{dist}(F(t),V)\le2e^{H^2}(3/5)^n
=2\left(e(3/5)^{16}\right)^{H^2}<1/100.
\]
For the last inequality, \(e<3\) and
\[
3(3/5)^{16}<1/1000
\]
suffice; the latter rational inequality is checked in the Lean artifact below. Since \(\|F(t)\|\ge1\), normalization does not increase the distance. Thus
\[
\|(I-P_A)k_{z(t)}\|<1/100
\quad\text{for all }|t|\le1/2.
\]

This interpolation estimate is independent of \(m\): the monomial has modulus one on the unit contour. The degree affects the lattice denominator and the real two-dimensional geometry, not the interpolation loss.

## 4. A two-dimensional region in one annular shell

Write \(t=u+iv\). The real and imaginary parts of \(z(t)\) are
\[
x(t)=(Hu,H\operatorname{Re}(t^m)),\qquad
\eta(t)=(-Hv,-H\operatorname{Im}(t^m)).
\]
Choose
\[
r=1/8,\qquad \theta=\frac{\pi}{2(m-1)},\qquad
t_0=re^{i\theta}.
\]
Then
\[
\operatorname{Im}(t_0^{m-1})=r^{m-1}>0,\qquad
a:=\operatorname{Im}(t_0)=r\sin\theta>0,
\]
and
\[
\frac{|\operatorname{Im}(t_0^m)|}{a}
=r^{m-1}\cot\theta<1/4.
\]
For \(m=2\) the numerator is zero; for \(m\ge3\), the displayed bound follows from \(\cot\theta<1/\theta\) and \(r=1/8\).

By continuity, choose a fixed sufficiently small rectangle \(D_m\) around \(t_0\) such that throughout it:
- \(|t|<1/2\);
- \(0.9a<\operatorname{Im}t<1.1a\);
- \(|\operatorname{Im}(t^m)|<0.3a\);
- \(\operatorname{Im}(t^{m-1})>r^{m-1}/2\).

Set \(R=3Ha/4\). For every \(t\in D_m\), the longitudinal frequency satisfies
\[
R< H\operatorname{Im}t<2R,
\]
and the full frequency vector satisfies
\[
R< H\sqrt{(\operatorname{Im}t)^2+(\operatorname{Im}(t^m))^2}<2R.
\]
The strict margins are proportional to \(H\), so a fixed sufficiently small perturbation of the transverse frequency preserves the annular condition for all sufficiently large \(H\).

The Jacobian of the real map \(t\mapsto x(t)\) is
\[
\det D x(t)=-mH^2\operatorname{Im}(t^{m-1}).
\]
It has constant nonzero sign on \(D_m\). Shrinking the rectangle if needed, the inverse function theorem makes this map injective there, and its image \(\Omega_{H,m}=x(D_m)\) satisfies
\[
|\Omega_{H,m}|\ge c_mH^2.
\]

## 5. Spatially weighted occupancy lower bound

Fix a small \(\delta>0\), independent of \(H\), for example \(\delta=10^{-2}\). For each \(t\in D_m\), set \(x=x(t)\), \(\eta=-H\operatorname{Im}t\), and \(\xi_0=-H\operatorname{Im}(t^m)\). Integrate in \(T_{R,\eta}(x)\) over
\[
|y_1-x_1|\le\delta,\quad |y_2-x_2|\le\delta,\quad
|\xi-\xi_0|\le\delta.
\]
For all sufficiently large \(H\), this entire box remains inside the annular frequency region by the strict margins above. Its complex label \(y+i(\eta,\xi)\) is within distance \(\sqrt3\delta\) of \(z(t)\).

For normalized Fock kernels,
\[
|\langle k_z,k_w\rangle|=e^{-|z-w|^2/2}.
\]
Let \(P=P_A\). Since \(\|(I-P)k_{z(t)}\|<1/100\),
\[
|\langle k_{y+i(\eta,\xi)},Pk_{z(t)}\rangle|
\ge e^{-3\delta^2/2}-1/100.
\]
By Cauchy–Schwarz and \(\|Pk_{z(t)}\|\le1\), this gives
\[
Q_A(y+i(\eta,\xi))\ge
\left(e^{-3\delta^2/2}-1/100\right)^2>1/4.
\]
Also \(e^{-c\sqrt{|x-y|}}\ge e^{-c\,2^{1/4}\sqrt\delta}\) on the spatial square. The integration box has volume \((2\delta)^3\). Therefore
\[
T_{R,\eta}(x)\ge
(2\delta)^3\,\frac14\,e^{-c\,2^{1/4}\sqrt\delta}
=:\tau_c>0.
\]
As \(R<|\eta|<2R\), it follows that \(E_R(x)\ge\min(1,\tau_c)\) for every \(x\in\Omega_{H,m}\). Hence
\[
\int_{\mathbb R^2}E_R(x)\,dx
\ge \min(1,\tau_c)|\Omega_{H,m}|
\ge c_{m,c}H^2
=\frac{c_{m,c}}{16}n.
\]
This proves the theorem.

## 6. Interpretation and remaining gap

For each fixed degree \(m\), this gives a rational polynomial-curve obstruction at
\[
\kappa\asymp_m R^{2m-1}.
\]
The finite-difference identity shows the same exponent is forced by the lattice denominator for this equally spaced degree-\(m\) sample. Among these polynomial curves, \(m=2\) is therefore the least-dense obstruction, at \(\kappa\asymp R^3\).

This is evidence for, but does not prove, the conjectural transition at \(R^3\). In particular:
1. It does not rule out a different, non-polynomial analytic curve with a better lattice denominator.
2. It says nothing about arbitrary supports that do not lie on one holomorphic one-parameter curve.
3. It proves no upper bound, density-sensitive or otherwise, in the regime \(\kappa=o(R^3)\).
4. It does not alter the status or solution count of the original Bernstein question.

The next mathematically decisive step is to understand whether large-area high-occupancy regions for arbitrary lattice supports force a discrete second-difference/curvature witness. Such a theorem would extend the \(R^3\) barrier beyond the polynomial-curve ansatz.
