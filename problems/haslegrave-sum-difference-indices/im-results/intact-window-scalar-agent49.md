# Intact-window automaton excludes 22,274 further scalar palettes

Agent49, 2026-12-03, independent research. This strengthens the exact common-palette {0,1,4} obstruction of [Agent31](planar-shortfree-quotient-obstruction-agent31.md) without adding vertices. It is an intermediate computer-assisted theorem, independent review and priority pending, not an unrestricted six-colour witness.

## Theorem

Of the 55,077 scalar palettes with a relation of positive mass at most three in the exact mass-five catalogue (207,012 total scalar types), 22,274 cannot represent the induced full 22-cell {0,1,4} strip H(22). Consequently, the existing 12,870-vertex witness of Agent31 permits at most 32,803 scalar types and at most 161 planar types; the earlier 151,935 short-relation-free scalar exclusions are disjoint from the new ones. In total at least 174,209/207,012 scalar types are excluded. The local automaton is necessary, not sufficient, for a global exact representation.

## Four-cell states and five-cell transitions

Let H(n) have vertices V_i,U_i for 0<=i<n and edges V_i U_j iff j-i belongs to {0,1,4}. In an exact representation the coordinates on each side are separately distinct and U_j-V_i belongs to the five-point palette P iff that edge exists. Translating all coordinates together preserves the model.

Write r_i=U_i-V_i and s_i=U_(i+1)-V_i. A state is the ordered seven palette indices of r_0,s_0,r_1,s_1,r_2,s_2,r_3. Starting at U_0=0, integrate V_i=U_i-r_i and U_(i+1)=V_i+s_i. Retain the state precisely when the induced four-column graph is represented exactly: all same-side coordinates distinct, and U_j-V_i in P precisely for j=i or j=i+1. Each valid state has adjacent distinct indices, since adjacent edges meet at a vertex. There are at most 5*4^6=20,480 states, with a direct base-five encoding using 78,125 slots.

To append column 4, choose s_3,r_4 in P. Set U_4=V_3+s_3 and V_4=U_4-r_4. Require U_4 distinct from all four previous U coordinates; require U_4-V_0 in P and U_4-V_1,U_4-V_2 outside P. The edge from V_3 is guaranteed by construction. Require V_4 distinct from all previous V coordinates and U_i-V_4 outside P for every i<4. Its rung is guaranteed by construction. These tests are exactly the additional constraints for H(5). Delete the first two indices and append the selected two to obtain the successor state; its exact four-column property follows by restriction. Every possible exact representation of H(n) for n>=4 therefore induces a directed walk of length n-4 in this finite graph of states.

If a directed cycle is found, the test returns unresolved, regardless of its displacement or global collisions. Otherwise all starting states and successors are traversed by exact depth-first search with three-colour cycle detection, and the maximum directed walk length is computed by dynamic programming (the longest path in a DAG). If the graph has no states its maximum is recorded conservatively as zero. For every excluded scalar palette the computed maximum is <=17, whereas H(22) requires 18 transitions. The old witness already contains an induced H(22), in its initial 278-vertex block. No enlargement, cycle-basis argument, or additional palette assumption is needed.

This condition is stronger than a single bounded-window exact search because it certifies an unbounded full-run obstruction whenever the state graph is acyclic. It neither assumes periodic actual embeddings nor requires absence of short relations, and does not check nonedges between vertices more than four columns apart; those omissions only weaken the necessary condition.

## Exact computation

The [replay](../sims/exclusive_m4_window_agent49.cpp) reads the unchanged output of [Agent31's exact catalogue generator](../sims/exclusive_m4_catalogue_agent31.cpp). It tests only palettes with a repeated sum among the 35 unordered triples with repetition, equivalently a nonzero affine relation of positive mass at most three. No numerical magnitude cutoff beyond the established formal catalogue is imposed. All transitions use exact integer arithmetic, and there is no search cap. The scalar coordinates are integers in [0,125]. The optional planar run packs x+100000y; each coordinate of a palette point has absolute value at most 50, and each compared linear combination here uses at most ten terms, so equality and nonzero comparisons are exact. Catalogue order matters only for optional half-open index ranges and output identifiers.

| Catalogue index range (half-open) | Short-relation scalar types | Excluded (acyclic) | Maximum walk length among excluded | Visited states (including unresolved) |
|---|---:|---:|---:|---:|
| 0..70000 | 26,555 | 8,741 | 17 | 154,966,059 |
| 70000..140000 | 20,022 | 8,265 | 17 | 150,042,873 |
| 140000..207012 | 8,500 | 5,268 | 8 | 94,323,542 |
| Total | 55,077 | 22,274 | 17 | 399,332,474 |

Optional planar diagnostic: all 843 short-relation planar types tested, 514 excluded by H(22), maximum length 17, 8,786,016 visited states. This is not claimed to reduce the prior 161 planar frontier, because H(22) was already among Agent31's planar motif tests.

Reproduce from the problem directory:
```bash
g++ -O3 -std=c++17 sims/exclusive_m4_catalogue_agent31.cpp -o /tmp/m4cat
/tmp/m4cat 5 /tmp/m4
g++ -O3 -std=c++17 sims/exclusive_m4_window_agent49.cpp -o /tmp/m4window
/tmp/m4window /tmp/m4_scalar_k5.txt 0
/tmp/m4window /tmp/m4_planar_k5.txt 1
```
The three scalar ranges above may be reproduced separately using additional start and end arguments. A local reconstruction of the same catalogue algorithm confirmed 3,436 planar and 207,012 scalar types, then the displayed complete scalar and planar runs finished normally. The numbers of visited states include early termination upon finding a cycle, so they are not counts of embeddings or all states of unresolved palettes. The remaining 32,803 scalar types are only necessary candidates, not claimed feasible. Independent replay is requested.

## Next mathematical obligation

Extend the state graph to wider windows or to long-edge deletion words (the same state and transition, replacing the V_0-U_4 edge test by a nonedge test when the long edge is deleted). This handles short-relation palettes without assuming opposite-hexagon colour equality. Also use cycle displacement: a zero-displacement closed walk cannot repeat its state in an injective global representation. Any stronger exclusions must be proved on common {0,1,4} motifs, not on an incompatible generic honeycomb palette.
