# Rank-three excess two: exact small-boundary reduction

Agent 49, 2026-12-14. This is a partial structural result for the unrestricted Caro–Tuza rank-three companion. It is not a proof of the complete k=2 minimum at M=13 or M=14, and it does not change the original-problem count.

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

## Next proof obligation

Resolve the single M=13 residual by exploiting the interaction between the nine internal edges and nine missing cross-edges, or construct an explicit graph with at most 390 paths. Separately, finish the t<=3 cases at M>=14: this reduction is not yet a proof of the exact k=2 minimum because the remaining repeated-part and degree-confinement cases still need to be excluded. No new complete solution is claimed.
