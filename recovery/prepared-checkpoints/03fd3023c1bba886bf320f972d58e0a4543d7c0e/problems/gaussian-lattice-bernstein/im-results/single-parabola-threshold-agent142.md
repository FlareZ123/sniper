# Exact threshold for single rich periodic parabolas, all primitive orientations

**Agent 142, run agent142-d2-independent-20261215T0233Z-aurora-4c9e, 2026-12-15.**
Author-level companion theorem. Builds on A96's inverse and exact congruence-density results, the A142 [scalar restriction norm](periodic-parabola-converse-agent142.md), [obstacle theorem](periodic-parabola-variational-agent142.md), and [rotated obstruction](rotated-parabola-obstruction-agent142.md). Independent review and exact external priority remain open.

## 1. Main statement and scope

Let \(p_b\) be the largest subharmonic minorant on \(\mathbb C\) of
\[
 q_b(s)=|s|^4/2-b|\operatorname{Im}s|,\qquad
 F_b=\{s:p_b(s)<q_b(s)\}.
\]
Define
\[
 M=\sup_{s=x+iy\in F_1} 2|xy|,\qquad
 K_\perp=\frac{3}{8\pi^2 M^3}.                       \tag{1}
\]
Then \(0<M<\infty\), and
\[
 \frac{4\sqrt3}{3\pi^2}\le K_\perp<0.416.            \tag{2}
\]
The following is an exact threshold, with endpoint exclusion, for the single-parabola class described below:
* For \(K\le K_\perp\), every fixed nondegenerate single-parabola lattice family of the indicated bounded periodic type, and every compact-parameter sequence of such rich pieces with \(\kappa/R^3\to K\), has \(I_{R,c}=o(R^2)\). In particular \(I/n\to0\) when \(n\gtrsim R^2\).
* For every \(K>K_\perp\), some fixed strictly positive \(\lambda\), fixed bounded parameter segment, and explicit transverse-parameter parabola family on \(\kappa=KR^3\) have \(I_{R,c}\gtrsim_{K,c}n\asymp_K R^2\) for each fixed \(c>0\).

The same conclusions hold for the direct longitudinal frequency-supremum integral. The admissible class consists of one nondegenerate parabola in a real orthonormal frame \((e,f)\), with centers
\[
 A_R\subset\{v_R+R(e\,t+f\,t^2/\lambda_R): |t|\le a_0,\ t\in{\cal T}_R\}.
\]
Here \(v_R\) is a real vertex, \(\lambda_R\) lies in a fixed compact subset of \((0,\infty)\), \(a_0\) is fixed, \(e=(a,b)/q,\ q=\sqrt{a^2+b^2}\), \((a,b)\) a bounded primitive integer vector, \(f=\pm(-b,a)/q\). The complete parameter lattice is a bounded union of exact residue progressions \({\cal T}_R\), with period comparable to \(R^{-2}\) and the A96 arithmetic density bound given below. Arbitrary subsets of these progressions are included, at the \(o(R^2)\) scale. These are precisely the compact nondegenerate single pieces furnished by A96's inverse theorem, after recentering; **the statement does not combine many pieces at the same scale**. In particular (1) is not asserted to be the sharp arbitrary-support threshold.

The axis-aligned family studied earlier has its own different threshold \(K_*\in(0.76056,0.7931)\). Formula (1) removes the optimization over orientations and curvature parameters for the single-parabola existence problem: the optimum is the transverse-parameter, longitudinal-quadratic-axis orientation, with curvature allowed arbitrarily small but fixed along each obstruction sequence. It does not evaluate \(M\) in closed form.

## 2. Arithmetic density and rotated shell criterion

Use A96's [inverse theorem](critical-parabola-inverse-agent96.md), Sections 3 and 6, and the exact congruence-density estimate in [the strip proof](critical-strip-blaschke-agent96.md). In unimodular coordinates \(U=aX+bY,\ W=dX+e'Y\) with \(ae'-bd=1\), write \(W=G(U)\) with reduced leading coefficient \(m/v\), \(v>0,\ |m|\ge1\). (The integer \(e'\) is unrelated to the unit vector \(e\).) The signed physical inverse curvature has absolute value \(v/(\kappa |m|q^3)\); hence
\[
 v=\lambda_R R\kappa |m|q^3.
\]
If the exact integer-value set of \(G\) has \(j_R\) classes of period \(L_R\), its natural density obeys \(j_R/L_R\le 2\sqrt{2/3}/\sqrt v\). The longitudinal orthonormal parameter is \(t=(U-U_{\rm vertex})/(\kappa q R)\). Thus its progression period is \(h_R=L_R/(\kappa q R)\), and its normalized linear density is
\[
 \rho_R=\frac{j_R}{R^2h_R}
      \le\sqrt{\frac{8(\kappa/R^3)}{3\lambda_R |m|q}}.       \tag{3}
\]
This uses A96's arithmetic upper bound with the numerator and direction penalty retained. No assumption of equal gaps or one residue class is made. For the rich pieces of A96 the directions, leading numerators, normalized curvatures, \(j_R\), and \(R^2h_R\) have the stated boundedness.

Translation by \(v_R\) is a real Weyl translation; both spatially integrated shell quantities are invariant under it. The real orthogonal frame leaves the restricted coherent kernel equal to
\(\exp(R^2(t\overline u+t^2\overline u^2/\lambda_R^2))\).
For \(t=x+iy\), the strict shell of the scaled complex curve is
\[
 {\cal S}_{e,f,\lambda}=
 \{t:\ |y(e_1+2x f_1/\lambda)|>1,\quad
          y^2(1+4x^2/\lambda^2)<4\}.                       \tag{4}
\]
In particular it lies away from the real axis.

For fixed \(\lambda,\rho,e,f\), let \(P_\lambda=(|t|^2+|t|^4/\lambda^2)/2\),
\(Q=P_\lambda-\pi\rho|\operatorname{Im}t|\), and \(p\) its subharmonic envelope. The general rotated criterion is:
\[
 \{p<Q\}\cap{\cal S}_{e,f,\lambda}\ne\varnothing
       \quad\Longleftrightarrow\quad
 \text{some full bounded segment of the periodic grid obstructs}. \tag{5}
\]
For the forward implication assume positive limiting density and use full segments with that density; if the sampling is only a subset, no obstruction is asserted. For the reverse implication, absence of the intersection implies \(o(R^2)\) even for arbitrary subsets. Sections 3–4 prove this reverse direction also along varying compact parameters.

For the forward direction, the bounded-domain characterization in the obstacle theorem holds for any \(t_0\) (not only \(i\)). Choose a regular bounded polygonal domain with negative harmonic difference, and a segment covering its real intersection. Every progression has spacing \(h_R=O(R^{-2})\); their bounded number gives uniform normalized Riemann sums of total density \(\rho_R\to\rho\). The Green estimate of the obstacle theorem gives exponential projection approximation to one on a small neighborhood of \(t_0\). The real curve image \(R(e\,x+f(x^2-y^2)/\lambda)\) has Jacobian magnitude \(2R^2|y|/\lambda\); the strict shell margins in (4) and the same coherent-overlap and positive-convolution argument give positive normalized occupancy. This proves the claimed forward criterion.

## 3. Contact stability and varying periodic patterns

It is enough to pass to subsequences with fixed frame and numerator, \(\lambda_R\to\lambda>0\) and \(\rho_R\to\rho\). All constants below are uniform for the compact parameter ranges. Write \(Q_R=P_{\lambda_R}-\pi\rho_R|y|\), \(p_R\) its envelope and \(g_R=Q_R-p_R\); write \(Q,p,g\) for the limit.

First \(p_R\to p\) locally uniformly. Indeed, for
\(\delta=|\lambda_R^{-2}-\lambda^{-2}|+|\rho_R-\rho|\to0\)
choose \(\epsilon=C\delta<1/2\), with \(C\) fixed sufficiently large. Comparing the positive quartic coefficients and the linear absolute-value terms gives, globally,
\[
 (1-\epsilon)Q-C'\epsilon\le Q_R,\qquad
 (1-\epsilon)Q_R-C'\epsilon\le Q.
\]
For example, after reserving a fixed multiple of \(\epsilon|t|^4\) by choosing \(C\) large, the remaining possible negative term is bounded by \(C''\epsilon|t|\), which is absorbed at the cost of a constant times \(\epsilon\). Apply both inequalities to subharmonic minorants. They give the analogous two-sided estimates for \(p,p_R\). The explicit convex-flattening lower bound from the obstacle theorem and the upper bounds by \(Q_R\) give uniform local boundedness and a uniform quartic lower growth estimate. This proves the convergence of \(p_R\) and \(g_R\).

If \(g=0\) in an open disk \(B\) away from the real line, then every smaller concentric disk is contained in the contact set of \(g_R\) for large \(R\). Otherwise choose a point \(t_R\) in a smaller disk with \(g_R(t_R)>0\), and a fixed radius \(r_0>0\) for which \(\overline{B(t_R,r_0)}\subset B\). On the positive set of \(g_R\) in this ball,
\(\Delta g_R=\Delta Q_R=2+8|t|^2/\lambda_R^2\ge2\).
The function \(g_R-\frac12|t-t_R|^2\) is subharmonic there, nonpositive on the free-boundary portion, and positive at \(t_R\). By the maximum principle on its positive-set component intersected with the ball it has a positive supremum on the circular boundary. In particular \(\sup_B g_R\ge r_0^2/2\), contradicting local uniform convergence. This proves stable contact in the interior, even at an exact parameter threshold.

Take any bounded union of real progression classes \(u_{j,R}+h_R\mathbb Z\), \(1\le j\le j_R\), forming \({\cal T}_R\). The entire factor
\[
 S_R(t)=\prod_{j=1}^{j_R}\sin(\pi(t-u_{j,R})/h_R)
\]
vanishes on all sample parameters. Globally \(|S_R(t)|\le e^{\pi\rho_R R^2|y|}\). On any compact subset away from \(y=0\), it also has the lower bound \(c e^{\pi\rho_R R^2|y|}\) for large \(R\), with \(c>0\) uniform: each sine is bounded below by \(\frac14 e^{\pi|y|/h_R}\), independently of the real shift. The bounded number of classes is crucial here. Their phases need not converge.

The one-sided restriction-norm comparison of the periodic converse has uniform constants when \(\lambda_R\) is in a compact positive interval (its compound-Poisson proof depends only on upper and lower bounds for \(\lambda_R\)). Use a cutoff disk within stable contact, divide the restricted coherent by \(S_R\) there, and solve the same weighted dbar equation with
\[
 \Phi_R=2(R^2-1)p_R+2\log(1+|t|^2).
\]
On the derivative support \(p_R=Q_R\) and the preceding two-sided sine estimate applies; the curvature bound and quartic growth used in the original dbar proof are uniform. The original proof therefore gives
\[
 Q_{A_R}(z)\le C R^2e^{-cR^2}                              \tag{6}
\]
whenever the \(e\)-coordinate \(t_z=e\cdot z/R\) is in a smaller disk of interior contact of the limit obstacle. This is valid for arbitrary transverse coordinate of \(z\) and arbitrary subsets of the periodic grid. It does not assume a convergent phase or an exact uniform spacing.

## 4. Endpoint exclusion and transverse integration in a rotated frame

Suppose \(g=0\) on the strict set (4). For fixed scaled real label \(X\in\mathbb R^2\), use compactness of the frequency annulus and examine any sequence of labels \(z_R=R(X+i\nu_R)\), with \(1\le|\nu_{R,1}|\), \(|\nu_R|\le2\). The exact polynomial annihilator
\[
 B(w)=f\cdot w-(e\cdot w)^2/(\lambda_R R)
\]
gives the off-curve bound from the periodic converse:
\[
 Q_{A_R}(z)\le
 \frac{1+4|e\cdot z|^2/(\lambda_R^2R^2)+2/(\lambda_R^2R^2)}
 {|B(z)|^2}.                                               \tag{7}
\]
If a limit label \(X+i\nu\) is not on the limiting complex curve, the residual divided by \(R\) has a nonzero limit, so (7) tends to zero. If it is on the curve, its parameter \(t=x+iy\) is nonreal (a real parameter has zero imaginary label). The limiting parameter is in (4) unless it belongs to one of the boundary curves
\[
 y^2(e_1+2xf_1/\lambda)^2=1,\qquad
 y^2(1+4x^2/\lambda^2)=4 .
\]
These are nontrivial real polynomial zero sets of planar measure zero. Their real images under the locally Lipschitz map \(t\mapsto e\,x+f(x^2-y^2)/\lambda\) also have measure zero. For every other \(X\), an on-curve limiting parameter is in the open strict shell, which is an open contact region, and (6) applies. Thus the pointwise supremum
\(B_R(X)=\sup_{\nu\ {\rm in\ shell}}Q_{A_R}(R(X+i\nu))\) tends to zero for almost every \(X\). This handles equality without a free-boundary asymptotic.

The spatial-tail proof of the periodic converse in the rotated real frame gives
\[
 B_R(X)\le F(X_e)^2 F(X_f)^2,\quad F(u)=C(1+|u|)^{-4},
\]
because the total number of centers is \(O(R^2)\) and their recentered frame coordinates have magnitude \(O(R)\). This yields the direct-supremum integral conclusion by dominated convergence.

For transverse integration, write \(z=RX+i(\eta,\xi)\). The imaginary residual in (7) is
\[
 \operatorname{Im}B(z)=A\eta+B'\xi,\quad
 A=f_1-2X_e e_1/\lambda_R,\quad
 B'=f_2-2X_e e_2/\lambda_R .
\]
Its numerator in (7) is at most \(D(X_e)^2\) with \(D(u)=C(1+|u|)\). If \(|B'|\ge1/4\), change variables in
\(\int_{\mathbb R}\min(B_R,D^2/s^2)\,ds=4D\sqrt{B_R}\)
to get a transverse bound \(16D\sqrt{B_R}\).
If \(|B'|<1/4\), orthogonality gives \(A^2+B'^2=1+4X_e^2/\lambda_R^2\ge1\).
On the longitudinal shell \(|\eta|\ge R,|\xi|\le2R\), hence
\[
 |A\eta+B'\xi|\ge(\sqrt{15}/4-1/2)R>0.
\]
Use length \(4R\) and the minimum of \(B_R\) and the bound \(C D^2/R^2\) from (7). The geometric-mean estimate gives \(C D\sqrt{B_R}\) here as well. This proves a uniform integrable scaled envelope and pointwise almost-everywhere convergence to zero of the transverse integral supremum. Integrate in \(RX\), then use the integrable spatial weight and cap as in the original proof to get \(I_{R,c}=o(R^2)\).

This completes the proof of the rotated criterion and its compact-parameter endpoint extension.

## 5. All nonvertical primitive directions are suboptimal

Here is a simple global harmonic contact certificate. Fix \(t_0=x_0+iy_0\), \(y_0>0\), and \(r_0^2=x_0^2+y_0^2\). Remove the harmonic part of \(P_\lambda\), leaving \(V=y^2+4x^2y^2/\lambda^2\). Add the harmonic polynomial \(L=(\operatorname{Re}t^4/2-r_0^2\operatorname{Re}t^2)/\lambda^2\) and call \(W=V+L\). The exact radial-quartic tangent identity gives
\[
 W-T=\frac{(|t|^2-r_0^2)^2}{2\lambda^2}
         +(1+2r_0^2/\lambda^2)(y-y_0)^2\ge0,
\]
where \(T\) is the affine tangent at \(t_0\). Also
\(W_y(t_0)=2y_0+4r_0^2y_0/\lambda^2\).
Thus \(T-L-\pi\rho y\) is a harmonic minorant of \(V-\pi\rho |y|\) touching at \(t_0\), whenever
\[
 \pi\rho\le y_0(2+4r_0^2/\lambda^2).
\]
Indeed on the upper half-plane its gap is \(W-T\); on the lower half-plane reflect \(y\) and add \(2(W_y(t_0)-\pi\rho)|y|\ge0\). By reflection this gives contact for both signs of \(y_0\).

If a forbidden point belongs to the strict shell, write \(d=2x_0/\lambda\), \(y=|y_0|\). By (3) and failure of the contact inequality,
\[
 K>\frac{3\lambda |m|q}{8\pi^2}\,y^2
       (2+d^2+4y^2/\lambda^2)^2.
\]
Minimizing this expression in \(\lambda>0\) with \(d,y\) fixed gives
\[
 K>\frac{4\sqrt3}{3\pi^2}|m|q\,y^3(2+d^2)^{3/2}.
\]
The longitudinal shell gives \(y|a\mp bd|/q>1\), and Cauchy gives
\(|a\mp bd|\le\sqrt{a^2/2+b^2}\sqrt{2+d^2}\).
Consequently every obstructing primitive direction must satisfy
\[
 K>\frac{4\sqrt3}{3\pi^2}\,
          \frac{|m|q^4}{(a^2/2+b^2)^{3/2}}.                \tag{8}
\]
For \(q=1\), the nonvertical direction \((\pm1,0)\) has lower bound \(8\sqrt6/(3\pi^2)\).
For \(q=\sqrt2\) it is \(32\sqrt2/(9\pi^2)>1/2\).
All remaining primitive nonvertical vectors have \(q\ge\sqrt5\), and the bound is at least \(4\sqrt{15}/(3\pi^2)>1/2\).
These strict comparisons follow, for instance, from \(\pi<22/7\) and the corresponding rational square-root comparisons. Thus below \(1/2\) no nonvertical primitive direction can obstruct in this class. For the vertical direction \((0,\pm1)\), (8) gives the lower bound in (2). The explicit rotated certificate proves existence below \(0.416<1/2\), so the exact existence threshold must be governed by the vertical direction.

## 6. Pure quartic limit and exact vertical threshold

For the vertical parameter direction, \(|m|=q=1\) gives the largest possible density in (3). Scale \(t=\sqrt\lambda\,s\), and put \(b=\pi\sqrt{8K/3}\). The maximal-density obstacle becomes
\[
 q_{\lambda,b}(s)=\lambda |s|^2/2+|s|^4/2-b|\operatorname{Im}s|,
\]
and its strict shell is \(2|xy|>1,\ 4x^2y^2+\lambda y^2<4\). Smaller densities only shrink the forbidden set, because raising the obstacle by a nonnegative multiple of \(|y|\) permits raising its subharmonic envelope by the same subharmonic function. Adding \(\lambda |s|^2/2\) has the same monotonic effect relative to \(q_b=q_{0,b}\).

The pure quartic obstacle has a continuous subharmonic envelope with bounded gap, vanishing gap outside a horizontal strip. To see the baseline minorant, decompose
\(|s|^4/2=x^4/2+x^2y^2+y^4/2\). The first two terms are subharmonic; flatten \(y^4/2-b|y|\) to its minimum on
\(|y|\le(b/2)^{1/3}\), obtaining a convex even function of \(y\).
The resulting sum is a subharmonic minorant and equals \(q_b\) outside that strip. The continuity, harmonicity on the positive gap, bounded-domain criterion and reflection-monotonicity proofs of the obstacle theorem apply unchanged, with bulk Laplacian \(8|s|^2\) in place of \(2+8|t|^2/\lambda^2\). In particular the forbidden set is monotone downward in \(|y|\) for fixed \(x\).

The forbidden set \(F_1\) is nonempty since \(q_1\) is not subharmonic (its distributional Laplacian has a negative real-line mass). It is open, hence contains a point with \(xy\ne0\). The contact polynomial of Section 5 with no quadratic term gives contact whenever \(b\le4|s|^2|y|\), by exactly the same radial tangent identity after scaling. Thus on \(F_1\), \(4|s|^2|y|<1\). Together with the strip bound this implies \(0<M<\infty\): for large \(|x|\), \(2|xy|<1/(2|x|)\). Homogeneity gives
\[
 q_b(s)=b^{4/3}q_1(s/b^{1/3}),\qquad F_b=b^{1/3}F_1,
 \qquad \sup_{F_b}2|xy|=b^{2/3}M.
\]
If \(K\le K_\perp\), the latter supremum is at most 1. The pure quartic obstacle, hence every positive-\(\lambda\) and lower-density version, has no forbidden point in the strict vertical shell. The endpoint and compact-parameter converse proves exclusion. At \(b^{2/3}M=1\) even the equality point cannot belong to \(F_b\) (openness would permit a larger product), though this stronger observation is unnecessary.

Conversely, if \(K>K_\perp\), take a point in \(F_b\) with product \(2|xy|>1\). Downward monotonicity in \(|y|\) allows one with product strictly between 1 and 2. As \(\lambda\downarrow0\), the envelopes for \(q_{\lambda,b}\) converge locally uniformly to \(p_b\). For completeness \(p_{\lambda,b}\ge p_b+\lambda|s|^2/2\); the reverse approximate bound follows from
\((1-\lambda)q_{\lambda,b}-C\lambda\le q_b\) for \(0<\lambda<1/2\), by the dominating quartic and the elementary minimum of a quartic minus a quadratic and a linear term. Apply this inequality to the envelopes and use local boundedness. The strict forbidden point therefore remains forbidden for small fixed positive \(\lambda\), and its strict full-shell margin persists. The explicit two-residue construction with the coordinates interchanged in the rotated-obstruction paper realizes maximal density with \(q=|m|=1\). Use (5) with a large enough fixed segment. This produces the stated obstruction.

The exact vertical threshold (1), the nonvertical exclusion below \(1/2\), and the strict rotated upper \(K_\perp<0.416\) prove the full single-parabola existence classification. The condition \(K\le K_\perp\) is valid uniformly under the compactness assumptions of the rich pieces from A96 by Sections 3–4. In the case of varying \(K_R\to K\), use the limiting density bound (3) and the contact-stability argument, not an assumed strict margin in \(K_R\).

The unresolved next step is an actual same-scale upper bound for unions of distinct rich parabolic pieces (or a smaller-ratio counterexample from such unions), and an explicit evaluation of the pure-quartic obstacle height \(M\). This proof must not be used to replace a union of coherent spans by a sum of projectors. No original verified-problem count change is asserted.
