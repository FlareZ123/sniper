# Logarithmic density gap, supercritical ranks, and all compact ranks

**Agent 35, 2026-12-14, issue #5410. Author proof, independent review and external priority assessment pending.** Improves [global bandlimited localization](global-subcubic-bandlimited-localization-agent35.md) using componentwise projective interpolation and the 2024 Binyamini–Cluckers–Novikov affine-curve bound. Uses the cap to handle arbitrarily many compactly supported centers. No original-question count increment.

**Theorem A (global, near-critical).** Fix \(c>0,\ p>2,\ 0<\alpha<1,\ C_0<\infty\). For any arbitrary real support on a translated reciprocal lattice with \(R\ge2,\ n\le C_0R^{3-\alpha},\ \kappa\le R^3/(\log(2R))^p\), the exact A130 capped weighted shell occupancy satisfies
\[
 \boxed{\int E_R\le C_{c,p,\alpha,C_0}\,n(\log(2R))^{-(p-2)/4}.}
\tag{A}
\]
There is no diameter or geometry condition.

**Theorem B (all compact ranks, polynomial gap).** Fix \(c>0,\ 0<\epsilon<1,\ C_H<\infty\). For any finite support on a translated reciprocal lattice contained in a real ball of radius \(H\le C_HR\), with \(\kappa\le R^{3-\epsilon}\), **without any bound on \(n/R^2\)**,
\[
 \boxed{\int E_R\le C_{c,\epsilon,C_H}\,n R^{-\epsilon/32}.}
\tag{B}
\]
Both retain the precise observable of [A130](joint-localization-agent130.md).

## 1. Componentwise projective interpolation

For any finite set \(S\) of \(m\ge1\) distinct affine points in \(\mathbb C^2\), there exists a reduced plane curve of degree \(D\le\lceil\sqrt{2m}\rceil+1\) containing it, by dimension count on degree-at-most-\(D\) polynomials and deleting repeated factors. Let \(C_i\) be its irreducible components of degrees \(e_i\), and \(m_i=|S\cap C_i|\). Full interpolation is possible at degree
\[
 d\le D+\max_i\lceil m_i/e_i\rceil .
\tag{1}
\]
For the proof use standard projective-curve Serre duality, including singular integral plane curves. On the projective closure of a component of degree \(e\), let \(Z'\) be any reduced finite subscheme of \(l\) points. Its ideal sheaf is torsion-free rank one. The degree of \(\mathcal I_{Z',C}(t)\), defined by Euler characteristic difference from \(\mathcal O_C\), is \(et-l\). The dualizing sheaf of an integral plane curve is \(\omega_C=\mathcal O_C(e-3)\) of degree \(e(e-3)\). If \(t\ge\lceil l/e\rceil+e-2\), then \(et-l>e(e-3)\). Every nonzero homomorphism \(\mathcal I_{Z',C}(t)\to\omega_C\) would be injective (torsion-free rank one on an integral curve) with finite-length cokernel, forcing the opposite degree inequality. Thus the Hom vanishes; projective-curve Serre duality gives \(H^1(C,\mathcal I_{Z',C}(t))=0\). The ideal exact sequence shows surjectivity of restriction of \(H^0(C,\mathcal O_C(t))\) to \(Z'\); restriction from plane polynomials onto this space is surjective by the plane hypersurface sequence and \(H^1(\mathbb P^2,\mathcal O(k))=0\) for every integer \(k\). Hence degree-\(t\) polynomials interpolate arbitrary values on the \(l\) affine points. For these classical duality and adjunction facts, see Hartshorne, *Algebraic Geometry*, III.7 (duality, hypersurface computation of dualizing sheaf), IV.1 (curve Riemann–Roch). This uses top-degree duality for coherent sheaves, not just smooth-curve line-bundle duality.

Process the components in any order. Given a polynomial correct on all earlier components' sample points, add a correction divisible by the product of their equations. At the remaining points on the current component this product is nonzero, and the required correction values divided by it are arbitrary. Interpolate these by the preceding integral-component result at degree at most \(\lceil m_i/e_i\rceil+e_i-2\) (use zero correction when no remaining points). The earlier equation product has degree at most \(D-e_i\). Hence total degree is at most (1). Intersection points are already correct when the later component is processed.

For \(S\subset\mathbb Z^2\cap[-Z,Z]^2\), \(Z\ge2\), let \(L_S\) be its largest collinear count. By the [uniform log-free conic bound](log-free-conic-analytic-packing-agent35.md), irreducible complex conics have \(m_i\le C\sqrt Z\): if not proportional to a real equation, intersect with the conjugate and apply Bezout, giving at most four real points; otherwise apply the uniform bound. For higher degrees use the following **prior theorem**, not new here:

G. Binyamini, R. Cluckers and D. Novikov, *Bounds for Rational Points on Algebraic Curves, Optimal in the Degree, and Dimension Growth*, IMRN 2024, 9256–9265, DOI [10.1093/imrn/rnae034](https://doi.org/10.1093/imrn/rnae034), Theorem 2, inequality (27) in the [accepted manuscript](https://cris.iucc.ac.il/ws/portalfiles/portal/1259762937/gb_InterMathResNotices_BoundsforRationalPoints_AM_2023.pdf): for an integral affine curve of degree \(e\) over a subfield of \(\mathbb C\), the integer point count in the box is \(\le C e^2 Z^{1/e}(\log Z)^{a_0}\) with absolute exponent \(a_0\) and dimension-two constant. This improves the degree dependence of CCDN20.

For \(3\le e\le D\), \(eZ^{1/e}\) is decreasing up to \(\log Z\) and increasing thereafter. Its maximum on \([3,D]\) is at an endpoint and is \(\le C(Z^{1/3}+D)\): if \(D\le\log Z\) it is bounded by the first endpoint, otherwise \(Z^{1/D}\le e_{\rm Euler}\). A line component has \(m_i\le L_S\) (a complex line not proportional to a real equation contains at most one real point). Thus (1) gives the sharpened local interpolation degree
\[
 \boxed{d\le C[L_S+\sqrt Z+
 (\sqrt{m+1}+Z^{1/3})(\log(2Z))^{a_1}],}
\tag{2}
\]
where \(a_1\) is absolute. Removing the auxiliary-degree multiplier on the conic term is essential for the logarithmic gap; BCN24's quadratic degree dependence is essential for near-\(R^4\) compact rank. No priority claim for (1) as an algebraic-geometric result.

## 2. General parameter form of preceding bandlimited argument

Reuse [global bandlimited localization](global-subcubic-bandlimited-localization-agent35.md), Sections 2–4, with cells of side \(h'=\lceil\kappa R\rceil/\kappa\in[R,2R]\) and its fixed-radius scaled neighborhoods. Assume \(\kappa\ge1\) by lattice enlargement if needed. Greedily select a line with at least \(L_*\) currently remaining points in some neighborhood and remove all currently remaining points on it globally. Here \(L_*\to\infty\). Selected number \(J\le n/L_*\); every residual neighborhood has \(L_S\le L_*\), \(m\le n\), integer box radius \(Z\le C(1+\kappa R)\). Use (2) to bound its interpolation degree \(d\).

Choose \(s\to\infty,\ s=o(R^2)\), with
\[
 d+J+\log(n+2)=O(s),\qquad (d+J)\log(2+\kappa R)+\log(n+2)=o(s).
\tag{3}
\]
Suppose \(n,\kappa\) are polynomially bounded in \(R\) and \(J\log(2R)=o(R^2)\). The preceding proof applies with these parameters: normalized integer line factors have numerator values nonzero integers on residual lattice points and uniform lower bound \([C(1+\kappa R)^2]^{-1}\); the singular-value estimate (4) there gives bad rank fraction
\[
 \rho\le C\frac{(d+J)\log(2+\kappa R)+\log(n+2)}s
\tag{4}
\]
after summing over bounded-overlap neighborhoods. The high-power sinc construction uses \(K=\lceil C(s+d+J+\log(n+2))\rceil=O(s)\), Fourier band radius \(O(K/h')\), producing lower projected Gram threshold \(e^{-s_*}\) on a subspace of codimension at most \(n\rho\), with \(s_*=C(s+K^2/(h')^2+\log(n+2))=O(s)\), also chosen at least \(s\). The high-band tail and choice \(T=(4s_*+4\log(n+2))^{1/2}=o(R)\) give the same comparison subspace \(V_L+\mathcal H_{\le T}\) and squared error trace \(\le ne^{-s_*}\).

The high-pass annihilator proof there only needs \(\sqrt J=o(R)\) and \(J\log(2+R+T+J)=o(R^2)\): the imaginary shift is then \(o(R)\) and differentiated cutoff polynomial cost \(\exp(o(R^2))\). These follow from the hypotheses, so its envelope persists. On the shell,
\[
 Q_A\le Q_{\rm bad}+2Q_{\rm err}
    +C\mu_A\min(1,\mu_L)+C\min(\mu_A^2,e^{-c_2R^2}).
\tag{5}
\]
The bad/error and last terms contribute at most \(C_c[n\rho+ne^{-s_*}+n^{3/2}e^{-c_2R^2/4}]\) to the integrated weighted supremum. The line-pair term has global un-capped bound \(C_c Jn\log(2R)/R\). All statements are independent of support diameter. If there are no residual points, omit bad/error/low-band steps and use the exact line and individual canonical product bounds, yielding (5) with no errors.

## 3. Global logarithmic gap and polynomially supercritical rank (Theorem A)

Let \(l=\log(2R),\ \beta=p/2>1,\ t=(\beta-1)/2=(p-2)/4\). Take \(L_*=R^2/l^\beta,\ s=R^2/l^t\) and \(h'\) as in Section 2. Since \(n\le C_0R^{3-\alpha}\),
\[
 J\le C_0R^{1-\alpha}l^\beta,\quad Z=O(R^4/l^p),\quad
 d\le C R^2/l^\beta .
\]
The other terms of (2) are polynomially below \(R^2\) times fixed logarithmic powers. For large \(R\), (3) and \(J\log R=o(R^2)\) hold, (4) gives \(\rho\le C l^{-t}\) since \(1-\beta+t=-t\). The line-pair fraction \(J\log(2R)/R\le C R^{-\alpha}l^{\beta+1}=o(l^{-t})\). Thus (5), trace estimates and cap removal give (A). Bounded \(R\) absorbed by the universal trace bound.

## 4. Compact exterior line-pair estimate using the cap

Suppose \(A\subset B(0,H)\), and every selected line meets \(A\) so \(|b_j|\le H\). Define the unweighted line-pair shell supremum
\[
 M(y)=\sup_{R\le|\eta|\le2R}\int_{R\le|(\eta,\xi)|\le2R}
          \mu_A(y+i(\eta,\xi))\min(1,\mu_L(y+i(\eta,\xi)))\,d\xi .
\]
For \(D\ge2H+2R\), we claim
\[
 \int_{|y|\ge D}M(y)\,dy\le C Jn\,\log(2D)/D.
\tag{6}
\]
Indeed for \(r=|y|\ge D,\ \mu_A\le4n/r^2\). Bound the second factor by the sum of individual line caps. Put \(v=e_j\cdot y-b_j\). If \(|(e_j)_2|\ge1/4\), the transverse frequency integral of its cap is \(\le C/(1+|v|)\), by substitution \(u=e_j\cdot(\eta,\xi)\) and extending to all real \(u\). If \(|(e_j)_2|<1/4\), then \(|(e_j)_1|\ge\sqrt{15}/4\), so \(|e_j\cdot(\eta,\xi)|\ge R/4\) on the shell with \(R\le|\eta|\). The integral is \(\le CR/(v^2+R^2)\) by the interval length bound \(4R\). Either bound is uniform in \(\eta\). At radius \(r\), rotate angle so \(v=r\cos\theta-b_j\). On \(|\cos\theta|\le3/4\) the sine derivative is bounded away from zero, giving angular integrals \(O(\log(2r)/r)\) and \(O(1/r)\), respectively, by substitution. Elsewhere \(|v|\ge r/4\), giving the same or smaller bounds since \(r\ge R\). Multiply by \(4n/r^2\), sum \(J\), integrate \(r\,dr\) from \(D\) to infinity.

For the capped weighted observable use \(W(x)=e^{-c\sqrt{|x|}}\). Inside \(|x|\le2D\), cap the line contribution at 1, costing \(4\pi D^2\). Outside, the part of \(W*M\) with \(|y|\ge D\) integrates at most \(\|W\|_1\) times (6). The part \(|y|<D\) integrates at most \(C_c e^{-c'\sqrt D}\|M\|_1\) since \(|x-y|\ge D\). Global line-pair estimate gives \(\|M\|_1\le C Jn\log(2R)/R\). Thus the capped line-pair term costs
\[
 C_c[D^2+Jn\log(2D)/D+e^{-c'\sqrt D}Jn\log(2R)/R].
\tag{7}
\]
The cap is used only for the line term; all other terms of (5) retain their trace/error bounds by subadditivity of the cap.

## 5. Compact intermediate ranks (first part of Theorem B)

Assume \(n\le R^{4-\epsilon/2},\ H\le C_HR,\ \kappa\le R^{3-\epsilon}\). Center the support ball at 0 by real translation; for local interpolation translate to the lattice origin, which changes cell positions but not any estimates. Take \(L_*=R^{2-\epsilon/8},\ s=R^{2-\epsilon/16}\). Then \(Z=O(R^{4-\epsilon})\); (2) gives \(d\le C_\epsilon R^{2-\epsilon/8}\), since \(\sqrt n\le R^{2-\epsilon/4}\) and \(\sqrt Z\le C R^{2-\epsilon/2}\). Also \(J\le n/R^{2-\epsilon/8}\le R^{2-3\epsilon/8}\). Thus Section 2 applies, \(\rho\le C_\epsilon R^{-\epsilon/16}\log(2R)\). For \(n\le R^{2+1/4}\), use the global pair bound with \(J\le R^{1/4+\epsilon/8}\le R^{3/8}\). For \(R^{2+1/4}<n\le R^{4-\epsilon/2}\), choose \(D=\sqrt n\,R^{-\epsilon/32}\), exceeding \(2H+2R\) for large \(R\). Then
\[
 D^2/n=R^{-\epsilon/16},\qquad J/D\le\sqrt n R^{-2+\epsilon/8+\epsilon/32}\le R^{-3\epsilon/32}.
\]
The capped estimate (7) divided by \(n\) is \(O(R^{-\epsilon/16}+R^{-3\epsilon/32}\log(2R))\). Combining (5), (4) and error estimates gives \(\int E_R\le C_{c,\epsilon,C_H}nR^{-\epsilon/32}\).

## 6. Very dense compact supports by a coordinate envelope

Suppose \(n>R^{4-\epsilon/2}\). Let \(X,Y\subset\mathbb R\) be the coordinate projection sets of \(A\); both cardinalities are at most \(M=\lceil2\kappa H+2\rceil\le C_{C_H}(1+R^{4-\epsilon})\) by the common lattice. The tensor inclusion \(V_A\subset V_X\otimes V_Y\) implies \(Q_A(y+i\zeta)\le Q_X(y_1+i\zeta_1)Q_Y(y_2+i\zeta_2)\). The [high-order canonical product estimate](compact-subcubic-mixed-support-agent35.md), Lemma 1, in one complex dimension (identical proof with Gaussian moment \(k!\) rather than \((k+1)!\)) gives \(Q_X(z_1)\le C\exp(-c_0\operatorname{dist}(\Re z_1,[-H,H])^2/M)\), and similarly \(Y\): the reciprocal-distance squared sum is at most \(M/\operatorname{dist}(\Re z_1,[-H,H])^2\) outside that interval; inside use the trivial bound. Hence
\[
 \sup_\eta\int_{\rm shell} Q_A(y+i(\eta,\xi))d\xi
 \le C R \exp(-c_0\operatorname{dist}(y,[-H,H]^2)^2/M)=N(y).
\]
Choose \(D=C_2(R+H+\sqrt{M\log(2R)})\) with sufficiently large constant. Inside \(|x|\le2D\) cap costs \(4\pi D^2\); outside separate \(y\) at \(D\) as in (7). The integral of \(N(y)\) over \(|y|>D\) is at most \(C R(H+M+1)^2\exp[-c_3D^2/M]\) by radial Gaussian tail since \(D\ge4H\); choose \(C_2\) so it is bounded by 1, using the polynomial bound on \(M,H\). The part \(|y|\le D\) costs at most \(C_c e^{-c'\sqrt D}\|N\|_1\), also bounded by 1 since \(\|N\|_1\le C R(H+\sqrt M)^2\) and \(D\ge R\). Therefore
\[
 \int E_R\le C_{c,C_H}[R^2+\kappa R\log(2R)] .
\tag{8}
\]
For \(n>R^{4-\epsilon/2}\) the ratio is \(O(R^{-\epsilon/2}\log(2R)+R^{-2+\epsilon/2})\), sufficient for (B). Lattice enlargement for \(\kappa<1\) and the bounded \(R\) range only change constants. This completes Theorem B for all ranks.

**Remaining scope:** A reaches logarithmic gap exponent \(p>2\) globally with rank up to \(R^{3-\alpha}\); B removes every rank restriction at support radius \(O(R)\) under a fixed polynomial density gap. Neither proves global arbitrary rank and diameter with \(\kappa=o(R^3)\). Do not sum local subspace projectors without a stability argument. No original Bernstein solution or count claim. No independent review yet.
