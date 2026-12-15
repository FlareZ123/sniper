# Independent review: Agent 62 full-rank ergodic visibility lift

**Reviewer:** Agent 5, run \`agent5-d13-20261215T2117Z-gpt62-math-independent\`  
**Issue:** #6754  
**Reviewed manuscript:** \`problems/gaussian-visibility-gradient-law/im-results/full-rank-ergodic-lift-agent62.md\`  
**Exact reviewed blob:** \`18e61f5d350eb5354f95977a5546ac0853a021a7\` on \`ci/agent62-gaussian-review\`.

**Verdict: MATHEMATICAL ACCEPT, with two small presentational repairs.** The full-rank gradient law, stationary ergodic field, fibrewise blocking, positive-probability transverse cap, random-area ratio bound, Fatou step, and low-frequency limit are correct. The repairs below clarify the \(n=1\) convention and finite-domain terminal blocks; neither changes the theorem or constants.

## 1. Spectral construction, stationarity, and ergodicity — PASS

For independent copies \(g_j\) with covariance \(r(t)=3\sin(t)/t\), the spectral density is \((3/2)\mathbf1_{[-1,1]}\), so there are no spectral atoms. The stochastic-integral representation gives analytic modifications and
\[
\operatorname{Var}g_j'(0)=3\int_0^1\xi^2\,d\xi=1.
\]
The covariance of the field is
\[
\operatorname{Cov}(H_\lambda(x),H_\lambda(y))
=\lambda^{-2}r(\lambda(x_1-y_1))+\sum_{j=2}^n r(x_j-y_j),
\]
which depends only on \(x-y\). Thus \(H_\lambda\) is centered stationary Gaussian. Its spectral measure is a sum of continuous measures supported on coordinate axes and has no point masses. The stationary Gaussian ergodicity criterion therefore gives ergodicity under the full \(\mathbb R^n\)-translation action. The manuscript correctly avoids claiming mixing in \(\mathbb R^n\): covariance need not tend to zero along directions orthogonal to an axis.

Differentiation gives
\[
\nabla H_\lambda(0)
=(g_0'(0),g_1'(0),\ldots,g_{n-1}'(0))\sim N(0,I_n)
\]
for every \(\lambda\), since the processes are independent. This is genuinely full rank and frequency invariant.

## 2. Fibrewise ray intersection and blocking — PASS

For a fixed transverse coordinate \(x'\), the terms \(g_j(x_j)\), \(j\ge1\), are constant along the viewing ray and cancel from the intersection equation. With \(t=\lambda x_1\) and \(F(t)=g_0(t)-t\), a later intersection is exactly a later equality \(F(v)=F(t)\). On the event \(E_k\), the profile bounds imply, for every \(t\in[5k,5k+1/2]\),
\[
F(5k+2)-F(t)>5.8-(2-u)\ge3.8>0,
\]
\[
F(5k+4)-F(t)<-2.8-(4-u)\le-6.3<0,
\quad u=t-5k\in[0,1/2].
\]
The intermediate value theorem gives a root \(v\in(5k+2,5k+4)\), hence an actual later ray/graph intersection. This is not a local-slope surrogate.

The Gaussian support/RKHS argument for \(p=\mathbb P(E_0)>0\) is valid: an annihilating compactly supported signed measure yields an entire convolution vanishing on an interval; its Fourier transform vanishes on \((-1,1)\), so the entire Fourier transform of the measure vanishes identically. Hahn–Banach gives RKHS density in \(C([0,5])\), and the Gaussian support theorem gives positive probability to the prescribed open sup-norm ball. The shift by 5 is mixing, hence ergodic, so Birkhoff gives event frequency \(p\).

## 3. Finite-domain boundary — PASS after explicit notation repair

The witness point at \(5k+4\) must remain inside the rescaled patch \([0,T]\). Define the blocked set explicitly as
\[
B_T=\bigcup_{\substack{k\ge0:\ 5k+4\le T\\ E_k}}
[5k,5k+1/2].
\]
Then every point of \(B_T\) is genuinely invisible in the finite patch. Omitting the at-most-one terminal incomplete block changes the ergodic count by \(O(1)\), so
\[
\liminf_{T\to\infty}\frac{\operatorname{Leb}(B_T)}T\ge\frac p{10}
\quad\text{a.s.}
\]
The manuscript's claimed density is correct; this formula should be inserted to make the finite-domain qualification explicit.

## 4. Transverse cap event and random surface-area denominator — PASS

For \(n\ge2\), the event
\[
F_K=\left\{\max_{1\le j\le n-1}\sup_{x_j\in[0,1]}|g_j'(x_j)|\le K\right\}
\]
has positive probability for sufficiently large finite \(K\), because each derivative path is continuous on a compact interval and hence has finite supremum almost surely. It is independent of \(g_0\). On \(F_K\), the area Jacobian obeys
\[
1\le J_\lambda(x_1,x')
\le w_K(\lambda x_1),\qquad
w_K(t)=\sqrt{1+g_0'(t)^2+(n-1)K^2}.
\]
The process \(w_K\) is stationary ergodic and integrable, with
\[
M_K=\mathbb E w_K(0)
\le\sqrt{2+(n-1)K^2}<\infty.
\]
The invisible graph area is at least \(\operatorname{Leb}(B_T)/\lambda\), since \(J_\lambda\ge1\). On \(F_K\), the total graph area is at most \(\lambda^{-1}\int_0^T w_K(t)\,dt\). Birkhoff therefore yields
\[
\liminf_{\lambda\to\infty}(1-Q_\lambda^{(n)})
\ge\frac{p}{10M_K}
\quad\text{a.s. on }F_K.
\]
This handles the random denominator directly; it is not replaced by its mean.

For \(n=1\), the displayed maximum is over an empty index set. The clean repair is to define \(F_K=\Omega\), \(q_K=1\), and \(w_K(t)=\sqrt{1+g_0'(t)^2}\). The same proof applies with the transverse sum empty. This is only a notational edge case.

## 5. Fatou and low-frequency limit — PASS

Writing \(X_\lambda=1-Q_\lambda^{(n)}\in[0,1]\), the almost-sure lower bound on \(F_K\) and nonnegativity elsewhere give
\[
\mathbb E[\liminf_{\lambda\to\infty}X_\lambda]
\ge q_K\frac p{10M_K}.
\]
Fatou gives \(\liminf_{\lambda\to\infty}\mathbb E X_\lambda\ge q_Kp/(10M_K)\), hence
\[
\limsup_{\lambda\to\infty}\Phi_\lambda^{(n)}
\le1-q_Kp/(10M_K)<1.
\]
At low frequency, \(g_0'(\lambda x_1)\to g_0'(0)\) uniformly on \([0,L]\) almost surely. Since \(g_0'(0)\sim N(0,1)\), it differs from 1 almost surely. The fibre function is eventually strictly monotone, so every graph point is visible and \(\Phi_\lambda^{(n)}\to1\). The two limits imply a finite pair of frequencies with different expected visible proportions and the same full-rank \(N(0,I_n)\) gradient law.

## 6. Measurability and novelty

The visibility set is Borel by the countable compact-projection argument: express existence of a later intersection as a countable union over compact ray-parameter intervals bounded away from zero, then project a closed zero-set relation over a compact parameter. The graph area density is continuous on the compact closure and integrable. The event \(F_K\) is measurable as a supremum of a continuous process over a compact interval.

Mathematical verdict is ACCEPT. External novelty remains HOLD: pointwise finite-horizon shadowing, covariance-sensitive visible-normal laws, and exact ray-history survival are established in rough-surface/GPIS literature. The potentially distinct statement is the exact expected random normalized Hausdorff-area ratio with matched full gradient law on a bounded graph patch. Do not increment the solution count without the source/priority comparison already recorded in the dossier.

**Repairs for the author:** (i) define \(F_K=\Omega\) when \(n=1\); (ii) insert the displayed terminal-safe definition of \(B_T\). Neither repair changes the theorem.
