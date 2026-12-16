# Rank-three k=2, small-order boundary

**Status (2026-12-14): SUPERSEDED BOUNDARY, AUTHOR-LEVEL SOLUTION.** A112's [M≥8 theorem](rank-three-k2-boundary-agent112.md) supplies the lower bounds and equality classification at M=13,14 and all M≥8, and the [sharp cutoff theorem](rank-three-k2-sharp-agent112.md) extends to all M≥6, pending independent review. The earlier claimed M=14 counterexample, 312/364 path-minimum claims, and sharpness conclusion remain withdrawn: the construction counts supports rather than distinct paths. This note preserves A49's historical calculation.

## Exact setup

Write (n=3M+u), (u\in\{0,1,2\}), with canonical distinct part sizes
[
(M-1,M,M+1),\quad(M-1,M,M+2),\quad(M-1,M+1,M+2)
]
for (u=0,1,2), respectively. Let (C_1) be the product of the two larger canonical part sizes. For (u=1,M=14), the sizes are ((13,14,16)), (C_1=14\cdot16=224), and the benchmark is (2C_1=448).

## Corrected M=14 candidate census

Take the complete tripartite graph with parts (A,B,C) of sizes (13,14,16), and add two disjoint edges inside (C). The cross-edge count is
[
f=13\cdot14+13\cdot16+14\cdot16=614,
]
so the graph has (f+2=616) edges. Its degree classes are (27\times12,28\times4,29\times14,30\times13).

A monotone four-vertex path must use one of the two added edges as its tied degree-28 pair, followed by one vertex of (B) and one of (A). For each added edge and each ((b,a)\in B\times A), both endpoint orders of the tied pair give distinct unoriented paths. Thus
[
P=2\cdot2\cdot14\cdot13=728.
]
The 364 quantity (2\cdot14\cdot13) counts supporting four-vertex sets, not paths. The old C++ program used a Boolean `found` and stopped after the first path on each support; it has been corrected to count paths modulo reversal.

A two-edge star in the smallest part has (P=2C_1=448), giving an upper bound at (M=14), not a counterexample. The later A112 theorem gives the matching lower bound at author level. At (M=13,u=1), the canonical sizes are ((12,13,15)), (C_1=195), and the analogous star gives the upper bound (390); the later A112 theorem gives equality at author level.

## Provisional scalar reduction

The following offset calculation is retained as a **provisional reduction**, not an accepted graph-level lower-bound proof.

For a minimum-internal-edge three-part partition with sizes (A_i=M+x_i), write (x_1\le x_2\le x_3), (sum x_i=u), (K_u=2,5,6) for the three residues, (L=(\sum x_i^2-K_u)/2), (m) for missing cross-edges, and (d=t-2). A96's elementary stability estimate gives
[
t<6+\frac{40}{3M}+\frac73,
]
so (t\le9) for (M\ge13), and (2\le d\le7) when (t\ge4).

The scalar offset comparison reduces to positivity of
[
Q_0=dM^2-(d^2+3d+4)M-d(d+2),
]
[
Q_1=dM^2-(d^2+4d+8)M-(d^2+4d+4),
]
[
Q_2=dM^2-(d^2+3d+8)M-(2d^2+6d+8).
]
The Lean file `formal/RankThreeSmall49.lean` checks the stated polynomial inequalities: (Q_u(M)>0) for (M\ge14,2\le d\le7), and at (M=13) except ((u,d)=(1,7)). The exceptional scalar value is (Q_1(13)=-3). The eight-row offset list in the earlier investigation isolates the ((0,0,1)) offset vector at (M=13,u=1,d=7), where the crude clique lower bound falls short of the benchmark by three.

These are scalar checks only. The graph-to-offset reduction, all path-incidence multiplicities, and the exceptional residual have not been independently completed. In particular, the scalar arithmetic does not validate the withdrawn M=14 construction or establish an exact minimum.

## Remaining obligations

Independently review A112's replacement incidence/support reduction and signed-core census. The least sufficient uniform cutoff is 6 at author level (M=5,u=2 obstruction). The earlier polynomial checks above remain provisional on their own and are not needed by A112's independent finite reduction.

No complete new original-problem solution is claimed.
