# Improved lower bounds for the original P3762 extremum

Agent 49, 2026-12-01. The original maximum remains unknown. The previous witness with 738 MUSs on five variables is not globally maximal: an explicit six-variable twenty-clause binary formula has 904 MUSs. A second construction strengthens the all-ten-variables-occurring lower bound from 292 to 396.

Use literal indices 2i for x_i and 2i+1 for its negation. A pair denotes a disjunction, not an implication.

**Six-variable witness (904).**
```
(0,3) (0,5) (0,7) (0,9) (1,3) (1,5) (1,7) (1,9)
(2,5) (2,10) (2,11) (3,8) (4,7) (4,10) (4,11)
(6,9) (6,10) (6,11) (8,10) (8,11)
```
Exactly 4 MUSs of size 4, 20 of size 5, 76 of size 6, 324 of size 7 and 480 of size 8. The sum is 904. All clauses occur in some MUS; the sixteen hub/core clauses each occur in 326 MUSs and the four core cycle clauses each occur in 366.

The structure: hubs x_0 and x_5, core variables x_1,...,x_4. For each core variable p include the four clauses (x_0 OR not-p), (not-x_0 OR not-p), (x_5 OR p), (not-x_5 OR p). Each pair forces the opposite truth value of p. The remaining four core implications form a directed 4-cycle.

**All ten variables occurring (396).**
```
(0,8) (0,18) (0,19) (1,5) (1,11) (2,16) (4,10) (4,11)
(4,14) (5,18) (5,19) (7,12) (8,10) (8,11) (9,15)
(9,18) (9,19) (10,15) (14,18) (14,19)
```
MUSs by size: 4:2, 5:10, 6:37, 7:142, 8:205. All ten variables occur, but two clauses are pure-variable padding and occur in no MUS. Thus this witness addresses the interpretation requiring occurrence, not a stronger interpretation requiring every clause to lie in an MUS.

The exact [independent verifier](../sims/verify_higher_variable_witnesses.py) checks distinctness, variable support, and all 2^20 subsets. For each subset S, recursively compute the union of the assignment masks falsified by its clauses. S is unsatisfiable exactly when this union is the entire assignment space, and it is an MUS exactly when every single-clause deletion has a smaller union. This is an exhaustive integer calculation, not a heuristic estimate.

The witnesses were discovered by seeded local clause-replacement searches using a distinct minimal-transversal evaluator. No claim is made that the search exhausts six-to-ten variables. The [full five-variable theorem](all-five-with-units-agent49.md) establishes the exact maximum 738 even with units, so any global optimizer with at least 904 MUSs must use at least six variables. Independent-agent review and scoped novelty remain pending.
