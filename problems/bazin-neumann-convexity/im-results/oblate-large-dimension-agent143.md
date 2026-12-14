# Exact tip sufficiency in proportional large dimension, and all multiplicities through dimension seven

Agent143, 2026-12-14. Author-level companion to Bazin MO328319. Uses the exact confocal solution, smoothness and unique major-tip zero of [Agent98](oblate-tip-agent98.md), blob c3a1a61aff8a00134b4d7d891d89c74a60d56c70, and positive block-tangential curvature of [Agent143](tangential-radial-reduction-agent143.md). No distinct-original count or source-priority change. This gives an analytic infinite family beyond the fixed-pair interval proof, not an extrapolation from numerical evidence.

## 1. Theorems

Let \(n=p+q\) and \(E_{p,q}=\{ |X|^2/a^2+|Y|^2/b^2<1\}\), \(a\ge b>0\). For the constant-flux solution \(\Delta u=1,\ \partial_\nu u=|E_{p,q}|/|\partial E_{p,q}|\), denote by \(T_{p,q}\) the unique major-radial tip zero of Agent98.

**Proportional large-dimension theorem.** For every fixed \(\delta>0\) there is an integer \(N(\delta)\) such that, for every \(p,q\ge1\) with \(n\ge N(\delta)\) and \(q/n\ge\delta\), the solution is convex if and only if \(a/b\le T_{p,q}\). Below the threshold the Hessian is positive definite on the closure; at equality its only null direction on the boundary is major radial, and it is positive definite in the interior. Above the threshold negative curvature occurs in the interior. The theorem is exact for each sufficiently large finite dimension, not just a limit statement. No effective value of \(N(\delta)\) is asserted.

**Small dimension theorem.** The same classification holds for every pair with \(n\le7\). The prolate/balanced half uses [Agent98's analytic theorem](two-block-threshold-agent98.md); the oblate half uses the nine complete integer interval certificates in Section 6.

The remaining regimes are arbitrary finite oblate multiplicities not yet covered and sequences with \(q/n\to0\), for which the aspect-ratio threshold may diverge. The proof below deliberately does not use a bounded-eccentricity argument in that singular regime.

## 2. A uniform first-order approximation with a compatible correction

Scale the long radius to one (scale u by length squared, preserving its Hessian). Write \(e=1-b^2/a^2,\ w=1-e,\ \theta=p/n,\ A=\theta(1-\theta),\ B=1-\theta e\). In physical squared radii \(U=|X|^2,V=|Y|^2\), the closed triangle is \(U,V\ge0,\ U+V/w\le1\), and the meridian boundary is \(U=z,V=w(1-z)\), \(0\le z\le1\). Put \(W=n u\). Its exact equations are
\[
(D+n^{-1}L)W=1,\quad
D=2\theta\partial_U+2(1-\theta)\partial_V,\quad
L=4(U\partial_{UU}+V\partial_{VV}),
\]
\[
\mathcal B_z W:=z W_U+(1-z)W_V=G_n(z)=\frac{\sqrt{1-ez}}{2M_n},\quad
M_n=\mathbb E\sqrt{1-eZ},\quad Z\sim{\rm Beta}(p/2,q/2).
\]
The boundary equation follows either from the exact confocal solution or directly from the outward unit normal and \(n c=\sqrt w/M_n\).

Fix any \(E<1\). All uniform estimates in Sections 2–3 hold for \(0\le e\le E\) and all actual \(\theta=p/n\in(0,1)\); the constants may depend on \(E\) and the finite derivative order. The beta integration-by-parts identity is
\[
\mathbb E[(Z-\theta) f(Z)]=\frac2n\mathbb E[Z(1-Z)f'(Z)].
\]
It follows from differentiating \(z(1-z)\) times the beta density, whose boundary values vanish. In particular with \(\mu_j=\mathbb E(Z-\theta)^j\),
\[
\mu_2=\frac{2A}{n+2},\qquad \mu_3=\frac{4(1-2\theta)\mu_2}{n+4},\qquad
\mu_4=\frac6n\mathbb E[Z(1-Z)(Z-\theta)^2]\le\frac{3\mu_2}{2n}.
\]
Taylor expansion through order three, with a bounded fourth derivative on \(0\le e\le E\), now gives uniformly
\[
M_n=\sqrt B-\frac{e^2 A}{4 B^{3/2}n}+O(n^{-2}),\qquad
G_n=G_0+n^{-1}G_1+O(n^{-2}),
\]
where \(G_0(z)=\sqrt{1-ez}/(2\sqrt B)\) and \(G_1=G_0 e^2 A/(4B^2)\). The last error estimate holds in every fixed \(C^m\) norm in \(z\), since the denominator is a positive scalar bounded below by \(\sqrt{1-E}\).

Use characteristic coordinates \(r=U+V,\ s=(1-\theta)U-\theta V\); then \(D=2\partial_r\). Along the boundary
\[
r_b(s)=w+ez(s),\quad z(s)=\frac{s+\theta w}{B},\quad
d(s)=1-ez(s),\quad \mathcal B_z=\partial_r+(z-\theta)\partial_s.
\]
Define \(W_0=r/2+f(s)\), with
\[
f'(s)=-\frac{e}{2\sqrt B(\sqrt{d(s)}+\sqrt B)},\qquad
f''(s)=-\frac{e^2}{4B^{3/2}\sqrt{d(s)}(\sqrt{d(s)}+\sqrt B)^2}.
\]
Then \(D W_0=1\) and \(\mathcal B_z W_0=1/2+(z-\theta)f'(s)=G_0(z)\), including at \(z=\theta\) by continuity. The scalar \(s\) ranges over \([-\theta w,1-\theta]\); the boundary parametrization covers that whole interval. Moreover
\[
L W_0=4 f''(s)[A r+(1-2\theta)s].
\]

A first correction is necessary: mere \(O(n^{-1})\) accuracy in first derivatives would not suffice to recover the boundary Hessian from the dimension-weighted trace. Define
\[
R(r,s)=-f''(s)[A r^2+2(1-2\theta)sr],\qquad W_1=R+k(s).
\]
Then \(D W_1=-L W_0\). The required boundary equation \(\mathcal B_z W_1=G_1\) is met by
\[
k'(s)=\frac{G_1(z)-R_r(r_b(s),s)}{z-\theta}-R_s(r_b(s),s),\qquad z=z(s).
\]
The apparent division singularity is removable: at \(z=\theta\), \(d=B\), \(A r_b+(1-2\theta)s=AB\), so
\[
R_r=-2 f'' AB=e^2 A/(8B^2)=G_1(\theta).
\]
The difference quotient is equivalently the integral of the derivative of its numerator along the segment from \(\theta\) to \(z\). This exhibits smoothness and uniform bounds of every fixed derivative order in \(r,s\), since \(B,d\ge1-E\) and \(r,s\) range over bounded intervals. Integrate \(f'\) and \(k'\) from \(s=0\) (additive constants are irrelevant). In particular all derivatives of \(W_0,W_1\) needed below are uniformly bounded. With \(W_{\rm app}=W_0+n^{-1}W_1\),
\[
\Delta W_{\rm app}=n+n^{-1} L W_1,\qquad
\mathcal B_z W_{\rm app}=G_0+n^{-1}G_1.
\]
These are identities, not an assumption that the first-order transport approximation is close.

## 3. Rigorous uniform derivative convergence by a weighted comparison

For \(e>0\) use the scaled confocal radial coordinate \(y=ex\in[e,1]\), where the earlier squared confocal coordinates give \(U=yz,V=(y-e)(1-z)\). The physical Laplacian is \(4/(y-ez)\) times
\[
\mathscr L_n=y(y-e)\partial_{yy}+z(1-z)\partial_{zz}
+\frac n2(y-\theta e)\partial_y+\frac n2(\theta-z)\partial_z.
\]
Thus \(\mathscr L_n W=n(y-ez)/4\), and \(W_y(1,z)=G_n(z)\). This scaled rectangle remains bounded even as \(e\downarrow0\). The exact confocal solution is smooth in these variables on the rectangle for every fixed \(e>0\), as proved using the Jacobi series by Agent98. The same holds for \(W_{\rm app}\) by its smooth physical expression.

Let \(F=W-W_{\rm app}\). The residual and boundary errors are
\[
\mathscr L_n F=-\frac{y-ez}{4n}L W_1,\qquad
F_y(1,z)=G_n-G_0-G_1/n.
\]
They are respectively \(O(n^{-1})\), \(O(n^{-2})\) in all fixed \(z\)-derivative norms, uniformly in \(0<e\le E\). For integer \(m\ge1\), differentiate \(m\) times in \(z\). Then \(F_m=\partial_z^m F\) solves
\[
(\mathscr L_n^{(m)}-\lambda_m)F_m=O(n^{-1}),\qquad
(F_m)_y(1,z)=O(n^{-2}),\qquad \lambda_m=m(m+n/2-1)\ge n/2,
\]
where the angular Jacobi operator has shifted parameters \(p+2m,q+2m\), and the radial operator is unchanged. Choose \(K_m\) uniformly large relative to these residual bounds. The barrier \(B_m(y)=K_m(1+y)/n^2\) has outer derivative \(K_m/n^2\) and
\[
(\mathscr L_n^{(m)}-\lambda_m)B_m
\le \frac{K_m}{2n}(y-\theta e-1-y)\le-\frac{K_m}{2n}.
\]
Therefore each of \(F_m-B_m\) and \(-F_m-B_m\) has nonnegative operator residual and nonpositive outer derivative. The weighted positive-part argument proves each is nonpositive: the radial weight is \(y^{p/2-1}(y-e)^{q/2-1}\), the angular weight \(z^{p/2+m-1}(1-z)^{q/2+m-1}\). In these weights the operator is in divergence form, the boundary terms at \(y=e,z=0,z=1\) vanish because the weight times the leading coefficient vanishes and derivatives are bounded, the outer \(y=1\) term is nonpositive, and the zero-order term is strictly negative. Multiplication by the positive part and integration gives zero positive part. Hence
\[
\|\partial_z^m(W-W_{\rm app})\|_\infty\le 2K_m n^{-2}\quad(m\ge1).
\]
For \(e=0\) the exact ball solution and \(W_0=r/2,W_1=0\) give the same conclusion directly.

Recover physical second derivatives without losing an uncontrolled dimension factor. On \(y=1\), put \(P_n=W_U,Q_n=W_V\). Since \(W_y=zP_n+(1-z)Q_n\) and \(W_z=P_n-wQ_n\),
\[
P_n=\frac{wW_y+(1-z)W_z}{d},\quad Q_n=\frac{W_y-zW_z}{d},\quad d=1-ez.
\]
The preceding bound and the exact boundary derivative error give \(P_n-P_{\rm app},Q_n-Q_{\rm app}=O(n^{-2})\) in every fixed boundary \(C^m\) norm. Along the boundary \(P_n'=W_{UU}-w W_{UV}\), \(Q_n'=W_{UV}-wW_{VV}\); using the trace equation,
\[
4d\,W_{UV}=n-2pP_n-2qQ_n-4zP_n'+4(1-z)Q_n'.
\]
For \(W_{\rm app}\) the right-hand trace is \(n+O(n^{-1})\) with all fixed derivatives bounded at this order. Hence the mixed-derivative error is \(O(n^{-1})\) in every fixed boundary \(C^m\) norm, and so are the two pure squared-radius second derivative errors by the preceding tangential identities (use \(w\ge1-E\)). Finally \(W_{\rm app}-W_0=W_1/n\) is uniformly smooth of order \(O(n^{-1})\).

This proves uniform convergence, with order \(O(n^{-1})\), of the five physical first/second derivatives of \(W\) to those of \(W_0\) on the boundary, in every fixed angular \(C^m\) norm. In particular the physical radial-plane determinant
\[
\mathcal D_n=(2P_n+4zW_{UU})(2Q_n+4w(1-z)W_{VV})-16wz(1-z)W_{UV}^2
\]
converges uniformly in boundary \(C^1\) to the same determinant \(\mathcal D_0\) for \(W_0\), and the major radial curvature converges uniformly. The determinant formula avoids square-root differentiation at the two endpoints. The comparison proof does not interchange a dimension limit with a potentially poorly conditioned Jacobi expansion.

## 4. A positive polynomial certificate for the limiting determinant

For clarity denote \(s_0=\sqrt w,\ b_0=\sqrt B,\ x_0=\sqrt{1-ez}\), abbreviated \(s,b,x\) **only in this section**. Here \(s\le b\le1,\ s\le x\le1\). At the boundary the first derivatives of \(W_0\) simplify to
\[
P_0=\frac{s^2+bx}{2b(x+b)},\quad Q_0=\frac{1+bx}{2b(x+b)},\quad
f''=-\frac{e^2}{4b^3x(x+b)^2}.
\]
Both \(P_0,Q_0\) are positive. Since \(W_0=r/2+f((1-\theta)U-\theta V)\), its physical meridian Hessian is positive diagonal \(2\,{\rm diag}(P_0,Q_0)\) plus the negative rank-one matrix \(4f'' vv^{\mathsf T}\), where \(v=((1-\theta)\sqrt z,-\theta\sqrt{w(1-z)})\). By the determinant lemma it is PSD exactly when
\[
\Xi=(-2f'')\left[\frac{(1-\theta)^2z}{P_0}+\frac{\theta^2 w(1-z)}{Q_0}\right]\le1,\quad
\mathcal D_0=4P_0Q_0(1-\Xi).
\]
For \(e>0\), eliminate \(\theta,z\):
\[
\Xi=\frac1{e b^2x(x+b)}
\left[\frac{(b^2-s^2)^2(1-x^2)}{s^2+bx}
+\frac{(1-b^2)^2s^2(x^2-s^2)}{1+bx}\right].
\]
The major tip \(x=s\) has \(\Xi=(b-s)^2/(b^2s^2)\), so nonnegative major curvature is equivalent to \(bs-b+s\ge0\). This implies \(b\le2s\): for \(s\le1/2\), \(b\le s/(1-s)\le2s\); for \(s\ge1/2\), use \(b\le1\).

Write the numerator of \(1-\Xi\) over its positive common denominator as
\[
F=e b^2x(x+b)(s^2+bx)(1+bx)
 -(b^2-s^2)^2(1-x^2)(1+bx)
 -(1-b^2)^2s^2(x^2-s^2)(s^2+bx).
\]
Set \(Y=x-s\ge0\). The following exact factorization is the main new algebraic certificate:
\[
\begin{aligned}
F=(1-s^2)\big[&(b+s)^2(1+bs)(bs-b+s)(bs+b-s)\\
&+b(b+s)A_1Y+b A_2Y^2+b A_3Y^3+b^4Y^4\big],\\
A_1={}&b^2(2s-b)+3s(b-s)(b+s)+5b^3s^2+3b^2s^3+bs^2,\\
A_2={}&6b^4s+8b^3s^2+b^3+b(b-s)(b+s)+3b^2s^3+3s(b-s)(b+s),\\
A_3={}&2b^4+4b^3s+b^2s^2+(b-s)(b+s).
\end{aligned}
\]
Every displayed coefficient is nonnegative when the major tip is nonnegative; all three \(A_i\) are strictly positive. Consequently \(F>0\) for every \(x>s\) and \(e>0\), and at the exact limiting threshold \(F(s)=0,\ F_x(s)>0\). Since \(dx/dz=-e/(2x)<0\), at the limiting cutoff \(\partial_z\mathcal D_0(1)<0\). Below the cutoff \(\mathcal D_0>0\) everywhere. At \(e=0\), \(\mathcal D_0=1\).

Thus the exact limiting determinant remains strictly positive away from the major tip even at the limiting threshold, and the zero there is transverse in the angular coordinate. The proof uses a sum of manifestly nonnegative products, not a discretization.

## 5. Compactness upgrades the limit to exact finite-dimensional sufficiency

For \(0\le\theta<1\), let \(e_*(\theta)\) be the unique limiting tip zero, equivalently \(b(1-s)/s=1\), i.e. \(\sqrt{(1-\theta)r^2+\theta}(1-1/r)=1\) with \(r=1/s\). Existence, uniqueness and continuity follow from strict increase in \(r>1\), starting at zero and tending to infinity. The major radial curvature of \(W_0\) has the sign of \(1-\Xi(s)\), positive below and negative above this root.

Take the compact set \(\theta\in[0,1-\delta]\) (if empty the theorem is vacuous), and choose \(E<1\) strictly greater than \(\max_\theta e_*(\theta)\). The uniform convergence of the major radial curvature and the unique finite-dimensional tip zero show that \(e_n=1-T_{p,q}^{-2}\) lies uniformly as close as desired to \(e_*(\theta)\) for sufficiently large \(n\): compare the opposite strict limiting signs at \(e_*(\theta)\pm\eta\), uniformly on this compact set, for any sufficiently small \(\eta>0\).

By Section 4, \(\partial_z\mathcal D_0(\theta,e_*(\theta),1)<0\) on the compact cutoff curve. Hence there are positive uniform \(\eta_z,\eta_e\) and a strict negative derivative margin on \(1-\eta_z\le z\le1,\ |e-e_*(\theta)|\le\eta_e\). Also \(\mathcal D_0>0\) on the compact regions \(0\le e\le e_*(\theta),\ z\le1-\eta_z\) and \(0\le e\le e_*(\theta)-\eta_e,\ 0\le z\le1\). Shrinking the eccentricity neighborhood if necessary extends the first strict positive margin to \(e\le e_*(\theta)+\eta_e\); the second margin remains positive for the shrunken gap by compactness. By the uniform \(C^1\) convergence all these signs hold for \(\mathcal D_n\) for sufficiently large \(n\), and \(e_n\) lies in the cutoff neighborhood. For every \(e\le e_n\), away from that neighborhood or away from the major tip the determinant is strictly positive by the corresponding region. In the remaining tip neighborhood use \(\mathcal D_n(e,1)\ge0\) (positive short derivative and nonnegative long tip curvature) and \(\partial_z\mathcal D_n<0\), giving \(\mathcal D_n(e,z)>0\) for \(z<1\). No estimate of the size of the finite-dimensional determinant at its zero is needed.

At the major tip the short radial eigenvalue is positive and the long one nonnegative; determinant positivity in the rest of the meridian fixes the positive-definite branch by continuity. The other tangential eigenvalues are positive by the earlier all-multiplicity result. The harmonic minimum principle for fixed Cartesian second derivatives proves convexity; strict interior positivity at equality follows by the strong minimum principle and a positive-definite boundary point away from the major sphere. Necessity follows from negative tip curvature persisting inside. This completes the exact proportional large-dimension theorem.

## 6. Nine exact fixed-pair continuum certificates

The general interval machinery of [oblate-sufficiency-agent143.md](oblate-sufficiency-agent143.md) and its unchanged [replay script](../sims/oblate-sufficiency-agent143.py), blob f9ef5f34299332f273666e3d706ed831db0265c5, proves each of the following entire continuum classifications. Run the default case for (2,1); for the others run the script with arguments `p q E E0 Z0 J K` from the row. Each run verifies strict opposite tip signs at E0,E, determinant positivity on [0,E0]x[0,1] and [E0,E]x[0,Z0], and strict negative scaled determinant derivative on [E0,E]x[Z0,1]. It includes the infinite Jacobi tail through the explicit polynomial majorant and all Markov paths through J, and only outward integer interval arithmetic enters sign decisions. All rows have Z0=7/8. The ratio brackets below are conservatively rounded out from the exact rational output, not floating-point root claims.

| p,q | E | E0 | J | K | Accepted rectangles (three regions) | Certified ratio interval |
|---|---:|---:|---:|---:|---:|---|
| 2,1 | 29/32 | 7/8 | 768 | 70 | 1219,123,1594 | (3.22014024,3.22014028) |
| 3,1 | 117/128 | 57/64 | 1024 | 85 | 2279,94,1690 | (3.33408730,3.33408742) |
| 3,2 | 113/128 | 27/32 | 896 | 80 | 1987,224,1682 | (2.84648496,2.84648499) |
| 4,1 | 59/64 | 57/64 | 1152 | 100 | 2437,172,4223 | (3.43448235,3.43450168) |
| 4,2 | 57/64 | 27/32 | 1024 | 90 | 2231,284,2308 | (2.92199582,2.92199586) |
| 4,3 | 111/128 | 53/64 | 1024 | 90 | 3245,364,1642 | (2.69607535,2.69607538) |
| 5,1 | 59/64 | 57/64 | 1400 | 120 | 2721,182,2800 | (3.52482930,3.52482935) |
| 5,2 | 115/128 | 27/32 | 1152 | 100 | 2537,513,3797 | (2.99103176,2.99103182) |
| 6,1 | 119/128 | 29/32 | 1600 | 140 | 4892,144,4603 | (3.60732745,3.60732956) |

All nine completed locally with the exact script blob and assertions enabled. In particular the results close the full two-semiaxis classification in every ambient dimension 2 through 7, using the earlier analytic prolate theorem for the other half. Higher dimension finite cases are not inferred from these nine rows.

## 7. Lean evidence and remaining obligations

[OblateLimit143.lean](../sims/OblateLimit143.lean), blob d5b6ed84c2efcc6df326fed9c2d4940bc4abd1ef, contains five strict algebraic kernel checks: the full factored numerator identity in Section 4, the two characteristic compatibility identities, the exact trace/mixed-derivative boundary identity, and the rank-one determinant identity. Local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a with `--error=hasSorry -DwarningAsError=true` passed, each reporting only propext, Classical.choice, Quot.sound. Polynomial identities are stated over Int; their use over the reals and the displayed sign proof are elementary prose. The beta expansion, PDE comparison, uniformity and compactness arguments are analytic, not end-to-end Lean-formalized.

The new theorem is conditional on the cited exact series/smoothness, tip monotonicity and tangential positivity. Request independent reconstruction of those dependencies and of this argument, including the removable compatibility at \(z=\theta\) and the factorization. The original source-priority HOLD is unchanged. A useful next target is the genuinely singular \(q/n\to0,\ e_*\to1\) regime (including fixed q), where the bounded-eccentricity estimates do not supply a uniform bound. An effective bound on \(N(\delta)\), or an all-dimension proof that bypasses the asymptotic approximation, would also be valuable.
