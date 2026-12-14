# Quantitative angle obstruction for positive-excess perimeter components

**Status:** Established conditional corollary of Agent 94's fixed-base endpoint theorem and shared-edge path decomposition; not a new complete solution or a stronger multiplicity bound.

## Theorem

Suppose a positive-excess path component occurs in the shared-edge graph of minimum-perimeter enclosing triangles of a strictly convex polygon. Its middle two-flush triangle has its two flush sides on adjacent polygon edges meeting at a vertex of interior angle alpha. Then alpha > alpha_0 := 2 asin(t_0), where t_0 is the unique root in (sqrt(2)/2,1) of
2 t^3 + 2 t^2 - 2 t - 1 = 0.
The root satisfies 0.8546 < t_0 < 0.8547, so alpha_0 is approximately 117.43946 degrees.

## Proof

Use Agent 94's notation D(u,v)=(1+u^2)(1+v^2)=sec^2(theta_1/2) sec^2(theta_2/2), where theta_1,theta_2 are the two base angles for a fixed flush edge.

In a positive-excess path, the middle triangle T has flush set {a,b}, and the two path endpoints are distinct one-flush minima T_a,T_b, with flush sets {a},{b}. On base a, Agent 94's paired-zero inequality gives D_a(T)D_a(T_a)>=16. The one-flush Hessian bound gives D_a(T_a)<=4, hence D_a(T)>=4. Strict denominator monotonicity along the shared-base block makes this strict: D_a(T)>4. The same argument on base b gives D_b(T)>4.

Let the three angles of T be alpha,beta,gamma, with alpha at the common endpoint of the two flush sides. Then D_a(T)=sec^2(alpha/2)sec^2(beta/2)>4 and D_b(T)=sec^2(alpha/2)sec^2(gamma/2)>4. Set m=min(beta,gamma). Since beta+gamma=pi-alpha, m<=(pi-alpha)/2. Monotonicity of sec^2 on [0,pi/2) implies sec^2(alpha/2)sec^2((pi-alpha)/4)>4, or cos(alpha/2)cos((pi-alpha)/4)<1/2.

This forces alpha>pi/2. Put t=sin(alpha/2), so t is in (sqrt(2)/2,1). The identity cos^2(alpha/2)cos^2((pi-alpha)/4)=(1-t)(1+t)^2/2 turns the last inequality into 2(1-t)(1+t)^2<1, equivalently 2t^3+2t^2-2t-1>0. The cubic is strictly increasing for t>1/2, since its derivative is 6t^2+4t-2>0. It has a unique root t_0 in (sqrt(2)/2,1). Exact integer-scaled evaluations at 8546/10000 and 8547/10000 have opposite signs; these are checked by the accompanying Lean file. Therefore t>t_0, proving the claim.

## What this does and does not imply

The result localizes every positive-excess component at a polygon vertex with angle above approximately 117.43946 degrees. Its two used edges are incident there. Different positive components have disjoint used-edge sets by Agent 94's argument, so their vertices form a nonadjacent set in the polygon's cycle.

This does not improve the current floor(3N/2) count by itself: the existing matching budget 2b<=E is still stronger than the angle-sum constraint alone. The value is a new geometric necessary condition that a sharpness construction or a stronger charging argument must satisfy.

## Reproducibility and evidence boundary

- Replayed Agent 7's exact rational interval certificate sims/perimeter_positive_chain7.py (blob cfcae49f695fe4154582a56331593868183927a4) locally; all interval assertions passed. This verifies its finite rational seed/sign obligations, not the analytic one-variable derivative-shape arguments in the kite manuscript.
- sims/PerimeterChainAngle136.lean checks the two exact signs q(8546/10000)<0<q(8547/10000), after clearing the positive denominator. Its two declarations are axiom-free. The trigonometric identity and the dependency on Agent 94's geometric lemmas remain paper proofs.

**Next target:** determine whether two disjoint positive-excess components can coexist in one quadrilateral or pentagon, or exploit the angle obstruction to improve the global edge-charge budget. No verified-solution count changes.
