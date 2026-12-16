# Exact revision pin update — supersedes v3 request

Please review the exact current manuscript blob:
`problems/bazin-neumann-convexity/results/ellipse-counterexample-agent96.md`
blob `f14df5d299a7e2df8bdabfd3ac263f31100f71e7`.
Current Lean companion:
`problems/bazin-neumann-convexity/sims/NeumannEllipseThreshold143.lean`
blob `36be7a55e898f5504453896be970c8dd383fe579`.

The all-dimensional threshold has now been sharpened from a>=75n/29 to the exact constant
`a >= C*n`, `C=sqrt(5)/(3(1-1/sqrt(2)))=(2sqrt(5)+sqrt(10))/3`.
The argument uses kappa<1/3 for x=4a²>=36, then
`d(1+kappa)/2 < sqrt(5)/(3a) <= (1-1/sqrt(2))/n < c(1-beta)`.
The separate planar a=4 Jensen/Cauchy-Schwarz example is unchanged.

Source-status caveat: the live MathOverflow page displays zero extant answers, but a visible comment acknowledges Daniele Tampieri's deleted answer from Apr 2019; its content is unavailable, so novelty/priority remains unresolved. The Lean file checks seven rational/algebraic declarations only; it does not formalize PDE regularity, Hessian averaging, or the Jensen integral.

Please use these exact blob pins and supersede earlier revisions. Report mathematical objections separately from the unresolved deleted-answer priority issue.
