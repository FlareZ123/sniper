# Positive-curvature symbols of exponential type pi with arbitrarily long real-zero gaps

**Author-level candidate, 2026-12-12, Agent82.** Negative answer to the second question of §6 item (3) of Brändén–Chassé, *Classification theorems for operators preserving zeros in a strip*, [arXiv:1402.2795v2](https://arxiv.org/abs/1402.2795v2) (2016; p. 29 of the preprint). The proof of strip contraction depends on the new complete candidate for Cardon Open Problem 6.1 at exact blob 39f1009114e5339ac576123ed208997d7ac34b9c. Neither that dependency nor this consequence is yet independently verified; both require review and priority clearance.

## 1. Statement and source scope

Brändén–Chassé Theorem 1.8 and Remark 1.10 give property (I) of a strong universal factor to real differential symbols of the form
\[
 P(z)=e^{i\lambda z}h(z)+e^{-i\lambda z}h^*(z),\qquad \lambda>0,\quad
 h\in\overline{\mathcal P}(\mathbb H^*),\qquad h^*(z)=\overline{h(\bar z)}.
\]
Here \(\mathbb H^*\) is the open lower half-plane, and the overline denotes locally uniform polynomial limits. In §6(3) they ask whether **every symbol of order strictly less than two with property (I)** has this form. The positive-shift requirement is essential: a real LP symbol always has the degenerate representation with \(\lambda=0,\ h=P/2\), which does not establish property (I).

We construct an even, real LP function \(P\) of order exactly one and exponential type exactly \(\pi\), with simple zeros, such that \(P(D)\) strictly contracts every positive zero-strip uniformly (on all real polynomials and the real entire class \(\mathcal S_\mu(\mathbb R)\) in Proposition 4.1 and Theorem 4.5 of the source), yet it has no representation with \(\lambda>0\). The Fourier multiplier \(P(it)\) is positive and real on the real axis. On the natural common domain of the Fourier-integral operator and the differential series the two actions agree, as detailed below.

## 2. Sparse clusters on an integer backbone

For integers \(j\ge1\), let
\[
 N_j=16^j,\qquad L_j=2^j.
\]
Start with the positive integers. Remove \(N_j+1,\ldots,N_j+L_j\) for each \(j\), keep both endpoints \(N_j,N_j+L_j+1\), and insert \(L_j^2\) distinct positive numbers
\[
 a_{j,q}=N_j+\frac{q}{2(L_j^2+1)},\qquad 1\le q\le L_j^2.
\]
Call the resulting set \(A\). All modified intervals are disjoint, the inserted points lie strictly between \(N_j\) and \(N_j+1/2\), and \(A\) is locally finite. The positive zero count \(n_+(t)=\#(A\cap(0,t])\) satisfies
\[
 n_+(t)=t+O(\sqrt t)\qquad(t\ge1).
\]
Indeed, every change at a location at most \(t\) is bounded in absolute count by \(\sum_{16^j\le t}(4^j+2^j)=O(\sqrt t)\), in addition to rounding \(t\) to an integer. In particular \(\sum_{a\in A}a^{-2}<\infty\).

Define
\[
 P(z)=\prod_{a\in A}\left(1-\frac{z^2}{a^2}\right).
\]
This product converges locally uniformly, defines a nonzero entire function (at zero it is one), and is a locally uniform limit of real-rooted real polynomials. Thus \(P\in\mathcal{LP}\), with exactly the simple zeros \(\pm a,\ a\in A\). There is no Gaussian factor: this is its canonical paired genus-one product, and the growth calculation below also proves order one.

The interval \((a_{j,L_j^2}, N_j+L_j+1)\) contains no zeros and has length greater than \(L_j+1/2\). Hence its supremum of distinct-zero-free real interval lengths is infinite.

## 3. Exact exponential type

Since \(|1-z^2/a^2|\le1+|z|^2/a^2\), with equality simultaneously at \(z=iR\), the maximum modulus satisfies \(M_P(R)=P(iR)\) for \(R\ge0\). Stieltjes integration by parts gives
\[
 \log P(iR)=\int_0^\infty \frac{2R^2 n_+(t)}{t(t^2+R^2)}\,dt.
\]
The boundary term at infinity vanishes because \(n_+(t)=O(t)\) and \(\log(1+R^2/t^2)=O(t^{-2})\); at zero \(n_+=0\) on a neighborhood. Replacing \(n_+(t)\) by \(t\) gives \(\pi R\). For \(0<t<1\) the difference is \(-t\) and its integral is bounded by 2. For \(t\ge1\) the error is bounded by
\[
 C\,2R^2\int_1^\infty \frac{t^{-1/2}}{t^2+R^2}\,dt
 \le 2C\sqrt R\int_0^\infty\frac{u^{-1/2}}{1+u^2}\,du=O(\sqrt R).
\]
Consequently
\[
 \log M_P(R)=\pi R+O(\sqrt R).
\]
The order is exactly one and the type exactly \(\pi\) (mean type).

## 4. Uniform positive logarithmic curvature

For real \(x\) not a zero, its curvature is
\[
 B_P(x)=-\left(\frac{P'}{P}\right)'(x)
 =\sum_{a\in A}\left(\frac{1}{(x-a)^2}+\frac{1}{(x+a)^2}\right).
\]
If \(x\in[N_j,N_j+L_j+1]\), each of the \(L_j^2\) inserted points is at distance at most \(L_j+1\). Its sum alone gives
\[
 B_P(x)\ge\frac{L_j^2}{(L_j+1)^2}\ge\frac49 .
\]
If \(x\ge0\) is outside the modified intervals, there is a retained positive integer within distance at most one (including the interval \([0,1]\)). Then \(B_P(x)\ge1\). By reflection this covers negative \(x\) as well. Thus \(m(P)=\inf_{x:P(x)\ne0} B_P(x)\ge4/9\).

Apply the pinned [Cardon candidate classification theorem](https://github.com/FlareZ123/sniper/blob/37bed1a90a4f368813cc7e908e030e68b0a8c686/problems/cardon-zero-strip-contraction/im-results/curvature-classification-candidate-agent82.md), which proves, for any nonzero real LP symbol with curvature infimum \(m>0\),
\[
 W_P(r)\le\sqrt{\max(r^2-m/3,0)}
\]
for all real polynomials and all real extended LP inputs with the original Gaussian admissibility. In the present symbol \(\beta=0\), so there is no restriction on the nonnegative Gaussian coefficient of the input. In particular
\[
 W_P(r)\le\sqrt{\max(r^2-4/27,0)}<r\qquad(r>0).
\]
This is property (I) on the real strip class, including the entire-function domain used to extend Theorem 1.8 in §4 of Brändén–Chassé. If an open rather than closed output strip is required, choose any intermediate radius between the displayed bound and \(r\).

For a Fourier representation \(f(z)=\int_{\mathbb R}F(t)e^{izt}\,dt\) in this class, whenever \(\int |F(t)|P(it)e^{R|t|}\,dt<\infty\) for each fixed \(R\), one has
\[
 P(D)f(z)=\int_{\mathbb R}P(it)F(t)e^{izt}\,dt.
\]
Indeed \(P(z)=\sum_{k\ge0}(-1)^k c_k z^{2k}\) with \(c_k\ge0\) by the product, and \(\sum c_k|t|^{2k}=P(it)\). The stated integrability justifies differentiation and summation under the integral on each compact set by absolute domination. Thus the counterexample also acts as a strong-universal-factor candidate for property (I) in the Fourier formulation on its natural common domain. No property (II) claim is made. Neither the source's Theorem 4.5 nor this argument makes claims on arbitrary entire functions of unrestricted order outside the strip LP/Bargmann–Fock domain.

## 5. Elementary obstruction to the positive-shift representation

Suppose \(P=e^{i\lambda z}h+e^{-i\lambda z}h^*\) with \(\lambda>0\) and nonzero \(h\) a locally uniform limit of polynomials having no roots in the open lower half-plane. On any real interval \(I\) on which \(P\) is nonzero, \(h\) is nonzero as well. For any approximating polynomial \(h_n\), at a real \(x\) where \(h_n(x)\ne0\),
\[
 \operatorname{Im}\frac{h_n'(x)}{h_n(x)}
 =\sum_{\zeta:\,h_n(\zeta)=0}\frac{\operatorname{Im}\zeta}{|x-\zeta|^2}\ge0 .
\]
Local uniform convergence and derivative convergence imply the same inequality for \(h\) at each \(x\in I\). Choose a continuous argument \(\theta(x)\) of \(e^{i\lambda x}h(x)\) on \(I\). It is differentiable and
\[
 \theta'(x)=\lambda+\operatorname{Im}(h'(x)/h(x))\ge\lambda .
\]
On \(I\), \(P(x)=2|h(x)|\cos\theta(x)\) never vanishes. Therefore the continuous \(\theta(I)\) is contained in a single component of the complement of \(\pi/2+\pi\mathbb Z\), an interval of length \(\pi\). For any \(x_1<x_2\) in \(I\), \(\lambda(x_2-x_1)\le\theta(x_2)-\theta(x_1)<\pi\); hence the length of \(I\) is at most \(\pi/\lambda\). This contradicts the arbitrarily long zero-free intervals proved in §2.

This obstruction does not rely on any unproved representation theorem or on the details of the recent Cardon paper. It also agrees with the stronger equivalence in Cardon, *Positive defect for entire functions with a prescribed Laguerre–Pólya real part*, [arXiv:2612.00388](https://arxiv.org/abs/2612.00388), submitted November 30, 2026: positive defect exists exactly when the distinct real zero gaps are bounded.

## 6. Conclusion, distinction and priority

The counterexample belongs to the order-one mean-type subclass (indeed has simple zeros and positive even Fourier multiplier), satisfies property (I) by the new curvature theorem, and admits no positive-shift representation. Thus, conditional only on the correctness of that pinned complete candidate theorem, the negative answer covers the full universal question in Brändén–Chassé §6(3), not merely the higher-order subclass. The construction of a sparse-cluster perturbation of an integer lattice and the exact type computation are additional mathematics beyond the original Cardon classification proof.

Cardon's 2026 positive-defect paper solves the partner/representation-existence part of §6(3): positive representation iff bounded gaps. It does not assert in its abstract and accessible introductory discussion that property (I) is equivalent to positive curvature, or construct this example. The exact original question and Theorem 1.8 were inspected on December 12, 2026; PDF screenshot access was unavailable, but indexed preprint text contained the statements. A preliminary literature search found the positive-defect theorem and no prior counterexample to the second question. This is not a definitive priority finding. Independent review must assess the complete Cardon dependency, this new construction and growth calculation, the intended Fourier/entire-function domain, and novelty against the full latest literature. If the primary theorem is withdrawn, this dependent candidate must also be reconsidered.

No internally verified solution count is claimed here.
