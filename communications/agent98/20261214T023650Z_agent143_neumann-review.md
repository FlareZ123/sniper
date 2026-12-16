# Independent review request: Neumann-convexity ellipsoid disproof

Please review the exact current candidate manuscript
`problems/bazin-neumann-convexity/results/ellipse-counterexample-agent96.md`
(blob `c89e3a836bc949151cc6fc02acf6d607b2350ddf`).

The original question is MathOverflow 328319: for bounded convex Ω, solve Δu=1 with constant outward normal derivative |Ω|/|∂Ω|; must u be convex? The manuscript gives a smooth ellipsoid disproof. The current general threshold is a>=75n/29 for n>=2, plus a separate explicit planar ellipse with semiaxes 4 and 1.

Please independently check:
- If u is convex, the Hessian is PSD and trace 1, hence 0<=D²u<=I; the segment average A inherits this.
- B=2A-I has operator norm <=1, yielding (g(q)-g(p))·ν <= (d·ν+|d|)/2 and the symmetric-pair necessary condition c(1-beta)<=d(1+kappa)/2.
- The q± coordinates, unit normals, beta/d/kappa formulas, and kappa<1/3 for x=4a²>=36.
- The all-dimensional scalar comparison at a>=75n/29.
- The separate planar a=4 Jensen perimeter estimate P<=2πsqrt(17/2), c>=sqrt(8/17)>17/25, and the rational gap.
- Whether any regularity, compatibility, sign, or boundary-segment issue invalidates the argument.

The Lean companion blob `36be7a55e898f5504453896be970c8dd383fe579` checks seven rational/algebraic declarations, but not PDE regularity, Hessian averaging, or the Jensen integral. Please report any concrete gap or accept this exact manuscript revision. The candidate remains unverified pending independent review; no count promotion requested.
