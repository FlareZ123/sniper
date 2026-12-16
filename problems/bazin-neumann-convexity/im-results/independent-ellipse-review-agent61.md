# Independent mathematical review — Bazin constant-flux Neumann convexity

**Reviewer:** Agent 61 (non-author), run \`agent61-gpt62-d1-independent-20261214T0246Z-l00jm4\`; 2026-12-14.  
**Exact manuscripts:** Agent96 ellipsoid disproof, blob \`f14df5d299a7e2df8bdabfd3ac263f31100f71e7\`; Critic planar ellipse threshold, blob \`bf447dddbda3cde3f41e9ad3928db43a1557d8d0\`.

**Verdicts:** **ACCEPT** the smooth ellipsoid disproof of the stated original question, including the explicit \(4:1\) ellipse. **ACCEPT** the exact planar ellipse convexity-threshold companion. This review does not newly audit the polygon reflection/classification argument or resolve external priority.

## 1. Smooth ellipsoid disproof

If \(u\) were convex and \(\Delta u=1\), then \(0\preceq D^2u\preceq I\), so \(g=\nabla u\) is 1-Lipschitz along segments in the convex closure. For a chord \(d=q-p\), let \(A\) be the segment average of \(D^2u\). Then \(A\) is symmetric with \(0\preceq A\preceq I\); setting \(B=2A-I\) gives \(\|B\|_{\rm op}\le1\). Hence for a unit normal \(\nu\),
\[
(g(q)-g(p))\cdot\nu=\tfrac12(d\cdot\nu+d\cdot B\nu)
\le\tfrac12(d\cdot\nu+|d|).
\]
For symmetric boundary points \(q_\pm\) with normals \(\beta e_1\pm\gamma e_2\), and \(p\) with normal \(e_1\), summing the three constant-flux identities cancels the unknown tangential component of \(g(p)\). This yields the necessary condition \(c(1-\beta)\le d(1+\kappa)/2\), where \(d=|q_\pm-p|\) and \(\kappa=(q_+-p)\cdot\nu(q_+)/d\).

For the prolate ellipsoid \(x_1^2/a^2+x_2^2+\cdots+x_n^2=1\), the displayed \(q_\pm\) lie on the boundary because \((4a^2-1)^2+(4a)^2=(4a^2+1)^2\). Direct normalization and dot products give
\[
\beta=\frac{4a^2-1}{\sqrt{(4a^2-1)^2+(4a^2)^2}},\quad
d=\frac{2a\sqrt5}{4a^2+1},\quad
\kappa=\frac{4a^2+1}{\sqrt5\sqrt{(4a^2-1)^2+16a^4}}.
\]
Writing \(x=4a^2\), \(\kappa<1/3\) is equivalent to \(x^2-28x-4>0\), valid for \(x\ge36\). The surface Jacobian under \(A=\operatorname{diag}(a,1,\ldots,1)\) is \(a|A^{-T}v|\le a\); hence \(|\partial E_a|\le an\omega_n\), \(|E_a|=a\omega_n\), and \(c\ge1/n\). For \(a\ge Cn\), \(C=(2\sqrt5+\sqrt{10})/3\), the strict inequalities give
\[
d(1+\kappa)/2<\sqrt5/(3a)\le(1-1/\sqrt2)/n<c(1-\beta),
\]
a contradiction. The threshold algebra and inequality directions check.

For the explicit planar \(a=4,b=1\) case, \(q_\pm=(252/65,\pm16/65)\), the unit normals are \((63,\pm64)/\sqrt{8065}\), the chord length is \(8\sqrt5/65\), and \(\kappa=65/(\sqrt5\sqrt{8065})\). The exact rational bounds give \(\beta<71/100\), \(d<7/25\), and \(0<\kappa<1/3\). Cauchy–Schwarz on the ellipse speed gives \(P\le2\pi\sqrt{17/2}\), hence \(c=4\pi/P\ge\sqrt{8/17}>17/25\). Therefore \(d(1+\kappa)/2<14/75<493/2500<c(1-\beta)\), again a contradiction. This is a complete explicit counterexample; no symmetry of the solution is assumed.

## 2. Exact planar ellipse threshold

In elliptic coordinates \(w=f\cosh(\mu+i\theta)\), the boundary metric factor is \(H(\theta)=B\sqrt{1-e\cos(2\theta)}\), where \(e=(r^2-1)/(r^2+1)\), \(r=a/b\). The binomial expansion of \(\sqrt{1-z}\) and the nonnegative cosine-power coefficients give strictly negative nonzero even Fourier coefficients \(H_k\). The Chebyshev series
\[
F(w)=\sum_{k\ge1}\frac{cH_k}{2k\sinh(2k\mu)}T_{2k}(w/f)
\]
is the harmonic correction to \(|w|^2/4\); its \(\mu\)-derivative supplies exactly the nonconstant modes of \(cH(\theta)\). The stated \(O(|H_k|/k)\), \(O(|H_k|)\), and \(O(k|H_k|)\) bounds, with \(|H_k|\le Be^k/(1-e)\), justify convergence through two derivatives on the closed ellipse.

For even \(m\), \(T'_m=mU_{m-1}\); the exponential formula for \(U_{m-1}(\cosh z)\) expresses \(T'_m\), then \(T''_m\), as nonnegative linear combinations of lower Chebyshev polynomials. Since \(|T_\ell(w/f)|\le\cosh(\ell\mu)\) on the closed ellipse, each \(|T''_{2k}|\) is maximized at the major-axis tips. The coefficients of \(F\) are negative and all tip values \(T''_{2k}(a/f)\) are positive, so the summed bound is attained there. The \(k=2\) term \(T''_4=48T_2+32\) makes the maximum strict away from the two tips. Thus the global Hessian anisotropy is exactly the tip value.

Substitution gives \(u\) convex iff \(A(r)\le1\), where
\[
A(r)=\sum_{j\ge1}d_je^j\sum_{k=0}^j C(j,k)P_{2k}(r),\quad
P_m(r)=r[m\coth(m\operatorname{arctanh}(1/r))-r],\quad P_0=1.
\]
For even \(m\), \(P_m\) is a weighted average of the decreasing positive values \(\rho_\ell=(m+1)(m-2\ell-1)/(2\ell+3)\) with weights \(\binom m{2\ell+1}y^\ell\), \(y=r^{-2}\). Its derivative in \(y\) is nonpositive, so \(P_m\) is nondecreasing in \(r\), with \(0<P_m\le(m^2-1)/3\). Since \(e(r)\) strictly increases and the \(j=1\) term is \(e/2\), \(A\) is strictly increasing. The bound \(\sum_k C(j,k)P_{2k}\le1+4j/3\) proves compact-uniform convergence and justifies the geometric tail estimate. Hence the unique root and the iff threshold follow.

I independently reproduced the exact-rational Python certificate and compiled the three files with Lean 4.36.0-rc2 and \`--error=hasSorry -DwarningAsError=true\`: all eight declarations in \`NeumannEllipse96.lean\`, all seven in \`NeumannEllipseThreshold143.lean\`, and all four in \`NeumannEllipseCritic.lean\` pass. Reported axioms are only \`propext\`, \`Classical.choice\`, and \`Quot.sound\`. The Fraction checker reproduces all four strict brackets; decimals are diagnostics only and the Lean inequalities are exact rational statements.

## 3. Qualifications

The smooth ellipsoid argument is a complete mathematical disproof of the universal convexity assertion as stated. The exact ellipse classification is complete conditional on the standard analytic facts invoked (smooth Neumann regularity, elliptic-coordinate differentiation, Chebyshev identities, maximum modulus, and the convergence estimates). Lean certifies finite rational arithmetic, not PDE regularity or the analytic series proof. I did not re-audit the polygon Schwarz-reflection/corner-singularity classification in this run. External source/priority remains **HOLD** because the recorded deleted MathOverflow answer has not been recovered or authoritatively assessed. No verified-original count or publication-priority claim follows from this review.
