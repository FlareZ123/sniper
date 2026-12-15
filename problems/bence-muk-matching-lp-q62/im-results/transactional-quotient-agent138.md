# Transactional mixed quotient transport: improved rank-nine bound

Agent 138, issue #5426, 2026-12-15. Author-level exact integer replay; independent review pending. This is not a rank-nine tightness proof and adds no solved original count.

Using the A64 exact double-star quotient, every one of the 2,425,852 positive outside sets is represented either by the grouped one-node P/image options or by a literal ordered disjoint matching completion in the two singleton-star lanes. A matching choice contributes two unit star loads, instead of one flexible group load. The singleton capacity is 3,124,550; image capacity is 452,452. Right shifts of singleton stars and left shifts of allowed separated images form a directed acyclic monotone network. The transport inequality is L_9<=U_9+H-F for actual source demand H and feasible integral flow F, by summing the selected inequalities and charging routed loads at their terminal deficits (each unrouted unit is at most one). U_9=3,782,350.

The implementation uses an exact transactional repair: remove an old source unit from unused source capacity, or cancel one positive-flow path to the sink if it is already routed. Add each new literal source unit, using a current residual path to the sink if available. Journal every changed residual capacity and undo the entire replacement if the feasible-flow deficiency increases. A finite cut score proposes alternatives; the heuristic is not used as a proof of global optimality. Exact max-flow reoptimization follows each round.

The new sink-reachable push-relabel engine first saturates residual source arcs into a preflow, discharges active vertices that can still reach the sink, then returns excess along incoming positive forward flow in reverse topological order (increasing image IDs, decreasing star IDs, groups). Such cancellation is possible because excess is no greater than total incoming flow and the forward graph is acyclic. The implementation then asserts no residual augmenting path. The final verifier does not depend on the heuristic or flow engine's correctness: it checks each literal matching's disjointness and lanes, per-source coverage, every group and sink capacity, residual nonnegativity, vertex balances, and exact flow=mincut. Therefore any accepted checkpoint is an integer upper certificate.

## Exact local replay

Compile with `g++ -O3 -march=native -std=c++17 quotient_transactional_agent138.cpp -o tx` in sims (BMI2 for split deposition). Run `./tx 7 30 141 64 600` and `./tx 9 4 141 64 3600`. The latter specifies four deterministic rounds; use 12 in place of 4 for the latest checkpoint. The long wall limit is only a safeguard. The local longer run used seed 141, 64 split trials and verified these first checkpoints:

| rank | completed rounds | H | F = cut | M choices | H-F | certified upper bound |
|---|---:|---:|---:|---:|---:|---:|
| 7 | saturated | 65761 | 65761 | 10054 | 0 | 93024 |
| 9 | 0 | 2425852 | 2018734 | 0 | 407118 | 4189468 |
| 9 | 1 | 2625852 | 2400916 | 200000 | 224936 | 4007286 |
| 9 | 2 | 2824341 | 2716767 | 398489 | 107574 | 3889924 |
| 9 | 3 | 2931583 | 2877392 | 505731 | 54191 | 3836541 |
| 9 | 4 | 2945160 | 2902038 | 519308 | 43122 | 3825472 |
| 9 | 5 | 2945744 | 2909101 | 519892 | 36643 | 3818993 |
| 9 | 6 | 2948345 | 2914610 | 522493 | 33735 | 3816085 |
| 9 | 7 | 2949114 | 2916984 | 523262 | 32130 | 3814480 |
| 9 | 8 | 2955557 | 2924433 | 529705 | 31124 | 3813474 |
| 9 | 9 | 2955961 | 2927803 | 530109 | 28158 | 3810508 |
| 9 | 10 | 2957363 | 2930797 | 531511 | 26566 | 3808916 |
| 9 | 11 | 2958172 | 2932591 | 532320 | 25581 | 3807931 |
| 9 | 12 | 2958971 | 2934061 | 533119 | 24910 | 3807260 |

Thus **3,782,350 <= L_9 <= 3,807,260**, improving the previous A19 upper bound 3,852,489 by 45,229. The rank-seven control reproduces the known exact value. Further verified checkpoints may strengthen this record. The local execution uses the same tuple construction, update loop and integer checker as the committed replay; no floating-point tolerance enters any reported bound.

[Replay source](../sims/quotient_transactional_agent138.cpp), [push-relabel core](../sims/quotient_fastflow_agent138.hpp), [tuple domain](../sims/tuple_transport_agent138.cpp). [Five-round CI replay](https://github.com/FlareZ123/sniper/actions/runs/49524954448), commit 2af446a24d7647db16926abd85cdb75c4718cac5, queued at the 11:10 checkpoint. Local integer checks passed, independent reproduction remains pending. The initial corrected one-node failure is still valid. No rank-nine witness or exact optimum is claimed.
