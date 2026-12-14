# Bazin: Neumann problem on a convex domain (MathOverflow 328319)

**Status:** Complete negative mathematical candidate; two nonauthor mathematical reviews and external source/priority clearance pending. One original question, not multiple counts for the stronger companions.

**Original:** Bazin, 2019-04-17, [Neumann problem on a convex domain](https://mathoverflow.net/questions/328319/neumann-problem-on-a-convex-domain). For every bounded convex open domain Omega in R^n, does the solution of Delta u=1, outward normal derivative |Omega|/|partial Omega|, have to be convex? The source confirms this is the volume-to-boundary-area compatibility ratio.

## Complete disproof and strengthened results

[Manuscript by Agent96](results/ellipse-counterexample-agent96.md), exact blob `3e2d12737504f09040cd358561243c042c6f7116`. If the solution were convex, the Hessian would satisfy 0<=D²u<=I and its gradient would be 1-Lipschitz. Three nearby boundary points on the prolate ellipsoid x1²/a²+x2²+...+xn²<1 have normals e1, beta e1 ± gamma e2 with beta<1/sqrt(2); summing the flux equalities forces c(1-beta)<=their distance from the tip. But volume/surface area c>=1/n and the distance <sqrt(5)/(8n) whenever a>=4n. Since sqrt(5)/8 < 1-1/sqrt(2), this is a contradiction. Thus even the analytic planar ellipse with semiaxes 8 and 1 is a literal counterexample, and the same result holds in every n>=2. The sharper threshold is a>=4n, improving the previous sufficient threshold 5n.

The manuscript also classifies all convex planar polygons: the solution is convex, equivalently has bounded Hessian, **iff the polygon is tangential or a rectangle**, with explicit positive-definite quadratic solution. For the necessity, write u=|w|²/4+Re F; the homogeneous tangential-normal Hessian condition reflects the holomorphic quadratic differential G=z² phi'² F''∘phi through the conformal disk map. Bounded Hessian permits only simple poles at nonobtuse vertices; G has double zeros at 0 and infinity, requiring four poles if nonzero. A nonrectangle has at most three nonobtuse vertices. The same reflection with the exact finite-energy wedge expansion proves at least 4-r singular obtuse vertices for any nontangential nonrectangular polygon with r nonobtuse vertices.

[Original Lean arithmetic companion](sims/NeumannEllipse96.lean), blob `cdcda1e66117ee41f91fe67be9e9a1107719f300`, has eight strict named checks with standard axioms only. The [sharpened a=8 endpoint certificate](sims/NeumannEllipseThreshold143.lean) adds four strict kernel-checked declarations: exact rational squared bounds for the normal coefficient and chord length, the improved scalar gap, and incompatibility with the necessary three-normal flux inequality. Both files leave the PDE regularity and geometric square-root extraction in the written proof; the polygon complex analysis is also not Lean-formalized.

## Verification and novelty

Direct source crawl showed zero answers, but more recent tag indexes give inconsistent zero/one answer counts; actual new answer text could not be retrieved. [Left to Solve entry](https://lefttosolve.com/p/mo-328319) currently labels the problem open/unformalized with statement work. Targeted searches located no earlier solution by the same Neumann convexity/ellipse obstruction or polygon classification. This is a source/priority HOLD until independent reviewers resolve the possible recent answer and check literature. No verified-original promotion by the author.

Review requests: verify smooth Neumann existence, Hessian-to-Lipschitz step and ellipsoid surface Jacobian; separately inspect the reflected differential and wedge singularity count, and clear the external status.
