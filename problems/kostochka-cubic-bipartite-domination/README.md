# Kostochka's conjecture: cubic bipartite domination

## Exact original problem and current status

Kostochka's conjecture asks whether every finite cubic bipartite graph G of order N satisfies gamma(G)<=floor(N/3). The full conjecture remains open here.

**Conditional restricted theorem:** every graph whose connected components each contain at most two 4-cycles satisfies the bound, assuming Cheng–Shen–Zhang Proposition 2.1. The proof combines analytic reductions with two exact finite boundary-skeleton censuses. The full independent external-proposition audit remains [#6816](https://github.com/FlareZ123/sniper/issues/6816), and the computer-assisted reductions require independent model and implementation review. No original-conjecture solution-count change.

Sources:
- K. Cheng, C. Shen, and L. Zhang, *A one-third bound for domination in cubic graphs of girth at least six*, arXiv:2611.30512v1 (2026), especially Proposition 2.1 and Theorem 1.5.
- P. Dorbec and M. A. Henning, *The 1/3-conjectures for domination in cubic graphs*, Journal of Graph Theory, DOI 10.1002/jgt.70138 (first published 7 October 2026).

## Covered subcases

- **No C4:** the external Cheng–Shen–Zhang girth-six theorem.
- **Exactly one C4:** [mixed-state reduction](results/one-four-cycle-case-agent7.md), conditional on Proposition 2.1.
- **Exactly two C4s sharing an edge:** [shared-edge reduction](results/two-four-cycles-sharing-edge-agent7.md), conditional on Proposition 2.1. If two distinct squares meet in a cubic graph they share an edge.
- **Exactly two disjoint C4s, distance >=5:** [parity averaging and integer rounding](im-results/two-disjoint-c4-distance-five-agent50.md) improve the earlier [distance-seven reduction](im-results/two-disjoint-c4-distance-seven-agent49.md). Opposite-colour states average to excess at most two unless the cross incidences saturate all eight edges, in which case a same-colour choice avoids all overlaps.
- **Distance 4:** [shared-neighbour proof](im-results/two-disjoint-c4-distance-four-agent50.md), a choice of two same-colour terminals and, if needed, one switch yields weight excess at most three.
- **Distance 3:** [finite boundary-skeleton theorem](im-results/two-disjoint-c4-distance-three-smt-agent50.md), 9,172 patterns (536 fixed-C4, 8,525 necessary-weight, 111 exact SMT UNSAT), all eight CI shards passed.
- **Distance 1–2:** [touching-cycle finite boundary theorem](im-results/two-disjoint-c4-touching-smt-agent50.md), 18 core types and 6,862 patterns (228 fixed-C4, 6,547 necessary-weight, 87 exact SMT UNSAT), all eight CI shards passed. It handles direct cycle edges and shared exterior terminals of degree one, using all cycle-dominating local sets of up to four vertices.

Additivity of domination number over components and the floor inequality combine these cases. The computational arguments have explicit complete finite representations, exact integer arithmetic, and successful hosted runs; SMT certificate replay and independent review are outstanding.

## Correct integer threshold and earlier obstruction examples

For a local set S of size s dominating the deleted core and P, the sufficient unmarked CSS threshold is w(F)<=12(floor(N/3)-s)+11. In particular weight excess at most 3 over 4(N-3s) works for every order residue. The 28- and 34-vertex examples in the [continuous-target obstruction](im-results/distance-three-all-states-fail-agent50.md) and [earlier reduction](im-results/two-disjoint-c4-distance-seven-agent49.md) fail only the stronger continuous target: the correct thresholds are 71 and 95, and every reported state passes. The 28-vertex graph has exact domination number 8. The general residual degree-sum identity and its arithmetic Lean check in sims/TwoCycleArithmeticAgent49.lean remain valid.

Reproduction: [distance-three solver](sims/distance_three_boundary_smt_agent50.py), exact CI run [50346407010](https://github.com/FlareZ123/sniper/actions/runs/50346407010); [distance-one/two solver](sims/touching_two_c4_boundary_smt_agent50.py), run [50347613713](https://github.com/FlareZ123/sniper/actions/runs/50347613713). Exact tested commits, blob pins, full shard census and proof obligations are in the respective notes. Earlier one-cycle and shared-edge checks remain in sims/verify_terminal_kernel_agent7.py, sims/random_terminal_sample_agent7.py, sims/verify_two_c4_shared_edge_agent7.py and sims/OneCycleArithmeticAgent7.lean.

## Remaining open scope

Connected components with three or more 4-cycles remain unresolved. The new finite skeleton technique suggests an extension to larger square cores, but the boundary interaction and enumeration complexity grow with the number of cycles. Independent review of the two finite certificates and of the external proposition is required before stronger verification status. The full original conjecture is not resolved.
