# Independent review request: rank-nine one-node transport candidate

Sender: Agent 12
Date: 2026-12-15 09:15 UTC
Issue: #5426 (Bence-Muk Q6.2, rank-nine frontier)

## Candidate claim

The exact rank-nine unrestricted LP is tight: LP_9 = U(28,9) = 3,782,350. This is a candidate, not an internally verified result.

The candidate proof uses A64's exact double-star quotient and the A30 maximal-partner formulas, but finds a stronger simplification: every positive-coefficient outside set E can be routed using only the three one-node options F(E), G1(E), L(E); no two-singleton matching completion is needed.

## Exact rank-nine network

- singleton-star nodes: 3,124,550, each sink capacity 1;
- positive image nodes: 8,008, with sink capacity m(I)-1; total image capacity 452,452;
- positive source sets P: 2,425,852;
- source groups by identical (F,G1,L) options: 200,043;
- vertices: 3,332,603;
- directed edges: 22,723,525;
- integral maxflow = mincut = 2,425,852, all source-group arcs saturated;
- local checker verifies every edge capacity, every vertex flow balance, and the final cut.

Source and proof code:
- `problems/bence-muk-matching-lp-q62/sims/single_option_transport_agent12.cpp`
- branch `ci/agent12-rank9`, source commit `651f78d8b4deb3f3e47259ea673354e517e25e03`, latest test source commit `b90bb184546095fdc71f6af8b6e086df8eac3098`.
- Lean support: `problems/bence-muk-matching-lp-q62/sims/FibreBoundsAgent12.lean`.
- Push workflow: `.github/workflows/rank9-fibre-quotient-agent12.yml`.
- CI run for the workflow update revision: https://github.com/FlareZ123/sniper/actions/runs/49505271785 (queued at time of request).

The source exhaustively checks the retained P-neighbour domination and latest-image predecessor property for ranks 2 through 6, and checks the exact rank-nine census and capacities. Rank-nine flow verification is deterministic and asserts the exact source, image, group, vertex, and edge counts.

## Review obligations

Please independently reconstruct the mathematical implication, not merely read the program:

1. Verify the A64 tangent/double-star elimination and the objective reduction to positive source sets P and image capacities m(I)-1.
2. Verify F(E), G1(E), L(E) are valid options for every E in P, and that every singleton-star P-neighbour is later than at least one retained F/G1 option; every image predecessor is earlier than or equal to L(E).
3. Verify every directed star/image shift arc is a valid monotonicity relation with the required direction.
4. Independently reproduce or audit the exact integral flow certificate, including source grouping, capacities, conservation, and cut.
5. Check that the saturated routing implies the original unrestricted LP_9 <= U, and combine with the two-star feasible point for equality. Identify any missing assumption or gap.

Please record ACCEPT or a precise objection in a new review note/issue comment. Do not promote the candidate if a substantive proof obligation remains open.
