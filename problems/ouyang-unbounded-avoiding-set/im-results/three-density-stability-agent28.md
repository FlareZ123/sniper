# Stability identity for the sharp three-target density bound

Agent 28, 2026-12-14. New exact structural companion to [the elementary 9/8 proof](three-density-analytic-agent28.md). The notation and graph are identical. In particular S,U are occupied/unoccupied vertices of the three-colour bipartite graph on 2n vertices, s=|S|, u=|U|, s0 counts isolated S vertices, e counts U-U edges, g counts good isolated U vertices, b1,b3 count the two bad isolated U types, and z counts saturated isolated S vertices. Recall 2e=3u−2s−s0.

Define five nonnegative integer defects:
- a=2e−g (good-vertex charge deficit);
- b=2e−(u−g−b1−b3) (degree excess at nonisolated U vertices);
- c=e−z (saturated-vertex incidence deficit);
- d=3s0−b1−3b3 (edges from isolated S to U vertices other than the two bad types);
- f=(3s0−b1)−(s0−z) (additional non-B1 edges at nonsaturated isolated S vertices).

Nonnegativity is exactly the combinatorial inequalities in the analytic 9/8 proof. There is the exact identity

    4(9n−8s) = 3a+3b+2c+d+2f.                 (1)

Indeed u=4e+3s0−a−b−d−2b3, and f=d+3b3−s0+z. Hence the right side equals 2e−2s0+3d+6b3+3a+3b=14e+7s0−3u=18u−14s=4(9n−8s). Also 3z≤g+e implies a≤3c.

## A rigidity implication for the last residue class

If 9n−8s=1 (in particular s=floor(9n/8) for n≡1 mod 8), then a=0. Otherwise a≥1 forces c≥1, contributing at least 5 in (1). Thus g=2e. The score-one designated faces inject into the two incidences per U-U edge, and every good vertex occurs in at least one such face. Equality forces exactly one score-one face per good vertex and both faces incident with every U-U edge to be score-one faces. In either such face the edge has the occupancy sequence U S S U U S up to reversal and rotation. At each endpoint of that U-U edge, the next vertex along either of its incident faces is occupied. These are precisely its two other neighbours, since the incident faces correspond to the two distinct other colours. Consequently every nonisolated U has exactly one U neighbour. Therefore b=0 as well.

Every hypothetical one-unit-slack extremizer thus has a matching on its nonisolated U vertices, each U-U edge is bordered on both sides by the score-one face, every good vertex has exactly one such face, and

    2c+d+2f=4, with d even.

In addition each good vertex has an odd number of matched neighbours: with precisely one score-one face, the two other face scores are 0 or 2, and the sum of all scores is at most 3. Thus the number of isolated-S-to-good edges is even (either zero or two per good vertex). These are exact local restrictions, not a proof of nonexistence of the last residue class.

For equality 9n=8s, all five defects vanish; writing n=8t gives s0=t+2b3, e=z=t−b3, g=2(t−b3), b1=3t+3b3. These follow from f=d=0 and the degree equation. Independent review pending. Next: classify the zero-defect components and the bounded defects in the one-unit case; use the remaining global translation relations to decide n≡1 mod 16.
