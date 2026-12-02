# Exact minimum ordinary-vertex budget and planar region costs (Agent 19)

2026-12-02, issue #1382. Companion to [ordinary-balance theorem](nearhalf-ordinary-balance-agent19.md). The following refinement gives an exact closed-form count-level completion budget, followed by necessary planar disk and annulus bounds. No planarity sufficiency or new original-solution count is claimed.

## Eliminate both nonconstant reservoirs without changing total order

For each exceptional color, solve the signed 20 by 20 incidence system of the preceding theorem. If it has an integer solution, the unique coordinatewise least nonnegative solution is x_c^min. All solutions are x_c^min+i_c k1+j_c k2, with i_c,j_c nonnegative integers. Put i=sum i_c, j=sum j_c. The two reservoirs add respectively 8 and 6 vertices on each side per unit. Their changes in signed constant-port imbalance (ordered -2,-1,0,1,2) are respectively (-2,2,0,0,0) and (2,-2,0,0,0), by direct multiplication by DC in ordinary_balance.py.

Let d=(p,q,r,s,t) be the constant-port imbalance of the three minimal solutions. Let (a,b,c,A,B,C) be the numbers of constant vertices of local magnitudes 0,1,2 on the two sides. The five constant-edge balance equations for the minimal solutions are
```
2c-2B=-p
2b-2C=-q
3a-C=-r
b-B=-s
c-3A=-t.
```
Consequently p,q must be even. At a=0, write C0=r, b0=C0-q/2, B0=b0+s, c0=B0-p/2, A0=(c0+t)/3. A0 must be integral. Every solution is
```
(a,b0+3a,c0+3a,A0+a,B0+3a,C0+3a).
```
With nonconstant reservoirs i,j, b0 and B0 change by -i+j, while c0,A0,C0 are unchanged. In particular these additions cannot fix a failed integrality condition. If a completion with reservoirs i,j exists, remove the reservoirs and replace its constant counts by the zero-reservoir solution with a'=a+i+j. Its b and B counts increase by 4i+2j relative to the old ones, and all other coordinates increase or stay unchanged. Its constant vertex counts increase by 8i+6j on **each** side, exactly compensating for the removed nonconstant vertices. This is a count-level replacement, not a local graph surgery.

Thus it suffices to set every i_c=j_c=0. The minimum constant solution uses
```
a_min=max(0,-A0,ceil(-C0/3),ceil(-b0/3),ceil(-B0/3),ceil(-c0/3)).
```
Add its side counts to the three minimal nonconstant solutions, obtaining m0_min,m1_min. The complete set of feasible total ordinary side budgets is
```
(m0_min+7k,m1_min+7k), k=0,1,2,...
```
This is necessary and sufficient for signed incidence balance: necessity is the replacement argument; sufficiency follows from the kernel vector (1,3,3,1,3,3). As in the preceding theorem, balancing incidences permits pairing equal transformed labels into a cubic bipartite multigraph, without asserting connectedness, simplicity or planarity.

The implementation region_budget.py independently compared this formula against the older reservoir-enumerating feasibility test on all 301882 candidate Y-side distributions in the order-70 census: 961 accepted, 300921 rejected, no disagreement.

## Region lower bounds

Let w be the labeled, sided boundary word of a T-free region bounded by rainbow components, with no constant-port incidence crossing the boundary. All other terminals belong to monochromatic components in the region. As in the earlier disk flux theorem, if n internal R-only vertices occur, n is a multiple of six, their F terminals contribute n/6 of each side/color combination, and the total U- and V-type Y counts are u+n/3 and v+n/3 respectively, where u,v are the two flux demands for w. For each n up to the globally available R-only budget and each possible split of those Y counts between the two sides, compute the exact minimum ordinary side counts by the theorem above. Minimize their sum. An infeasible set of choices excludes the region, otherwise this is a lower bound on its ordinary vertex count. Empty boundaries may conservatively be assigned bound zero. This argument uses no disk topology; it works for an annulus and for any number of boundary circles.

When there are no internal R cycles, improve the bound using noncrossing partitions. A monochromatic connected component meeting external terminals of one color has u=f+c-b and v=f+a+e-d-b internal U,V incidences (letters a,...,f here denote terminal multiplicities, not constant counts). Require nonnegative demands, earlier changed-word/height and parity conditions, and enumerate physical-side splits of those incidences. Minimize the sum of the 20 minimal ordinary counts for the resulting single-color signed deficit, ignoring constant ports. This is a lower bound for that actual component. Direct special-to-special edges can have cost zero. Components with no boundary terminals can be omitted from a lower bound.

In a disk, the external blocks of distinct monochromatic components form a noncrossing partition of the cyclic word. The first-block interval recursion minimizes the sum of component costs over all single-color noncrossing partitions: choose every same-color subset containing the first terminal, then recurse on the intervening intervals. Take the maximum of this bound and the aggregate constant-aware count bound. In an annulus, either all boundary-meeting monochromatic components meet just one circle, giving the sum of the two disk partition bounds, or a component meets both. In the latter case choose one terminal from each circle belonging to it, and cut along a simple connecting path in that component. No other component can cross this cut. The remaining boundary order is obtained by concatenating the two punctured circles, allowing both relative orientations. Enumerate every remaining subset of the chosen color that belongs to the through component; delete that block, then apply the disk partition recursion to the remaining order. Minimize over these alternatives. All actual partitions appear; the relaxation can include extra unrealizable partitions, which does not compromise a lower bound. Take the maximum with the aggregate count bound. When internal R cycles are possible, the current implementation conservatively uses only the aggregate bound.

These region bounds can be summed across disjoint regions to compare with the global ordinary budget; they are stronger than unconstrained whole-graph incidence balance. In particular the annular cost function returns infeasible on both residual order-70 configurations, consistent with the earlier analytic annular exclusions.

Replay in the companion directory with the earlier census files: `python region_budget.py 70` (after `python census.py 70`). Region code in region_partition.py. These are exact integer tests. The original problem and independent review remain open.
