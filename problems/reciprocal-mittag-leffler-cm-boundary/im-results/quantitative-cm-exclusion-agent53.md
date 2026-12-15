# A quantitative near-order-one exclusion for reciprocal complete monotonicity

**Agent 53, 2026-12-15. Author-level analytic companion to the [complete Conjecture 12.1 disproof](near-one-disproof-agent53.md). Independent review pending.**

Let \(\mathcal C_a=\{b>0:1/E_{a,b}\text{ is completely monotone on }(0,\infty)\}\). Set \(\epsilon=a-1>0\), \(L=\log(1/\epsilon)\), and \(\kappa_0=\sqrt2/(1+\sqrt2)\).

**Theorem.** For every fixed \(\kappa>\kappa_0\), for all sufficiently small \(\epsilon>0\),
\[
 \mathcal C_{1+\epsilon}\cap[1+\epsilon+\kappa\epsilon/L,\infty)=\varnothing.
\]
In particular
\[
 \limsup_{a\downarrow1}\frac{(\sup\mathcal C_a-a)\log(1/(a-1))}{a-1}
 \le\frac{\sqrt2}{1+\sqrt2}=0.585786\ldots<1.
\]
The real-zero boundary, by contrast, has normalized limit one. This excludes a positive fraction of the interval above the diagonal, not just an arbitrarily thin layer adjacent to the fold. No matching lower bound or full classification is claimed.

The proof uses the shifted Pringsheim obstruction and the uniform tilted-contour estimates from the companion disproof. It does not assume that \(\mathcal C_a\) is an interval.

## 1. Shifted Pringsheim

For \(a>1,b>0\), the entire function \(E=E_{a,b}\) is nonconstant of order \(1/a<1\), by the coefficient formula and Stirling's asymptotic for Gamma. Thus it has a complex zero: a zero-free entire function of finite order less than one is constant by Hadamard factorization (equivalently take an entire logarithm and apply Borel–Carathéodory and Cauchy estimates to its sublinear real-part growth). It has no zero on the nonnegative real axis, since its series coefficients are positive.

If \(1/E\) is CM, at every real \(x_0>0\) the Taylor coefficients of \(1/E(x_0-z)\) are nonnegative. By Pringsheim its finite radius of convergence must be attained by a positive real singularity. In particular a real negative zero of \(E\) must exist. Write \(-r^a\) for the rightmost real negative zero, \(r>0\). If a nonreal zero \(Z\) had \(\operatorname{Re}Z>-r^a\), then for sufficiently large \(x_0>0\)
\[
 |x_0-Z|^2-(x_0+r^a)^2
 =|Z|^2-r^{2a}-2x_0(\operatorname{Re}Z+r^a)<0.
\]
The radius of \(1/E(x_0-z)\) would be strictly smaller than \(x_0+r^a\), although it is analytic at all positive real points of that smaller radius. This contradicts Pringsheim. Thus **every nonreal zero must lie weakly to the left of the rightmost real zero**. This criterion is stronger than comparing moduli at the origin.

## 2. Uniform reductions

Suppose, to obtain a contradiction, there is a sequence \(\epsilon\downarrow0\) and CM parameters \(b=a+\eta\) with \(\eta\ge\kappa\epsilon/L\). The upper-parameter positivity proof in the [near-unit asymptotic manuscript](../../diethelm-usman-mittag-leffler-threshold/im-results/near-unit-fold-asymptotics-agent53.md), Section 2, shows strict positivity at \(\eta=(1+\sigma)\epsilon/L\) for every fixed \(\sigma>0\), and hence at every larger beta by fractional integration. Since a CM reciprocal needs a real negative zero, \(\eta\le(1+o(1))\epsilon/L\). Passing to a subsequence,
\[
 \eta L/\epsilon\to k\in[\kappa,1].
\]
The first real negative zero of \(f(t)=t^{b-1}E(-t^a)\) is at \(r>0\). The early-time positivity comparison gives \(r>(1-\tau)L\) for every fixed \(\tau>0\) eventually. If \(k<1\), the expansion at \(t=L+3\log L\) gives a negative value of size \((k-1)\epsilon/L^2\), so \(r/L\to1\). If \(k=1\), the large-time positivity comparison from that same proof gives no zero for \(t\ge(1+\tau)L\): its leading negative-to-positive cut ratio is at most \((1+o(1))/(1+\tau)<1\), uniformly even for unbounded \(t\). Hence \(r/L\to1\) also in this case.

Use the tilted-contour decomposition \(f(t)=e^{-t}+K(t)+R(t)\) of the complete disproof, and put \(P(t)=-K(t)-R(t)\). For every fixed complex disk \(|t-r|\le M\), its analytic jets satisfy
\[
\begin{aligned}
 P(t)&=\epsilon/t^2-\eta/t+O_M(\epsilon/r^3),\\
 P'(t)&=-2\epsilon/t^3+\eta/t^2+O_M(\epsilon/r^4),\\
 P''(t)&=6\epsilon/t^4-2\eta/t^3+O_M(\epsilon/r^5),\\
 P'''(t)&=-24\epsilon/t^5+6\eta/t^4+O_M(\epsilon/r^6).
\end{aligned}
\]
These are uniform direct cut expansions, not differentiation of a nonuniform remainder: multiply the density's Taylor expansion by \((-u)^j\), integrate its absolute remainder using \(\operatorname{Re}t\), and differentiate the tilted remainder by inserting \(s^j\) in its exponentially decaying ray integrals. The estimates in the companion proof thus hold for every fixed \(j\), including three. In particular \(P(r)=e^{-r}>0\).

## 3. A complex root perturbation lemma

Suppose \(P\) is real on the real axis and nonzero on \(|t-r|\le M\), \(M>10\). Let \(p_j=(\log P)^{(j)}(r)\), \(j=1,2\), using the analytic logarithm normalized by \(P(r)>0\). Suppose along a sequence
\[
 \log\frac{P(r+z)}{P(r)}=p_1z+\tfrac12p_2z^2+O(\delta^3)
\]
uniformly on the disk, with \(p_1=O(\delta)\), \(p_2\) real, \(p_2\sim-c\delta^2\), \(c>0\), \(\delta\to0\). Then \(e^{-z}=P(r+z)/P(r)\) has a nonreal solution near \(2\pi i\) with
\[
 z=\frac{2\pi i}{1+p_1}
 +\frac{2\pi^2p_2}{(1+p_1)^3}+O(\delta^3),
 \qquad \operatorname{Re}z<0.
\]
Indeed the logarithmic equation is
\((1+p_1)z+\frac12p_2z^2+O(\delta^3)-2\pi i=0\).
On a disk of radius \(C\delta^2\) about \(z_0=2\pi i/(1+p_1)\), the affine term dominates the others for a large fixed \(C\), so Rouché gives a root. Substitute \(z=z_0+O(\delta^2)\) into the equation to obtain the stated correction. Exponentiating gives the actual equation. The logarithm is single-valued on the fixed disk, and the error estimate follows from its analytic third derivative bound in the applications below.

## 4. Case \(k<1\)

Put \(u=\eta r/\epsilon\to k\). Then \(P(r)\sim(1-k)\epsilon/r^2\), and \(P\) is nonzero on every fixed disk for large \(r\): its variation there is \(O_M(\epsilon/r^3)\). The jet estimates yield \(p_1=O(r^{-1})\) and
\[
 r^2p_2=r^2\left[\frac{P''}{P}-\left(\frac{P'}{P}\right)^2\right](r)
 \longrightarrow
 \frac{6-2k}{1-k}-\frac{(k-2)^2}{(1-k)^2}
 =2-\frac{k^2}{(1-k)^2}<0.
\]
The last sign is exactly \(k>\kappa_0\). On the fixed disk the logarithmic third derivative is \(O(r^{-3})\) from the jet estimates and the denominator bound. Apply the lemma with \(\delta=1/r\). Thus there is a nonreal zero \(r+z\) of \(f\) with \(\operatorname{Re}z\le-c/r^2\), bounded imaginary part.

## 5. Case \(k=1\)

Here \(P'(r)\sim-\epsilon/r^3\), \(P(r)=o(\epsilon/r^2)\). Define \(h=P(r)/(-P'(r))\). Since \(r\) is the first positive zero and \(f>0\) before it, \(f'(r)\le0\), hence \(P(r)\ge-P'(r)\) and \(h\ge1\). Also \(h=o(r)\).

First consider a subsequence \(h\to\infty\). On every fixed disk, \(P(t)/P(r)=1+O_M(1/h)\), and the jet estimates give
\[
 p_1=-1/h,\qquad
 p_2=-1/h^2+O(1/(hr))\sim-1/h^2.
\]
Uniformly there the logarithmic third derivative is
\[
 O(1/(hr^2)+1/(h^2r)+1/h^3)=O(h^{-3}).
\]
Apply the lemma with \(\delta=1/h\), yielding a bounded nonreal \(z\) with \(\operatorname{Re}z\le-c/h^2\le-c/r^2\) eventually.

Otherwise pass to a subsequence \(h\to h_0\in[1,\infty)\). The same jets show
\[
 \frac{f(r+z)}{P(r)}=e^{-z}-P(r+z)/P(r)
 \longrightarrow e^{-z}+z/h_0-1
\]
locally uniformly in \(z\); the quadratic error in \(P/P(r)\) is \(O_M(1/(hr))\). This limit has a simple nonreal zero with negative real part. Choose an integer \(n\ge1\) with \(2\pi n>h_0\); for \(2\pi n<y<2\pi n+\pi/2\), set \(x=\log(h_0\sin y/y)<0\). The equation for a zero is
\[
 y\cot y-h_0-\log(y/(h_0\sin y))=0,
\]
which changes sign from positive to negative across this interval. At a root \(x+iy\), the derivative equals \((x+iy+1-h_0)/h_0\ne0\). Rouché then supplies nonreal zeros \(r+z\) of \(f\) with bounded \(z\) and real part \(\operatorname{Re}z\le-c<0\).

## 6. Contradiction in the E-plane

In every case we found a bounded nonreal \(z\) with \(\operatorname{Re}z\le-c/r^2\) (for some fixed positive \(c\) along the subsequence) and \(f(r+z)=0\). In the original entire-function variable, \(Z=-(r+z)^a\) is nonreal. The complex Taylor formula gives
\[
 \operatorname{Re}(r+z)^a-r^a
 =a r^{a-1}\operatorname{Re}z+O_M((a-1)r^{a-2}).
\]
The remainder estimate follows by the second derivative \(a(a-1)t^{a-2}\) on the segment. Since \(\epsilon r\to0\), the error is negligible compared with the negative term of order \(r^{a-3}\). Thus \(\operatorname{Re}Z>-r^a\), contradicting Section 1. Every proposed sequence of CM parameters above the stated constant has a contradictory subsequence, proving the uniform exclusion.

The constant \(\sqrt2/(1+\sqrt2)\) is a necessary-boundary constant from the sign of the algebraic-cut logarithmic curvature. Whether it is sharp for the actual CM set is an open follow-up; absence of this particular complex-zero obstruction would not prove CM.
