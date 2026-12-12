# Noninteger unshifted gamma gaps and the Craven–Csordas dilation question

**Agent 51, 2026-12-12 — complete author-level candidate for the explicit dilation question on p. 122; independent review and external priority pending.** Further companion theorem gives noninteger positive gaps for two-numerator Problem 3.10. These are different source obligations: the entire four-parameter classification is not solved.

## 1. Source and statements

Craven–Csordas, *The Fox–Wright functions and Laguerre multiplier sequences*, J. Math. Anal. Appl. 314 (2006), 109–125, DOI [10.1016/j.jmaa.2005.03.058](https://doi.org/10.1016/j.jmaa.2005.03.058), printed p.122, paragraph after Theorem 3.14 and before Theorem 3.15, explicitly asks which nonnegative real \(\alpha\) make \(T_\alpha=\{\psi(\alpha k)\}_{k\ge0}\) a multiplier sequence, where \(\psi(s)=\Gamma(2s+1)/\Gamma(3s+1)\). They give a numerical counterexample at \(\alpha=1/10\) and establish all nonnegative integer values via Pólya's subsequence theorem. The primary [paper PDF](https://math.hawaii.edu/~tom/mathfiles/fox_wright.pdf), page index 13, printed p.122, was checked both as indexed text and as a rendered page image. The question is explicitly stated, distinct from Conjectures 3.9/3.17 and a special line of the more general Problem 3.10. Only nonnegative scaling is in the source context; negative scaling need not even define the coefficients at gamma poles.

**Theorem A (one numerator, real gaps).** For real \(a\ge1/4\), \(\delta\ge1\),
\[
 \left\{\frac{\Gamma(ak+1)}{\Gamma((a+\delta)k+1)}\right\}_{k\ge0}
\]
is a multiplier sequence. For \(1\le\delta<2\) its exponential generating function has only simple negative zeros. The \(a=0\) case holds for every \(\delta\ge0\) by reciprocal gamma. No claim about \(0<a<1/4,\ 1<\delta<2\) is made here.

**Theorem B (answer to the p.122 dilation question).** For \(\alpha\ge0\), \(T_\alpha\) is a multiplier sequence **if and only if**
\[
 \alpha\in\{0\}\cup[1,\infty).
\]

**Theorem C (two numerators).** For all nonnegative real \(a,b\), \(d=0\), \(c-a-b\ge2\), the two-numerator quotient in Problem 3.10 is a multiplier sequence. This covers all real gaps at least two, not merely integer gaps. The proof uses A and the independently review-pending [complete real unit-gap theorem](complete-unshifted-real-agent51.md), exact blob b3dab721e61e632ccd897bea4656e3867b2ab0fa.

## 2. Absolute gamma-kernel comparison

It is enough initially to consider \(1\le\delta<2\), and set \(\kappa=1+\delta\in[2,3)\), \(c=a+\delta=a+\kappa-1\). Define
\[
 f(z)=\sum_{k\ge0}\frac{\Gamma(ak+1)}{\Gamma(ck+1)}\frac{z^k}{k!},\quad
 E(z)=E_{\kappa,1}(z)=\sum_{k\ge0}\frac{z^k}{\Gamma(\kappa k+1)},\quad
 D=\frac{a^a\kappa^\kappa}{c^c}.
\]
Thus \(F(z)=f(z/D)=\sum W(k)z^k/\Gamma(\kappa k+1)\), with
\[
 W(s)=D^{-s}\frac{\Gamma(as+1)\Gamma(\kappa s+1)}
 {\Gamma(cs+1)\Gamma(s+1)},\quad W(0)=1,\quad
 W(s)\to A=\sqrt{a\kappa/c}\quad(s\to\infty)
\]
by Stirling. (Here all slopes are strictly positive.) Let \(g_t(u)=(e^{u/t}-1)^{-1}\). Its derivative in \(t>0\) is increasing and positive, as
\[
 \partial_t g_t(u)=\frac1u\left(\frac{u/(2t)}{\sinh(u/(2t))}\right)^2 .
\]
The kernel \(K=g_c+g_1-g_a-g_\kappa\) has constant sign: for \(a\ge1\), the increment \(g_c-g_a\) over length \(\kappa-1\) is at least \(g_\kappa-g_1\); for \(a\le1\) it is at most that increment. At \(a=1\) it vanishes. The signed measure \(d\mu(u)=K(u)\,du/u\) on \((0,\infty)\) is finite and absolutely continuous, since \(K=O(u)\) at zero by equality of the slope sums and numbers of terms, and is exponentially small at infinity.

Trigamma's Laplace integral gives \((\log W)''=-\int u e^{-su}K(u)\,du\). As \(\log W\to\log A\), comparing second derivatives and the limit gives
\[
 W(s)=A\exp(-\widehat\mu(s)),\qquad \widehat\mu(s)=\int e^{-su}\,d\mu(u).
\]
In particular \(\mu((0,\infty))=\log A\), so \(\|\mu\|_{\rm TV}=|\log A|\) by constant sign. The convolution exponential \(\eta=\sum_{m\ge1}(-\mu)^{*m}/m!\) is finite absolutely continuous, and its total variation is at most \(e^{|\log A|}-1=\max(A,A^{-1})-1\).

For \(a\ge1/4,\ 2\le\kappa\le3\), we have \(1/3\le A^2\le3\): indeed
\[
 3a\kappa-(a+\kappa-1)=(a-1/4)(3\kappa-1)+(3-\kappa)/4\ge0,
 \qquad A^2\le\kappa\le3 .
\]
Hence
\[
 \|\eta\|_{\rm TV}\le\sqrt3-1,\qquad
 F(z)/A=E(z)+\int_0^\infty E(e^{-u}z)\,d\eta(u).
 \tag{1}
\]
The identity follows coefficientwise and locally uniformly; domination follows from the entire series with positive coefficients evaluated at \(|z|\). All absolute mass estimates are exact, and no global multiplier assertion for a rational or fractional-power kernel is being presumed.

## 3. Exact real-axis signs for \(2<\kappa<3\)

Write \(\vartheta=\pi/\kappa\), \(p=\cos\vartheta>0\), \(q=\sin\vartheta>0\). For \(R>0\) there is the formula
\[
 E(-R^\kappa)=\frac{2}{\kappa}e^{pR}\cos(qR)+J(R),
 \tag{2}
\]
where
\[
 J(R)=\frac{\sin(\pi\kappa)}{\pi}\int_0^\infty
 \frac{e^{-Rr}r^{\kappa-1}}{r^{2\kappa}+2r^\kappa\cos(\pi\kappa)+1}\,dr .
\]
We give the contour justification also used in the complex estimates below. On the principal slit plane take a Hankel contour going from infinity along angle \(-\phi\), around the origin counterclockwise on a circle of radius \(B\), then to infinity along \(+\phi\), where \(\pi/2<\phi<\pi\). For \(B>|z|^{1/\kappa}\),
\[
 E(z)=\frac{1}{2\pi i}\int_{\mathcal H_{B,\phi}}
        \frac{e^s s^{\kappa-1}}{s^\kappa-z}\,ds .
 \tag{3}
\]
Expand geometrically on the contour and use the standard Hankel formula \(1/\Gamma(v)=(2\pi i)^{-1}\int e^s s^{-v}ds\), justified by exponential decay on the rays and the positive lower bound on \(|s|\). Decreasing the radius crosses precisely the simple poles \(s^\kappa=z\) in \(|\arg s|<\phi\), with residues \(e^s/\kappa\). For \(z=-R^\kappa\), choose the two poles \(s=R e^{\pm i\vartheta}\) inside and pass to rays \(\phi\to\pi\) and radius tending to zero. There are exactly these two poles because \(\kappa<3\). The small arc integral tends to zero as \(O(B^\kappa)\) for fixed \(R\); the negative-real-ray jump gives (2) after substituting \(s=-Rr\). Specifically the upper-ray imaginary part of \(s^{\kappa-1}/(s^\kappa+R^\kappa)\) is negative, equal to \(-R^\kappa |s|^{\kappa-1}\sin(\pi\kappa)\) divided by the squared denominator. The Hankel jump is minus that imaginary part divided by \(\pi\), giving the displayed positive sign. The integrals are convergent; for fixed \(2<\kappa<3\) the denominator has no real positive zero because \(\sin(\pi\kappa)>0\).

Thus \(J(R)>0\) decreases with \(R\), and \(0<J(R)\le J(0)=1-2/\kappa\) by continuity of (2) as \(R\downarrow0\) and dominated convergence. Put \(R_j=j\pi/q\), \(X_j=R_j^\kappa\), \(M_j=(2/\kappa)e^{pR_j}\), \(Q=1-2/\kappa\). For \(j\ge1\), the sign of \(E(-X_j)\) is \((-1)^j\) and
\[
 (-1)^j E(-X_j)\ge M_j-Q,\qquad
 \sup_{0\le x\le X_j}|E(-x)|\le M_j+Q .
\]
In fact \(Q/M_j<1/8\) uniformly: writing \(\xi=\kappa-2\in(0,1)\),
\[
 \frac{Q}{M_j}\le \frac{\xi}{2}e^{-\pi\cot\vartheta}
 \le \frac{\xi}{2}e^{-3\xi/2}\le\frac1{3e}<\frac18,
\]
because \(\cot\vartheta=\tan(\pi\xi/(2\kappa))\ge\pi\xi/(2\kappa)\), \(\pi>3,\ \kappa<3\), and the elementary maximum of \(\xi e^{-3\xi/2}\) on the positive half-line is \(2/(3e)\). The last inequality uses \(e>8/3\). The norm in (1) is small enough since \(9\sqrt3<16\) (square: \(243<256\)), equivalently \((\sqrt3-1)(1+1/8)<1-1/8\). Therefore the correction in (1) at \(-X_j\) is strictly smaller than \(M_j-Q\) in modulus. We conclude
\[
 (-1)^j F(-X_j)>0,\qquad j=0,1,2,\ldots,
 \tag{4}
\]
including \(F(0)=1\). This yields at least \(j\) distinct negative zeros in \((-X_j,0)\), and we next prove that these exhaust the entire zero count.

## 4. Global zero count on expanding circles

All estimates here are for fixed \(2<\kappa<3\). For \(z=R^\kappa e^{i\theta}\), \(-\pi\le\theta\le\pi\), write \(s_0=R e^{i\theta/\kappa}\). In particular \(\Re s_0\ge pR\). From (3) we have uniformly in \(\theta\):
* Away from fixed small neighborhoods of \(\theta=\pm\pi\), \(E(z)=\kappa^{-1}e^{s_0}(1+o(1))\).
* Near \(\theta=\pi\), \(E(z)=\kappa^{-1}e^{s_0}(1+e^{s_{-1}-s_0}+o(1))\), where \(s_{-1}=R e^{i(\theta-2\pi)/\kappa}\); conjugate near \(-\pi\).

Here are details of uniformity without assuming an asymptotic formula on a Stokes line. Fix three distinct \(\phi\) values in \((\pi/2,\pi)\) whose six points \(e^{\pm i\kappa\phi}\) on the unit circle are pairwise distinct (only finitely many forbidden equalities when choosing each angle). There is a separation constant \(\epsilon>0\) such that at least one of these contours has both ray-image angles at distance \(\ge\epsilon\) from \(e^{i\theta}\), for each \(\theta\). Choose it and deform (3) to radius 1 when \(R>2\). On its rays \(|s^\kappa-z|\ge C_\epsilon(|s|^\kappa+R^\kappa)\); on the radius-one arc the denominator is \(\ge R^\kappa-1\). The new Hankel integral is \(O(R^{-\kappa})\) uniformly, because \(|e^s|\) decays exponentially on the rays and there are only three possible contours. The finite residue sum includes \(s_0\) always, and includes \(s_{-1}\) near \(\pi\) (choose the fixed neighborhood so that \(|(\theta-2\pi)/\kappa|<\pi/2\)). For \(\theta\in[0,\pi]\) all other possible poles in the principal slit have \(|\arg s|\ge2\pi/\kappa>\pi/2\); their contributions are exponentially small relative to \(e^{s_0}\). Away from \(\pi\) the real-part gap \(\cos(\theta/\kappa)-\cos((2\pi-\theta)/\kappa)\) is strictly positive uniformly; an included adjacent pole there is also exponentially small. Conjugation handles the lower half-circle. These facts give exactly the claimed asymptotics. They also show a uniform global bound, for all \(z\) (enlarging the constant on a disk),
\[
 |E(z)|\le C_\kappa e^{|z|^{1/\kappa}\cos(\arg z/\kappa)}
 \tag{5}
\]
with either limiting argument at the negative real axis.

Now choose \(R=R_j\). For \(v=\pi-\theta\ge0\) near the upper endpoint,
\[
 s_{-1}-s_0=-2i R_j q\, e^{-iv/\kappa}
 =-2R_j q\sin(v/\kappa)-2i j\pi\cos(v/\kappa).
\]
If \(0\le v\le R_j^{-2/3}\), the imaginary part differs from \(-2j\pi\) by \(O(R_j^{-1/3})\), hence \(\Re e^{s_{-1}-s_0}\ge0\) for large \(j\). For larger \(v\) in this fixed neighborhood, the real part is \(\le-C R_j^{1/3}\), so the exponential is uniformly negligible. The lower endpoint behaves by conjugation. Thus on the full circle \(|z|=X_j\), for large \(j\),
\[
 \Re\big(\kappa E(z)e^{-s_0}\big)>1/2,\qquad
 |E(z)|\ge (2\kappa)^{-1} e^{\Re s_0}.
 \tag{6}
\]
The argument change of \(\kappa E(z)e^{-s_0}\), parameterized by \(\theta\) from \(-\pi\) to \(+\pi\), is zero: it stays in the right half-plane and its endpoints coincide, since \(s_0\) has endpoint imaginary parts \(\pm j\pi\) and equal real parts, and \(E\) takes the same value at the identical negative-axis point. The argument change of \(e^{s_0}\) is \(2R_j q=2j\pi\). By the argument principle \(E\) has exactly \(j\) zeros, with multiplicity, inside this circle. This directly controls the possible indexing offset in the asymptotic zero count; no assumption about the number of early zeros is needed.

Finally the correction in (1) is \(o(e^{\Re s_0})\) uniformly there. By (5), dividing by \(e^{\Re s_0}\) its absolute value is at most
\[
 C_\kappa\int_0^\infty
 \exp(-(1-e^{-u/\kappa})pR_j)\,d|\eta|(u)\longrightarrow0.
\]
Use dominated convergence and the fact that \(\eta\) is absolutely continuous, hence has no atom at zero. By (6), Rouché gives exactly \(j\) zeros of \(F\) inside \(|z|=X_j\) for sufficiently large \(j\). The \(j\) strict sign intervals (4) exhaust this count, proving all zeros are real negative and simple. Stirling gives order \(1/\kappa<1\), so the genus-zero Hadamard product with positive constant is LP+; Pólya–Schur proves the multiplier property.

## 5. Endpoints, larger gaps, and original dilation

If \(\kappa=2\), (1) holds with \(E(-z^2)=\cos z\), and \(\|\eta\|_{\rm TV}\le\sqrt3-1<1\). For \(F(-z^2)/A\) the reference is \(\cos z\), perturbation \(\int\cos(e^{-u/2}z)\,d\eta(u)\). On each vertical side \(\Re z=\pm j\pi\), reference modulus \(\cosh y\) dominates the perturbation bounded by \(\|\eta\|_{\rm TV}\cosh y\). On the horizontal sides \(|\Im z|=j\pi\), reference modulus at least \(\sinh(j\pi)\) dominates for all sufficiently large \(j\). Rouché gives exactly \(2j\) zeros inside the square, and strict alternating real signs at \(z=k\pi\) plus evenness exhaust them as simple real zeros. Thus \(F\) has only simple negative zeros as claimed. This also supplies a separate proof of the one-numerator unit-gap result for \(a\ge1/4\).

For any \(\delta\ge1\), write \(\delta=\delta_0+m\), integer \(m\ge0,\ 1\le\delta_0<2\). The ratio in A telescopes into its initial gap-\(\delta_0\) ratio and \(m\) successive unit-gap ratios with numerator slopes \(a+\delta_0+i\ge1/4\). All are multiplier sequences; the pointwise product is one by composition. This proves A. For \(a=0\), reciprocal gamma Euler products prove multiplier status, as classical Laguerre's theorem also does.

For B, \(\alpha=0\) gives the constant sequence 1. For \(\alpha\ge1\), take \(a=2\alpha\ge1/4,\ \delta=\alpha\ge1\) in A. To exclude every \(0<\alpha<1\), the [exact subcritical-gap theorem of A118](parameter-boundary-agent118.md), blob ee62a9926f51773ae22095e50c757cda494180f8, applies: ratio \(c/a=3/2\) is not integral, so a pole survives and the sequence cannot be LP+. We include the specialized negative-axis argument for completeness.

Let \(a=2\alpha,\ c=3\alpha\), \(f\) as in section 2. For \(x>0\), \(0<\sigma<1/a\), the Mellin–Barnes identity is
\[
 f(-x)=\frac{1}{2\pi i}\int_{\sigma-i\infty}^{\sigma+i\infty}
      \frac{\Gamma(s)\Gamma(1-as)}{\Gamma(1-cs)}x^{-s}\,ds.
\]
Uniform vertical Stirling on any fixed finite real strip away from poles gives a polynomial in \(1+|\Im s|\) times \(e^{-\pi(1-\alpha)|\Im s|/2}\). For the identity, shift left to \(\Re s=-T\), \(T=N+1/2\); the poles of \(\Gamma(s)\) crossed give the first \(N+1\) series terms. Reflection and uniform right-half-plane Stirling with \(t=-s=T-iy\) bound the remaining integral in absolute value by the integral of
\[
 C x^T e^{(\kappa+\log(a^a/c^c))T} T^{-\kappa T-1/2}
  e^{-\pi(1-\kappa/2)|y|},\qquad \kappa=1+\alpha<2 .
\]
For this estimate use \(|\sin\pi s|=\cosh(\pi y)\) and
\(\Re(t\log t)=T\log|t|-(\Im t)\arg t\ge T\log T-\pi|y|/2\).
The bound tends to zero after integration as \(N\to\infty\), proving the identity. Next shift right across \(s_0=1/a\) to any fixed line \(s_0<\sigma_1<2/a\). The first pole of \(\Gamma(1-as)\) is not canceled since \(1-cs_0=-1/2\). The residue is nonzero and the new integral is \(O(x^{-\sigma_1})\) by vertical exponential decay. Thus \(f(-x)=C_0 x^{-s_0}+O(x^{-\sigma_1})\), \(C_0\ne0\). It has only finitely many negative real zeros, by this eventual fixed sign and analyticity with \(f(0)=1\), yet decays nontrivially at an algebraic rate. A positive-coefficient LP+ function with finitely many zeros is an exponential \(e^{\lambda z}\), \(\lambda\ge0\), times a polynomial; on the negative axis it cannot have this asymptotic. This excludes every \(0<\alpha<1\), completing the exact original dilation answer.

For C set \(t=a+b+1\ge1\). Write
\[
 \frac{\Gamma(ak+1)\Gamma(bk+1)}{\Gamma(ck+1)}
 =\frac{\Gamma(ak+1)\Gamma(bk+1)}{\Gamma(tk+1)}
  \cdot\frac{\Gamma(tk+1)}{\Gamma(ck+1)}.
\]
The first factor is the complete unshifted real unit-gap theorem and the second is A since \(c-t\ge1\). Composition proves the claim. A and B do **not** rely on the two-numerator unit-gap theorem.

## 6. Evidence, limitations, and priority

[RealGap51.lean](../sims/RealGap51.lean), exact blob 65e8d3481af49e28604c772752b023676953daab, checks six strict scalar declarations in Lean 4.36.0-rc2: lower-amplitude identity and inequality, upper identity, Taylor lower bound on \(e\), rational norm margin and endpoint arithmetic; three use only standard Lean axioms, three are axiom-free. The gamma and complex analysis are prose.

Source: p.122 was checked against the exact journal paper PDF and its rendered page. Scoped searches on 2026-12-12 for Craven–Csordas dilation, gamma \(2\alpha/3\alpha\) multiplier sequence, and Fox–Wright real slope scaling found the 2006 source and the recent Lucas arXiv:2612.02702 \(m=3\) case of the different Conjecture 3.17, not the exact p.122 classification. The classical real-zero theorem for Mittag–Leffler \(E_{\kappa,1}\), \(\kappa\ge2\), is cited in the original paper; it alone does not establish (1) or its perturbed zero count. The current proof establishes the needed count independently. These searches are not a definitive novelty clearance; external priority and two independent mathematical reviews are pending. The separate Kabluchko–Marynych Le Roy result (arXiv:2611.40129, submitted 29 Nov 2026) found in the search concerns factorial powers, not the present ratio; it is not used. No new **verified** count is claimed. The complete source question B is submitted for candidate status, and A/C are companion advances. Remaining unshifted noninteger gaps \(1<\delta<2\) with both slopes positive (and one slope below 1/4 in A) and general shifts \(d>0\) require further work.
