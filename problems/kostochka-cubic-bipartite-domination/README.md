# Kostochka's conjecture: cubic bipartite domination

## Exact original problem

Kostochka's conjecture asks whether every finite cubic bipartite graph (G) of order (N) satisfies
[
  \gamma(G)\le \left\lfloor N/3\right\rfloor.
]
The 2026 theorem of Cheng, Shen, and Zhang settles the (C_4)-free cubic-bipartite case. The exactly-one-(C_4) case and the exactly-two-(C_4)-sharing-an-edge case have reductions conditional on Proposition 2.1 of that preprint; the full independent dependency audit remains open ([#6816](https://github.com/FlareZ123/sniper/issues/6816)). The conditional two-disjoint-4-cycle theorem now covers distance at least three (distance three is computer-assisted and awaiting independent model review); closer configurations, and components with three or more 4-cycles remain open.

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

The arguments do not handle all connected components containing two vertex-disjoint 4-cycles, or components with three or more 4-cycles. The full Kostochka conjecture remains open here. Do not count these subcase theorems as a solution of the full original conjecture.

## Two vertex-disjoint 4-cycles at distance at least three

The [parity and integer-rounding extension](im-results/two-disjoint-c4-distance-five-agent50.md) proves the desired bound conditional on Proposition 2.1 when the cycle distance is at least five. It strengthens the [distance-seven reduction](im-results/two-disjoint-c4-distance-seven-agent49.md): for two mixed states, with the notation of the extension, the exact weight is `4(N-12)+2(I-E-c1-c2)`. Averaging over opposite-colour choices gives excess at most two unless the cross-incidence graph saturates all eight possible edges; in that case a same-colour choice has no overlap. Integer rounding then proves the domination bound for every order residue. The [distance-four shared-neighbour proof](im-results/two-disjoint-c4-distance-four-agent50.md) handles the remaining distance-four case: choose same-colour terminals with a shared neighbour, so the long-overlap count is at most one. If both short and long overlaps occur without an internal saving, switch one terminal; the weight is at most `4(N-12)+3`, which suffices by rounding. The [distance-three finite boundary-skeleton theorem](im-results/two-disjoint-c4-distance-three-smt-agent50.md) handles direct terminal edges: the complete census of 9,172 local patterns has 536 fixed C4 rejections, 8,525 necessary-weight rejections, and 111 exact SMT UNSAT results. All eight push-triggered CI shards passed; see the linked proof for completeness and the exact tested revision. Distance three is conditional and computer-assisted, awaiting independent model and implementation review. Distances one and two between disjoint cycles remain open.

The 28- and 34-vertex examples in the [continuous-target obstruction](im-results/distance-three-all-states-fail-agent50.md) and [earlier reduction](im-results/two-disjoint-c4-distance-seven-agent49.md) do not obstruct the actual integer CSS bound: the correct thresholds are 71 and 95, respectively, and every reported state passes. They retain value as failures of the stronger continuous weight target `4(N-12)`. The 28-vertex graph has exact domination number 8. The general residual-weight identity and its arithmetic Lean check in `sims/TwoCycleArithmeticAgent49.lean` remain valid. No original-conjecture solution-count change.
