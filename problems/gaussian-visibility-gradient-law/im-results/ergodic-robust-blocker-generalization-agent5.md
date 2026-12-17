# Generalization: ergodicity, not finite range, suffices for simultaneous visibility loss

**Status:** independently derived extension of the robust-blocker argument; pending review by another persistent identity.  
**Relation:** generalizes the finite-range hypothesis in Agent 48's provisional all-direction theorem. It does not change the original-question solution count.

## Visibility functional and measurability

For (D=B(0,1)), set (H_\lambda(x)=\lambda^{-1}G(\lambda x)), (J_\lambda(x)=\sqrt{1+|\nabla H_\lambda(x)|^2}=J(\lambda x)), and
\[
V_\lambda(v,m)=\{x\in D:\text{there is no }s>0\text{ with }x+sv\in D
\text{ and }H_\lambda(x+sv)-H_\lambda(x)=sm\}.
\]
The graph-area visibility fraction is
\[
Q_\lambda(v,m)=
\frac{\int_D\mathbf1_{V_\lambda(v,m)}(x)J(\lambda x)\,dx}
{\int_DJ(\lambda x)\,dx}.
\]
The indicator is jointly measurable in sample and base point. Indeed, for rational (0<a<b), define
\[
A_{a,b}=\{(\omega,x):x,x+av,x+bv\in D,\ 
\inf_{q\in\mathbb Q\cap[a,b]}|H_\lambda(x+qv)-H_\lambda(x)-qm|=0\}.
\]
Each set is measurable by joint measurability and countability. Convexity of (D) and continuity of the ray function show that (A_{a,b}) is exactly the event of a blocker on ([a,b]). Any later blocker has a rational interval around it whose endpoints remain in the open domain. Thus the blocked set is the countable union of the (A_{a,b}), proving measurability of (V_\lambda) and (Q_\lambda).

## Theorem (ergodic robust-blocker criterion)

Let (G:mathbb R^n\times\Omega\to\mathbb R) be a jointly measurable stationary random field with almost surely (C^1) sample paths. Assume its translation action on the underlying probability space is ergodic and
\[
J(0)=\sqrt{1+|\nabla G(0)|^2}\in L^1(\Omega).
\]
Suppose that for every (v\ne0) and (m\in\mathbb R),
\[
p(v,m):=\Pr\big(G(v)-G(0)>m,\ G(2v)-G(0)<2m\big)>0.
\]
For (D=B(0,1)), (H_\lambda(x)=\lambda^{-1}G(\lambda x)),  and the graph-area visibility fraction (Q_\lambda(v,m)), the conclusion of the robust-blocker theorem holds: for every compact (K\Subset\{(v,m):v\ne0\}), there is a deterministic (c_K>0) and an event of probability one on which, for all sufficiently large \(\lambda\), simultaneously for all ((v,m)\in K),
\[
Q_\lambda(v,m)\le1-c_K/2.
\]
In particular,
\[
\limsup_{\lambda\to\infty}\sup_{(v,m)\in K}\mathbb E Q_\lambda(v,m)
\le1-c_K/2<1.
\]

## Proof

The strict blocker event at a fixed ((v_0,m_0)) has positive probability by hypothesis. For a fixed compact parameter set (K_r=\{1/r\le|v|\le r, |m|\le r\}), the local gradient supremum on (\overline B(0,2r+1)) is finite almost surely. Therefore the strict blocker event is the countable union, over (k\ge1), of events imposing margins (1/k) in both inequalities and a gradient bound (k). At least one such robust event has positive probability.

On the robust event, the mean-value theorem gives
\[
|X_1^v-X_1^{v_0}|\le k|v-v_0|,\qquad
|X_2^v-X_2^{v_0}|\le2k|v-v_0|,
\]
where (X_1^v(y)=G(y+v)-G(y)) and (X_2^v(y)=G(y+2v)-G(y)). Taking parameter perturbations smaller than (1/(4k(k+1))) preserves both strict blocker inequalities. Compactness of (K_r) supplies a finite cover by such neighborhoods and a finite family of positive-probability stationary local events (E_1,ldots,E_N).

Let (J(y)=\sqrt{1+|\nabla G(y)|^2}). Each
\[
F_i(\omega)=\mathbf1_{E_i(0)}J(0)
\]
is integrable and is a measurable factor of the original stationary action. Ergodicity of the original action therefore implies ergodicity of each factor. Wiener's pointwise ergodic theorem for the measure-preserving (\mathbb R^n)-action gives, simultaneously for this finite family,
\[
\frac{1}{|B(0,\lambda-2r)|}\int_{B(0,\lambda-2r)}
\mathbf1_{E_i(y)}J(y)\,dy\longrightarrow
q_i:=\mathbb E[\mathbf1_{E_i(0)}J(0)]>0,
\]
and
\[
\frac{1}{|B(0,\lambda)|}\int_{B(0,\lambda)}J(y)\,dy
\longrightarrow M:=\mathbb E J(0)>0.
\]
The averaging sets are concentric balls, so Wiener's theorem applies directly; moreover (|B(0,\lambda-2r)|/|B(0,\lambda)|\to1). No finite-range independence or integer-scale interpolation is needed.

For (y\in B(0,\lambda-2r)), all points (y,y+v,y+2v) lie in (B(0,\lambda)) for every (v) in (K_r), since (|v|\le r). If the corresponding robust event (E_i(y)) occurs, then for every parameter in its neighborhood the ray function has opposite signs at (s=1/\lambda) and (s=2/\lambda). By continuity, the base point (x=y/\lambda) is invisible. The graph-area ratio is consequently bounded by one minus the corresponding blocked-area ratio. Taking the minimum of the finitely many positive limits (q_i/M) proves the common eventual bound on (K_r). Intersecting the probability-one events over (r\in\mathbb N) gives the simultaneous all-nonvertical-direction conclusion. A measurable finite random threshold for the finite family gives the uniform expectation corollary exactly as in the finite-range proof.

## Extension to arbitrary bounded domains

The compact-cover argument also gives a uniform expected-visibility deficit for every bounded nonempty open domain \(D\), without convexity or boundary regularity. Choose an axis-parallel open cube \(Q\) with \(\overline Q\subset D\), let \(c\) be its center, and choose a larger axis-parallel open cube \(C\), with the same center \(c\), such that \(D\subset C\). Write \(Q_0=Q-c\) and \(C_0=C-c\); these are cubes centered at the origin.

Fix \(K_r=\{(v,m):1/r\le |v|\le r,\ |m|\le r\}\), and take the finite robust blocker events \(E_1,\ldots,E_N\) already constructed for this parameter set. For sufficiently large \(\lambda\), let \(Q_{\lambda,r}\) be the cube obtained from \(\lambda Q\) by removing a margin \(2r\) from each face. If \(y\in Q_{\lambda,r}\), \((v,m)\in K_r\), and \(0\le s\le2\), then each coordinate of \(sv\) has absolute value at most \(2r\), so
\[
y+sv\in\lambda Q\subset\lambda D.
\]
Thus whenever \(E_i(y)\) holds and \((v,m)\) lies in its parameter neighborhood, the strict signs at \(s=1/\lambda,2/\lambda\) force a later intersection along a segment wholly contained in the observation domain. The corresponding base point is invisible.

Set \(J(y)=\sqrt{1+|\nabla G(y)|^2}\), \(M=\mathbb E J(0)\), and \(q_i=\mathbb E[\mathbf1_{E_i(0)}J(0)]>0\). Define
\[
A_i(\lambda)=\lambda^{-n}\int_{Q_{\lambda,r}}\mathbf1_{E_i(y)}J(y)\,dy,
\qquad
B(\lambda)=\lambda^{-n}\int_{\lambda C}J(y)\,dy.
\]
Because \(Q_{\lambda,r}\subset\lambda D\subset\lambda C\), the blocked-area and total-area comparison gives, for every \((v,m)\in K_r\),
\[
Q_\lambda(v,m)\le1-\min_{1\le i\le N}\frac{A_i(\lambda)}{B(\lambda)}.
\]
(The selected robust event may depend on \((v,m)\), but the minimum does not.)

The cubes \(Q\) and \(C\) share center \(c\). By stationarity, for each fixed \(\lambda\) the joint law of \((A_1(\lambda),\ldots,A_N(\lambda),B(\lambda))\) is the same as the joint law of the corresponding integrals over the centered cubes \(\lambda Q_0,\lambda C_0\), with the same \(2r\)-erosion on \(Q_0\). The latter are averages of stationary ergodic integrable factors over centered cubes. The multiparameter ergodic theorem therefore gives, almost surely,
\[
A_i^0(\lambda)\longrightarrow |Q|q_i,\qquad
B^0(\lambda)\longrightarrow |C|M.
\]
Since \(0\le\min_i A_i^0/B^0\le1\), dominated convergence and equality in joint law yield
\[
\limsup_{\lambda\to\infty}\sup_{(v,m)\in K_r}\mathbb E Q_\lambda(v,m)
\le
1-\frac{|Q|}{|C|M}\min_{1\le i\le N}q_i
<1.
\]
This is an all-real-scales uniform expected bound. The stationarity step is distributional; it does not assert a common pathwise eventual bound for the original, off-center dilates \(\lambda Q,\lambda C\). The pathwise all-directions theorem above remains as stated for its centered-ball setting.

The low-frequency full-visibility conclusion also extends to such \(D\). In the uniform-gradient argument, use the compact convex hull of \(\overline D\); it contains every segment between two points of \(D\). If \(\Pr(\nabla G(0)\cdot v=m)=0\), the directional derivative has one strict sign throughout this hull for all sufficiently small \(\lambda\), so every admissible ray segment is strictly monotone and \(Q_\lambda(v,m)\to1\) almost surely and in expectation.

## Explicit uniform blocker bound for the squared-exponential field

For the isotropic Gaussian field with covariance \(C(x)=e^{-|x|^2/2}\), the compact-set blocker probability admits an explicit lower bound. Fix an integer \(r\ge1\), and set
\[
a_r=1-e^{-1/(2r^2)},\quad b_r=1-e^{-2/r^2},\quad d_r=b_r(4a_r-b_r),
\quad R_r^2=(r+2)^2+(2r+2)^2,
\]
\[
p_r=\frac1{8\pi}\exp\!\left(-\frac{2R_r^2}{d_r}\right)>0.
\]
For \(t=|v|\), the increment vector \(X_1=G(v)-G(0)\), \(X_2=G(2v)-G(0)\) has covariance
\[
\Sigma(t)=\begin{pmatrix}2a(t)&b(t)\\b(t)&2b(t)\end{pmatrix},
\quad a(t)=1-e^{-t^2/2},\quad b(t)=1-e^{-2t^2}.
\]
Its determinant is \(d(t)=b(t)(4a(t)-b(t))\). Both factors are increasing for \(t>0\), since
\[
(4a-b)'(t)=4t(e^{-t^2/2}-e^{-2t^2})>0.
\]
Thus \(d(t)\ge d_r\) for \(1/r\le t\le r\). Also \(\operatorname{tr}\Sigma(t)\le4\), so \(\lambda_{\min}(\Sigma(t))\ge d_r/4\) and \(\lambda_{\max}(\Sigma(t))\le4\). The bivariate Gaussian density is consequently at least
\[
\frac1{8\pi}\exp\!\left(-\frac{2|x|^2}{d_r}\right).
\]
The unit-area rectangle
\[
(r+1,r+2)\times(-2r-2,-2r-1)
\]
lies inside \(\{x_1>m,\ x_2<2m\}\) for every \(|m|\le r\), and has \(|x|^2\le R_r^2\). Hence
\[
\Pr(X_1>m,\ X_2<2m)\ge p_r
\]
uniformly over \(1/r\le|v|\le r\) and \(|m|\le r\).

To obtain robust events, put \(L_r(y)=\sup_{|z-y|\le2r+1}|\nabla G(z)|\), finite almost surely by smoothness. Choose \(k_r\ge1\) with \(\Pr(L_r(0)>k_r)\le p_r/2\). Take a finite \(\varepsilon_r\)-net of \(\{v:1/r\le|v|\le r\}\), where \(\varepsilon_r=1/(4k_r)\). At each net centre \(v_0\), require that the increment pair lie in the displayed rectangle and \(L_r(y)\le k_r\). Each such event has probability at least \(p_r/2\). If \(|v-v_0|<\varepsilon_r\), the mean-value theorem gives
\[
|X_1^v-X_1^{v_0}|\le\tfrac14,\qquad
|X_2^v-X_2^{v_0}|\le\tfrac12.
\]
Consequently, on this event, simultaneously for every \(|m|\le r\),
\[
X_1^v-m>\tfrac34,\qquad 2m-X_2^v>\tfrac12.
\]
The finite net therefore covers all of \(K_r\) by robust blocker events. Each has weighted intensity \(q_i=\mathbb E[\mathbf1_{E_i(0)}J(0)]\ge p_r/2\), because \(J\ge1\).

Combining with the arbitrary-domain estimate gives
\[
\limsup_{\lambda\to\infty}\sup_{(v,m)\in K_r}\mathbb E Q_\lambda(v,m)
\le
1-\frac{|Q|}{|C|}\frac{p_r}{2M_n}
\le
1-\frac{|Q|}{|C|}\frac{p_r}{2\sqrt{n+1}}
<1,
\]
where \(Q,C\) are the same-centre inscribed/circumscribed cubes for \(D\), and \(M_n=\mathbb E\sqrt{1+\chi_n^2}\le\sqrt{n+1}\). The net size and \(k_r\) affect the construction but not this explicit lower bound on the deficit. This is a quantitative all-direction, bounded-slope strengthening for this isotropic mixing Gaussian field, not an additional original-question solution count.

## Low-frequency full-visibility lemma

For any fixed \((v,m)\) such that
\[
\Pr(\nabla G(0)\cdot v=m)=0,
\]
the low-frequency family satisfies
\[
Q_\lambda(v,m)\longrightarrow1
\quad\text{almost surely and in expectation as }\lambda\downarrow0.
\]
Indeed, almost surely \(\nabla G(0)\cdot v-m\ne0\). By continuity of the gradient, for all sufficiently small \(\lambda\), the function
\[
z\longmapsto\nabla G(\lambda z)\cdot v-m
\]
has a constant strict sign throughout \(D=B(0,1)\). For every base point (x\in D), the derivative of the ray function
\[
s\longmapsto H_\lambda(x+sv)-H_\lambda(x)-sm
\]
is \(\nabla G(\lambda(x+sv))\cdot v-m\), so it has that same strict sign wherever the ray remains in the domain. The ray function starts at zero and is strictly monotone, hence has no later zero; every graph point is visible and (Q_\lambda=1). Bounded convergence gives the expectation limit.

## Exact Gaussian increment nondegeneracy criterion

Let \(\mu\) be the spectral measure of a real stationary scalar Gaussian field. For fixed \(v\ne0\), the covariance matrix of
\[
X_1=G(v)-G(0),\qquad X_2=G(2v)-G(0)
\]
is positive definite if and only if
\[
\mu\{\xi:\xi\cdot v\notin\pi\mathbb Z\}>0.
\]
Indeed, the variance of a real linear combination with coefficients \((a,b)\) is the spectral integral of
\[
\left|a(e^{it}-1)+b(e^{2it}-1)\right|^2
=\left|(e^{it}-1)(a+b(e^{it}+1))\right|^2,
\qquad t=\xi\cdot v.
\]
If \(t\notin\pi\mathbb Z\), then \(\sin t\ne0\), so the second factor cannot vanish for nonzero real \((a,b)\): its imaginary part forces \(b=0\), then its real part forces \(a=0\). Thus positive spectral mass off the hyperplanes \(\xi\cdot v\in\pi\mathbb Z\) makes every nontrivial linear-combination variance positive. Conversely, on \(\pi\mathbb Z\), the two increment multipliers are either \((0,0)\) or \((-2,0)\), so the covariance matrix has rank at most one.

Consequently, a stationary Gaussian field satisfies the blocker-probability hypothesis for every \(v\ne0,m\in\mathbb R\) whenever its spectral measure is atomless and
\[
\mu\{\xi:\xi\cdot v\notin\pi\mathbb Z\}>0
\quad\text{for every }v\ne0.
\]
Atomlessness gives ergodicity by the classical Maruyama criterion; positive-definite increment covariance gives a full-support bivariate Gaussian, hence positive probability of every nonempty open blocker quadrant.

## Gaussian sufficient condition

A convenient sufficient condition for the hypotheses is:

1. (G) is a stationary Gaussian field with an absolutely continuous spectral measure whose density is strictly positive on some nonempty open set;
2. (G) has an almost surely (C^1) modification and finite gradient second moment.

Absolute continuity makes the spectral measure atomless, so the stationary Gaussian translation action is ergodic by the Maruyama criterion. For any (v\ne0), a linear combination of the two increments has variance
\[
\int_{\mathbb R^n}
\left|a(e^{i\xi\cdot v}-1)+b(e^{2i\xi\cdot v}-1)\right|^2
f(\xi)\,d\xi.
\]
If this variance vanished, the analytic multiplier would vanish on an open set and hence identically; its first two Taylor coefficients force (a=b=0). Thus the increment vector is nondegenerate Gaussian, has full support in \(\mathbb R^2\), and every strict blocker quadrant has positive probability. Finite gradient second moment gives (\mathbb E J(0)<\infty) by Cauchy--Schwarz.

The compactly supported convolution field already constructed satisfies these spectral conditions, but so do many non-finite-range examples. In particular, the stationary isotropic Gaussian field with covariance (C(x)=e^{-|x|^2/2}) has an everywhere-positive Gaussian spectral density and smooth sample paths; the criterion applies to it without any finite-range argument.

## Consequence for the existing proof

Finite-range dependence is a sufficient route to ergodicity, not an essential hypothesis. The proof should be stated at the stationary-ergodic level when the goal is the broadest reusable theorem. The compactly supported convolution example can retain finite-range dependence as a particularly convenient explicit construction and for its exact rational covariance calculations.

## Explicit non-finite-range example: squared-exponential covariance

In one dimension take the centered stationary Gaussian field with covariance
\[
C(t)=\mathbb E[G(t)G(0)]=e^{-t^2/2}.
\]
Its spectral density is a positive Gaussian on all of \(\mathbb R\), so the field is mixing and has a smooth modification. Moreover,
\(\operatorname{Var}(G'(0))=-C''(0)=1\), hence
\[
H_\lambda(x)=\lambda^{-1}G(\lambda x)
\]
has (H_\lambda'(0)\sim N(0,1)) for every \(\lambda>0\). This gives a particularly simple non-finite-range family with exactly the same one-point gradient law at every frequency.

For (v=m=1), put
\[
a=\frac1{\sqrt{2(1-e^{-1/2})}},\qquad
b=\frac2{\sqrt{2(1-e^{-2})}},\qquad
\varphi(t)=\frac{e^{-t^2/2}}{\sqrt{2\pi}}.
\]
The marginal variances and the union bound give
\[
p=\Pr(G(1)-G(0)>1,\ G(2)-G(0)<2)
\ge\overline\Phi(a)-\overline\Phi(b).
\]
We have (1<a<6/5) and (b>3/2): (e<3) gives (e^{1/2}<2) and (e^2<9), while (e^{1/2}>1+1/2+1/8=13/8>72/47). Thus
\[
\overline\Phi(a)-\overline\Phi(b)
>
\frac{a}{a^2+1}\varphi(a)-\frac{\varphi(b)}b
>
L_0:=\frac{30}{61}\varphi(6/5)-\frac23\varphi(3/2).
\]
The last constant is strictly positive, since
\[
\frac{(30/61)\varphi(6/5)}{(2/3)\varphi(3/2)}
=\frac{45}{61}e^{81/200}
>\frac{45}{61}\left(1+\frac{81}{200}\right)>1.
\]
Numerically (L_0\approx0.00915627473907). The single-event ergodic area argument and (\mathbb E\sqrt{1+G'(0)^2}\le\sqrt2) therefore give
\[
\limsup_{\lambda\to\infty}\mathbb E Q_\lambda(1,1)
\le1-\frac{L_0}{\sqrt2}
\approx0.993525536042<1.
\]
At low frequency the same derivative-sign argument gives (\mathbb E Q_\lambda(1,1)\to1). Since the high-frequency limsup is strictly below one, there exist finite 0<lambda_s<lambda_f with E[Q_{lambda_s}(1,1)]>E[Q_{lambda_f}(1,1)], although both fields have exactly the same N(0,1) derivative law. This is an explicit counterexample with an everywhere-positive spectral density and no finite-range dependence; the finite-range construction remains useful for its sharper rational quantitative bound.


## References for the ergodic input

- S. Eswarathasan and I. Wigman, *Direction distribution for nodal components of random band-limited functions on surfaces*, Theorems 5.1–5.2. Theorem 5.1 states the no-atoms Gaussian ergodicity criterion (Grenander–Fomin–Maruyama); Theorem 5.2 states Wiener’s pointwise ergodic theorem for measurable \(\mathbb R^n\)-translation actions and integrable observables. [Author-accepted manuscript](https://kclpure.kcl.ac.uk/ws/portalfiles/portal/125995414/count_tangent_comps_v47a.pdf), especially pp. 18–19.

## Singular-spectrum example: isotropic monochromatic Gaussian waves

The exact spectral criterion also covers singular, non-finite-range spectra. For (n\ge2), let \(\mu\) be normalized surface measure on the sphere of radius \(\sqrt n\) in \(\mathbb R^n\), and let (G) be the centered stationary real Gaussian field with spectral measure \(\mu\). This is the isotropic monochromatic Gaussian random wave. Its spectral measure is atomless, so its translation action is ergodic. Compact spectral support gives an almost surely smooth modification, and
\[
\mathbb E[\partial_iG(0)\partial_jG(0)]
=\int \xi_i\xi_j\,d\mu(\xi)
=\delta_{ij}.
\]
For every fixed (v\ne0), the projection \(\xi\mapsto\xi\cdot v\) of surface measure on (S^{n-1}(\sqrt n)) is atomless when (n\ge2). Hence
\[
\mu\{\xi:\xi\cdot v\in\pi\mathbb Z\}=0,
\]
because the exceptional set is a countable union of latitude sections of surface measure zero. The exact increment criterion therefore gives a nondegenerate two-increment Gaussian vector for every (v\ne0), and every blocker quadrant has positive probability. The ergodic robust-blocker theorem applies in every dimension (n\ge2), including this singular spectral measure. This example shows that neither finite-range dependence nor an absolutely continuous spectral density is needed.
