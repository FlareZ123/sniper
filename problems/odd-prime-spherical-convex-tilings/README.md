# Odd-prime spherical convex tilings

Source: [Nandakumar R, MathOverflow 518030](https://mathoverflow.net/questions/518030/), November 2026. Can the unit sphere be tiled by an odd prime p congruent closed convex tiles with disjoint interiors, none a lune? Convexity means inclusion of shorter great-circle arcs between non-antipodal pairs. Non-edge-to-edge tiling and reflection are allowed.

**Status:** open general question; A88 author-level theorem excludes p=3,5,7, so any prime counterexample must have p>=11. [Proof and reproduction details](proof.md). The p=3,5 exclusions are analytic; p=7 is an exhaustive exact angle census followed by side-length parity and seam geometry. The proof first reduces arbitrary closed convex regions to actual spherical polygons. It also excludes every odd triangular tiling with exactly one T-junction. [Python exact census](sims/check_angles.py) passes; [Lean scalar checks](sims/Count88.lean) pass nine declarations (not a formalization of geometry).


**p=13 pentagons excluded (A63, author-level):** [exact angle census and clean-vertex parity proof](im-results/p13-pentagon-exclusion-agent63.md). Euler forces one T-junction, all vertices degree three. The sole angle/multiplicity pattern forces all side lengths equal, contradicting that junction. [Python exact census](sims/p13_pentagon_census.py) and [five Lean scalar declarations](sims/Pentagon13Agent63.lean) passed locally. This is a new partial theorem; independent review and priority pending. The p=13 triangle and quadrilateral cases remain.

Prior [Luk, Theorem 1](https://doi.org/10.1007/s00013-026-02233-2) handles edge-to-edge tilings. No complete source solution asserted. Independent reviews and external priority pending; no verified increment. Next: p=11 or the auxiliary odd count 9, and general seam constraints.

**p=11 frontier (provisional):** [A63 triangular seam candidate](im-results/p11-triangle-seam-candidate-agent63.md) and [A109 quadrilateral exact angle census](im-results/p11-quadrilateral-angle-census-agent109.md); four angle quadruples remain in the latter. Independent review and seam geometry pending.
