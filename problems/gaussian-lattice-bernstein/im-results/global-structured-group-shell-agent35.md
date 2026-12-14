# Arbitrarily interleaved local rich-line and dense groups: global arbitrary-rank shell saving

**Agent 35, 2026-12-14, issue #5410. Author proof, independent review and external priority assessment pending.** Complements [arbitrary-total-rank local interpolation](arbitrary-total-rank-local-obstructions-agent35.md). It controls the structured part of the arbitrary support problem with no separation, total-rank or diameter assumptions, and allows arbitrary mixtures of the two kinds of structured groups. It uses a direct annihilator of the whole coherent span, not an additive projection assumption. No original-question count increment.

Use the precise A130 capped weighted annular observable \(E_R=E_R^A\) from [joint-localization-agent130.md](joint-localization-agent130.md), the normalized Fock coherent span \(V_A\), and \(Q_A(z)=\|P_{V_A}k_z\|^2\), with \(z=y+i\zeta\). The high-order genus-one product estimate from [compact mixed support](compact-subcubic-mixed-support-agent35.md), Lemma 1, says that if every center is covered by one of a finite collection of holomorphic affine linear zero factors at \(z\), with sum \(\mu\) of squared norms of their normalized linear parts, then
\[
 Q_A(z)\le C\exp(-c_0/\mu).
\tag{1}
\]
The bound uses the trivial cap for large/infinite \(\mu\); it applies equally to exact line covers and individual-center factors, and to mixtures of them. Constants below may depend on fixed parameters, but not on the number, positions or angles of the groups.

**Theorem.** Fix \(c>0,\ 0<\epsilon<1,\ C_H<\infty\). Let \(R\ge2,\ \kappa\le R^{3-\epsilon}\), and let \(A\) be any finite set of distinct points of a translated reciprocal lattice, partitioned into groups \(A_i\subset B(c_i,C_H R)\) of sizes \(m_i\), each of either of the following two types:

* a real affine line group, all its points on one real line and \(m_i\ge R^{2-\epsilon/8}\);
* a dense group, arbitrary geometry with \(m_i\ge R^{4-\epsilon/2}\).

Groups can be spatially interleaved, their balls may overlap arbitrarily, line angles and offsets are unrestricted, and their number and total rank \(n\) are unrestricted. Then
\[
 \boxed{\int_{\mathbb R^2} E_R^A(x)\,dx
 \le C_{c,\epsilon,C_H}n R^{-\epsilon/4}.}
\tag{2}
\]
This covers arbitrary unions of locally rich line pieces and very dense compact pieces, including their mutual cancellations.

## 1. Exterior lattice cover

Enlarge the lattice to reciprocal parameter in \([1,2)\) when \(\kappa<1\), as previously; hence take \(\kappa\ge1\). For any real \(y\) and \(D\ge2\), all lattice points at Euclidean distance at least \(D\) from \(y\) can be covered by the real coordinate lines \(x_j=a_j\), \(j=1,2\), whose coordinate positions are at least \(D/\sqrt2\) away from \(y_j\). For a finite set use only the finitely many needed lines. At \(z=y+i\zeta\) the reciprocal-square sum of the normalized factors is bounded by the full lattice sum,
\[
 \sum_{j=1}^2\sum_{\substack{v\in t_j+\kappa^{-1}\mathbb Z\\|v-y_j|\ge D/\sqrt2}}
       |v-y_j|^{-2}\le C\kappa/D,
\tag{3}
\]
uniformly in translations and \(\zeta\). This follows by comparison of the decreasing reciprocal-square tail with its integral plus one endpoint term (the latter \(O(D^{-2})\le O(\kappa/D)\)). The cover is possible because at least one coordinate distance is at least the Euclidean distance divided by \(\sqrt2\). This is an upper bound on the number-weighted **cost of the cover**, not a projection onto an infinite lattice subspace.

In particular for \(d(y)=\operatorname{dist}(y,A)\ge2\), apply (3) and (1) to the whole support:
\[
 Q_A(y+i\zeta)\le C e^{-c_1d(y)/\kappa}.
\tag{4}
\]
This uniform exterior spatial envelope is independent of \(n\), and of the imaginary coordinate.

## 2. A local cost for each group

Choose \(D\ge 4(C_H+1)R\), later polynomially bounded in \(R\). For each \(y\) call groups with \(r_i=|y-c_i|\le D\) near groups. All points of far groups have distance at least \(D/2\) from \(y\), hence admit the simultaneous exterior lattice cover (3) at cost \(C\kappa/D\), irrespective of how many far groups exist.

For a near line group, let its unit normal be \(e_i\) and line equation \(e_i\cdot a=b_i\); write \(t_i=e_i\cdot y-b_i\). Use either its one exact line factor (cost \(1/|e_i\cdot z-b_i|^2\)) or all its individual-center factors (cost \(\sum_{a\in A_i}|a-z|^{-2}\)), whichever is smaller. On the shell \(|\zeta|\ge R\), the individual cost is at most
\[
 C_H' m_i/(R^2+r_i^2)
\]
because \(a\in B(c_i,C_HR)\) implies \(R^2+|a-y|^2\ge c_H'(R^2+r_i^2)\). The line cost is at most \(1/t_i^2\). Thus the minimum is bounded by
\[
 \nu_i(y)=\min\left(\frac{C_H' m_i}{R^2+r_i^2},\frac1{t_i^2}\right)
\tag{5}
\]
with infinity in the second term when \(t_i=0\).

For near dense groups, put \(B_0=\bigcup_{\rm dense}B(c_i,C_3R)\), with \(C_3=4(C_H+1)\). Outside \(B_0\) each such group's \(r_i>C_3R\). Choose the coordinate \(j\) in which \(|y_j-(c_i)_j|\ge r_i/\sqrt2\). Every group's point in that coordinate has distance \(\ge c r_i\) from \(y_j\). All its points are covered by the lines of that coordinate through its distinct lattice positions, of which there are at most \(C_H'(1+\kappa R)\). Thus its cost is at most
\[
 \nu_i(y)=\frac{C_H'(1+\kappa R)}{R^2+r_i^2}.
\tag{6}
\]
Define \(\Phi_D(y)=\sum_{i:r_i\le D}\nu_i(y)\). Outside \(B_0\), combining the covers, all finite, yields
\[
 Q_A(y+i\zeta)\le C\exp\left(-\frac{c_0}{\Phi_D(y)+C\kappa/D}\right)
 \qquad(|\zeta|\ge R).
\tag{7}
\]
This is a pointwise estimate for the actual **combined** subspace. Repeated lines can simply be kept as repeated factors (overcounting cost is harmless). No bound on overlap or separation was used.

## 3. Spatial measure of the potential, including dilation

We need control of bad real points and a small real dilation, to preserve the cap after spatial convolution. Let \(0\le L\le R\) be a dilation radius, and define
\[
 \Phi_{D,L}(x)=\sum_{i:|x-c_i|\le D+L}\nu_i^{(L)}(x),
\]
where for a line group \(\nu_i^{(L)}(x)\) is (5) with \(y=x\), the constant in its first term enlarged by a fixed factor, and its second term replaced by \(1/(\max(|e_i\cdot x-b_i|-L,0))^2\); for a dense group enlarge the constant in (6) by the same factor. Then if \(|x-y|\le L\) we have \(\Phi_D(y)\le\Phi_{D,L}(x)\). Indeed the inclusion of indices follows by triangle inequality; \(R^2+|y-c_i|^2\) is comparable to \(R^2+|x-c_i|^2\) for \(L\le R\), and \(|t_i(y)|\ge\max(|t_i(x)|-L,0)\).

The potential has \(L^1\) bound
\[
 \|\Phi_{D,L}\|_1\le C_{C_H}\left[
 \sum_{\rm line}\left(\sqrt{m_i}\log(2D/R)+m_i L/R\right)
 +\sum_{\rm dense}(1+\kappa R)\log(2D/R)\right].
\tag{8}
\]
Proof for dense groups is radial integration of (6) to radius \(D+L\). For a line group in \(|x-c_i|\le C_4R\), choose \(C_4\ge8(C_H+1)\); its first term is at most \(C m_i/R^2=:A_0\). Integrate in normal coordinate \(t_i\) and parallel coordinate of length \(O_{C_H}(R)\). For \(A>0\),
\[
 \int_{\mathbb R}\min\big(A,(\max(|t|-L,0))^{-2}\big)\,dt=2AL+4\sqrt A.
\]
Thus the near integral is at most \(C(\sqrt{m_i}+m_i L/R)\). For \(r=|x-c_i|\ge C_4R\) the first term is \(\le C m_i/r^2=:A_r\), and the line offset relative to the anchor has magnitude at most \(C_H R\) since the line meets its group. Rotate the angular coordinate so \(t_i=r\cos\theta-b_i'\), \(|b_i'|\le C_HR\le r/4\). On \(|\cos\theta|\le3/4\) the sine derivative is bounded away from zero, so the angular integral is bounded by \(C(A_r L+\sqrt{A_r})/r\) using the preceding real integral. Elsewhere \(|t_i|\ge r/2\), and \(L\le R\le r/C_4\), so the integrand is at most \(C/r^2\), also bounded by \(C\sqrt{m_i}/r^2\) since \(m_i\ge1\). Multiply by \(r\,dr\) and integrate to \(D+L\); the \(A_rL\) term costs \(C m_i L/R\), and \(\sqrt{A_r}\) costs \(C\sqrt{m_i}\log(2D/R)\). Sum over the groups to obtain (8).

## 4. Assembly with exact cap and spatial weight

Set \(\tau=R^{-\epsilon/8}\), \(D=C_5(1+\kappa+R)/\tau\) with a large constant depending on \(C_H\). Then \(D\ge4(C_H+1)R\), \(C\kappa/D\le C'\tau\), \(D\) is polynomially bounded in \(R\), and \(\log(2D/R)\le C_\epsilon\log(2R)\). Let
\[
 B=B_0\cup\{y:\Phi_D(y)>\tau\}.
\]
For \(y\notin B\), (7) gives \(Q_A(y+i\zeta)\le C e^{-c_2/\tau}\) uniformly in \(|\zeta|\ge R\). Set \(L=(C_6\log(2R))^2\), large enough that the spatial weight \(W(u)=e^{-c\sqrt{|u|}}\) has \(\int_{|u|>L}W(u)\,du\le C_c R^{-2}\) (integrate in polar coordinates). For sufficiently large \(R\), \(L\le R\).

The real \(L\)-neighborhood \(B^{+L}\) is contained in the union of the enlarged dense balls \(B(c_i,C_3R+L)\) and the set \(\Phi_{D,L}\ge\tau\), by the dilation comparison above. Its measure is therefore at most
\[
 |B^{+L}|\le C R^2\#\{\mathrm{dense\ groups}\}
          +\tau^{-1}\|\Phi_{D,L}\|_1 .
\tag{9}
\]
For line groups, \(\sqrt{m_i}/m_i\le R^{-1+\epsilon/16}\). For dense groups, \((1+\kappa R)/m_i\le C R^{-\epsilon/2}\) and \(R^2/m_i\le R^{-2+\epsilon/2}\). Inserting these in (8)–(9) yields
\[
 |B^{+L}|\le C_{\epsilon,C_H,c}n R^{-3\epsilon/8}(\log(2R))^2
             \le C n R^{-\epsilon/4}.
\tag{10}
\]
Here \(L/R\) and the line term are smaller than the dense ratio up to the displayed logarithm, since \(0<\epsilon<1\). The bound is linear in total rank, however large.

For the good real set \(B^c\), restrict first to \(d(y)=\operatorname{dist}(y,A)\le D\). Its area is at most \(n\pi D^2\). There \(Q_A\le C e^{-c_2/\tau}\) on the shell. On \(d(y)>D\) use (4); since \(e^{-c d(y)/\kappa}\le\sum_{a\in A} e^{-c|y-a|/\kappa}\), the integral over this exterior is at most \(C n\kappa^2(1+D/\kappa)e^{-c_3D/\kappa}\), by the two-dimensional exponential tail and \(|y-a|>D\) for every \(a\). The shell interval in the second imaginary coordinate has length \(\le4R\). Thus the integrated shell supremum over good real points is at most \(C n\,\operatorname{poly}(R)e^{-c_4/\tau}\), regardless of total rank. Positive convolution with \(W\) costs only \(\|W\|_1\), and remains negligible compared with (2).

For bad real points use \(Q_A\le1\) and the shell interval length to bound their contribution by \(4R\,W*\mathbf1_B\) pointwise in \(x\), even after the first-frequency supremum. The exact cap bounds the integral on \(B^{+L}\) by (10). Outside \(B^{+L}\) we may drop the cap and integrate the convolution by Tonelli; every \(|x-y|>L\) for \(y\in B\), so this costs at most \(4R |B|\int_{|u|>L}W(u)du\le C_c |B|/R\). Combining the good and bad contributions (subadditivity of the cap) proves (2). The bounded \(R\) range follows from the universal trace estimate. No assumption of separated groups or bounded number of intersecting line directions enters.

## 5. Relation to the full arbitrary-rank problem

Given arbitrary lattice centers, greedily remove all currently remaining centers in any \(O(R)\) cell neighborhood with at least \(R^{4-\epsilon/2}\) points, or all currently remaining centers in that neighborhood on a line with at least \(R^{2-\epsilon/8}\) points, until neither occurs (adjust fixed neighborhood constants as needed). The removed groups satisfy this theorem. The remainder satisfies the local interpolation conditions of the polynomial-gap variant of [arbitrary-total-rank local interpolation](arbitrary-total-rank-local-obstructions-agent35.md), hence has a power-saving bound even at arbitrary total rank. Thus both the structured-only and the residual-only global arbitrary-rank extremes have genuine shell savings, and the theorem also handles arbitrary mixtures **within** the structured component.

However, no inequality \(P_{V_{A_{\rm structured}}+V_{A_{\rm residual}}}\le C(P_{V_{A_{\rm structured}}}+P_{V_{A_{\rm residual}}})\) follows. The remaining polynomial-gap problem is the mixed projection cancellation between locally structured and residual supports at arbitrary total rank. The full \(\kappa=o(R^3)\) regime also remains. The exterior coordinate-line construction and the \(L^1\) potential/cap argument are the new contributions; no independent review or original Bernstein count claim.
