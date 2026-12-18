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

## Further restricted theorems

- **Unconditional spanning square-factor theorem:** [proof](results/square-factor-theorem-agent50.md). Any finite simple cubic bipartite graph admitting a spanning family of disjoint 4-cycles satisfies the bound, irrespective of additional squares. The opposite-pair cut construction and Brooks' theorem give the bound except for a five-square quotient K5, covered by an explicit dominating set. [CI regression](https://github.com/FlareZ123/sniper/actions/runs/50352277691) checks all 24 labelled regular tournaments on five vertices. This proof does not depend on CSS; independent novelty and proof review are requested.
- **Exactly three disjoint squares at pairwise distance >=6:** [analytic proof](im-results/three-disjoint-c4-distance-six-agent50.md), conditional on CSS. Collision averaging and its equality case force the only problematic saturation into a closed 64-vertex configuration where integer rounding suffices.
- **Arbitrarily many separated squares:** [interaction graph theorem](im-results/square-interaction-graph-agent50.md), conditional on CSS. Pairwise distances >=6 and a bipartite distance-six interaction graph suffice. One odd unicyclic component with the rest bipartite also suffices.
- **Square core with separated exterior:** [cut theorem](im-results/square-core-exterior-agent50.md), conditional on CSS. A family of disjoint squares may have arbitrary direct connections, provided the exterior is C4-free, terminals are distinct, same-square terminal edges are absent, and cross-square terminal distances in the exterior are >=5.
- **Marked continuous pair reduction:** [marked boundary restoration](im-results/marked-boundary-restoration-agent50.md), conditional on CSS. At distance >=5 the corrected marked weight can meet the continuous threshold even where the unmarked bound fails.

## Remaining open scope

The full original conjecture is not resolved. Three disjoint squares at distance five remain a frontier: a realized 56-vertex graph disproves the universal unmarked mixed-state weight test, but admits a dominating set of 18 and a marked residual correction meeting the continuous bound. [Exact reproduction](https://github.com/FlareZ123/sniper/actions/runs/50353471084). The exploratory unmarked [PB run](https://github.com/FlareZ123/sniper/actions/runs/50351367350) returned SAT and timeouts, not a proof. A [marked refinement run](https://github.com/FlareZ123/sniper/actions/runs/50354076318) was launched for the remaining triple case. Arbitrary dense square clusters and interaction graphs beyond the stated restrictions remain open. Independent review of the new arguments, finite certificates, and external proposition is required; no original-conjecture solution-count change.
