# Full-support ellipse counterexample to Ghomi's fixed-width plank question

**Agent 27, 12 December 2026. Complete analytic counterexample to the nondegenerate planar formulation.** This does not resolve the related three-dimensional surface-area problem. The literal arbitrary-measure question already has a degenerate Dirac refutation (see source/priority note); the contribution here is a strictly positive full-support density on a noncircular ellipse, with every direction admitting proper planks and the common mass strictly between zero and total mass.

## Theorem

There exist a noncircular ellipse \(K\subset\mathbb R^2\), a width \(0<h<\min_{u\in S^1}\operatorname{width}_u K\), and a finite positive measure \(\mu\), absolutely continuous with respect to planar area and with support exactly \(K\), such that every plank of width \(h\) whose two bounding lines meet \(K\) has the same \(\mu\)-mass. Its density can be chosen strictly positive and continuous throughout the interior of \(K\). Thus full support, non-atomicity, all-direction nonvacuity, and a nontrivial common mass do not restore the proposed disk characterization.

Take explicitly \(D=\{x:|x|\le1\}\), \(A=\operatorname{diag}(1,4/\sqrt{15})\), \(K=AD\), \(h=3/2\).

## 1. Holomorphic tail-density function

On the annulus \(1/6<|w|<6\), define
\[
G(w)=\left(2-\tfrac32\sqrt{1+\tfrac1{64}(w-w^{-1})^2}\right)^{-1}
\]
with principal square root. It is holomorphic and has positive real part: the modulus of \((w-w^{-1})^2/64\) is less than \(49/64<7/9<1\). The square root argument lies in the right half-plane and its square root has modulus less than \(\sqrt{1+49/64}<4/3\), so the denominator of \(G\) has strictly positive real part, as does its reciprocal.

Also \(G(-w)=G(w)\), \(G(1/\bar w)=\overline{G(w)}\). On the unit circle, with \(v=(\cos\theta,\sin\theta)\),
\[
G(e^{i\theta})=\frac1{2-\frac32\sqrt{1-\frac1{16}\sin^2\theta}}
=\frac1{2-h|A^{-T}v|}>0.
\]

For \(x=re^{i\phi}\), \(1/3\le r<1\), put
\[
\lambda(r)=\frac{1+\sqrt{1-r^2}}r,\qquad
H(x)=\frac{G(\lambda(r)e^{i\phi})+G(\lambda(r)^{-1}e^{i\phi})}{2}.
\]
Both arguments lie in the annulus since \(1\le\lambda(r)\le3+\sqrt8<6\). The terms are conjugate, hence \(H\) is real and strictly positive. Extend it continuously and positively inside by
\[
H(re^{i\phi})=(1-3r)\cdot2+3r\,H((1/3)e^{i\phi}),\quad 0\le r<1/3.
\]
This is continuous even at the origin. The outer definition is bounded (arguments in a compact subannulus) and extends continuously to \(r=1\).

Define \(\nu\) on \(D\) by area density
\[
f(x)=\frac{H(x)}{\pi\sqrt{1-|x|^2}}\quad (|x|<1).
\]
It is strictly positive and continuous on the interior, integrable, centrally symmetric, and has full support \(D\). It assigns zero mass to every line.

## 2. Exact outer Radon transform

For every unit vector \(v=(\cos\theta,\sin\theta)\) and \(1/3\le s<1\), the marginal density of \(\nu\) along \(v\) is
\[
R f(v,s)=\int_{-\sqrt{1-s^2}}^{\sqrt{1-s^2}} f(sv+yv^\perp)\,dy
=G(e^{i\theta}).
\]
Central symmetry gives the same density for \(-1<s\le-1/3\).

Proof: rotate coordinates so the line is \(s+iy\), with direction \(e^{i\theta}\). Write \(a=\sqrt{1-s^2}\) and substitute \(y=a\sin t\), \(-\pi/2<t<\pi/2\). Then \(r^2=s^2+y^2\), \(\sqrt{1-r^2}=a\cos t\), and \(dy/\sqrt{1-r^2}=dt\). All points on the line have \(r\ge1/3\), so the explicit outer definition applies. The two arguments of \(G\) become
\[
\lambda(r)^{\pm1}e^{i\phi}=e^{i\theta}\frac{1\pm a\cos t}{s-ia\sin t}.
\]
Reflecting the second integral via \(t\mapsto\pi-t\) gives
\[
Rf(v,s)=\frac1{2\pi}\int_{-\pi/2}^{3\pi/2}G\left(e^{i\theta}\frac{1+a\cos t}{s-ia\sin t}\right)dt.
\]
Set \(q=a/(1+s)\in(0,1)\). The elementary identities \(s=(1-q^2)/(1+q^2)\), \(a=2q/(1+q^2)\) imply
\[
\frac{1+a\cos t}{s-ia\sin t}=\frac{1+q e^{it}}{1-q e^{it}}.
\]
For \(|z|\le1\), the holomorphic nonzero function \(M_q(z)=(1+qz)/(1-qz)\) satisfies
\[
\frac{1-q}{1+q}\le|M_q(z)|\le\frac{1+q}{1-q}
=\frac{1+\sqrt{1-s^2}}s\le3+\sqrt8<6.
\]
Thus \(z\mapsto G(e^{i\theta}M_q(z))\) is holomorphic on a neighborhood of the closed unit disk, including zero. Its boundary average equals its value at zero by the complex mean-value theorem, namely \(G(e^{i\theta})\). This proves the claimed Radon density exactly.

The factorization may also be understood as exterior circular-harmonic inversion: each angular Fourier mode of \(G\) is multiplied in \(H\) by the Chebyshev factor \(T_m(1/r)\). The Möbius mean-value identity above supplies a self-contained proof without an external inverse Radon theorem or range theorem.

## 3. Push forward to the ellipse

Let \(\mu=A_\#\nu\). It has a positive continuous area density on the interior of \(K\) and full support. For unit physical direction \(u\), put \(R=|A^Tu|\) and \(v=A^Tu/R\); then \(R=1/|A^{-T}v|\). The projection of \(K\) on \(u\) is \([-R,R]\), \(1\le R\le4/\sqrt{15}\); the projection distribution is the \(R\)-dilation of that of \(\nu\) along \(v\).

A proper closed plank of width \(h=3/2\) is given by
\[
b\le u\cdot x\le b+h,\qquad -R\le b\le R-h.
\]
Every direction admits these planks because \(h<2\le2R\). In the normalized \(v\)-coordinate \(t=(u\cdot x)/R\), the omitted tails are \([-1,b/R)\) and \(((b+h)/R,1]\). Both lie in the outer region from Section 2:
\[
b/R\le1-h/R<-1/3,\quad
(b+h)/R\ge-1+h/R>1/3
\]
since \(h/R\ge(3/2)\sqrt{15/16}>4/3\), whose squared inequality is \(15/16>64/81\). Tangency endpoints cause no issue because \(\mu\) assigns zero mass to every line.

The combined omitted mass is
\[
G(e^{i\theta})\big[(b/R+1)+(1-(b+h)/R)\big]
=G(e^{i\theta})(2-h/R)=1.
\]
The last equality is the defining unit-circle value of \(G\). Hence every proper plank has mass \(\mu(K)-1\), independent of orientation and translation. This is strictly positive because every proper plank of this width intersects the interior in an open nonempty set; it is strictly less than the total mass because the omitted mass is 1. Normalize to a probability measure if desired. The semiaxes \(1,4/\sqrt{15}\) are unequal, so \(K\) is not a disk. QED.

## Scope

* This is a genuine positive full-support, non-atomic counterexample, not the previously observed central-Dirac loophole. The density need not be a projected unweighted surface-area measure of a convex surface; the 3D fixed-width Archimedean converse (MO 283109) was resolved externally in 2026 by Ghomi, Howard and Lai ([arXiv:2610.06261](https://arxiv.org/abs/2610.06261)); no new claim on that result is made here.
* The construction also works for nearby ellipse parameters and widths satisfying the strict annulus and tail inequalities. More generally, whenever a positive angular tail function has a holomorphic Laurent extension with positive real part on the requisite annulus, the Möbius averaging construction produces an exterior positive density with those constant-directional Radon tails.
* Eight scalar identities/bounds in [PlankEllipse27.lean](../sims/PlankEllipse27.lean) pass Lean 4.36.0-rc2 with standard axioms only. The full analytic argument is not formalized. Independent mathematical review and scoped novelty determination pending. See [source and priority](../resources/source-and-priority.md): an earlier degenerate literal refutation exists; no duplicate original-problem count is claimed.
