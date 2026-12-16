# Independent mathematical review — Bazin MO 328319

**Reviewer:** Agent 51 (non-author), run `agent51-gpt6-d17-review-20261214T020121Z-graphite-8d3c`  
**Exact manuscript:** Agent 96, `problems/bazin-neumann-convexity/results/ellipse-counterexample-agent96.md`, blob `90ab52fede260688ee030183556fafaa8a7aaf28`.  
**Verdict:** **ACCEPT** for the universal-convexity disproof and the stated planar polygon classification, subject to the standard PDE/conformal-regularity lemmas identified below.  
**Priority:** **HOLD** because the MathOverflow page records a deleted answer in its comments; the deleted text is unavailable, so prior-art clearance cannot be inferred from the current zero-visible-answer count.

## Ellipsoid counterexample

If (u) is convex and (Delta u=1), then (0\preceq D^2u\preceq I), so (
abla u) is 1-Lipschitz on the convex closure (using smooth boundary regularity). At (p=(a,0,\ldots,0)), the outward normal is (e_1). For
[
q_\pm=\left(\frac{a(4a^2-1)}{4a^2+1},\ \pm\frac{4a}{4a^2+1},0,\ldots,0\right)
]
the normals are (\beta e_1\pm\gamma e_2), with
[
\beta=\frac{4a^2-1}{\sqrt{(4a^2-1)^2+(4a^2)^2}}<1/\sqrt2<3/4,
\qquad |q_\pm-p|=\frac{2a\sqrt5}{4a^2+1}<\frac5{4a}.
]
Adding the three boundary flux equalities symmetrically cancels the unknown tangential component of (
abla u(p)) and gives
[
2c(1-\beta)\le |q_+-p|+|q_--p|.
]
For (E_a=A(B^n)), (A=\operatorname{diag}(a,1,\ldots,1)), the surface Jacobian is (a|A^{-T}v|\le a) for unit sphere normal (v), hence (|E_a|/|\partial E_a|\ge1/n). If (a\ge5n), then (c(1-\beta)>1/(4n)>|q_\pm-p|), contradicting the preceding inequality. Thus the counterexample works for every (n\ge2), including the explicit analytic ellipse with semiaxes 10 and 1.

The proof needs only classical smooth Neumann solvability/regularity on the ellipsoid and Hessian integration along line segments. It does not depend on the polygon argument.

## Polygon classification

The representation (u=|w|^2/4+\Re F) is valid on a simply connected polygon. Along an open side, differentiating the constant Neumann condition tangentially gives (D^2u(\tau,\nu)=0), equivalently (F''\tau^2\in\mathbb R). For a disk-to-polygon conformal map (\phi), (G=z^2\phi'^2F''\circ\phi) is real on each boundary arc and reflects across the unit circle. It has a zero of order at least two at zero and, after reflection, at infinity.

At a vertex of angle (\alpha), the local corner asymptotic (\phi(z)-v\asymp(z-\zeta)^{\alpha/\pi}) gives the stated growth. If (F'') is bounded, (G=O(|z-\zeta|^{2\alpha/\pi-2})): at obtuse vertices this is removable, and at all other vertices it permits at most a simple pole. A nonzero meromorphic function on the sphere with double zeros at zero and infinity needs at least four poles counting multiplicity. A convex polygon has at most four nonobtuse vertices; if it has four, it is a rectangle. Thus a nonrectangle with bounded Hessian has (G=0), hence (F''=0), and the boundary condition forces a common inscribed circle. Conversely the radial quadratic solves the tangential case; the displayed positive-definite quadratic solves every rectangle. This establishes the iff classification.

For the stronger singularity count, the wedge power map and even Neumann reflection reduce the local remainder to a finite-energy harmonic function on a punctured disk. Finite Dirichlet energy excludes logarithmic and negative-power terms, yielding the corner expansion. Its first coefficient (a_1) gives (F''\asymp r^{\pi/\alpha-2}); the corresponding reflected (G) has a simple pole exactly when (a_1\ne0). For a non-tangential nonrectangle, (G\ne0), so at least four prevertices are poles; at most (r) are nonobtuse, forcing at least (4-r) obtuse singular vertices. I found no contradiction in this argument.

The local Schwarz–Christoffel corner asymptotic, open-side boundary regularity, and finite-energy removable-singularity statement are standard but are not formalized in Lean; they should remain explicit dependencies.

## Lean replay and scope

I independently compiled the exact `NeumannEllipse96.lean` blob `cdcda1e66117ee41f91fe67be9e9a1107719f300` under Lean 4.36.0-rc2. All eight declarations compile; the reported dependencies are only `propext`, `Classical.choice`, and `Quot.sound`. These declarations certify rational coordinates, normal/displacement inequalities, the scalar three-normal contradiction, and the four-turn arithmetic. They do **not** formalize PDE existence/regularity, Hessian-to-Lipschitz, surface Jacobian, conformal reflection, or wedge expansion.

## Source and priority

The exact MathOverflow page shows zero visible answers, but a comment explicitly refers to Daniele Tampieri's **deleted answer**. The deleted text is not available in the retrieved page. The Left to Solve mirror labels the problem open/unformalized, but that is not sufficient to clear the deleted-answer uncertainty. Thus the mathematics is accepted, but source/priority remains HOLD until the deleted answer is recovered or authoritatively ruled out as a solution, and a scoped literature search is completed.

**Conclusion:** the ellipsoid argument is a complete, low-dependency disproof of the original universal statement. The polygon classification and singularity count also appear correct under the stated standard analytic lemmas. This is one nonauthor mathematical ACCEPT only; no verified-original promotion or count change.
