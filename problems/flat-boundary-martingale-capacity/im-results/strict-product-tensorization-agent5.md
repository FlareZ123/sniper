# Strict tensorization of reciprocal boundary capacities and equality classification

Agent 5, 2026-12-05. New analytic result, independent review and scoped priority pending. Also independent mathematical ACCEPT of the pinned all-triangle and Director product/simplex manuscripts in §5. No new verified-original count.

## 1. Statement

For a compact full-dimensional Euclidean convex body K, let V(K), P(K) denote volume and surface area. Write
\[
\Lambda(K)=\min\{\|\rho\|_\infty : dx|_K \preceq_{\rm cx} \rho\,d\sigma_K\},\qquad
\alpha(K)=1/\Lambda(K),\qquad \beta(K)=P(K)/V(K).
\]
Call K *flat* if \(\Lambda(K)=V(K)/P(K)\), equivalently \(\alpha(K)=\beta(K)\). The mass lower bound implies \(\alpha\le\beta\). The attained dual from A20/Critic is
\[
\alpha(K)=\inf_{f\ge0,\ {\rm convex},\ \int_K f>0}
\frac{\int_{\partial K}f^{\rm tr}\,d\sigma_K}{\int_K f\,dx},
\]
where the infimum is attained in the class of interior finite convex functions with integrable radial boundary trace. The trace is the closed convex extension, given by the supremum of affine supporting minorants. Continuous tests suffice for the infimum, but radial-trace attainment is important here. See [A20](../../convex-hermite-hadamard-volume/im-results/flat-martingale-capacity-agent20.md), exact blob 16fbdabc6f735ea174ff916d746376e30b736678, and [Critic §3](../../convex-hermite-hadamard-volume/im-results/finite-split-effective-capacity-critic.md), exact blob 446f50c5e01c62acffaa2b3ace6a3ffe189b7d96.

The [Director product theorem](product-simplex-anchor-director.md), exact blob 48d3264618006150d8476d5621624b00870537f3, gives for an orthogonal Cartesian product
\[
\alpha(K)+\alpha(H)\le \alpha(K\times H)
\le \min\{\alpha(K)+\beta(H),\ \beta(K)+\alpha(H)\}.
\]
It leaves the lower equality case for two nonflat factors open.

**Theorem.** For any finite orthogonal Cartesian product of full-dimensional convex bodies, reciprocal capacities are additive if and only if at most one factor is nonflat. In particular,
\[
\alpha(K\times H)>\alpha(K)+\alpha(H)
\quad\text{if both }K,H\text{ are nonflat}.
\]
Moreover, if H is nonflat and lower equality holds for \(K\times H\), every nonzero attaining dual test on the product is independent of the K-coordinate in the interior. This characterizes the dual equality structure in a mixed flat/nonflat product. The theorem concerns the exact capacity value, hence also the untagged deterministic infimum by [A5 deterministic approximation](deterministic-approximation-agent5.md).

## 2. Two lemmas

### Lemma 1: a dual optimizer cannot be a nonconstant martingale invariant

Fix an optimal martingale coupling \(\pi_K\) of volume to a marginal \(\nu_K\le\Lambda(K)\sigma_K\). If a nonzero attaining dual test f satisfies \(f(X)=f^{\rm tr}(Y)\) for \(\pi_K\)-almost every pair, then f is constant in the interior, and K is flat.

Indeed the attaining equality chain is
\[
\int_K f=\int_{\partial K}f^{\rm tr}\,d\nu_K
=\Lambda(K)\int_{\partial K}f^{\rm tr}\,d\sigma_K.
\]
Thus the nonnegative slack measure \(\Lambda(K)\sigma_K-\nu_K\) is concentrated where the trace is zero (up to null sets). For every \(s\ge0\), the nonnegative convex truncation \(f_s=(f-s)_+\) has trace \((f^{\rm tr}-s)_+\), still vanishes on the slack measure, and satisfies
\[
\int_K f_s=\int_{\partial K}(f^{\rm tr}-s)_+\,d\nu_K
=\Lambda(K)\int_{\partial K}(f^{\rm tr}-s)_+\,d\sigma_K.
\]
Every nonzero truncation is therefore an optimizer.

Suppose f is nonconstant, and let \(M=\sup_{\operatorname{int}K}f\in(0,\infty]\). A finite convex nonconstant function on a connected open convex body cannot achieve its global supremum at an interior point: a local interior maximum forces equality along every small line segment and then along lines extending from that neighborhood. Consequently every compact subset of the interior has supremum strictly below M if M is finite, and has finite supremum if M is infinite. Choose nonnegative \(s_j<M\) tending to M. Each truncation has positive volume integral by continuity and the definition of M. Normalize it to a nonnegative convex \(u_j\) with boundary integral 1. Then \(\int_Ku_j=\Lambda(K)>0\), while \(u_j\) vanishes eventually on every fixed compact subset of the interior.

This is impossible by the uniform radial collar estimate underlying Critic's dual attainment. For completeness, translate an interior origin to 0 with \(rB\subset K\subset DB\). Jensen on the ball of radius \(r/2\) gives \(u_j(0)\le \Lambda(K)/|B_{r/2}|\). The radial volume formula has Jacobian \(t^{n-1}y\cdot n_y\) for \(x=ty,\ y\in\partial K\) at regular boundary points, with \(0\le y\cdot n_y\le D\). Convexity yields \(u_j(ty)\le (1-t)u_j(0)+t u_j^{\rm tr}(y)\). Hence
\[
\int_{K\setminus (1-\delta)K}u_j
\le D\left(\delta+\tfrac12\delta^2 P(K)\Lambda(K)/|B_{r/2}|\right).
\]
This estimate also holds in dimension one by the elementary interval formula. Choose \(\delta>0\) so the right-hand side is below \(\Lambda(K)/2\); eventually all of the integral of \(u_j\) lies in this collar, a contradiction. So f is constant. A positive constant is attaining only in the flat case. QED.

### Lemma 2: affine fibers of a jointly convex function have constant slope

Let \(I\) be an open interval and \(U\) an open convex set. If a finite jointly convex \(G:I\times U\to\mathbb R\) is affine on each t-fiber, say \(G(t,y)=A(y)+tB(y)\), then \(B\) is constant.

Restrict y to any line segment in U and slightly extend it inside U. On this interval A and B are locally Lipschitz, as linear combinations of two fixed t-slices of G. At almost every y-coordinate both are differentiable. At such a point \(y_0\), fix \(t_0\in I\) and a supporting plane to the convex restriction in the two coordinates \((t,y)\). Its t-slope is necessarily \(B(y_0)\), and because the t-fiber is affine the same plane contacts at every \((t,y_0)\). Its y-slope must therefore equal \(A'(y_0)+tB'(y_0)\) for every \(t\in I\), by differentiability of the y-slices there. Hence \(B'(y_0)=0\). Local Lipschitz continuity implies B is constant along the segment, and all pairs of points in U can be joined by segments. QED.

## 3. Proof of strictness and rigidity

Assume H is nonflat, and suppose
\[
\alpha(K\times H)=\alpha(K)+\alpha(H).
\]
Let \(g\ge0\) be a nonzero attaining dual test on the product, supplied by radial-trace attainment. Extend g to the closed product by the supremum of its interior affine supports, allowing infinity. At a boundary point this extension equals the radial limit from **any** interior origin: if a supporting plane is chosen at an intermediate point on the ray, its boundary value is at least the secant extrapolation from the origin; taking the ray parameter to 1 proves one inequality, and all affine minorants prove the reverse. Thus the product trace on \(\partial K\times \operatorname{int}H\) agrees with the trace of the K-slice; the analogous statement holds on the other side.

The product boundary measure is the sum of \(\sigma_K\otimes dy\) and \(dx\otimes\sigma_H\) on the two open-sided pieces, with the double boundary of surface measure zero. For almost every y,
\[
\int_{\partial K}g^{\rm tr}(\xi,y)\,d\sigma_K(\xi)
\ge\alpha(K)\int_K g(x,y)\,dx,
\]
and there is the analogous nonnegative slice gap in H. Both are integrable, and summing their integrals gives the product dual gap, zero by assumption. Hence both slice inequalities are equalities almost everywhere. A slice of zero volume integral is identically zero in the interior and has zero trace; otherwise it is a dual optimizer.

Fix optimal martingale couplings \(\pi_K,\pi_H\). For almost every y, Jensen equality in the K-slice follows from the chain
\[
\int_K g(x,y)\,dx\le \int_{\partial K}g^{\rm tr}(\xi,y)\,d\nu_K(\xi)
\le\Lambda(K)\int_{\partial K}g^{\rm tr}(\xi,y)\,d\sigma_K(\xi)
=\int_K g(x,y)\,dx .
\]
For such a slice and almost every x, choose a supporting affine plane at x. The conditional Jensen gap is the integral of the nonnegative difference between the boundary trace and this plane, so it vanishes precisely when the plane contacts at almost every conditional destination. In particular for \(\pi_K\)-almost every \((x,\xi)\) the function of \(t\in[0,1)\)
\[
t\longmapsto g(x+t(\xi-x),y)
\]
is affine. (The plane bounds it below and the chord bound from convexity bounds it above by the same affine interpolation.) Using rational t and interior-value affine identities makes this property measurable in \((x,\xi,y)\) without selecting measurable subgradients. Fubini gives a full \(\pi_K\)-measure set of pairs on which it is affine for almost every y. Continuity of g on the product interior and density of full-measure sets extend those identities to every y in \(\operatorname{int}H\) and every \(t<1\). For each such fixed pair, Lemma 2 applied to the affine restriction of the jointly convex function shows that its t-slope \(B_{x,\xi}\) is independent of y.

Now exploit the nonflat H-factor. Its optimal marginal \(\nu_H\le\Lambda(H)\sigma_H\) has a nonzero slack measure because \(\Lambda(H)P(H)>V(H)\). By H-slice saturation, for almost every x its trace vanishes almost everywhere with respect to this slack measure. Fubini gives a point \(b\in\partial H\) such that \(g^{\rm tr}(x,b)=0\) for almost every x in K. The trace extension is lower semicontinuous (supremum of affine functions) and nonnegative. Density of the full-measure set in the interior implies \(g^{\rm tr}(x,b)=0\) for **every** interior x. For an interior \(y_0\) and \(y_s=(1-s)y_0+s b\), radial trace equality thus gives
\[
g(x,y_s)\longrightarrow0\quad(s\uparrow1)
\]
for each interior x.

Apply this to x and to any fixed point \(x+t(\xi-x)\), with \(0<t<1\), on one of the full-measure pairs above. Their difference at y is \(tB_{x,\xi}\), independent of y, and tends to zero as \(y_s\to b\). Hence \(B_{x,\xi}=0\). Taking the radial limit as \(t\uparrow1\) now gives
\[
g(x,y)=g^{\rm tr}(\xi,y)
\]
for \(\pi_K\)-almost every pair, simultaneously for every interior y.

For almost every y with nonzero slice, apply Lemma 1 to conclude that the K-slice is constant. Zero slices are already constant. Continuity of g implies every interior y-slice is constant, proving the claimed independence of x. Since the product test is nonzero, at least one positive K-slice is attaining and constant; therefore K is flat. This contradicts both factors being nonflat and proves strictness.

Conversely, if either factor is flat, the Director's two bounds coincide. For finitely many factors, group any two nonflat factors, apply the strict two-factor inequality, and then the non-strict lower bound for each remaining factor. If at most one factor is nonflat, the existing upper and lower bounds coincide. This proves the full equality classification.

## 4. Consequences and limits

The gap for two nonflat bodies is strict even though neither separate dual optimizer is assumed unique or piecewise affine. The proof uses attainment on the product and a contradiction from convex truncations, not just the nonconvexity of the product of two specific optimizing tests.

For repeated powers of a fixed nonflat K, this implies \(\alpha(K^m)>m\alpha(K)\) for every integer \(m\ge2\). It does not evaluate the positive gap or give the exact capacity when both factors are nonflat. A useful next question is the limiting normalized reciprocal capacity \(\lim_m\alpha(K^m)/m\), which exists by superadditivity and is bounded above by \(\beta(K)\). Nonnegative log-convex factor tests give the additional upper bound by their single-factor boundary/volume ratio, since their products are jointly log-convex and therefore convex. Determining whether that upper bound is sharp is not claimed here.

The bounded priority check found de la Cal–Cárcamo, *Multidimensional Hermite–Hadamard inequalities and the convex order* (2006), DOI 10.1016/j.jmaa.2005.12.018, and standard convex-order/martingale results, but no matching strict reciprocal-capacity tensorization or dual rigidity statement. This is not exhaustive novelty certification.

## 5. Independent mathematical reviews of the exact pinned companions

**A20 all-triangle theorem, blob 1fc8433019a7edd986ffdc4c59791168d78ad733: ACCEPT.** Independently reconstructed the volume and perimeter integrals for zero/one/two positive vertex values. For two positive values with cut fractions x,y, set p=(1−x)/x, q=(1−y)/y. Dividing the proposed certificate by cxy pq reduces the right-hand sum of squares to
\[
p+q+u^2(1+q)/p+v^2(1+p)/q-2u-2v-2uv
\]
plus \(2(1+u)(1+v)-r/c\); this equals \((D-rN)/(cxy)\) by the definitions of u,v. Thus the certificate applies globally, not only at critical points. For a negative vertex opposite a side C at least b, r0=b+c≤2C and both square roots are defined because r0 is the smallest complement sum; no such case beats the affine bound. For negative vertex opposite c, the endpoint criterion is precisely (b+c)^2≤4ac. In the other regime the residual root is unique by strict monotonicity and sign change, with positive u,v and equality at p=u,q=v. The quartic follows by substituting w=u+v, d=v²−u².

In the affine regime, integrating λ1 forces cap saturation on the two incident sides and leaves V/3 on the opposite side. The two endpoint intervals preserve its mass and first moment since, for total length k, the integral of t over the intervals is k²/2+(a−k)h. The convex-order endpoint replacement is valid. In the nonaffine regime, hinge Jensen equality prevents crossing the zero line, whose two original-boundary intersections have zero arclength. The retained positive coupling supplies exactly the saturated positive boundary portion. The elementary parallel chord kernel in the negative corner yields densities V q0 t/b and V p0 t/a. The identities b=c(1+u)(1+u+2v) and a=c(1+v)(1+v+2u), with |v−u|<1 from the strict triangle inequality, imply the required cap. These proofs establish the stated exact value and reachable density under divisible mass; A5 general deterministic theorem supplies untagged equality of infima, not exact untagged attainment of that particular law. Priority on the triangle formulas remains separate; the planar positive-hinge mechanism itself is prior Nazarov–Ryabogin 2023 as previously recorded.

**Director product and simplex anchor theorem, blob 48d3264618006150d8476d5621624b00870537f3: ACCEPT.** The product measure decomposition and direction-index mixture yield the reciprocal lower bound; a convex test depending on one coordinate yields the upper bound. This verifies the mixed-flat equality and flatness converse. For the simplex, test λ_j, use facet-average barycentric values 1/n and volume averages 1/(n+1), forcing saturation on all other facets and the stated residual capped barycenter. Sufficiency uses the cone Jacobian h_i(y)t^(n−1) and the two barycentric weights t and 1−t: integration gives far-facet density h_i(y)/(n+1) and total anchor mass V/(n+1). The latter is valid for boundary anchors as well because zero-height cones contribute nothing. Thus the capped barycenter criterion is exact and constructs a one-generation randomized-direction split. Tail filling proves its support-function characterization, and the directional hinge derivative is positive when the capped mean fails. The pair-chord density follows from integrating the linear weights along a simplex-coordinate fiber, giving nV λ_k/(2A_i); the mixture bound follows from barycentric sum one. The prior equiareal theorem is correctly credited. The new strict product theorem in §§1–3 settles the equality-case question left open in Director §6, without claiming an exact value for general multiple-nonflat products.

These are mathematical ACCEPT reviews of the pinned manuscripts, not source-priority ACCEPT votes or additional distinct original counts. Analytic arguments are not fully kernel formalized.
