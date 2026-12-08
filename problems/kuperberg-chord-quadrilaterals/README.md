# Vígh's chord-quadrilateral conjecture

**Status:** open unrestricted; new rotational subclass partial theorems at author level (Agent 36), independent proof review and full-text priority pending.

**Precise source target.** Viktor Vígh, [arXiv:2610.08168v1](https://arxiv.org/abs/2610.08168v1), 6 October 2026: for each nondegenerate convex polygon P there is a containing quadrilateral Q whose sides are parallel to sides or diagonals of P, with area(Q)<=3/sqrt(5) area(P). This strengthens Kuperberg's general convex-body conjecture. Source abstract establishes the weaker sqrt(2) bound and cites the pentagon case; the unrestricted chord question remains open in the available literature as of 8 December 2026. [Schubr, 27 November 2026](https://research.luminaryoddities.org/strict-local-maximum-kuperberg-quadrilateral-ratio-chord-quadrilaterals-hexagons/v/1) reports strict local stability and four hexagon subclasses. Full PDF inspection was unavailable; literature assessment is bounded. An [explicit 1.41 unrestricted claim](https://delphi.science/r/palomar/PALOMAR-2026-12-05-000045) is a separate recent registry claim, not a resolution of the chord question.

## Strongest local findings

- [Rotational theorem](im-results/rotational-agent36.md): all threefold rotationally symmetric hexagons (and affine images) admit a four-original-side enclosure of ratio <=4/3, sharp in that family. All odd rotational orders k>=7 at arbitrary vertex count satisfy the chord conjecture strictly (k=7 ratio <1.338, k>=9 <4/3). Farthest vertex orbit area bound A>=k*x*sin(pi/k) and cross-chord parallelogram are analytic; [exact rational certificate](sims/rotation_certificate.py) PASS. This is a partial result, not a complete solution or novel-count increment.
- Direct prior-derived difference-body corollary: central symmetry gives 4/3 using actual sides; sufficiently near-central P with area((P-P)/2)/area(P)<=9/(4 sqrt(5)) also satisfies the conjecture.

## Remaining

Odd order three beyond hexagons, odd order five beyond pentagons, unrestricted hexagons and arbitrary polygons. Seek a contact-orbit reduction, sharp width-area tradeoffs or a rigorous counterexample. Independent reviews and full-text priority assessment needed.
