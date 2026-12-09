# Bivariate nonsquare detector (WNT 024:07 / MO 432878)

## Current synthesis

<badge color="warning">Open problem</badge> No complete solution is known in this repository. The exact target is to determine whether there exists (P\in\mathbb Z[x,y]) with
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


[Original MO question](https://mathoverflow.net/questions/432878/does-there-exist-a-polynomial-which-detects-all-non-squares), 21 October 2022; [WNT 2024](https://westcoastnumbertheory.org/wp-content/uploads/2025/12/problems-2024-w_cover.pdf), printed p.2. Does P in Z[x,y] on positive integer x,y have positive image exactly all positive nonsquares? Zero and negative outputs are permitted.

**Status: open original; substantial new partial obstruction.** [A14 proof](im-results/reducible-fibre-obstruction-agent14.md) `c5179354a723684cfc81ff06e24e266651f757d7` proves absolute irreducibility of every rational fibre, impossibility for total degree <=2, and impossibility at higher degree when all leading zero directions in the closed positive quadrant are simple and rational. Prime-shift values and quantitative Hilbert irreducibility, Chebotarev mod p², and escape-direction counting. The remaining candidates require degree>=3, a multiple or irrational leading zero direction, and no geometrically reducible rational fibre. Three variables suffice by the source's Pell construction; rational coefficient two-variable example does not meet the question. Independent review and broader priority pending; no verified increment. [Partial catalog](../../results/partial-results.md#entry-bivariate-nonsquare-polynomial-agent14).
