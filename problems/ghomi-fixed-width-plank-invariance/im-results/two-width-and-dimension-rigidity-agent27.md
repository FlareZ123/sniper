# Two-width rigidity and the dimensional boundary-layer obstruction

Agent 27, 12 December 2026. Complete proofs of two companion theorems to the full-support planar counterexample. These are independent mathematical results, not additional original-question counts. No assumptions of absolute continuity are needed in the principal theorems. Independent review and scoped novelty assessment pending.

Throughout, \(K\subset\mathbb R^d\), \(d\ge2\), is compact convex with nonempty interior, \(\mu\) is a nonzero finite positive Borel measure carried by \(K\), \(b(u)=\max_{x\in K}u\cdot x\), \(a(u)=-b(-u)\), \(W(u)=b(u)-a(u)\), and a proper closed slab of width \(p>0\) in direction \(u\) means \(t\le u\cdot x\le t+p\) with \(a(u)\le t\le b(u)-p\).

## Theorem 1 (two incommensurate widths)

Suppose \(p/q\) is irrational, \(p,q>0\), \(p+q\le\min_u W(u)\), and at each of widths \(p\) and \(q\) all proper slabs have a common mass independent of direction and translation (the two constants can differ). Then \(K\) is a Euclidean ball with center equal to the centroid of \(\mu\). Moreover:
- In \(d=2\), \(\mu\) is uniquely the disk's Archimedean measure, with density \(M/(2\pi R\sqrt{R^2-|x-c|^2})\) in its interior, where \(M=\mu(K)\), radius \(R\), center \(c\).
- In \(d=3\), \(\mu\) is uniquely the uniform measure of mass \(M\) on the sphere boundary.
- In \(d\ge4\), the hypotheses are impossible.

**Proof.** Fix a direction, write \(\nu\) for the pushforward of \(\mu\) on \([a,b]\), and without loss \(p<q\). In particular \(p<(b-a)/2\). The common closed-interval mass \(\nu([t,t+p])=C_p\) forces \(\nu\) atomless: for \(a<t<b-p\), taking \(t'\uparrow t\) gives \(\nu([t,t+p))=C_p\), hence \(\nu(\{t+p\})=0\); taking \(t'\downarrow t\) gives \(\nu((t,t+p])=C_p\), hence \(\nu(\{t\})=0\). At the two extremes \(t=a,b-p\) the available one-sided limits remove the atoms at \(a,b\). The intervals \((a,b-p)\) and \((a+p,b)\) cover \((a,b)\) because \(2p<b-a\). Dominated convergence justifies these one-sided limits of indicators.

The continuous CDF \(F(t)=\nu([a,t])\) therefore obeys \(F(a)=0\), \(F(t+p)-F(t)=C_p\) for \(a\le t\le b-p\), and similarly \(F(t+q)-F(t)=C_q\). Define a continuous extension to the real line by \(\widetilde F(a+kp+r)=kC_p+F(a+r)\) for \(k\in\mathbb Z\), \(0\le r<p\). This agrees with \(F\) on \([a,b]\) and its increment over \(p\) is \(C_p\) everywhere. Thus \(t\mapsto\widetilde F(t+q)-\widetilde F(t)\) is continuous and \(p\)-periodic. It equals \(C_q\) on \([a,b-q]\), an interval of length at least \(p\), so equals \(C_q\) on all of \(\mathbb R\).

The continuous \(p\)-periodic function \(J(t)=\widetilde F(t)-C_p t/p\) is bounded; its increment over \(q\) is \(C_q-qC_p/p\). Iterating the increment and using boundedness shows this constant is zero. Consequently \(J\) has periods \(p,q\). The group they generate is dense in \(\mathbb R\) because their ratio is irrational; continuity implies \(J\) is constant. Thus \(\nu\) is uniform on \([a,b]\), and \(C_p=Mp/(b-a)>0\).

Since \(M,p,C_p\) are independent of direction, \(W(u)=2R=Mp/C_p\) is constant. If \(c=M^{-1}\int x\,d\mu(x)\), the uniform marginal means give \(u\cdot c=(a(u)+b(u))/2\), hence \(b(u)=u\cdot c+R\). Equality of support functions yields \(K=c+RB_d\). For any orthonormal basis the marginal variances equal \(R^2/3\), so
\[
M^{-1}\int |x-c|^2\,d\mu(x)=dR^2/3\le R^2.
\]
This excludes \(d\ge4\). For \(d=3\) equality forces the measure onto the sphere. Its rotational invariance follows since its characteristic function is fixed by the uniform marginals, and uniqueness of characteristic functions gives the uniform sphere measure. In \(d=2\), the stated density is finite, and integrating along a chord at distance \(s\) from \(c\), \(|s|<R\), gives
\[
\frac M{2\pi R}\int_{-\sqrt{R^2-s^2}}^{\sqrt{R^2-s^2}}\frac{dy}{\sqrt{R^2-s^2-y^2}}=\frac M{2R}.
\]
It thus has precisely the required uniform marginals. Uniqueness follows again from characteristic functions. QED.

## Theorem 2 (one width, all-dimensional obstruction for rolling-ball bodies)

Assume \(0<h<\min_u W(u)\), \(\operatorname{conv}(\operatorname{supp}\mu)=K\), and all proper closed slabs of width \(h\) have a common mass for each fixed direction (this theorem allows that mass to depend on direction). Suppose there is a uniform \(r>0\) such that at every \(z\in\partial K\) an interior tangent ball \(z-rn+rB_d\subset K\) exists for some unit \(n\). Write \(K_\epsilon=\{x\in K:\operatorname{dist}(x,\partial K)\le\epsilon\}\). There exist constants \(c>0,\epsilon_0>0\), depending on the data, such that
\[
\mu(K_\epsilon)\ge c\,\epsilon^{(3-d)/2}\qquad (0<\epsilon<\epsilon_0).
\]
In particular no such measure exists for \(d\ge4\), and in \(d=3\) any such measure must charge the boundary. In \(d=2\) a boundary-layer mass of order at least \(\sqrt\epsilon\) is necessary. The latter exponent is sharp: the disk Archimedean density and our noncircular ellipse construction both have this order. The rolling-ball hypothesis includes balls, ellipsoids and compact smooth convex bodies with a uniform interior rolling radius.

**Proof.** Define the support gap \(g_u(x)=b(u)-u\cdot x\), nonnegative for \(x\in K\). For \(0<\epsilon<\min(h,\min_u W(u)-h)\), compare the two proper slabs \([b(u)-h,b(u)]\) and \([b(u)-h-\epsilon,b(u)-\epsilon]\) in projected coordinates. Canceling their common part gives the exact equality, including atoms,
\[
\mu\{0\le g_u<\epsilon\}=\mu\{h<g_u\le h+\epsilon\}.
\tag{1}
\]
Let \(\sigma\) be normalized spherical surface measure.

For the upper bound on the integral of the left side, take any \(x\in K\). If \(g_u(x)<\epsilon\) for some \(u\), then \(\operatorname{dist}(x,\partial K)\le g_u(x)<\epsilon\), by traveling from \(x\) in direction \(u\) until leaving \(K\). Choose a nearest boundary point \(z\). Its tangent ball gives
\[
 b(u)\ge u\cdot z+r(1-u\cdot n),
\qquad
g_u(x)\ge r(1-u\cdot n)-|x-z|.
\]
For every \(u\) with \(g_u(x)<\epsilon\) we therefore have \(1-u\cdot n<2\epsilon/r\). The directions lie in a spherical cap whose angular radius is at most \(\pi\sqrt{\epsilon/r}\), using \(1-\cos t=2\sin^2(t/2)\) and \(\sin(t/2)\ge t/\pi\) for \(0\le t\le\pi\). Its measure is at most \(C_d(\epsilon/r)^{(d-1)/2}\), by the usual spherical polar integration (bound \(\sin t\le t\)). Thus Tonelli's theorem gives
\[
\int_{S^{d-1}}\mu\{0\le g_u<\epsilon\}\,d\sigma(u)
\le C_d(\epsilon/r)^{(d-1)/2}\mu(K_\epsilon).
\tag{2}
\]

For the lower bound on the integral of the right side, fix any \(u_0\) and choose \(x_0\in\operatorname{supp}\mu\) maximizing \(u_0\cdot x\). Such a point exists with \(u_0\cdot x_0=b(u_0)\), by compactness of support and its convex hull hypothesis. Then \(g_{u_0}(x_0)=0\) and \(g_{-u_0}(x_0)=W(u_0)>h\). Choose \(\delta>0\) and a relative neighborhood \(V\) of \(x_0\) in \(K\) such that \(g_{u_0}(x)<h-\delta\) and \(g_{-u_0}(x)>h+\delta\) for every \(x\in V\). We have \(\mu(V)>0\) by the definition of support.

For every \(x\in K\), \(u\mapsto g_u(x)=\max_{y\in K}u\cdot(y-x)\) is Lipschitz with constant \(D=\operatorname{diam}K\) for spherical arc distance. Along each great semicircle \(u(t)=u_0\cos t+v\sin t\), \(0\le t\le\pi\), \(v\in S^{d-2}\subset u_0^\perp\), and any \(x\in V\), let \(t_2\) be the first time \(g_{u(t)}(x)=h+\epsilon\), and \(t_1\) the last time before \(t_2\) with gap \(h\). These exist by continuity for \(0<\epsilon<\delta/2\). On \((t_1,t_2)\) the gap lies strictly between \(h\) and \(h+\epsilon\), and \(t_2-t_1\ge\epsilon/D\) by Lipschitzness. Also \(t_1\ge\delta/D\) and \(t_2\le\pi-\delta/(2D)\). The spherical volume element \(\sin^{d-2}t\,dt\,d\sigma_{d-2}(v)\), including the two meridians for \(d=2\), therefore yields \(\sigma\{u:h<g_u(x)\le h+\epsilon\}\ge c_0\epsilon\) uniformly on \(V\), where \(c_0>0\). Integrate in \(x\):
\[
\int_{S^{d-1}}\mu\{h<g_u\le h+\epsilon\}\,d\sigma(u)
\ge c_0\mu(V)\epsilon.
\tag{3}
\]
Combining (1)–(3) proves the stated inequality. In dimension three use \(K_\epsilon\downarrow\partial K\) and continuity from above of the finite measure. In higher dimensions the lower bound diverges. QED.

## Corollary (sharp planar integrability threshold)

For a smooth planar rolling-ball body, with boundary length finite, a nonzero absolutely continuous measure of convex-hull support \(K\) invariant for one admissible width cannot have density in \(L^p(K)\) for \(p\ge2\). Indeed the area of \(K_\epsilon\) is \(O(\epsilon)\) (standard inner boundary strip estimate for convex bodies, or the inward normal parametrization for smooth bodies). If \(f\in L^2(K)\), Hölder's inequality and absolute continuity of the integral yield
\[
\mu(K_\epsilon)\le |K_\epsilon|^{1/2}\Big(\int_{K_\epsilon}f^2\Big)^{1/2}=o(\sqrt{\epsilon}),
\]
contrary to Theorem 2. On finite-area \(K\), \(L^p\subset L^2\) for \(p>2\). Our explicit ellipse density is bounded by a constant times \((1-|A^{-1}x|^2)^{-1/2}\), hence belongs to \(L^p\) for every \(1\le p<2\), showing sharpness. More locally, if the density is positive continuous in the interior, then it cannot be essentially bounded near any unique exposed support point: the cap mass at that point would be \(o(\epsilon)\) from shrinking slice diameter, whereas the translated strip in (1) contains an interior rectangle of thickness \(\epsilon\) with density bounded below. This contradicts (1).

## Additional one-width restriction

If \(\mu\) has full support \(K\), no mass on hyperplanes, and common proper-slab mass \(C\) in every direction for \(h<\min W\), the entire directional width range lies in a single open interval \((nh,(n+1)h)\) with \(n\ge1\), or is a singleton integral multiple of \(h\). In fact if \(nh<W<(n+1)h\), covering by \(n+1\) proper slabs with positive overlap and packing \(n\) adjacent proper slabs leaving positive width gives \(nC<M<(n+1)C\); strictness follows from full support and zero hyperplane masses. For \(W=nh\) adjacent partition gives \(M=nC\). Therefore the same value \(M/C\) fixes either the unique interval or exact multiple across directions. In particular width oscillation is strictly less than \(h\), and encountering a single integral-multiple width forces constant width. This restriction does not imply a circle, since noncircular constant-width bodies exist.

## Scope and next directions

Theorem 1 addresses a stronger two-width variant, not the original single-width problem. Theorem 2 is an obstruction even without equal constants across directions, but only under a uniform rolling-ball condition and all-direction admissibility. It does not purport to reprove the recent Ghomi–Howard–Lai three-dimensional unweighted surface-area characterization. The small-width planar full-support question (e.g. \(h\ll\operatorname{diam} K\)) remains a useful stronger target: the explicit ellipse proof uses \(h>\operatorname{diam} K/2\). The literature search for the specific companion statements did not reveal an identical result, but priority is not claimed cleared; the Fourier and cap estimates use standard classical ingredients.