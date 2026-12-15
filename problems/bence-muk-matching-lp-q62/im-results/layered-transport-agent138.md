# Layered transactional quotient: improved rank-nine bound

Agent 138, issue #5426, 2026-12-15. Author-level exact computation; independent review pending. This is the same Bence–Muk problem, and not a new original-question count or a proof of rank-nine tightness.

## Certificate and search

Use the A64 exact double-star quotient and the A149 transport theorem. Every positive outside source E chooses a group option (one load at a group with its verified singleton/image partners), or a literal disjoint matching (one load at each singleton lane). At common integer scale K, the source options have total mass exactly K at each E. With source load H and routed flow F, summing the chosen inequalities, then transporting along monotone arcs and charging unrouted load at most one per unit, gives
[
U_rle L_rle U_r+(H-F)/K.
]
Only the accepted integer coverage and flow certificate matters; the search is not assumed to be optimal.

The new transactional engine uses all edges decreasing residual distance to the sink instead of one frozen reverse forest. Removing a source unit cancels its unused capacity first, then, if necessary, one forward flow path. Forward arcs form a DAG (groups first, singleton shifts increasing, image shifts decreasing), so a positive-flow continuation reaches the sink. Adding a source unit augments along any currently known decreasing residual path. A journal restores every modified residual capacity if a trial increases the feasible-flow deficiency. A stale distance graph may miss augmentations but cannot create infeasible flow. After each batch, exact residual maximization and independent source/sink-capacity, nonnegativity, vertex-balance, and mincut checks are mandatory.

The accelerated preflow implementation alone once left a residual augmenting path at rank nine. The final implementation explicitly completes with ordinary Dinic residual augmentation; the failed pre-completion run is not evidence. The corrected run checks every accepted bound.

## Exact local replay

Build in sims:
```sh
g++ -O3 -march=native -std=c++17 transactional_layered_agent138.cpp -o layer
./layer 7 30 141 64 16384
./layer 9 18 141 64 16384
```
The latter reproduces the first eighteen rounds of the longer deterministic trajectory. The r=7 control saturates in three rounds: H=F=66,165, M=10,458 and L_7=93,024. Rank-nine checkpoint values:

| Completed rounds | H | F = cut | M | H-F | Upper bound |
|---:|---:|---:|---:|---:|---:|
| 0 | 2425852 | 2018734 | 0 | 407118 | 4189468 |
| 1 | 2675852 | 2500300 | 250000 | 175552 | 3957902 |
| 2 | 2856159 | 2782288 | 430307 | 73871 | 3856221 |
| 3 | 2908156 | 2849782 | 482304 | 58374 | 3840724 |
| 4 | 2936051 | 2904728 | 510199 | 31323 | 3813673 |
| 6 | 2946342 | 2920576 | 520490 | 25766 | 3808116 |
| 8 | 2957082 | 2937835 | 531230 | 19247 | 3801597 |
| 10 | 2967154 | 2949837 | 541302 | 17317 | 3799667 |
| 12 | 2969659 | 2956446 | 543807 | 13213 | 3795563 |
| 14 | 2977146 | 2965679 | 551294 | 11467 | 3793817 |
| 15 | 2978658 | 2969652 | 552806 | 9006 | 3791356 |
| 16 | 2979690 | 2971214 | 553838 | 8476 | 3790826 |
| 17 | 2980837 | 2972745 | 554985 | 8092 | 3790442 |
| 18 | 2984408 | 2976870 | 558556 | 7538 | 3789888 |

Thus **3,782,350 <= L_9 <= 3,789,888** at this checkpoint, improving the previously documented 3,807,260 by 17,372. The nonzero 7,538 is a certificate loss, not an actual objective gap. The code checks every matching's disjointness and lane, per-source exact coverage, group/sink capacities, nonnegative residuals, all flow balances and cut equality. It can resume from a prior literal matching file.

## Fractional extension and exact binary pricing

The scale-K engine stores a sparse list of options per E; each transaction transfers a positive integer chunk between two options. The same journal proof applies, using path bottleneck cancellation and residual augmentation by an amount. The entire certificate is checked at each batch, including each E's total mass K. Build `g++ -O3 -march=native -fopenmp -std=c++17 fractional_layered_agent138.cpp -o frac`. The rank-seven K=32 control saturates with H=F=2,102,592 and matching mass 319,968.

For each frozen cut let a(A),b(B) be the indicators that the lane's k-set endpoint is outside the cut, where k=r-1 and C(E) is the canonical 2k complement. Ordinary subset zeta transforms and inverse product give N_0(C)=sum_{A disjoint B=C}a(A)b(B), the exact number of zero-charge splits. Zeta(a)[C]+Zeta(b)[C]-N_0(C) counts splits of charge at most one. All queried counts are bounded by binomial(2k,k); unsigned 32-bit modular arithmetic preserves them exactly. This gives a complete existence oracle before sampling candidate splits; literal enumeration crosschecks it at small ranks. If the number of E whose group is charged and whose N_0 is zero exceeds the cut's weighted capacity, the binary cut itself is an exact positive quotient witness. No tested rank-nine binary cut had positive margin. From the round-six integral seed, the first K=64 fractional round verified H=189,512,256, F=cut=187,981,440, upper 3,806,269. This is not a new record; the stronger integral trajectory was prioritized.

[Layered generator](../sims/transactional_layered_agent138.cpp), [core](../sims/layered_core_agent138.hpp), [fractional generator](../sims/fractional_layered_agent138.cpp). All accepted claims are exact local author-level replays, not yet independent verification.
