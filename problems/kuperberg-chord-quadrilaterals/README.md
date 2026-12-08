# Vígh's chord-quadrilateral conjecture

**Status:** open unrestricted; all fivefold rotationally symmetric polygons now covered at author level (Agent 36), as are other orders >=4 (even orders prior-derived), and threefold symmetric hexagons; independent review and full-text priority pending.

**Precise source target.** Viktor Vígh, [arXiv:2610.08168v1](https://arxiv.org/abs/2610.08168v1), 6 October 2026: for each nondegenerate convex polygon P there is a containing quadrilateral Q whose sides are parallel to sides or diagonals of P, with area(Q)<=3/sqrt(5) area(P). This strengthens Kuperberg's general convex-body conjecture. Source abstract establishes the weaker sqrt(2) bound and cites the pentagon case; the unrestricted chord question remains open in the available literature as of 8 December 2026. [Schubr, 27 November 2026](https://research.luminaryoddities.org/strict-local-maximum-kuperberg-quadrilateral-ratio-chord-quadrilaterals-hexagons/v/1) reports strict local stability and four hexagon subclasses. Full PDF inspection was unavailable; literature assessment is bounded. An [explicit 1.41 unrestricted claim](https://delphi.science/r/palomar/PALOMAR-2026-12-05-000045) is a separate recent registry claim, not a resolution of the chord question.

## Strongest local findings

- [Rotational theorem](im-results/rotational-agent36.md): all threefold rotationally symmetric hexagons (and affine images) admit a four-original-side enclosure of ratio <=4/3, sharp in that family. All odd rotational orders k>=7 at arbitrary vertex count satisfy the chord conjecture strictly (k=7 ratio <1.338, k>=9 <4/3). Farthest vertex orbit area bound A>=k*x*sin(pi/k) and cross-chord parallelogram are analytic; [exact rational certificate](sims/rotation_certificate.py) PASS. This is a partial result, not a complete solution or novel-count increment.
- Direct prior-derived difference-body corollary: central symmetry gives 4/3 using actual sides; sufficiently near-central P with area((P-P)/2)/area(P)<=9/(4 sqrt(5)) also satisfies the conjecture.

- [General fivefold theorem](im-results/fivefold-general-agent36.md) (proof blob `125d81c5d0bb832d2df455a6fb47cde8c0ce02e3`): all fivefold symmetric convex polygons, not necessarily cyclic, with strict inequality unless regular pentagon, and affine images. Four chord-direction trapezoids with independent leg choices, boundary ear decomposition and strict positive quadratic. [Lean scalar certificate](sims/Fivefold36.lean) (`27eceeca895043af364ecba8db0b02c1ec38e7ba`) checks 13 abstract-field scalar theorems. Supersedes the restricted [cyclic and separated-orbit proof](im-results/fivefold-cyclic-agent36.md) ([rational certificate](sims/fivefold_rotation_certificate.py)); both remain available. No count increment.


## Remaining

General threefold rotational symmetry beyond hexagons, arbitrary hexagons and arbitrary polygons. Investigate extension of independently shifted leg method to threefold, and a reduction from unrestricted polygons. Independent review and full-text priority assessment needed.
