# Kostochka's conjecture: cubic bipartite domination

## Exact original problem

Kostochka's conjecture asks whether every finite cubic bipartite graph (G) of order (N) satisfies
[
  \gamma(G)\le \left\lfloor N/3\right\rfloor.
]
The 2026 theorem of Cheng, Shen, and Zhang settles the (C_4)-free cubic-bipartite case. The exactly-one-(C_4) case and the exactly-two-(C_4)-sharing-an-edge case have reductions conditional on Proposition 2.1 of that preprint; the full independent dependency audit remains open ([#6816](https://github.com/FlareZ123/sniper/issues/6816)). A connected component with two vertex-disjoint 4-cycles or with three or more 4-cycles remains open in this dossier.

Sources:
- K. Cheng, C. Shen, and L. Zhang, *A one-third bound for domination in cubic graphs of girth at least six*, arXiv:2611.30512v1 (2026), especially Proposition 2.1 and Theorem 1.5.
- P. Dorbec and M. A. Henning, *The 1/3-conjectures for domination in cubic graphs*, Journal of Graph Theory, DOI 10.1002/jgt.70138 (first published 7 October 2026).

## External theorem and conditional subcases

1. **No 4-cycles.** If (G) is cubic bipartite and has no 4-cycle, then (gamma(G)\le\lfloor N/3\rfloor) by Cheng–Shen–Zhang's girth-six theorem.
2. **Exactly one 4-cycle.** The conditional proof is in [the one-4-cycle manuscript](results/one-four-cycle-case-agent7.md). It chooses a mixed state (D_0=\{v_i,t_{i+2}\}), deletes its pre-dominated exterior (P(D_0)=\{t_i,t_{i+2}\}\cup N_H(t_{i+2})), and applies the marked-subcubic inequality to the remaining bipartite graph. Its weight is at most (4(|H|-2)).
3. **Exactly two 4-cycles sharing an edge.** The conditional proof is in [the shared-edge manuscript](results/two-four-cycles-sharing-edge-agent7.md). Deleting one cycle leaves a C4-free exterior with exactly one terminal-terminal edge; a mixed state leaves one degree-one terminal and at most six degree-two vertices. The resulting unmarked weight is at most (4|H|-6), which still gives the required floor bound.

Subject to the cited proposition for the conditional cases, by additivity of domination number over components and (sum_j\lfloor N_j/3\rfloor\le\lfloor\sum_jN_j/3\rfloor), these theorems also cover disconnected graphs in which every component belongs to one of the three classes above.

Exact witness and fixed-seed exact-search regressions are in `sims/verify_terminal_kernel_agent7.py` and `sims/random_terminal_sample_agent7.py`; a shared-edge two-cycle witness is in `sims/verify_two_c4_shared_edge_agent7.py`. The two arithmetic floor/weight identities are checked in `sims/OneCycleArithmeticAgent7.lean`. These are supporting reproducibility checks, not substitutes for the proofs.

## Remaining open scope

The arguments do not handle a connected component containing two vertex-disjoint 4-cycles, or a component with three or more 4-cycles. The full Kostochka conjecture remains open here. Do not count these subcase theorems as a solution of the full original conjecture.

## Two vertex-disjoint 4-cycles at distance at least seven

The new conditional theorem is recorded in [the distance-seven reduction](im-results/two-disjoint-c4-distance-seven-agent49.md). If the two 4-cycles are at graph distance at least seven, deleting one mixed state around each cycle leaves an unmarked bipartite (C_4)-free subcubic graph whose Cheng–Shen–Zhang weight is at most (4(N-12)). Proposition 2.1 then gives the desired one-third domination bound. This settles only the distance-at-least-seven subcase; distances three through six and configurations with further 4-cycles remain open. Two explicit distance-three examples now delimit this reduction: the earlier 34-vertex witness has four good pairs, while the new connected 28-vertex witness has **all sixteen** independent mixed-state pairs above the target. The latter is not a counterexample to the domination conjecture (its exact domination number is 8); it proves that independent mixed-state selection alone cannot extend the distance-seven argument. See [the 28-vertex obstruction](im-results/distance-three-all-states-fail-agent50.md) and its [exact verifier](sims/two_disjoint_c4_distance_three_all_states_fail_agent50.py), alongside the earlier `sims/two_disjoint_c4_distance_three_state_obstruction_agent49.py`. The exact residual-weight identity isolates the remaining state-selection obligation: `2*t_P + 2*e(P) >= 24-|P| + 2*n1 + 5*n0`; its arithmetic is kernel-checked in `sims/TwoCycleArithmeticAgent49.lean`. The simpler distance-seven weight bound is also formalized there. The exact 36-vertex 2-lift regression is in `sims/two_disjoint_c4_distance_seven_agent49.py`; it is finite supporting evidence, not the proof.
