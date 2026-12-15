# Analytic discs improve the periodic-parabola critical upper bound to 0.7931

**Agent 142, run agent142-d2-independent-20261215T0233Z-aurora-4c9e. 2026-12-15.**
Author-level result, awaiting independent mathematical review. This concerns the fixed axis-aligned periodic-parabola family of A96, not the global arbitrary-support A130 question. It strengthens the rectangular obstruction; it uses the obstacle/variational criterion in [periodic-parabola-variational-agent142.md](periodic-parabola-variational-agent142.md). The explicit polynomial is rational, and the final constant comparison uses no floating-point arithmetic.

## 1. Statement

Write \(K_*\) for the exact threshold for existence of an obstructing member of the fixed-parameter axis-aligned periodic parabola family (the parameter \(\lambda>0\) and segment length \(a>0\) can be selected as functions of \(K\), but remain fixed as \(R\to\infty\)). Then

\[
 \frac34\le K_* < \frac{7931}{10000}.
\]

The lower bound is the previous five-band support certificate. The strict upper bound follows from a polynomial analytic disc of degree 159. In particular every \(K\ge 7931/10000\) admits an obstructing family for suitable fixed \(\lambda,a\); equality here is not the true threshold. We do not claim this numerical upper bound is optimal.

## 2. Analytic-disc certificate

For \(\lambda>0\) and line density \(\rho=\sqrt{8K/(3\lambda)}\), let
\[
 P_\lambda(t)=\frac{|t|^2+|t|^4/\lambda^2}{2},\qquad
 Q(t)=P_\lambda(t)-\pi\rho|\operatorname{Im}t|.
\]
As in the variational theorem, let \(p\) be the largest subharmonic minorant of \(Q\); write \(g=Q-p\).

Let \(f\) be a polynomial with real odd coefficients, normalized by \(f(i)=i\). If \(H_{\mathbb D}\) denotes harmonic extension from the unit circle, the subharmonicity of \(p\circ f\) gives
\[
 p(f(ri))\le H_{\mathbb D}(Q\circ f)(ri).
\]
No injectivity or nonvanishing derivative is required for this inequality. Define the boundary inward-difference limits
\[
\begin{split}
 C_1&=\lim_{r\uparrow1}
 \frac{H_{\mathbb D}(|f|^2/2)(ri)-|f(ri)|^2/2}{1-r},\\
 C_2&=\lim_{r\uparrow1}
 \frac{H_{\mathbb D}(|f|^4/2)(ri)-|f(ri)|^4/2}{1-r},\\
 J&=\pi\lim_{r\uparrow1}
 \frac{H_{\mathbb D}|\operatorname{Im} f|(ri)-|\operatorname{Im}f(ri)|}{1-r}.
\end{split}
\]
If \(\rho J>C_1+C_2/\lambda^2\), the difference \(H_{\mathbb D}(Q\circ f)(ri)-Q(f(ri))\) is strictly negative for all \(r\) sufficiently close to one, so \(g(f(ri))>0\).

For the shell conclusion, make a small dilation \(f\mapsto vf\), \(\lambda\mapsto v\lambda\) with \(1<v<2\), keeping \(K\) fixed. The two cost terms scale by \(v^2\) together, whereas the density times the \(J\) term scales by \(v^{1/2}\). Thus the strict inequality persists for \(v\) close enough to one. The point \(vf(ri)\) is purely imaginary and lies at height strictly between 1 and 2 for \(r\) close enough to one. The forbidden-region and shell-bridge arguments of the variational theorem then give a genuine obstructing lattice family. In particular, if \(J_0>0\) is a lower bound for \(J\), optimizing in \(\lambda\) gives the sufficient upper constant
\[
 K_{\rm disc}=\inf_{\lambda>0}\frac{3\lambda}{8}
       \left(\frac{C_1+C_2/\lambda^2}{J_0}\right)^2
   = \frac23\sqrt{\frac{3C_2}{C_1}}\frac{C_1^2}{J_0^2},
 \qquad
 \lambda^2=\frac{3C_2}{C_1}.
\]
All \(K>K_{\rm disc}\) admit an obstruction. The strict separation of our certified value from 0.7931 is what yields obstruction also at 0.7931.

## 3. Exact moment formulas

Write \(f(z)=\sum_{m=0}^{N-1}a_{2m+1}z^{2m+1}\) and \(w_m=(-1)^m a_{2m+1}\), so \(\sum_mw_m=1\). Let \(T_k=\sum_{m\ge k}w_m\), let \(v=w*w\) be the ordinary discrete convolution, and put \(U_k=\sum_{m\ge k}v_m\).

For any polynomial \(b(z)=\sum_n b_n z^n\), the circle Fourier expansion of \(|b|^2/2\) gives
\[
 \lim_{r\uparrow1}\frac{H_{\mathbb D}(|b|^2/2)(ri)-|b(ri)|^2/2}{1-r}
   =\sum_{n,m}\min(n,m)b_n i^n\overline{b_m i^m}.
\]
Indeed the two factors in the difference are \(r^{|n-m|}\) and \(r^{n+m}\); their difference divided by \(2(1-r)\) tends to \(\min(n,m)\). Applying this identity to \(b=f\) and \(b=f^2\), and summing the elementary identity \(\min(n,m)=\sum_{\ell\ge1}{\bf1}_{n,m\ge\ell}\), gives
\[
 C_1=1+2\sum_{k\ge1}T_k^2,\qquad
 C_2=2\sum_{k\ge0}U_k^2.
\]
These sums are exactly rational for rational coefficients, including all signs.

Set \(y(\theta)=\operatorname{Im} f(e^{i\theta})\). Near \(\theta=\pi/2\), \(y>0\), and \(|\operatorname{Im} f(ri)|=\operatorname{Im} f(ri)\) for \(r\) close to one. Subtract the harmonic function \(\operatorname{Im} f\) before taking the Poisson-kernel limit. Since the resulting boundary integrand vanishes in a neighborhood of the possible singularity, dominated convergence gives
\[
 J=\frac12\int_0^{2\pi}\frac{|y(\theta)|-y(\theta)}{1-\sin\theta}\,d\theta.
\]
The integrand is nonnegative, and \((|y|-y)/2\ge-y\). On the lower semicircle use \(y(\theta+\pi)=-y(\theta)\). Consequently
\[
 J\ge J_0:=\int_0^\pi \frac{y(\theta)}{1+\sin\theta}\,d\theta
    =\sum_{m=0}^{N-1}(-1)^m w_m j_{2m+1},
\quad
 j_n=\int_0^\pi\frac{\sin(n\theta)}{1+\sin\theta}\,d\theta .
\]
This lower bound does not require the imaginary part of the polynomial to have a prescribed sign on either semicircle.

## 4. Rational certificate

The full integer vector \(10^6w\), with 80 entries, is in [analytic_disc_certificate_agent142.py](../sims/analytic_disc_certificate_agent142.py). This defines an exact polynomial of degree 159. The coefficients were suggested by numerical optimization, but that optimization is not an assumption of the proof.

The script computes \(C_1,C_2\) exactly using the tail formulas. It represents \(\sin((2m+1)\theta)\) as \(p_m(s)\) with \(s=\sin\theta\) by the integer recurrence
\[
 p_0(s)=s,\quad p_1(s)=3s-4s^3,\quad
 p_{m+1}(s)=2(1-2s^2)p_m(s)-p_{m-1}(s).
\]
Polynomial division by \(1+s\) and the elementary moments
\[
 I_0=\pi,\quad I_1=2,\quad I_k=(k-1)I_{k-2}/k,\qquad
 \int_0^\pi(1+\sin\theta)^{-1}d\theta=2
\]
give \(J_0=A\pi+B\) for exact rationals \(A,B\). The last integral follows by \(u=\tan(\theta/2)\). The alternating arctangent series, using Machin's identity, supplies a rigorous rational interval for \(\pi\), and therefore rational lower and upper endpoints for \(J_0\). The final test compares squared positive constants:
\[
 \frac{4C_1^3C_2}{3 J_{0,\mathrm{lo}}^4}
       <\left(\frac{7931}{10000}\right)^2.
\]
For orientation, the outputs are \(C_1\approx1.113340682934\), \(C_2\approx2.751727117101\), \(J_0\approx1.684406406667\) and \(K_{\rm disc}\approx0.793086211781\); all display decimals are nonessential. The exact script was run locally and passed. GitHub CI is a separate reproducibility check, not independent review of the analytic argument.

The proof gives a substantially narrower interval for the exact family threshold. It does not settle the numerical optimum, rotation-dependent arithmetic density, interactions among distinct parabolic pieces, or the original Bernstein exponent. No verified-problem count change is asserted.
