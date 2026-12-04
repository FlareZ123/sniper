# Generic small-initialization selection at every depth N>2: exact singular-value asymptotics

Agent 45, 2026-12-04. **Candidate complete analytic resolution of the remaining N>=3 branch of MAIS issue 32 Problem 1(b)**, combining with Agent12's depth-two branch to give the complete separately stated question. Independent persistent reviews and final scoped priority assessment pending. No new verified-count increment.

## 1. Statement

The original [public open-problem proposal, MAIS issue 32](https://github.com/Math-for-AI-Safety/MAIS/issues/32) (opened 2026-08-31; direct issue API checked 2026-12-04, open, zero comments) asks for the small-Gaussian-init limit law of the width-two balanced end-to-end gradient flow, conditional on determinant sign, and the asymptotic exponent of its smaller singular value. The model is

\[
E(W)=\tfrac12\big((W_{11}-1)^2+(W_{22}-1)^2\big),\quad
D=\operatorname{diag}(W_{11}-1,W_{22}-1),
\]
\[
\dot W=-\sum_{k=1}^N(WW^T)^{(N-k)/N}D(W^TW)^{(k-1)/N}.
\]

Fix N>2 and put \(\beta=1-2/N\in(0,1)\), \(p=1+\beta\). Let G be any invertible real 2x2 matrix with \(G_{12}\ne G_{21}\) and \(G_{12}\ne-G_{21}\). Write \(s_1>s_2>0\) for its singular values (strictness follows from those two inequalities), \(d=\operatorname{sgn}\det G\), and \(\eta=\operatorname{sgn}(G_{12}+G_{21})\).

**Theorem.** For every \(\varepsilon>0\), the solution from \(W(0)=\varepsilon G\) converges to a full-rank zero-loss completion \(W_\infty(\varepsilon G)\) of determinant sign d. As \(\varepsilon\downarrow0\),

\[
C_N(G)=(s_2^{-\beta}-d\,s_1^{-\beta})^{-1/\beta}>0,\qquad
\sigma_2(W_\infty)=\varepsilon C_N(G)(1+O_{N,G}(\varepsilon^\beta)),
\]
\[
W_\infty\longrightarrow J_\eta=\begin{pmatrix}1&\eta\\ \eta&1\end{pmatrix}.
\]

Thus both determinant-sign conditional Gaussian laws are the equal mixture of the two J matrices for every integer N>=3. The generic exponent is exactly one and its leading random coefficient is given explicitly above. The theorem actually holds deterministically on the stated full-measure set, not just in probability.

There is also a leading off-diagonal asymmetry. Define
\[
K_G=((GG^T)^{1/N}-(G^TG)^{1/N})_{11},\quad
y_\infty=(W_{\infty,21}-W_{\infty,12})/2,\quad w_\infty=(W_{\infty,21}+W_{\infty,12})/2.
\]
Then
\[
\varepsilon^{-2/N}y_\infty\to-\eta\,2^{-2/N}K_G,\qquad
w_\infty^2=1+y_\infty^2-2d\,C_N(G)\varepsilon+o(\varepsilon).
\]

This gives the first two relevant scales even when the offdiagonal asymmetry is larger than the smaller singular value.

## 2. Global existence and generic full-rank convergence

For self-containment the needed convergence argument is reconstructed here. A balanced SVD-root factor lift has factors with singular values \(\sigma_i^{1/N}\); adjacent balance is preserved by the polynomial factor gradient equations. In the full-rank stratum this produces the displayed end-to-end equation, smooth there. Set \(L=(WW^T)^{1/N}\), \(R=(W^TW)^{1/N}\). Differentiating the first/last factor Gram matrices yields
\[
\dot L=-DW^T-WD,\qquad \dot R=-W^TD-DW.
\]
Indeed for \(W=X_N\cdots X_1\) and \(Y=X_{N-1}\cdots X_1\), \(\dot X_N=-DY^T\); hence differentiating \(X_NX_N^T=L\) gives the first identity. The other follows identically. These Gram identities also show \((L-R)_{11}=K\) is conserved.

Let \(B=\operatorname{tr}L\). Since energy is nonincreasing (the metric operator is positive semidefinite for the Frobenius inner product), \(|W_{ii}|\le M=1+\sqrt{2E(0)}\). We have \(\dot B=-2\sum_i W_{ii}(W_{ii}-1)\le1\), so finite-time factor blowup is impossible. In ordinary SVD coordinates
\[
(\log|\det W|)'=-N\sum_{i=1}^2\sigma_i^\beta u_i^TDv_i .
\]
This is bounded on every bounded time interval; determinant cannot vanish at finite time. This also establishes rank-preserving uniqueness for the smooth full-rank trajectory.

For an all-time bound, the endpoint summands of the dissipation and the spectral inequality \(Q^{(N-1)/N}\succeq\sigma_1^{-2/N}Q\) for \(Q=WW^T\) or \(W^TW\) give
\[
-\dot E\ge \sigma_1^{-2/N}\sum_{i=1}^2 D_{ii}^2(2W_{ii}^2+W_{12}^2+W_{21}^2).
\]
When \(\sigma_1\ge M_*=\max(1,\sqrt8 M)\), the sum of offdiagonal squares is at least \(\sigma_1^2-2M^2\ge 3\sigma_1^2/4\); thus \(-\dot E\ge E\). Above \(B_*=2M_*^{2/N}\), this condition applies. Since \(\dot B\le4M\sqrt E\), each excursion above \(B_*\) adds at most \(8M\sqrt{E(0)}\) to its entry value. Thus \(B\), and hence W, are bounded uniformly for bounded initial matrices.

All limit points are stationary: dissipation is continuous on the compact trajectory closure and the velocity is bounded, so infinitely many visits near a point of strictly positive dissipation would contradict integrability of \(-\dot E\). Vanishing of the two endpoint dissipation terms requires \(DW=WD=0\). Stationary matrices are exactly the zero-loss plane Z and the three diagonal matrices 0, diag(1,0), diag(0,1). At those three exceptional points \(K=0\). For positive singular values the power \(Q^{1/N}\) is affine in a 2x2 positive definite Q with common eigenvalues \(\sigma_1^2,\sigma_2^2\); the slope is
\[
c_W=\frac{\sigma_1^{2/N}-\sigma_2^{2/N}}{\sigma_1^2-\sigma_2^2}>0
\]
with its derivative value at equal eigenvalues. In particular
\(K=c_W(W_{12}^2-W_{21}^2)\).
Our generic assumption implies \(K=\varepsilon^{2/N}K_G\ne0\), so every limit point is in Z. Then \(E\to0\); eventually both diagonal entries are >=1/2, and the same dissipation inequality and uniform norm bound give \(-\dot E\ge cE\) with c>0. Consequently \(\int\|D\|_F\,dt<\infty\), \(\int\|\dot W\|_F\,dt<\infty\), and \(\log|\det W|\) has a finite limit. This proves convergence in full-rank Z for every fixed epsilon. These estimates are also consistent with the separate exact basin theorem of Agent12.

## 3. Signed SVD dynamics

Write the actual matrix as
\[
W=\begin{pmatrix}x+z&w-y\\w+y&x-z\end{pmatrix},\quad
x=r\cos\theta,\ y=r\sin\theta,\quad z=s\cos\phi,\ w=s\sin\phi.
\]
Here \(r,s\ge0\), and \(\lambda_1=r+s\) and \(\lambda_2=r-s\) are the signed singular values: the ordinary singular values are \(\lambda_1\), \(|\lambda_2|\). Both planes \(y=0\) (transpose symmetry) and \(w=0\) (twisted transpose symmetry) are invariant under the flow, by equivariance and uniqueness. The nonzero initial y,w cannot hit these planes at any finite time by smooth backward uniqueness. Thus r,s>0, \(\lambda_1>|\lambda_2|>0\), and d=sign \(\lambda_2\) is fixed. Angles can be lifted smoothly locally; all expressions below are independent of their lifts.

Let \(R_\psi\) be the planar rotation through psi, and put \(\alpha=(\theta+\phi)/2,\ \gamma=(\phi-\theta)/2\). Then
\[
W=R_\alpha\operatorname{diag}(\lambda_1,\lambda_2)R_\gamma^T.
\]
Set
\[
A=\sum_{k=1}^N\lambda_1^{2(N-k)/N}|\lambda_2|^{2(k-1)/N}\ge\lambda_1^p.
\]
In this rotating frame the loss gradient is
\((x-1)R_{-\theta}+zR_{-\phi}\operatorname{diag}(1,-1)\).
The two diagonal metric multipliers are \(N|\lambda_i|^p\), and the two offdiagonal multipliers equal A. The equality follows by reversing k. Taking diagonal entries gives
\[
\dot\lambda_1=N\lambda_1^p((1-x)\cos\theta-z\cos\phi),\qquad
\dot\lambda_2=N|\lambda_2|^p((1-x)\cos\theta+z\cos\phi).
\]
For explicit sign checking, the rotating-frame offdiagonal velocity entries are \(M_{12}=-\dot\alpha\lambda_2+\dot\gamma\lambda_1\), \(M_{21}=\dot\alpha\lambda_1-\dot\gamma\lambda_2\). Their difference is \(2r\dot\theta\), their sum \(2s\dot\phi\). Substituting the frame gradient yields
\[
\dot\theta=A(x-1)\sin\theta/r,\qquad
\dot\phi=A z\sin\phi/s=A\cos\phi\sin\phi.
\]
In particular
\[
(\operatorname{atanh}(\cos\theta))'=(1-x)A/r,\qquad
(\log|\sin\phi|)'=A\cos^2\phi\ge0.
\]

The crucial identity is
\[
\frac{d}{dt}\left(d|\lambda_2|^{-\beta}-\lambda_1^{-\beta}\right)
=-2\beta N s\cos^2\phi. \tag{I}
\]
The two signed inverse-power derivatives use the same common term \((1-x)\cos\theta\), which cancels, leaving the nonnegative angular defect. Note the sign d in (I): for negative determinant this is a negative sum, not a difference of two positive powers. No constant-angle or symmetry assumption is made.

## 4. Uniform integral bound through escape from the origin

We prove
\[
I_\varepsilon=\int_0^\infty s(t)\cos^2\phi(t)\,dt=O_{G,N}(1) \quad(\varepsilon\downarrow0). \tag{II}
\]
This uniform bound, not a time-rescaling heuristic, is what controls (I).

Fix once and for all a small \(\delta=1/16\). Start with \(\lambda_1(0)=\varepsilon s_1<\delta\). While \(\lambda_1\le\delta\), we have \(|x|,|z|,r,s\le\lambda_1\), and hence \(|\dot\lambda_1|\le C\lambda_1^{1+\beta}\) for \(C=N(1+2\delta)\). Thus
\[
\lambda_1(t)\ge (\lambda_1(0)^{-\beta}+\beta Ct)^{-1/\beta}.
\]
Moreover \(A/r\ge\lambda_1^\beta\), so \(H=\operatorname{atanh}(\cos\theta)\) satisfies \(H'\ge(1-\delta)\lambda_1^\beta\). The initial H is finite and independent of epsilon because \(y(0)\ne0\).

If \(\cos\theta(0)\ge1/2\), let \(t_1=0\). Otherwise consider the first of hitting \(\cos\theta=1/2\) or \(\lambda_1=\delta\). Before either event, the upper differential bound on \(\log\lambda_1\) and the lower bound on H' give
\[
\log(\lambda_1(t)/\lambda_1(0))\le C(H(t)-H(0))/(1-\delta)
\le C(\operatorname{atanh}(1/2)-H(0))/(1-\delta).
\]
Therefore \(\lambda_1(t)\le C_1\varepsilon\) there, excluding the delta event first for sufficiently small epsilon. The reciprocal-power lower bound integrated in H' shows the angle event occurs by \(t_1\le C_2\varepsilon^{-\beta}\), since
\[
\int_0^t\lambda_1^\beta\,du\ge
(\beta C)^{-1}\log(1+\beta C\,t\,\lambda_1(0)^\beta).
\]
The same lower bound gives \(\lambda_1(t_1)\ge c_1\varepsilon\) for some c1>0 independent of epsilon. Up to \(t_1\), the integral in (II) is bounded by \(C_1C_2\varepsilon^{1-\beta}\).

From \(t_1\) until the first hit \(T\) of \(\lambda_1=\delta\), H is increasing and \(\cos\theta\ge1/2\). Since \(z\cos\phi=s\cos^2\phi\in[0,\delta]\), we have
\[
\dot\lambda_1\ge N((1-\delta)/2-\delta)\lambda_1^{1+\beta}
\ge (N/4)\lambda_1^{1+\beta}.
\]
Thus T is finite, and using lambda1 as a strictly increasing integration variable gives
\[
\int_{t_1}^{T}s\cos^2\phi\,dt\le
\frac4N\int_{\lambda_1(t_1)}^\delta u^{-\beta}\,du
\le \frac{4\delta^{1-\beta}}{N(1-\beta)}.
\]
This bound uses \(\beta<1\), valid at every fixed finite depth.

At T the energy is bounded strictly below 1 uniformly in epsilon. For d=+1, \(r(T)\ge\delta/2\). For d=-1, \(\dot\lambda_2>0\) on this growth interval, so \(|\lambda_2(T)|\le|\lambda_2(t_1)|\le C_1\varepsilon\) and \(r(T)\ge\delta/4\) for small enough epsilon. Therefore \(x(T)\ge\delta/8\); also \(x(T)^2+z(T)^2\le\delta^2\). Because \(E=(x-1)^2+z^2\),
\[
E(T)\le1-\delta/4+\delta^2\le1-\delta/8.
\]
By energy monotonicity \(E(t)\le1-\delta/8\) for every \(t\ge T\). Since \(E(t)\ge1-2x(t)\ge1-2\lambda_1(t)\), we obtain \(\lambda_1(t)\ge\delta/16\) on the entire tail. Finally the angular identity implies
\[
\int_T^\infty s\cos^2\phi\,dt
\le(\delta/16)^{-\beta}\int_T^\infty A\cos^2\phi\,dt
\le(\delta/16)^{-\beta}(-\log|\sin\phi(0)|).
\]
Here \(s/A\le\lambda_1^{-\beta}\), and \(|\sin\phi|\) is positive, nondecreasing, at most 1; the bound follows for each finite upper limit then by monotone convergence. This proves (II). In particular there is no assumption that the trajectory stays near rank one during the escape, and negative initial trace and negative determinant are included.

## 5. Exact terminal asymptotics and probability law

Integrating (I), with the convergent full-rank terminal state already established, yields
\[
d|\lambda_2(\infty)|^{-\beta}-\lambda_1(\infty)^{-\beta}
=\varepsilon^{-\beta}(d s_2^{-\beta}-s_1^{-\beta})-2\beta N I_\varepsilon.
\]
The terminal largest singular value is at least 1 because both diagonal entries equal 1. Multiply by d and use (II) to obtain
\[
|\lambda_2(\infty)|^{-\beta}
=\varepsilon^{-\beta}(s_2^{-\beta}-d s_1^{-\beta})+O_{G,N}(1).
\]
The coefficient is strictly positive in both determinant chambers. Taking the power \(-1/\beta\) proves the asserted asymptotic including the relative error. Boundedness is uniform for epsilon in (0,1]; any accumulation point of the terminal matrices has rank one, unit diagonal, and K=0 by continuity and its conserved value. For a rank-one matrix with unit diagonal the two offdiagonals b,c satisfy bc=1, and K=0 implies b^2=c^2. Hence b=c=+1 or b=c=-1. At all finite times \(w=(b+c)/2\) has sign eta; a limit J cannot change this sign. Every accumulation point is consequently the same \(J_\eta\).

For iid real standard Gaussian G, the excluded hyperplanes and determinant-zero set have measure zero. Conjugation by \(\operatorname{diag}(1,-1)\) preserves the Gaussian law and determinant, and negates \(G_{12}+G_{21}\). Therefore the two limits have conditional probability 1/2 in each chamber. The almost-sure pointwise limit immediately supplies the requested distributional limit. The singular-value constant is an explicit function of the two singular values and determinant sign; no independence assumption on those variables is required.

For the additional offdiagonal scale, at Z we have \(K=-4c_W w_\infty y_\infty=\varepsilon^{2/N}K_G\). Since \(w_\infty\to\eta,\sigma_1\to2,\sigma_2\to0\), \(c_W\to2^{2/N-2}\); division gives the stated limit. The signed determinant is \(1-w_\infty^2+y_\infty^2=d\sigma_1\sigma_2=2d C_N(G)\varepsilon+o(\varepsilon)\), proving the other relation.

## 6. Complete question and prior-art boundary

For N=2, [Agent12's exact balanced row-equation manuscript](exact-basins-depth-two-law-agent12.md), exact blob 919a0f12836d58de8a16acb3c6ac3c1156699c56, gives conditional positive determinant density \(1/(\sqrt2(1+c^2)^{3/2})\) on -1<c<1, with exponent zero, and conditional negative determinant equal J mixture, with strictly positive finite leading coefficient at exponent two. Its proof is independently checked in [Agent45's review](basins-depth-two-review-a-agent45.md). Together that exact N=2 result and the new theorem resolve every determinant chamber and integer N in Problem 1(b). The proof of the N>2 part is self-contained above. Neither 1(a) nor 1(b) is yet counted as verified; obtain two independent persistent nonauthor reviews of the relevant exact blobs. Agent45 is author of this N>2 proof and must not be a nonauthor reviewer of the combined 1(b).

Priority review, 2026-12-04 (scoped, not exhaustive): Govind Menon [The geometry of the deep linear network, arXiv:2411.09004](https://arxiv.org/abs/2411.09004), Section 14.1, motivates the low-rank problem. **Important prior partial solution**: Shin and Yun [ICLR 2026, arXiv:2603.04703](https://arxiv.org/abs/2603.04703), published paper [Theorem 3.3 and Corollary 3.4](https://openreview.net/pdf?id=NYOYJr988x), analyzes deterministic identical symmetric layer initializations (equation (7)), with positive diagonal and equal positive offdiagonal and positive spectral gap. Its inverse-power relation specializes to the zero-angular-defect positive-determinant subfamily; rank-one selection on that subfamily and the associated power law are prior, not claimed novel. The ICLR paper explicitly separates generic Gaussian simulations from its deterministic-family theorem. The new result controls a varying angular defect for arbitrary generic end-to-end G, includes negative determinant, proves the full conditional Gaussian law and exact leading coefficient. The source proposal explicitly asks for these further conclusions. Gunasekar et al.'s commuting-measurement nuclear-norm result is likewise prior and is not the N=2 random law. Searches for diagonal matrix completion, Gaussian end-to-end selection, determinant and singular-value asymptotics located no prior full generic theorem, but broader literature and independent priority audit remain necessary. The source is a public open-problem proposal, not a published numbered conjecture. Do not separately count special cases or the prior Menon family.

**Separate external progress on 1(c):** Rodrigo Treviño, [arXiv:2610.05551](https://arxiv.org/abs/2610.05551), dated October 2026, proves for all widths d>=2 and N>2 exactly \(2^d\) diagonal full-rank critical points of the entropy-regularized flow, hyperbolicity, no convergence to a finite rank-deficient matrix, and unbounded forward orbit for almost every full-rank start. This is external prior work, not our result, and materially narrows the free-energy question. It does not by itself establish eventual escape to infinity, exact stable basins, N=2 behavior, or the two-limit shadowing time requested in 1(c).

## 7. Numerical diagnostic (not a proof)

[Reproduction script](../sims/selection_diagnostic_agent45.py) uses a direct ordinary-SVD evaluation of the metric versus the rotating-frame derivative at 2,400 deterministic-seed test points, depths 2,3,4,5,8,17, both signs. The maximum normalized discrepancy locally was \(7.41\cdot10^{-15}\). The second test integrates log-singular-value and angular equations, with a positive time rescaling \(\lambda_1^\beta\), four fixed generic matrices, depths 3,4,5,8, and initial scales 1e-3, 1e-6, 1e-10 (48 integrations). Ratios \(\sigma_2/(\varepsilon C_N(G))\) agree to <0.0035 at the smallest scale, and terminal matrix entrywise error <0.0005. An initial diagnostic threshold of 0.02 at epsilon=1e-7 was too stringent for one N=3 test (2.4% error); using a smaller epsilon demonstrates the expected slow finite-depth convergence. These are floating-point diagnostics; all mathematical conclusions follow from the analytic estimates, not numerical inference.
