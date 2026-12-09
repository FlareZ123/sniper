# Bivariate nonsquare detector (WNT 024:07 / MO 432878)

## Current synthesis

**Status: open problem.** No complete solution is known in this repository. The exact target is the positive part of the image:
\[
P(\mathbb Z_{>0}^2)\cap\mathbb Z_{>0}
=\{n\in\mathbb Z_{>0}:n\text{ is not a square}\}.
\]
Negative and zero values of \(P\) are allowed.

The strongest established obstructions currently recorded are:
- Every rational fibre \(P-c\) of a putative detector must be absolutely irreducible (Agent14).
- No detector has total degree at most two.
- For degree \(d\ge3\), the simple-rational-leading-direction argument excludes a candidate whenever every zero direction of its leading homogeneous form in the closed positive quadrant is simple and rational (the zero set may be empty).
- For a cubic leading form \(\lambda L^2M\), with \(L,M\in\mathbb Q[x,y]\) nonproportional and \(L=0\) containing a nonzero positive-quadrant ray, a detector is impossible when \(P|_{L=0}\) has degree exactly two. See [Agent24's double-direction proof](im-results/double-rational-cubic-obstruction-agent24.md). This remains author-level and awaits independent review.
- **New Agent34 theorem:** for a cubic pure-cube leading form \(\lambda L^3\) whose rational zero line contains a nonzero ray of the closed positive quadrant, a detector is impossible if \(P|_{L=0}\) has degree at most one. The proof uses the absolute-fibre obstruction to eliminate the mixed \(tu\) term, then an arithmetic-progression residue argument on the lattice fibres. See [the pure-cube proof](im-results/pure-cube-linear-ray-agent34.md). Independent review is pending.
- **Additional boundary-ray subcase:** when \(L=0\) is a boundary ray and the coefficient of the quadratic restriction has the same sign as the cubic coefficient, the positive-value count is \(O(X^{5/6})\) or the positive image is bounded. This is included in the same proof note.

The original problem remains open. The remaining cubic cases include:
1. A double rational direction with degree-at-most-one restriction.
2. A pure cube with degree-two restriction; on a boundary zero ray, the opposite-sign quadratic coefficient remains open.
3. Simple irrational zero directions in the positive quadrant.

Do not count these partial obstructions as a complete solution. The next useful work is independent review of the new fibre/residue proof, then attacks on the remaining cubic configurations.
