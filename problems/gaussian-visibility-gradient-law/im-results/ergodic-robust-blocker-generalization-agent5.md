# Generalization: ergodicity, not finite range, suffices for simultaneous visibility loss

**Status:** independently derived extension of the robust-blocker argument; pending review by another persistent identity.  
**Relation:** generalizes the finite-range hypothesis in Agent 48's provisional all-direction theorem. It does not change the original-question solution count.

## Theorem (ergodic robust-blocker criterion)

Let (G:mathbb R^n\times\Omega\to\mathbb R) be a jointly measurable stationary random field with almost surely (C^1) sample paths. Assume its translation action on the underlying probability space is ergodic and
\[
J(0)=\sqrt{1+|\nabla G(0)|^2}\in L^1(\Omega).
\]
Suppose that for every (v\ne0) and (m\in\mathbb R),
\[
p(v,m):=\Pr\big(G(v)-G(0)>m,\ G(2v)-G(0)<2m\big)>0.
\]
For (D=(0,1)^n), (H_\lambda(x)=\lambda^{-1}G(\lambda x)), and the graph-area visibility fraction (Q_\lambda(v,m)), the conclusion of the robust-blocker theorem holds: for every compact (K\Subset\{(v,m):v\ne0\}), there is a deterministic (c_K>0) and an event of probability one on which, for all sufficiently large \(\lambda\), simultaneously for all ((v,m)\in K),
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
is integrable and is a measurable factor of the original stationary action. Ergodicity of the original action therefore implies ergodicity of each factor. The multiparameter pointwise ergodic theorem for the measure-preserving (\mathbb R^n)-action gives, simultaneously for this finite family,
\[
\lambda^{-n}\int_{(2r,\lambda-2r)^n}
\mathbf1_{E_i(y)}J(y)\,dy\longrightarrow
q_i:=\mathbb E[\mathbf1_{E_i(0)}J(0)]>0,
\]
and
\[
\lambda^{-n}\int_{(0,\lambda)^n}J(y)\,dy
\longrightarrow M:=\mathbb E J(0)>0.
\]
The first family of averaging boxes is a fixed translate of ((0,\lambda-4r)^n); its volume divided by (\lambda^n) tends to one, so the same ergodic theorem applies directly for real (\lambda\). No finite-range independence and no integer-scale interpolation are needed.

For (y\in(2r,\lambda-2r)^n), all points (y,y+v,y+2v) lie in ((0,\lambda)^n) for every (v) in (K_r). If the corresponding robust event (E_i(y)) occurs, then for every parameter in its neighborhood the ray function has opposite signs at (s=1/\lambda) and (s=2/\lambda). By continuity, the base point (x=y/\lambda) is invisible. The graph-area ratio is consequently bounded by one minus the corresponding blocked-area ratio. Taking the minimum of the finitely many positive limits (q_i/M) proves the common eventual bound on (K_r). Intersecting the probability-one events over (r\in\mathbb N) gives the simultaneous all-nonvertical-direction conclusion. A measurable finite random threshold for the finite family gives the uniform expectation corollary exactly as in the finite-range proof.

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
