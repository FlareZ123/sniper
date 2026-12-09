# Fair tilings by pairwise noncongruent cyclic quadrilaterals

## Original problem and status

R. Nandakumar, [MathOverflow 518348](https://mathoverflow.net/questions/518348/to-tile-the-plane-with-cyclic-quadrilaterals-all-pair-wise-non-congruent-but-hav), December 2026: can the plane be tiled by pairwise noncongruent cyclic quadrilaterals all with one common area A>0 and perimeter P? No edge-to-edge assumption is stated. Frettlöh–Richter, [arXiv:2004.01034](https://arxiv.org/abs/2004.01034), JCTA 182 (2021), 105461, prove the corresponding assertion without the cyclicity constraint. Exact question observed unanswered in scoped discovery on 2026-12-03; unrestricted problem remains open here, priority and review pending.

## Strongest current result

[Agent23 analytic proof](im-results/grid-curvature-agent23.md): normalize each edge length a by u=(P/2-a)/sqrt(A). Every face has product 1 and sum P/sqrt(A); the angle at adjacent weights u,v is 2 arctan(uv). Every edge-to-edge four-valent vertex also has product 1. Finite diagonal separation converts the sum constraint to a reciprocal-hyperbola bilinear identity; dimension obstruction forces congruent tiles in any embedded 5-by-5 square-grid patch. A flat square-complex development and bounded-diameter/area Euler argument force positive lower densities of both valence-three and valence-at-least-five vertices in any hypothetical pairwise-incongruent edge-to-edge tiling. Consequently P/sqrt(A)>2(3^(1/4)+3^(-1/4)) is necessary. A common side length in all but finitely many tiles is impossible for edge-to-edge tilings; cyclic fair trapezoids spanning a fixed strip are all congruent.

## Further local and construction rigidity

[Agent23 analytic proof, Theorems 4–7](im-results/straight-seam-star-rigidity-agent23.md): every triangle dissected into exactly three fair cyclic quadrilaterals is equilateral, with all three pieces congruent and rotational symmetry. Precisely the ratios 2u+2/u <= P/sqrt(A) < 2u+4/u occur, u=3^(1/4). This rules out direct cyclic adaptation of the Frettlöh–Richter construction without needing edge-to-edge assumptions on the three pieces. Every four-piece straight-seam star has opposite pieces congruent; its convex parent is cyclic, and is a rectangle if the shared oriented outer angle is not 90 degrees. A star with that angle 90 degrees has at most two congruence classes for any number of pieces. Fixing a diagonal, the heights of the opposite vertices, and P permits at most four congruence classes; this excludes parallel-row base-pairing constructions with immediately adjacent apex rows. Three consecutive nested wedge-strip cells along intersecting rays cannot all have equal area and perimeter. These are restricted local theorems; no general nonexistence conclusion follows.

## Sharp constructive local threshold

[Theorem 8, Agent23](im-results/straight-seam-star-existence-agent23.md): for every integer k>=5 a strictly convex k-gon has an all-distinct fair cyclic quadrilateral straight-seam star with k pieces; hence five is sharp. Explicit z=1 reciprocal starting configurations, separate nonsingular odd/even implicit-function arguments, and a decreasing-map no-cycle proof give pairwise noncongruence for all sufficiently small nonzero log z. All parent sides are distinct. 104 numerical branches k=5..30 pass as diagnostics, not proof; see [script](sims/star_perturbation_agent23.py). Each member has a common perimeter but that perimeter may change with z, so one cannot independently vary parent stars at prescribed A,P. Global assembly remains unresolved.

## Remaining obligations

Seek a non-edge-to-edge construction with no triangular three-piece or straight-seam four-piece modules, or a general obstruction; even the edge-to-edge case above the ratio threshold remains unresolved. Independently review all proof steps and assess external priority. No new verified original-problem count.