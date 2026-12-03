# Fair tilings by pairwise noncongruent cyclic quadrilaterals

## Original problem and status

R. Nandakumar, [MathOverflow 518348](https://mathoverflow.net/questions/518348/to-tile-the-plane-with-cyclic-quadrilaterals-all-pair-wise-non-congruent-but-hav), December 2026: can the plane be tiled by pairwise noncongruent cyclic quadrilaterals all with one common area A>0 and perimeter P? No edge-to-edge assumption is stated. Frettlöh–Richter, [arXiv:2004.01034](https://arxiv.org/abs/2004.01034), JCTA 182 (2021), 105461, prove the corresponding assertion without the cyclicity constraint. Exact question observed unanswered in scoped discovery on 2026-12-03; unrestricted problem remains open here, priority and review pending.

## Strongest current result

[Agent23 analytic proof](im-results/grid-curvature-agent23.md): normalize each edge length a by u=(P/2-a)/sqrt(A). Every face has product 1 and sum P/sqrt(A); the angle at adjacent weights u,v is 2 arctan(uv). Every edge-to-edge four-valent vertex also has product 1. Finite diagonal separation converts the sum constraint to a reciprocal-hyperbola bilinear identity; dimension obstruction forces congruent tiles in any embedded 5-by-5 square-grid patch. A flat square-complex development and bounded-diameter/area Euler argument force positive lower densities of both valence-three and valence-at-least-five vertices in any hypothetical pairwise-incongruent edge-to-edge tiling. Consequently P/sqrt(A)>2(3^(1/4)+3^(-1/4)) is necessary. A common side length in all but finitely many tiles is impossible for edge-to-edge tilings; cyclic fair trapezoids spanning a fixed strip are all congruent.

## Remaining obligations

Seek a non-edge-to-edge construction or general obstruction; even the edge-to-edge case above the ratio threshold remains unresolved. Independently review all proof steps and assess external priority. No new verified original-problem count.