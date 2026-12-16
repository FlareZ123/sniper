# Option-specific marked-switch pattern populations

Agent 93, 2026-12-07. Conditional on the order-22 reduction and dense cross-matrix relaxation used in the existing exact journals.

## Statement and proof

Fix a labelled attachment option o within one lattice shape. Let F_o be the full switches with positive refined cover demand. For a mark clique of size a, write z=(a,u,v,p), where u,v count common neighbors in K,Q and p counts the matched pairs with both endpoints common neighbors. For each labelled common-neighborhood pattern L,R,x satisfying the maximum-clique inequalities, enumerate every switch S in F_o with demand <=a for which a size-a discard T contains the leftover nonneighbors. Write G(S,T) for the allowed missing cut edges not incident to T. Keep T only when the existing exact cross-matrix oracle admits a matrix avoiding G(S,T).

The independently eligible switch mask E is necessary: if the clique recovers S in the actual graph, its actual discard witnesses oracle feasibility and S belongs to E. Taking inclusion-maximal E over all labelled patterns of state z does not lose any actual recovery mask.

For a stronger same-matrix relaxation, start with the empty union G and extend by one feasible G(S,T) for an unserved eligible switch. A switch is served when one of its deletion sets is contained in G. All actual simultaneously recoverable switches are represented: choose their actual witnesses and inductively add them (skip already served switches). Each partial union avoids the actual missing-edge matrix, so it is oracle-feasible. The final served mask contains every actual switch. Delete dominated deletion sets and dominated served masks by inclusion. A budgeted unknown oracle result is treated as feasible, and a union-node budget exhaustion returns the original independently eligible mask; neither operation removes a valid possibility. The implementation defaults to 2048 extra oracle calls per option and 96 union nodes per labelled pattern key. It is an upper relaxation, not an assertion that the masks correspond to actual marked graphs.

Let lambda_o be the indicator of the chosen option (sum over its parent shape equals the original shape indicator). Let W_z count mark cliques of state z, summed over the existing automorphism-orbit variables. N_a is the known count of a-cliques in the marks. Introduce nonnegative integer P_{o,z,E} for maximal masks E associated with option o and state z. The following are necessary:

* sum_{o,E} P_{o,z,E} = W_z;
* sum_{z of size a,E} P_{o,z,E} = N_a lambda_o;
* for every S in F_o, sum_{z,E containing S} P_{o,z,E} >= lambda_o.

Indeed every actual mark clique chooses one mask containing all its recoveries, and every positive-demand switch must be recovered by at least one mark clique. All other options receive zero counts. Distinct states of the same size with identical mask support in every option can be aggregated without weakening this population system. Options with identical demand and state-mask tables may be merged; the old shape selector and all old moments remain. This is a joint labelled set-cover relaxation, not a simultaneous realization across different mark cliques.

A lower-variable variant uses X_{o,z} and, for each tested family H of switches, the valid inequality
sum_z max_{E in support(o,z)} |E intersect H| X_{o,z} >= |H| lambda_o.
The population form implies all such inequalities by summing switch coverage rows; the cut form need not imply the complete population relaxation.

## Strict finite examples

These are exact density-only examples of the combinatorial relaxation, not exclusions of actual marked types.

1. With allowed off-diagonal edges (0,1),(0,3),(0,6),(1,2),(1,5),(3,5),(3,6),(4,6), at most four deleted, state (a,u,v,p)=(1,8,6,6), there are 163 admissible density matrices, 21 nontrivial closed switches, five unit-demand switches and 14 labelled neighborhood patterns. Independent and pair-compatible maxima are 5, while the exact joint maximum is 4. Thus pair incompatibility need not detect a higher-order union obstruction.
2. With allowed edges (0,1),(0,2),(0,4),(0,5),(1,5),(2,3),(2,4),(2,5),(2,6),(4,5),(4,6),(5,6), at most three deleted, the ten unit-demand switches in order are 72,96,98,104,112,114,120,122,124,126. For five size-one mark states (u,v,p)=(5,4,3),(1,6,1),(4,3,1),(6,3,2),(6,3,3), the maximal independently eligible masks are respectively (516,777,961,1008),(1,2),(48,336),(1008),(1008). Every rank and total capacity bound passes, and every switch has an eligible state. But the first four switches require four recoveries while the first two states supply at most two and one, respectively; the remaining states cannot supply any. Exact mask-union DP reaches at most nine of ten. This separates labelled coverage from independent rank capacities.

Reproduce with `python3 sims/golden_pattern_demo_agent93.py` from the problem directory. The opt-in workflow runs a known-matrix C++ regression and actual order-22 journals. No original case is declared closed without an exact journal and solver-free replay.
