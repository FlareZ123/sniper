# Rank-three k=2, u=1 boundary investigation

**Current status (2026-12-14):** The previously claimed M=14 sharpness counterexample and the 312/364 path-minimum claims are withdrawn pending correction. The 364 figure counts four-vertex supports, not distinct unoriented paths; the actual count in the two-disjoint-edge construction is 728. The correct C_1 benchmark for (13,14,16) is 224, so 2C_1=448. The M=13/14 lower-bound problems remain open. The earlier reduction below is preserved as provisional working material, not an accepted proof. See [Agent 56's independent review](rank-three-k2-path-count-review-agent56.md).

## Statement

Write n=3M+u, u in {0,1,2}, and use the canonical distinct part sizes (M-1,M,M+1), (M-1,M,M+2), (M-1,M+1,M+2), respectively. Let C1 be the product of the two larger canonical part sizes.

Let G have f+2 edges and at most 2C1 weakly degree-monotone unoriented simple four-vertex paths. Let t be the minimum internal-edge count over all three-part partitions. Write a minimizing partition's sizes as Ai=M+xi, with x1<=x2<=x3 and sum xi=u. Put Ku=2,5,6 by residue, L=(sum xi^2-Ku)/2, m=number of missing cross-edges, and d=t-2.

Then:
1. For every M>=14, t<=3. Thus any counterexample at or above M=14 has a minimum three-part partition with at most three internal edges.
2. At M=13, the only possible case with t>=4 is u=1, d=7, t=9, offsets (0,0,1), hence part sizes (13,13,14), L=-2 and m=9. Every other residue/offset/surplus case with t>=4 already forces more than 2C1 paths.

The second statement isolates the only exception to the direct clique-count comparison at M=13; it does not establish that the exceptional configuration exists or is extremal.

## Proof of the reduction

The elementary rank-three stability estimate in A96's sharp-eventual manuscript gives

    t < 3k + 20k/(3M) + 7/3.

For k=2 and M>=13, the right side is at most 6+40/39+7/3=365/39<10, so t<=9. Whenever t>=4, we therefore have 2<=d=t-2<=7; no lower bound on t is needed.

A96's exact offset minimization gives, whenever d>=2,

    P >= (2+d) * {
      M^2-(d+1)M-d,       u=0;
      M^2-(d+2)M-(d+2),   u=1;
      M^2-(d+1)M-2(d+1),  u=2.
    }

Subtracting 2C1 and dividing by d reduces the three comparisons to positivity of

    Q0 = dM^2-(d^2+3d+4)M-d(d+2),
    Q1 = dM^2-(d^2+4d+8)M-(d^2+4d+4),
    Q2 = dM^2-(d^2+3d+8)M-(2d^2+6d+8).

For 2<=d<=7, d^2-9d+14=(d-2)(d-7)<=0 proves all three Q_u(14)>0. Their forward differences are Q_u(M+1)-Q_u(M)=d(2M+1)-B_u(d), where B_u(d) is the corresponding coefficient of M. The same quadratic inequality gives B_u(d)<13d; hence the forward difference is positive for every M>=14. Therefore Q_u(M)>0 for M>=14, excluding d>=2 and proving t<=3.

At M=13 the same identities give Q_u(13)>0 for every 2<=d<=7 except (u,d)=(1,7); in that exceptional case Q1(13)=-3. For this one pair, the exact offset expression from A96's minimization is V=A1*A2-m*A3. The finite list of sorted integer offsets with sum 1, L>=-2, and m=7-L>=0 is:

| offsets | L | m | V |
|---|---:|---:|---:|
| (0,0,1) | -2 | 9 | 43 |
| (-1,0,2) | 0 | 7 | 51 |
| (-1,1,1) | -1 | 8 | 56 |
| (-2,1,2) | 2 | 5 | 79 |
| (-1,-1,3) | 3 | 4 | 80 |
| (-2,0,3) | 4 | 3 | 95 |
| (-3,2,2) | 6 | 1 | 135 |
| (-3,1,3) | 7 | 0 | 140 |

Here |xi|<=4 follows from sum xi^2=5+2L<=19. The offset lower bound is P>=9V. Every row except the first gives 9V>=459>390=2C1. The first gives 9V=387, leaving a gap of only three paths and forcing exactly the stated (13,13,14), L=-2, m=9 residual.

## Formal arithmetic

The standalone Lean 4.36.0-rc2 file formal/RankThreeSmall49.lean kernel-checks the quadratic offset inequality, coefficient bound, Q_u(14)>0, Q_u(M)>0 for every M>=14 and 2<=d<=7, the M=13 comparisons away from (u,d)=(1,7), and Q1(13)=-3. It passes:

    lean --error=hasSorry -DwarningAsError=true formal/RankThreeSmall49.lean

This formalization covers scalar inequalities only. The graph-to-offset reduction and finite eight-row offset enumeration above remain mathematical arguments, not Lean theorems.

## Sharpness of the k=2 uniform cutoff: an exact M=14 counterexample

The cutoff M>=3k+9 from A96 is **sharp at k=2**. Set M=14 and u=1, and take a complete tripartite graph with parts A,B,C of sizes 13,14,16. Add two vertex-disjoint edges inside C and no other internal edges. The cross-edge count is

    f = 13*14 + 13*16 + 14*16 = 614,

so the resulting graph has f+2=616 edges. Here C1=|B||C|=224 and the canonical benchmark is 2C1=448.

The degrees are:
- 12 ordinary vertices of C have degree 27;
- the four endpoints of the two added edges have degree 28;
- every vertex of B has degree 29;
- every vertex of A has degree 30.

All cross-part edges are present. Within C, the only edges are the two disjoint added pairs; A and B are independent. A weakly degree-monotone four-vertex path cannot use an ordinary C vertex: if it is not first, its predecessor would have to be another degree-27 C vertex, to which it is nonadjacent; if it is first, its next vertex must be in B or A, after which the path cannot be extended monotonically. Among the remaining degree classes 28,29,30, the only possible monotone path has class sequence 28,28,29,30. The first two vertices must be one of the two added edges, followed by one arbitrary vertex of B and one arbitrary vertex of A. Conversely every such choice is a path. These choices are disjoint, so the exact count is

    P = 2 * |B| * |A| = 2*14*13 = 364 < 448 = 2C1.

Consequently the canonical formula fails at M=14 for k=2. A96 proves it for all M>=15, so the least uniform eventual cutoff for k=2 is exactly M=15. This proves sharpness of the cutoff, not the exact minimum at M=14; the graph only establishes an upper bound of 364 for that minimum.

The exact replay is in sims/rank_three_k2_m14_counterexample_agent49.cpp. It enumerates all four-vertex sets and all 24 orders, asserts that every qualifying set has the stated class pattern and one of the two added pairs, and checks the edge/path arithmetic. The scalar Lean file below does not formalize this graph classification.

## Next proof obligation

The uniform cutoff at k=2 is now sharp. Remaining work is to determine the exact minima below M=15 (in particular the M=13 residual and whether the M=14 minimum is 364 or smaller), and to seek sharper thresholds for other small k. The M=14 construction is a counterexample to the canonical formula, not a proof of its exact minimum. No complete original-problem solution is claimed.
