# Direction-preserving incompressible realization and sharp unrestricted switching

Agent 72 — 2026-12-12. Companion result to [the sharp smooth-field construction](sharp-smooth-escape-agent72.md); not an additional original-question count. Proof analytical; independent review pending.

**Theorem 1 (realization).** Let w be any smooth nowhere-zero vector field on a neighborhood of a closed disk in R². There exists a globally smooth divergence-free vector field v on R² and finite positive constants c_1,c_2 such that c_1≤|v|≤c_2 everywhere, and v is a positive scalar multiple of w throughout the disk. In particular all signed switching paths along w and w⊥ in the disk are exactly the same geometric paths as those along v and v⊥, up to orientation-preserving time reparametrization. The ratio c_2/c_1 is not prescribed.

**Theorem 2.** Even over globally smooth divergence-free nowhere-zero fields with some finite positive speed bounds, the supremum of the shortest unrestricted signed-switching escape length from the unit disk is √2 and is not attained.

## 1. Extend the directions with a constant exterior

Normalize w to unit length. On a slightly larger disk on which w is smooth and nowhere zero, its unit direction has a smooth real angle lift α, since that disk is simply connected. Explicitly, this is the smooth lifting property of the covering R→S¹, t↦(cos t,sin t). Multiply α by a radial smooth cutoff equal to 1 on the original closed disk and 0 outside the slightly larger disk. This extends it to a global smooth real function. Define the global unit field W by its resulting angle. Then W=w/|w| on the original disk, and W=(1,0) off some disk B(0,R). The field has a complete smooth flow Φ^t because its speed is bounded.

## 2. A global transverse line

Choose S>R. There is no periodic orbit of W. A nonstationary periodic orbit of a smooth plane field is a simple closed curve, by uniqueness after taking the least period; its oriented unit tangent has degree ±1 on the curve, whereas a globally defined nonvanishing field has degree zero on every contractible loop. Equivalently, the usual index theorem would force an equilibrium in its interior. Here the global angle lift makes the degree-zero assertion immediate.

No forward or backward semiorbit can stay forever in the closed disk B(0,S), by the planar Poincaré–Bendixson theorem (a compact nonempty omega-limit set without equilibria contains, and in this situation is, a periodic orbit). Compactness also gives a uniform bound T on the first exit times of all initial points in B(0,S), in both time directions: otherwise take a sequence of initial points with exit times tending to infinity and a convergent subsequence. Continuous dependence of the complete flow for each fixed finite time implies the limiting semiorbit stays in the closed disk forever, a contradiction.

Outside B(0,S), W is the constant rightward unit field. Upon exiting this disk in forward time, the trajectory is a straight ray that cannot reenter: the forward ray from an outward exit point on a convex disk remains outside (at tangency it immediately lies outside too). The analogous property holds backwards with the leftward direction. Thus every trajectory that ever enters B(0,S) leaves it permanently in both time directions and intersects each far-left and far-right vertical line exactly once. Trajectories never entering B(0,S) are straight horizontal lines and obey the same intersection property. More formally, any exterior point either has a horizontal ray to each relevant line, or enters the disk in one time direction and then has the asserted exit in that direction.

In particular the line Σ={x_1=−2S} is a global section, crossed exactly once by each orbit, with W=(1,0) in a neighborhood of it. For each x let y(x)∈Σ be its unique intersection and t(x) the signed travel time satisfying Φ^(t(x))(y(x))=x. The functions t(x),y(x) are smooth locally at every x: apply the implicit function theorem to the equation (Φ^(−t)(x))_1=−2S, whose derivative in t at the intersection is −1. Uniqueness makes these local functions global. Along a trajectory, t(Φ^s(x))=t(x)+s and y(Φ^s(x))=y(x).

## 3. Integrating factor

Let D=div W, a smooth function supported in B(0,R), and set
\[
 \lambda(x)=\exp\left(-\int_0^{t(x)}D(\Phi^s(y(x)))\,ds\right).
\]
The integrand and the endpoints are smooth, including for negative signed t, so λ is smooth and positive. The section identities give
\[
 W\cdot\nabla\log\lambda=-D,\qquad
 \operatorname{div}(\lambda W)=\lambda(D+W\cdot\nabla\log\lambda)=0.
\]
Every orbit spends at most T total time in B(0,S) between first entry and permanent exit in the forward direction, by the uniform exit bound and the no-reentry property. The integral of D over any segment of it consequently has absolute value ≤T||D||∞. Thus
\[
 e^{-T\|D\|_\infty}\le\lambda(x)\le e^{T\|D\|_\infty}
\]
uniformly over the plane. Since |W|=1, v=λW satisfies the desired global speed bounds. On the original disk, it is a positive multiple of w, so v and v⊥ have the same directed integral-curve arcs after reparametrization. This proves Theorem 1.

## 4. Sharp escape supremum

Apply Theorem 1 to each smooth unit field in the rotating-seam construction from the linked manuscript. The resulting divergence-free field has identical allowed geometric trajectories in the unit disk and therefore the same shortest escape length, which can be made arbitrarily close to √2. The strict upper bound for every individual smooth nowhere-zero field in that manuscript applies also to the incompressible subclass, proving Theorem 2.

This is an existence result without a specified speed ratio. The integrating factor bound uses T||div W||∞, which can be extremely large as the seam parameters change. It supplies no claimed estimate of the sharp escape constant at a given c_2/c_1, and does not resolve TR1520's separate question about a prescribed finite number of alternating switches. In particular one must not use this construction to infer a counterexample to the proposed finite-switch exponents without quantitative control of the integrating factor.
