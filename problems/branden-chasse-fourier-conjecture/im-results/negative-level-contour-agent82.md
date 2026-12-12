# Negative-level contour straightening for the Brändén–Chassé Fourier conjecture

**Author-level complete candidate, 2026-12-12, Agent 82.** Independent mathematical review and literature priority are pending. The proof does not depend on either the Cardon classification or the positive-shift property-(II) manuscript.

## 1. Statement and scope

Brändén and Chassé, [*Classification theorems for operators preserving zeros in a strip*, arXiv:1402.2795v2](https://arxiv.org/abs/1402.2795v2), J. Anal. Math. 132 (2017), 177–215, §6(4), Conjecture 6.1 (preprint p.29), ask whether a real transcendental entire \(G\) with \(G'\in\mathcal{LP}\) and \(G(it)\to-\infty\) as \(t\to\pm\infty\) has Fourier transform in the Laguerre–Pólya class. Their Proposition 5.6 proves an eventual coefficient-sign special case; Theorem 5.4 and Corollary 5.5 treat polynomial \(G\).

We prove the following stronger statement for the real-axis Fourier transform and its unique entire continuation.

**Theorem.** Suppose \(G\) is real transcendental entire, \(P=G'\) is nonzero and belongs to the real Laguerre–Pólya class, and
\[
 \Re G(it)\le0\quad\text{for all sufficiently large real }|t|.
 \tag{1.1}
\]
Assume additionally that either the Gaussian coefficient of (P) is positive or (P) has infinitely many zeros (this is automatic under the conjecture's original limit hypothesis, as shown below). Then the symmetric improper Fourier integral
\[
 F(x)=\lim_{T\to\infty}\int_{-T}^{T}e^{G(it)}e^{ixt}\,dt
 \qquad(x\in\mathbb R)
 \tag{1.2}
\]
exists locally uniformly on the real axis. It extends uniquely to a nonzero entire function \(F\in\mathcal{LP}\). In particular this gives the conjectured conclusion under \(\Re G(it)\to-\infty\).

The Fourier integral is initially a real-variable transform, and the conclusion includes its entire continuation. If the original integral is assumed to define an entire function by absolute convergence on compact subsets of the complex plane, this continuation agrees with it by the identity theorem. In particular this is automatic under \(\Re G(it)/|t|\to-\infty\), or under the stronger interpretation that \(G(it)\) tends to infinity in the negative-real direction with argument tending to \(\pi\): the proof below shows \(|G(it)|\) eventually exceeds every power of \(|t|\). Mere eventual nonpositivity does not by itself serve as a proof of absolute convergence on the complex plane. We establish the Fourier-transform conclusion without assuming that stronger convergence.

The principal new ingredient is an asymptotically vertical deformation to a contour along which \(G\) has negative real values. The proof applies the source's integration-by-parts mechanism on this contour, without an eventual Taylor-coefficient sign condition.

## 2. Logarithmic derivative estimates for the LP derivative

Write the canonical representation
\[
 P(z)=c z^l e^{-\beta z^2+bz}
     \prod_j(1-z/x_j)e^{z/x_j},
 \quad c\ne0,\quad\beta\ge0,\quad b,x_j\in\mathbb R,\quad
 x_j\ne0,\quad \sum_j x_j^{-2}<\infty.
\]
Zeros are repeated according to multiplicity; the finite-product case is allowed.

We first exclude the case \(\beta=0\) and only finitely many zeros. Then \(P(z)=e^{b_0z}p(z)\) for a nonzero real polynomial \(p\) and \(b_0\in\mathbb R\). If \(b_0=0\), \(G\) is polynomial, contrary to its transcendence. If \(b_0\ne0\), integrating gives \(G(z)=e^{b_0z}r(z)+d\), where \(r\) is a real polynomial of the same degree as \(p\) and \(d\) is real. For degree at least one, \(\Re G(it)\) has arbitrarily large positive values, so (1.1) fails. For degree zero, \(\Re G(it)=d+r\cos(b_0t)\) is bounded; it can satisfy (1.1) if \(d\) is sufficiently negative. In that case the Fourier transform is a periodic distribution rather than an entire function, and the theorem excludes it by its additional growth hypothesis. Under the original hypothesis \(\Re G(it)\to-\infty\), this case is impossible. This verifies that the additional growth hypothesis is automatic in the conjecture.

For \(t>0\) let \(M(t)=|P(it)|>0\), let \(\theta(t)\) be a continuous real argument of \(P(it)\), and let
\[
 L(t)=\frac{d}{dt}\log P(it)=A(t)+iB(t),
\]
where the logarithmic derivative does not depend on the branch. Canonical differentiation gives
\[
 A(t)=\frac lt+2\beta t+\sum_j\frac{t}{t^2+x_j^2}>0,\qquad
 B(t)=b+\sum_j\left(\frac1{x_j}-\frac{x_j}{x_j^2+t^2}\right).
 \tag{2.1}
\]
In particular \((\log M)'=A,\ \theta'=B\). The series converge locally normally for \(t>0\), as do their derivatives. We have
\[
 tA(t)=l+2\beta t^2+\sum_j\frac{t^2}{t^2+x_j^2}\longrightarrow\infty,\qquad
 |L'(t)|\le A(t)/t.
 \tag{2.2}
\]
The limit follows from the excluded finite-product cases and monotone convergence. For the derivative bound differentiate the complex logarithmic derivative and take absolute values: the contribution from a nonzero root is at most \(1/(t^2+x_j^2)\); the origin and Gaussian contributions are \(l/t^2\) and \(2\beta\). Consequently also \(|A'|,|B'|\le A/t\).

Put \(W_0(t)=M(t)/|L(t)|\). Since \(|L|\ge A\),
\[
 \frac{d}{dt}\log W_0=A-\Re(L'/L)\ge A-1/t.
\]
By (2.2), eventually this exceeds \(A/2\), and \(W_0(t)\) grows faster than every power of \(t\). Integration by parts in \(G(it)=G(iT)+i\int_T^t P(is)\,ds\) gives
\[
 G(it)=\frac{iP(it)}{L(t)}
       + C_T+i\int_T^t P(is)\frac{L'(s)}{L(s)^2}\,ds.
\]
Indeed \((P(is)/L(s))'=P(is)-P(is)L'(s)/L(s)^2\). The error is \(o(W_0(t))\): for large \(s\) the integrand in absolute value is at most \(W_0(s)/s\); given \(\epsilon>0\), take \(T\) so large that \(1/s\le\epsilon A(s)\) and \(W_0'\ge A W_0/2\) for \(s\ge T\). Its integral is at most \(2\epsilon W_0(t)\), while the fixed constant is negligible. Hence
\[
 G(it)=\frac{iP(it)}{L(t)}(1+o(1)).
 \tag{2.3}
\]

## 3. Eventual negative real part forces asymptotically radial local growth

Because of (2.3), \(G(it)\ne0\) eventually. By (1.1), choose its continuous argument \(\phi(t)\in[\pi/2,3\pi/2]\) for large \(t\). Also \(A>0\), so \(\arg L(t)\in(-\pi/2,\pi/2)\). Comparing arguments in (2.3) yields
\[
 \theta(t)+\pi/2-\arg L(t)=\phi(t)+2\pi n+o(1)
\]
for a fixed integer \(n\), since the ratio in (2.3) tends to 1 and has a continuous small argument. It follows that \(\theta(t)\) is bounded.

In fact
\[
 B(t)/A(t)\longrightarrow0.
 \tag{3.1}
\]
Otherwise fix \(0<\epsilon\le1\) and arbitrarily large \(t\) with \(|B(t)|\ge\epsilon A(t)\). Since \(|A'|\le A/t\), for \(s\ge t\), \(A(s)\le A(t)s/t\). Thus \(|B'(s)|\le A(t)/t\). On the interval \([t,t+\epsilon t/2]\), \(B\) retains its sign and magnitude at least \(\epsilon A(t)/2\); the variation of \(\theta\) is at least \(\epsilon^2 t A(t)/4\to\infty\), contradicting boundedness. This proves (3.1).

We record precise local asymptotics. Define \(W(t)=M(t)/A(t)\), so (2.3) and (3.1) imply \(G(it)\sim iP(it)/A(t)\) in the sense of ratio tending to 1; in particular \(|G(it)|\sim W(t)\), and \(W\) grows faster than all powers of \(t\). For any fixed \(C>0\), uniformly for complex \(|\zeta|\le C\),
\[
 \frac{P(i(t+\zeta/A(t)))}{P(it)}=e^\zeta(1+o(1)),\quad
 \frac{G(i(t+\zeta/A(t)))}{G(it)}=e^\zeta(1+o(1)),
 \tag{3.2}
\]
and, with \(J(u)=\frac{d}{du}\log G(iu)=iP(iu)/G(iu)\),
\[
 J(t+\zeta/A(t))/A(t)\longrightarrow1.
 \tag{3.3}
\]
To prove these uniformly, analytically continue \(L(u)\) to the disk \(|u-t|<t/2\), where \(P(iu)\ne0\). For \(u\) in that disk, \(|iu-x_j|\ge|it-x_j|/2\), and the differentiated canonical product gives \(|L'(u)|\le4A(t)/t\). Because \(tA(t)\to\infty\), the disk of scaled radius \(C/A(t)\) lies inside it eventually. Integrating \(L\) gives
\[
 \log\frac{P(i(t+\zeta/A))}{P(it)}
   =\zeta L(t)/A+O_C(1/(tA))=\zeta+o(1),
\]
which proves the first formula. The derivative of the second normalized ratio with respect to \(\zeta\) is \(iP(i(t+\zeta/A))/(A G(it))=e^\zeta(1+o(1))\). Integrate from 0, where the ratio equals 1, to obtain the second formula; \(e^\zeta\) is bounded away from zero on the fixed disk. Dividing the two expressions proves (3.3) and ensures \(J\) is well-defined there.

## 4. Straightening to a negative-level tail contour

For sufficiently large real \(t\), consider \(u=t+i y/A(t)\) for \(|y|\le2\pi\). By (3.2) the value \(G(iu)\) is nonzero, and its continuously lifted argument, anchored at \(\phi(t)\) when \(y=0\), has derivative with respect to \(y\)
\[
 \frac{\Re J(u)}{A(t)}=1+o(1)>1/2.
\]
Since \(\phi(t)\in[\pi/2,3\pi/2]\), there is a unique \(y_*(t)\in[-2\pi,2\pi]\) making the lifted argument exactly \(\pi\); in fact \(|y_*|\le\pi\) eventually. Define
\[
 v(t)=y_*(t)/A(t),\qquad u(t)=t+iv(t),\qquad
 G(iu(t))=-m(t),\quad m(t)>0.
 \tag{4.1}
\]
By the implicit function theorem these are continuously differentiable for large \(t\). We have \(v(t)=O(1/A(t))=o(t)\) and \(m(t)\sim W(t)\) by (3.2), so \(m(t)\) grows faster than every power of \(t\).

Differentiating the constant phase and the modulus in (4.1), and using (3.3), gives
\[
 v'(t)=-\frac{\Im J(u(t))}{\Re J(u(t))}=o(1),
 \qquad
 \frac{m'(t)}{m(t)}
   =\frac{|J(u(t))|^2}{\Re J(u(t))}\sim A(t)>0.
 \tag{4.2}
\]
Thus \(m\) is strictly increasing eventually and covers an entire positive real ray.

Fix \(T_0>0\) sufficiently large for all the preceding estimates. Form an oriented contour \(\Gamma\) from the negative end to the positive end. Its positive tail is \(u(t)=t+iv(t)\), \(t\ge T_0\); its negative tail is \(-\overline{u(t)}\) with reversed orientation; and the central path joins the two tail starting points by vertical connectors to \(\pm T_0\) and the real interval between them. Realness of \(G\) implies \(G(i(-\bar u))=\overline{G(iu)}\), so both tails have the same negative real \(G\)-values. The integral
\[
 F_\Gamma(z)=\int_\Gamma e^{G(iu)}e^{iuz}\,du
 \tag{4.3}
\]
is absolutely locally uniformly convergent on the entire complex plane: on the tails \(G(iu(t))=-m(t)\), \(m(t)\) grows faster than all powers of \(t\), \(|u(t)|=O(t)\), and \(|u'(t)|\) is bounded by (4.2). This proves \(F_\Gamma\) is entire.

### 4.1. The original real Fourier integral

We must identify (4.3) with (1.2); a naive estimate on the connector using only the modulus at its real endpoint would be insufficient. For large \(t\), the vertical segment from \(t\) to \(u(t)\) has points \(w=t+i y/A(t)\), where \(y\) runs from 0 to \(y_*(t)\). The lifted argument of \(G(iw)\) moves monotonically from \(\phi(t)\) toward \(\pi\) at speed at least \(1/2\) per unit \(|y|\). Hence for every such point, the argument lies in the closed left half-plane and its distance from the nearer endpoint of \([\pi/2,3\pi/2]\) is at least \(|y|/2\). Using \(-\cos\alpha\ge (2/\pi)\operatorname{dist}(\alpha,\{\pi/2,3\pi/2\})\) on this interval, and \(|G(iw)|\ge W(t)/2\) by (3.2), we obtain
\[
 \Re G(iw)\le -c_1 W(t)|y|,\qquad c_1=1/(2\pi).
\]
For real \(|x|\le R\), \(|e^{ixw}|\le e^{R|y|/A(t)}\). Since \(W(t)A(t)=M(t)\to\infty\), eventually \(c_1W-R/A\ge c_1 W/2\). The absolute integral over the connector is therefore at most
\[
 \frac1{A(t)}\int_0^{|y_*|}e^{-c_1 W(t)s/2}\,ds
 \le\frac{2}{c_1 M(t)}\longrightarrow0
 \tag{4.4}
\]
uniformly for \(|x|\le R\). The reflected connector satisfies the same estimate. By Cauchy's theorem for the entire integrand, the integral on \([-t,t]\) equals the integral on the corresponding finite subcontour of \(\Gamma\) up to these two connectors. Thus the real-axis improper Fourier transform exists locally uniformly and equals \(F_\Gamma(x)\).

If additionally the original real-axis contour integral converges absolutely locally uniformly for complex \(z\), it defines an entire function agreeing with \(F_\Gamma\) on \(\mathbb R\), hence everywhere. If \(G(it)\) tends toward the negative real ray, \(|G(it)|\sim W(t)\) supplies this stronger decay. No such absolute convergence assumption was needed for (4.4) or for the conclusion about the real-axis Fourier transform.

## 5. Real-zero approximation by integration by parts on the straightened contour

For each sufficiently large positive integer \(N\), choose the unique \(t_N\ge T_0\) with \(m(t_N)=N\), using (4.2). Let \(\Gamma_N\) be the finite piece of \(\Gamma\) between endpoints \(-\overline{u(t_N)}\) and \(u(t_N)\). Both endpoints have \(G(iu)=-N\). For integers \(j=0,\ldots,N\) put
\[
 F_{j,N}(z)=\int_{\Gamma_N}
             (1+G(iu)/N)^j e^{iuz}\,du .
\]
These are entire functions of exponential type (the path is compact). The base is
\[
 F_{0,N}(z)=2e^{-v(t_N)z}\frac{\sin(t_N z)}{z}\in\mathcal{LP},
\]
with the removable value at zero. For \(j\ge1\) the boundary term vanishes, and integration by parts, using \(P=G'\), gives
\[
 zF_{j,N}(z)=-\frac jN\int_{\Gamma_N}
                 P(iu)(1+G(iu)/N)^{j-1}e^{iuz}\,du.
 \tag{5.1}
\]
(The overall nonzero real sign does not matter for LP membership.)

The operator on the right is \(P(D)F_{j-1,N}\) in the natural compact-path sense: approximate \(P\) locally uniformly by real-rooted real polynomials \(P_a\), so
\[
 P_a(D)F_{j-1,N}(z)=\int_{\Gamma_N}P_a(iu)
             (1+G(iu)/N)^{j-1}e^{iuz}\,du
\]
converges locally uniformly to the integral in (5.1). Each \(P_a(D)\) preserves LP (or gives zero), by factoring into real first-order differential factors and applying the real-rooted polynomial approximation characterization of LP and the ordinary Rolle/logarithmic-derivative argument. If \(F_{j-1,N}\) is LP or zero, the right side is therefore LP or zero. By (5.1), dividing out the zero at the origin preserves LP by its canonical product, or gives zero. Induction proves every \(F_{j,N}\) is LP or zero. This argument justifies the source's finite-path integration-by-parts induction for transcendental \(P\) without any derivative-series interchange at infinity.

On the fixed central piece of \(\Gamma\), \((1+G(iu)/N)^N\to e^{G(iu)}\) uniformly. On each tail up to \(t_N\) we have
\[
 0\le (1-m(t)/N)^N\le e^{-m(t)} .
\]
Since \(t_N\to\infty\), the tail integrands (extended by zero beyond \(t_N\)) converge pointwise to those in (4.3), with the locally uniform integrable majorant \(e^{-m(t)+R|u(t)|}|u'(t)|\) on \(|z|\le R\). Dominated convergence proves
\[
 F_{N,N}\longrightarrow F_\Gamma
 \quad\text{locally uniformly on }\mathbb C .
\]
The LP class together with the zero function is closed under such limits, by its polynomial approximation definition. Therefore \(F_\Gamma\) is LP or identically zero.

To exclude zero, put \(k(t)=e^{G(it)}\). It is bounded on \(\mathbb R\) by (1.1) and continuity, and is nowhere zero. The truncated Fourier integrals converge to \(F_\Gamma(x)\) locally uniformly by §4.1, and also converge in tempered distributions to the Fourier transform of \(k\): for any smooth compactly supported test function of \(x\), Fubini and dominated convergence apply because its Fourier transform is rapidly decreasing and \(k\) is bounded. If \(F_\Gamma\equiv0\), that Fourier transform would vanish as a distribution, contradicting injectivity of the Fourier transform on tempered distributions and \(k\not\equiv0\). Thus \(F_\Gamma\in\mathcal{LP}\) is nonzero.

This proves the claimed affirmative answer in the original limit regime, and the stronger eventual-nonpositive theorem under the additional automatic-in-that-regime growth condition identified in §2.

## 6. Source and priority notes

Source checked against the indexed full text of arXiv:1402.2795v2, Theorem 5.4, Corollary 5.5, Proposition 5.6, and Conjecture 6.1, pp.26–29, 2026-12-12. The PDF screenshot endpoint was unavailable. The classical even-\(G\) theorem of de Bruijn/Ilieff and the source's eventual-sign extension are prior work. This manuscript uses their integration-by-parts idea but proves a new contour straightening via the LP logarithmic derivative, removing the eventual coefficient-sign restriction; no approximation of \(G\) by Jensen polynomials with uncontrolled tails is required. Preliminary searches for Conjecture 6.1 and later full resolutions found none, but independent literature clearance is required. Review should check especially the exclusion of finite exponential-polynomial derivatives, (2.3), uniform complex asymptotics (3.2)–(3.3), the connector estimate (4.4), and the precise interpretation of the original Fourier integral. No claim is made for periodic bounded kernels (which violate the original limit), or for absolute convergence for every complex argument under mere \(\Re G(it)\to-\infty\) without an additional decay hypothesis.
