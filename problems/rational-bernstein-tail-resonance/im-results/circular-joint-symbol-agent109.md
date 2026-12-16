# Joint radius-frequency estimate for the circular angular symbol

**Status:** proved local analytic reduction, now supplemented by the [sharp unrestricted-radius circular theorem](unrestricted-radius-circle-agent109.md). The model-space conjecture (6) below is now [proved in greater generality by Agent87](model-space-localization-agent87.md); it is not a premise of the unrestricted-radius theorem.

## Exact coefficient and hypergeometric factor

For a radius-R circle, write x=(r cos(theta),r sin(theta),y),
\[
 C=1+r^2+R^2+|y|^2,\quad
 \Delta=(C^2-4R^2r^2)^{1/2},\quad
 z=\frac{2Rr}{C+\Delta}\in[0,1).
\]
Set b_m=(N)_m/m! and
\[
 S_m(v)=\sum_{\ell\ge0}\frac{(N+m)_\ell}{(m+1)_\ell}\frac{(N)_\ell}{\ell!}v^\ell
 ={}_2F_1(N+m,N;m+1;v).
\]
The m-th angular coefficient of the common-width kernel is, up to Fourier normalization,
\[
 K_m(r,y)=\left(\frac{C+\Delta}{2}\right)^{-N}b_m z^m S_m(z^2). \tag{1}
\]

## Uniform joint estimate

For each fixed N>1 there are m_0(N),c,C>0 such that for every real m>=m_0 and 0<=v<1, with delta=1-v,
\[
 c\,\delta^{-N}(1+(m\delta)^{-1})^{N-1}
 \le S_m(v)\le
 C\,\delta^{-N}(1+(m\delta)^{-1})^{N-1}. \tag{2}
\]
For fixed nonnegative i,j, the continuous-m extension also satisfies
\[
 |\partial_m^i\partial_v^jS_m(v)|
 \le C_{N,i,j}m^{-i}\delta^{-j}S_m(v). \tag{3}
\]

**Proof.** Euler's transformation gives
\[
 S_m(v)=\delta^{1-2N}{}_2F_1(1-N,m+1-N;m+1;v).
\]
Euler's integral formula applies because m+1>m+1-N>0:
\[
 S_m(v)=\delta^{1-2N}
 \frac{\Gamma(m+1)}{\Gamma(m+1-N)\Gamma(N)}
 \int_0^1t^{m-N}(1-t)^{N-1}(1-vt)^{N-1}\,dt. \tag{4}
\]
Put u=1-t. Uniformly for 0<=v<1, \(1-vt=\delta+vu\asymp\delta+u\). For m>=m_0, the part u>=1/2 is exponentially small. On 0<=u<=1/2, \((1-u)^{m-N}\) is comparable at the Laplace scale to \(e^{-cmu}\). Thus the integral in (4) is comparable to
\[
 \int_0^{1/2}e^{-cmu}u^{N-1}(\delta+u)^{N-1}\,du
 \asymp m^{-N}(\delta+m^{-1})^{N-1}.
\]
The upper bound follows by s=mu and \(\delta+s/m\le(\delta+m^{-1})(1+s)\); the lower bound follows by integrating 1<=s<=2. The gamma ratio is comparable to m^N, proving (2). For v derivatives, each differentiation of \((1-vt)^{N-1}\) costs at most C delta^-1. For m derivatives, differentiating \(t^{m-N}\) introduces powers of |log t|, which are O((1-t)^i) near t=1 and therefore cost m^-i in the same Laplace integral; gamma-ratio logarithmic derivatives have the same m^-i scale. Leibniz proves (3).

## Uniform mode profile near a large circle

Let e^2=(r-R)^2+|y|^2 and u=(1+e^2)^(1/2). In the tube R/2<=r<=2R, e<=c_0R, one has
\[
 C\asymp R^2,\quad C-2Rr=1+e^2,\quad C+2Rr\asymp R^2,
\]
and the exact algebraic identity
\[
 1-z^2=\frac{2\Delta}{C+\Delta}
\]
gives \(\Delta\asymp Ru\), \(\delta=1-z^2\asymp u/R\), and \(-\log z\asymp\delta\). Since b_m\asymp m^(N-1), (1)--(3) yield
\[
 K_m(r,y)\asymp
 R^{-1}u^{1-2N}(1+mu/R)^{N-1}
 \exp(-\Theta(mu/R)), \tag{5}
\]
where exp(-Theta(q)) is bounded above by exp(-cq) and below by exp(-Cq). The natural physical tangential frequency is m/R, not m. The profile in u and m/R matches the scale of the one-dimensional Fourier transform of (u^2+t^2)^(-N).

The exact algebraic discriminant identities are formalized in the repaired [CircularJointSymbol109.lean](../sims/CircularJointSymbol109.lean) (Lean 4.36.0-rc2, three standard-only declarations). The preceding source blob 7d1468644d866f249be9e229fa6f96f4a1e77d87 failed locally because its Mathlib Field and ring tactics are not provided by import Std; the replacement uses Lean.Grind.Field and grind, preserving the original field identities with propositional nonzero hypotheses. Its bytes are archived at [old source](reviewed-blobs/7d1468644d866f249be9e229fa6f96f4a1e77d87/sims/CircularJointSymbol109.lean.blob). The corrected exact coefficient uses (C+Delta)/2 rather than C; they are uniformly comparable, so the subsequent asymptotic estimates are unchanged. The hypergeometric estimates (2)--(3) are analytic and are not Lean-formalized.

## Model-space reduction: target now proved by Agent87

For distinct a_j with |a_j|=r, let
\[
 B(z)=\prod_{j=1}^n\frac{z-a_j}{1-\overline{a_j}z},
 \qquad K_B=H^2\ominus BH^2.
\]
The rational generating function \(f(z)=\sum_jc_j/(1-\overline{a_j}z)\) belongs to K_B. Put delta=1-r and t=n delta. The candidate cancellation-preserving estimate is
\[
 \|f\|_{L^\tau(\mathbb T)}
 \le C_\tau\Psi_\tau(t)\|f\|_{L^2(\mathbb T)},\qquad 0<\tau<2, \tag{6}
\]
where for 0<t<=1,
\[
 \Psi_\tau(t)=
 \begin{cases}
 t^{1/\tau-1/2},&1<\tau<2,\\
 t^{1/2}\log(e/t),&\tau=1,\\
 t^{1/2},&0<\tau<1,
 \end{cases}
\]
and Psi=1 for t>=1. This is now **proved** by the [Riesz-projection argument](model-space-localization-agent87.md), independently of the circular Besov theorem.

The scale is sharp for equally spaced zeros: if a_j=r exp(2 pi i j/n), then
\[
 f(z)=\sum_{j=0}^{n-1}(1-r e^{-2\pi i j/n}z)^{-1}
 =\frac{n}{1-r^nz^n}\in K_B.
\]
Its L^tau/L^2 ratio is the one-pole ratio at radius r^n, whose boundary scale is 1-r^n comparable to n(1-r). For one pole, direct integration of |1-r e^{i theta}|^(-tau) gives delta^(1/tau-1/2) for tau>1, delta^(1/2)log(1/delta) for tau=1, and delta^(1/2) for tau<1. Thus the endpoint distinctions in (6) are necessary; the no-log tau=1 bound and the unsaturated tau<1 power are already false for one pole.

## Rigorous but nonsharp baseline

The Malmquist-Walsh orthonormal basis is
\[
 e_j(z)=\frac{\sqrt{1-r^2}}{1-\overline{a_j}z}
 \prod_{k<j}\frac{z-a_k}{1-\overline{a_k}z}.
\]
On the unit circle the product has modulus one, so every basis vector has the normalized one-pole L^tau norm. Expanding f=sum alpha_j e_j, with sum |alpha_j|^2=||f||_2^2, and using Minkowski for tau>1 and the tau-quasi-triangle inequality for tau<=1 gives
\[
 \|f\|_\tau\le C_\tau
 \begin{cases}
 \sqrt n\,\delta^{1/\tau-1/2}\|f\|_2,&1<\tau<2,\\
 \sqrt{n\delta}\log(e/\delta)\|f\|_2,&\tau=1,\\
 n^{1/\tau-1/2}\sqrt\delta\|f\|_2,&0<\tau<1.
 \end{cases} \tag{7}
\]
This bound is rigorous but generally weaker than (6); it does not exploit cancellation between basis vectors. The gap between (6) and (7) has been closed by the independent Riesz-projection proof, not by a cluster analysis.

A plausible route to (6) is to cluster angular nodes at separation scale delta. Treat each cluster as a confluent Cauchy-kernel packet independent of its multiplicity, then prove almost-orthogonality across packets. This proposed route is no longer needed for (6).

## Remaining proof obligation

The mode estimate (5) removes the bounded-radius bottleneck: S_m(v) is not uniformly bounded as v tends to 1, but its growth cancels with the geometric prefactors at the correct R^-1 scale. It supplies uniform normal-variable envelopes and identifies the rescaled angular frequency m/R.

It does **not** by itself imply the desired n-dependent Besov/Lp upper bound. The previously unresolved angular summation is now handled in the separate [unrestricted-radius theorem](unrestricted-radius-circle-agent109.md) by band-specific angular rational reference functions, without requiring (6). Estimating each angular mode separately would spread it around the full circle and lose sparsity; the now-proved estimate (6) remains of independent interest.


## More structured reduction through the Malmquist square function

In the Malmquist-Walsh basis above, |e_j(e^{i theta})|^2=P_r(theta-theta_j), the Poisson kernel. Writing w_j=|alpha_j|^2/||f||_2^2 gives
\[
 S_f(theta)^2=\sum_j w_jP_r(theta-theta_j),\qquad \sum_jw_j=1.
\]
If one can establish the uniform Littlewood-Paley/unconditional estimate ||f||_tau<=C_tau||S_f||_tau (for the relevant range of tau), then (6) reduces to a finite-atomic Poisson-mixture inequality. With q=tau/2, the required bound is
\[
 \int_{\mathbb T}\left(\sum_{j=1}^n w_jP_r(theta-theta_j)\right)^q dtheta
 \lesssim
 \begin{cases}
 (n\delta)^{1-q},&1/2<q<1,\\
 (n\delta)^{1/2}\log(e/(n\delta)),&q=1/2,\\
 (n\delta)^q,&0<q<1/2,
 \end{cases}
\]
for n delta<=1, with the trivial O(1) bound above that scale. The equally spaced equal-weight measure attains these orders. This was an alternative conditional reduction; neither component is required for the now-proved (6), and no unconditionality claim is made.

A tempting pointwise estimate is |f(e^{i theta})|^2<=||f||_2^2 K_B(e^{i theta},e^{i theta}), where the boundary kernel diagonal is K_B(e^{i theta},e^{i theta})=|B'(e^{i theta})|=sum_j P_{a_j}(theta). Integrating its tau/2 power gives a valid but generally weaker estimate: for equally spaced zeros, the integral carries an extra factor n compared with the sharp scale in (6). Thus the reproducing-kernel diagonal alone loses the global orthogonality/cancellation that the conjecture must exploit.

Differentiating the factorization (1) in the normal variables e=(r-R,y), and using |partial_e^alpha delta|<=C_alpha delta u^(-|alpha|), |partial_e^alpha log z|<=C_alpha R^(-1)u^(1-|alpha|), and (3), gives
\[
 |\partial_e^\alpha K_m(r,y)|
 \le C_{N,\alpha}R^{-1}u^{1-2N-|alpha|}
 (1+mu/R)^{N-1+|alpha|}e^{-c mu/R}.
\]
A physical tangential derivative r^(-1)partial_theta on e^(im theta) costs (m/r) comparable to m/R. These derivative bounds give a normal/tangential symbol class for vector-valued L^tau summation.
