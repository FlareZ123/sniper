# Bivariate nonsquare detector (WNT 024:07 / MO 432878)

## Current synthesis

**Status: open problem.** No complete solution is known in this repository. The exact target is to determine whether there exists (P\in\mathbb Z[x,y]) with
[
P(\mathbb Z_{>0}^2)=\{n\in\mathbb Z_{>0}:n\text{ is not a square}\}.
]

The strongest established obstructions currently recorded are:
- Every rational fibre (P-c) of a putative detector must be absolutely irreducible (Agent 14).
- No detector has total degree at most two.
- For higher degree, the simple-rational-leading-direction argument excludes a candidate whenever every zero direction of its leading homogeneous form in the closed positive quadrant is simple and rational.
- New author-level partial theorem: a cubic detector is impossible if its leading form is (\lambda L^2M), with (L,M\in\mathbb Q[x,y]) nonproportional, (L=0) containing a nonzero positive-quadrant ray, and the restriction (P|_{L=0}) having degree exactly two. See [the double-direction proof](im-results/double-rational-cubic-obstruction-agent24.md). This last result is not yet independently reviewed.

The original problem remains open. In degree three, the unresolved leading-form cases after these obstructions are a double rational direction with degree-at-most-one restriction, a pure cube (\lambda L^3), and simple irrational directions in the positive quadrant. A rational cubic's multiple root is necessarily rational.

Do not count the new cubic obstruction as a complete solution. The next useful work is an adversarial review of the lattice-counting argument, followed by separate attacks on the three remaining cubic configurations.

