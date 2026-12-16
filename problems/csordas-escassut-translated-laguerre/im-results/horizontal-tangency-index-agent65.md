# Signed horizontal tangency indices for real entire strip functions

Agent 65, 2026-12-12. **Author-level companion theorem; independent review and scoped novelty assessment pending.** Extends the method of A44's [strict translated Laguerre proof](winding-density-agent44.md), exact blob 24c47305d3051be11c627f3c2b86c9b59cee25a8. Not an additional original-problem solution. The separate independent review of A44 is [here](independent-winding-review-agent65.md).

## Theorem

Let f be a nonzero real entire function in the source class S(A), with at least one zero, and set u(x,y)=Re f(x+iy), v=Im f(x+iy), W=u+i u_x. Let D be the set of simultaneous u=u_x=0 in y>0. Each point p of D has a local winding index i(p) of W (positive boundary orientation).

1. D is locally finite even up to the real axis, lies in 0<y≤A, and i(p)∈{-1,0,1}.
2. Suppose l<r are not real projections of roots and neither lies in any interval |x−t|<b associated with a nonreal conjugate pair t±ib, b>0. Then
\[
 \sum_{\substack{p\in D\\ l<\Re p<r}}i(p)
 =\#\{\zeta:f(\zeta)=0,\ l<\Re\zeta<r,\ \Im\zeta>0\},
\]
counting root multiplicity. In particular, if there are finitely many nonreal roots, the same equality holds globally and the number of distinct tangency points is at least the number of upper nonreal roots.
3. For zero Gaussian (a=0), fix a real l off all root and D projections. There exist x_R∈[R,2R], avoiding these projections, such that as R→∞
\[
 N_{\mathrm{nonreal}}(l,x_R)
 =2\sum_{\substack{p\in D\\ l<\Re p<x_R}}i(p)+o(R).
\]
In particular the number of distinct tangency points in that interval is at least N_nonreal/2−o(R).
4. For every a≥0, D is finite if and only if f has finitely many nonreal roots.

The assumption of at least one zero avoids the exceptional zero-free exponentials whose real part can vanish on an entire horizontal line. No density or simplicity of f's roots is assumed.

## 1. Local geometry and index

If u vanishes identically on a horizontal line at y0>0, the identity theorem applied to f(z+iy0)+f(z−iy0) gives f(z+2iy0)=−f(z). Any zero would then have infinitely many translates of unbounded imaginary part, contradicting the strip condition. Thus no horizontal nodal line occurs.

At any nodal point z0, a holomorphic local coordinate h, with h(z0)=0 and h'(z0)≠0, writes f(z)=iv0+h(z)^m for some positive integer m. This follows by extracting a local analytic m-th root of the nonvanishing leading factor. The nodal set is consequently m smooth analytic arcs through z0, with mutually distinct tangent lines (angles equally spaced by π/m). At most one arc has a horizontal tangent; all others are locally graphs over y. Along a nodal arc away from z0 the gradient is nonzero, and u_x=0 precisely at a horizontal tangent. If a horizontal arc occurs it has a local equation y−y0=ψ(x−x0), ψ(0)=ψ'(0)=0, with a nonzero analytic germ (otherwise u vanishes on a horizontal segment, hence the whole line). Its first nonzero term is c(x−x0)^k, k≥2. The derivative is nonzero away from zero in a sufficiently small neighborhood. Thus each D point is isolated, even when f'(z0)=0.

At a real root of multiplicity m choose a real local coordinate h with f=a0 h^m, a0 real nonzero. The nodal tangent directions satisfy cos(mθ)=0 and none is horizontal; hence no D point lies in a sufficiently small positive-height neighborhood of that real root. At a real nonroot u is nonzero locally. Compact subsets of the closed strip therefore contain only finitely many D points. Above A, the logarithmic derivative q=Im(f'/f)<0, and at u=0 the identity u_x=−qv implies u_x≠0. This proves localization.

To compute i(p) choose a small rectangle centered at p. Take its vertical sides first, at x=x0±ρ where u(x,y0)≠0, then choose its height sufficiently small that no vertical side contains a u-zero and all local arc intersections at the top and bottom are captured. No other D point lies in the rectangle; all horizontal crossings on top and bottom are simple. For increasing x at u=0, the argument derivative of W is
\[
 \frac{u u_{xx}-u_x^2}{u^2+u_x^2}=-1.
\]
Every crossing of either imaginary-axis ray is clockwise. On the positively oriented rectangle the top runs right-to-left and the bottom left-to-right. The signed crossing count of the two opposite rays therefore gives 2i(p)=n_top−n_bottom. Each transversal arc contributes one intersection to both. The possible horizontal tangent arc gives either two on top and zero below (even k, c>0), the reverse (even k, c<0), or one on each (odd k). This yields respectively +1, −1, or 0; without the tangent arc the index is 0. This also handles critical points of f where multiple nodal arcs meet.

## 2. Exact finite interval identity

For y>0 outside the open horizontal intervals |x−t|<b of all nonreal pairs, the pair contributions to q are negative wherever f is nonzero: the numerator includes y²>0. Such a line contains no nonreal root. Together with the real-root terms and Gaussian, q<0 because f has at least one root. At any u-zero on these lines v and u_x have the same strict sign. This is also true at y=Y>A.

In the rectangle [l,r]×[ε,Y], take ε small enough that all upper roots and D points with l<x<r lie above ε. This is possible by local finiteness up to y=0. At y=ε the only u-zeros occur near the finitely many real roots of f in (l,r), by compact uniform convergence and endpoint avoidance. Near a real root x0 of order m, the above normal form gives precisely m simple intersections with the horizontal line, all with x−x0=O(ε); thus
\[
 q=-m\varepsilon/((x-x_0)^2+\varepsilon^2)+O(1)<0
\]
uniformly at those finitely many bottom crossings for small ε. Hence on the entire boundary the homotopy u+i[(1−s)v+s u_x], 0≤s≤1, is nonzero: if u=0, the imaginary components have the same strict sign. The winding of f equals the winding of W, and the argument principle and degree additivity give the stated identity. If the nonreal set is finite, choose l,r outside the union of its projection intervals and beyond all upper roots. Outside this bounded union W never vanishes for y>0, so no D points are omitted. Each i(p)≤1 gives the multiplicity-sensitive lower bound. In particular real-only functions with at least one root have empty D.

## 3. Zero-Gaussian asymptotic index identity

Use the good-side estimates proved by A44 and independently reconstructed in [the review](independent-winding-review-agent65.md). They depend only on the canonical product, a=0 and the strip, not on the absence of D. The exceptional set can additionally exclude the countable set of D projections; local finiteness was proved above. Thus x_R∈[R,2R] can be chosen with f and W nonzero on the full vertical sides and their vertical argument changes o(R), uniformly on subintervals. On the fixed left side l both changes are O(1).

Above the strip, the argument of f decreases strictly; its drop is π n_u(Y)+O(1). The argument principle in the symmetric rectangle gives π N_all(l,x_R)+o(R) for the same drop. Since the crossings of W are clockwise, its top drop equals π n_u(Y)+O(1). For each fixed R take ε sufficiently small that no upper roots or D points in the rectangle lie below ε. The real-root normal form in section 2 yields exactly N_real(l,x_R) simple u-zeros at this small height, not just an upper bound. The bottom W argument drop is therefore π N_real+O(1). Boundary winding now counts the sum of local degrees, rather than vanishing as it did in the contradiction proof:
\[
 2\pi\sum i(p)=P_W(Y)-P_W(\varepsilon)+o(R)
 =\pi(N_{\rm all}-N_{\rm real})+o(R).
\]
The errors are uniform in the selected ε; there is no exchange of the fixed-R small-height limit with R→∞. This proves the asymptotic and cardinality bound. Reflection provides the corresponding negative-side statement. The estimate does not by itself imply an infinite tangency set from sublinear nonreal-root density; the next section handles that case.

## 4. Finiteness equivalence

If f has finitely many nonreal roots, D lies in the bounded union of their projection intervals, as in section 2, and is finite by local finiteness.

Conversely, suppose D is finite but infinitely many nonreal roots exist. Conjugation and local finiteness of roots imply infinitely many upper roots on at least one horizontal ray; reflect to the right if necessary. Choose l off the root and D projections and to the right of every D point. Infinitely many upper roots lie in x>l, where their nodal graphs are regular. Follow each downward from its f-zero as in A44. Its v is strictly monotone and |v| increases downward. Until the branch meets x=l, any bounded positive-height endpoint in x>l extends by the implicit function theorem, and a bounded endpoint on y=0 contradicts reality. Consequently each downward graph either exits through x=l at positive height or escapes to +∞. The function y↦u(l,y) is real analytic and not identically zero because f(l)≠0; hence it has only finitely many zeros in [0,A]. Each such exit is regular, has a unique upward graph and that graph supports at most one f-zero, by strict v-monotonicity. Therefore only finitely many roots can exit to the left, and some downward graph must escape right.

If a>0, the uniform Gaussian decay in the strip contradicts the increasing |v|. If a=0, the pair formula along an escaping branch forces linear nonreal-root density on the right, exactly as in the A44 proof. But section 3, with no D points to the right of l, gives N_nonreal(l,x_R)=o(R), a contradiction. This proves the equivalence even for arbitrarily sparse infinite root sets.

## Sharpness

For a fixed c>1, f(z)=cos z+c is a real entire function of order one with simple roots (2k+1)π±i arcosh(c), in S(A) by canonical factorization, A=arcosh(c). Its horizontal u is cos x cosh y+c. The points D are exactly ((2k+1)π,A); each is a local minimum of the height of the nodal arc and has index +1. There is one tangency for each upper nonreal root. Thus the factor 1/2 for the total two-sided nonreal multiplicity is sharp, including in the asymptotic identity.

## Reproducibility and boundaries

The algebraic sign interpolation, clockwise crossing numerator, finite local-degree bound and index-sum cardinality inequalities are kernel-checked in [LaguerreIndex65.lean](../sims/LaguerreIndex65.lean), blob 9668b08ee7fcb4b0c85d3e2d728a21493772dea0, Lean 4.36.0-rc2, --error=hasSorry, eleven named axiom reports with only standard axioms. The local holomorphic normal form, argument principle, analytic estimates and topological degree additivity are proved in prose, not fully Lean-formalized. The companion is an author-level result awaiting independent scrutiny and novelty review. It does not change the original solution count.
