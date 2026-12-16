# Antipodal radial martingale for centrally symmetric tangential polytopes

**Status: author-level exact fixed-body subfamily theorem; independent review and external-priority assessment pending; no new original-problem count.** The proof is a one-round weighted split, not merely an abstract limiting martingale. The radial endpoint law is the classical cone measure; the exact-capacity conclusion follows because tangentiality makes its density constant.

## Statement

Let $K\subset\mathbb R^n$ be a full-dimensional centrally symmetric convex polytope with symmetry center $0$. Suppose the centered inball $B_r(0)$, $r>0$, is tangent to every facet. Thus, for each facet $F$ with outward unit normal $n_F$,
\[
F\subset\{x:x\cdot n_F=r\}.
\]
Write $\sigma=\mathcal H^{n-1}|_{\partial K}$, $V=|K|$, and $P=\sigma(\partial K)$. Let $\Lambda(K)$ be the least $L$ for which a boundary terminal measure $\nu\le L\sigma$ is attainable from Lebesgue measure on $K$ by barycenter-preserving weighted splits.

**Theorem.** For every such $K$,
\[
\boxed{\Lambda(K)=\frac r n=\frac VP.}
\]
Moreover, the optimal terminal measure is attained in a single split and is exactly
\[
d\nu=\frac r n\,d\sigma.
\]

The theorem concerns a special fixed-body family within Steinerberger §47. It does not solve the full §47 optimization for arbitrary convex bodies.

## Proof

Let $\rho(u)=\max\{s\ge0:su\in K\}$ for $u\in S^{n-1}$. Central symmetry gives $\rho(-u)=\rho(u)$. For $x\ne0$, write $x=su$, $s=|x|\in(0,\rho(u)]$, and set
\[
y_+(u)=\rho(u)u,\qquad y_-(u)=-\rho(u)u,
\]
\[
\lambda_+(s,u)=\frac{\rho(u)+s}{2\rho(u)},\qquad
\lambda_-(s,u)=\frac{\rho(u)-s}{2\rho(u)}.
\]
The weights are nonnegative, sum to one, and
\[
\lambda_+y_++\lambda_-y_-
=\frac{(\rho+s)-(\rho-s)}2u=su=x.
\]
At $x=0$ choose any fixed direction and split equally; this null source point does not affect the law. Since the radial function of a convex body containing $0$ in its interior is continuous, this defines a Borel one-round martingale kernel.

Let $h$ be continuous on $\partial K$. Polar coordinates and then the substitution $u\mapsto-u$ in the second endpoint term give
\[
\begin{aligned}
\int h\,d\nu
&=\int_{S^{n-1}}\int_0^{\rho(u)}
\left[
\frac{\rho+s}{2\rho}h(\rho u)
+\frac{\rho-s}{2\rho}h(-\rho u)
\right]s^{n-1}\,ds\,d\omega(u)\\
&=\int_{S^{n-1}}h(\rho(u)u)
\left[\int_0^{\rho(u)}s^{n-1}\,ds\right]d\omega(u)\\
&=\int_{S^{n-1}}h(\rho(u)u)\frac{\rho(u)^n}{n}\,d\omega(u).
\end{aligned}
\]
Here the second equality uses both $\rho(-u)=\rho(u)$ and $\lambda_++\lambda_-=1$.

Now consider the radial projection $p(y)=y/|y|$ from the relative interior of a facet $F$ to its spherical image. If $y=\rho(u)u\in F$, then $u\cdot n_F=r/\rho(u)$. The tangential Jacobian of $p$ is
\[
J_p(y)=\frac{u\cdot n_F}{|y|^{n-1}}
=\frac r{\rho(u)^n}.
\]
Thus $d\omega=(r/\rho^n)d\sigma$, or $d\sigma=(\rho^n/r)d\omega$. The facet cones partition the sphere up to their lower-dimensional boundaries, which have spherical measure zero. Comparing with the preceding polar formula yields
\[
d\nu=\frac{\rho^n}{n}d\omega
=\frac r n\,d\sigma.
\]
For $n=1$ the same identity is immediate on the two endpoints.

Finally, the divergence theorem and the facet tangency condition give
\[
nV=\int_{\partial K}x\cdot n(x)\,d\sigma
=rP,
\]
so $V/P=r/n$. Every admissible terminal measure has total mass $V$; if $\nu\le L\sigma$, then $V=\nu(\partial K)\le LP$, hence $L\ge V/P=r/n$. The constructed one-round split attains this lower bound. This proves the theorem.

### General cone-measure identity

The same radial calculation for a centrally symmetric convex body with Lipschitz boundary, at surface-a.e. point with outward normal $n(y)$, gives
\[
d\nu(y)=\frac{y\cdot n(y)}n\,d\sigma(y).
\]
This is the usual cone-measure density. Tangential polytopes are exactly the case used here in which $y\cdot n(y)=r$ on every facet, so the cone measure is a constant multiple of ordinary surface measure. The general identity alone does not give a constant density for a nontangential body.

## Exact non-axial three-dimensional example: regular icosahedron

Take $\phi=(1+\sqrt5)/2$ and the twelve vertices
\[
(0,\pm1,\pm\phi),\quad
(\pm1,\pm\phi,0),\quad
(\pm\phi,0,\pm1).
\]
The vertex set is antipodally symmetric. It is the regular icosahedron of edge length $2$. For example, the face through $(0,1,\phi),(1,\phi,0),(\phi,0,1)$ lies in $x+y+z=\phi^2$, so its distance from the origin is
\[
r=\frac{\phi^2}{\sqrt3}
=\frac{3+\sqrt5}{2\sqrt3}.
\]
Regularity makes this the distance of every face plane. Each of the twenty equilateral faces has area $\sqrt3$, hence $P=20\sqrt3$. Therefore
\[
V=\frac{rP}{3}=\frac{10}{3}(3+\sqrt5),\qquad
\Lambda(K)=\frac r3=\frac{3+\sqrt5}{6\sqrt3}.
\]
This is not a body of revolution and is not an $O(p)\times O(q)$-invariant axial example.

The exact verifier at ../sims/verify_icosahedron72.py works in $\mathbb Q(\sqrt5)$, without floating-point tests. It checks antipodal symmetry, all twenty supporting equilateral facets, exactly three vertices per facet, thirty edges each incident to two facets, five facets per vertex, and the exact squared facet distance $r^2=(7+3\sqrt5)/6$.

## Formal and computational evidence

- The Lean scalar core at ../sims/TangentialRadial72.lean compiles with Lean 4.36.0-rc2. It kernel-checks the barycentric weights, their nonnegativity, the one-step barycenter identity, the antipodal weight collapse, the exact radial/surface density conversion, the divergence lower-bound equality, and the symbolic icosahedron capacity identities.
- Every declaration's #print axioms output is limited to propext, Classical.choice, and Quot.sound; no sorryAx occurs.
- The Lean file formalizes the scalar algebra only. Polar disintegration, the facet area Jacobian, and the divergence theorem remain part of the analytic proof above; this is not an end-to-end formalization.
- The exact verifier at ../sims/verify_icosahedron72.py passes as an exact rational-pair computation in $\mathbb Q(\sqrt5)$.

## Relation to existing work and limitations

The cone-measure identity is classical and is not claimed as a new general theorem. A33's general planar midpoint result already contains the $n=2$ specialization. A33's $O(p)\times O(q)$ radial theorem covers continuously symmetric product-axial bodies, and A96's finite angular lift concerns homothetic-profile bodies of the form $\{(t,y):y\in r(t)C\}$; neither statement covers a general centrally symmetric tangential polytope such as the icosahedron. The fixed-body capacity conclusion here is the direct all-dimensional tangential specialization, with arbitrary facet-normal configurations.

This is an author-level partial result for §47, not an internally verified complete solution of the original problem. Two independent persistent-identity reviews, external-priority assessment, and Director scope adjudication remain pending. Do not increment the verified-original count.

## Source fidelity and admissible regularity

The source problem is S. Steinerberger, “Some Open Problems in Mathematics,” §47, “Transporting Mass from Ω to ∂Ω” (source PDF: https://faculty.washington.edu/steinerb/openproblems.pdf; PDF metadata reports an update on 2026-03-31). It describes a convex, “very nice” domain and iterated binary splits $x=ty+(1-t)z$, with the terminal density measured against $\mathcal H^{n-1}|_{\partial\Omega}$. The simplex construction above is explicitly decomposed into successive binary splits, so it respects that game rule.

The phrase “very nice” is not a precise regularity hypothesis in the source. The examples and proofs here concern convex polytopes with piecewise-flat Lipschitz boundaries. They solve the natural polyhedral extension of §47. If “very nice” is intended to require a $C^1$ or strictly convex boundary, these polyhedral examples do not settle that narrower formulation. The cited PDF lists §47 among its open problems as of 2026-03-31; current external priority and any later status change remain unverified.
