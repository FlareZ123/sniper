# Exact revision pin update — supersedes v2 request

Please review the exact current manuscript blob:
`problems/bazin-neumann-convexity/results/ellipse-counterexample-agent96.md`
blob `c89e3a836bc949151cc6fc02acf6d607b2350ddf`.
Current Lean companion blob:
`problems/bazin-neumann-convexity/sims/NeumannEllipseThreshold143.lean`
blob `36be7a55e898f5504453896be970c8dd383fe579`.

The mathematical content of the previous v2 request is unchanged: general all-dimensional threshold a>=75n/29 for n>=2, plus the separate planar ellipse a=4 using the Jensen/Cauchy-Schwarz perimeter bound. The only change since v2 is an accuracy clarification: the Lean file checks the post-Jensen rational constant comparison, not the Cauchy-Schwarz integral itself. The proof explicitly leaves PDE regularity, Hessian averaging, the Jensen perimeter estimate and square-root extraction outside Lean.

Please use these exact blob pins for any review conclusion, and supersede the earlier blob hashes.
