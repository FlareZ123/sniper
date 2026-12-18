# Distance-three disjoint C4s: a finite boundary-skeleton certificate

**Status:** Conditional computer-assisted partial theorem. The exact finite checker and all eight hosted shards succeeded. The model-to-graph reduction below and its implementation still require independent review; the external Proposition 2.1 audit remains #6816. This is not a solution of the full Kostochka conjecture.

## Theorem

Assume Proposition 2.1 of Cheng–Shen–Zhang, arXiv:2611.30512v1. Let G be finite simple cubic bipartite, with exactly two 4-cycles Q1,Q2 at distance three. Then gamma(G)<=floor(N/3).

## Reduction to a finite local statement

Delete both cycles to obtain H of order n=N-8, bipartite and C4-free. The eight distinct terminals have degree two, all other vertices degree three. Terminals belonging to the same cycle cannot be adjacent: they would form a third 4-cycle with two adjacent cycle vertices. Let the four terminal colour pairs be A1,A2 and B1,B2, where the subscript specifies the cycle and the letter is the H bipartition. The only possible terminal-terminal edges are in A1-B2 and A2-B1. Each of these two 2-by-2 bipartite graphs has at most three edges (K2,2 is forbidden), and at least one of the two is nonempty by distance three.

For any choice of one terminal t_j from each cycle, select t_j itself and the cycle vertex attached to the opposite terminal u_j of that cycle. These four chosen vertices dominate both cycles and P={t_1,u_1,t_2,u_2} union N_H(t_1) union N_H(t_2). There are exactly sixteen such choices. The residual F=H-P is unmarked bipartite and C4-free.

As in the distance-seven note, let p=|P|, t_P=|P intersect T|, e_P=e(H[P]), and n_i=count of degree-i vertices in F. The degree-sum identity is

    Delta(P) := w(F)-4(n-4) = 24-p-2t_P-2e_P+2n_1+5n_0.       (1)

It suffices to show that some choice has Delta<=3. Indeed if N=3k+r, 0<=r<=2, then w(F)<=12(k-4)+4r+3<=12(k-4)+11. Proposition 2.1 and integrality give gamma(F)<=k-4, and adjoining the four local vertices proves the theorem.

## Complete finite representation

The checker overapproximates every genuine H, rather than assuming any extension of a local pattern is globally realizable.

1. Enumerate the terminal-terminal graph. Up to independent row/column permutations each 2-by-2 matrix has exactly six types: empty, one edge, a two-edge matching, a two-edge row-star, a two-edge column-star, or three edges. The row/column relabellings are independent because the two matrices use disjoint terminal groups. Exclude only the pair of empty matrices. These permutations preserve each terminal's cycle and colour and therefore the sixteen states.
2. On each side, represent every nonterminal neighbour of any terminal by its nonempty block of adjacent terminals in the opposite colour. A block has size at most three; singleton blocks may repeat, while each pair of terminals occurs in at most one block by C4-freeness. The block multiset has exactly the remaining degree of each terminal after terminal-terminal edges. Recursing over the 14 possible nonempty subsets of sizes 1,2,3 (one label order, multiplicities allowed exactly as above) enumerates all such multisets. There are 9,172 combined pairs of block patterns over the 35 matrix pairs.
3. Call the represented nonterminals inner vertices. Every possible edge between opposite-colour inner vertices is a Boolean/integer variable e, with value 0 or 1. Its endpoints each have capacity 3 minus their fixed terminal degree. Every nonterminal outside the represented vertices has no terminal neighbours. Represent each such outside vertex adjacent to at least two inner vertices by its pair/triple block of inner neighbours, using a Boolean/integer variable o. Duplicate blocks are forbidden by C4-freeness. Blocks containing a pair already sharing a fixed neighbour are impossible and omitted. Outside vertices with zero or one inner neighbour cannot contribute to n_1 or n_0 in (1), and cannot lie in P, so they need not be represented. For each inner vertex, the sum of incident e and o variables is at most its capacity. Unused capacity represents edges to outside vertices with only one inner neighbour.
4. For every pair of represented vertices on the same side, the number of common neighbours among represented vertices plus outside pair/triple blocks is at most one. A variable common neighbour contributes the Boolean conjunction of its two incident edges, encoded by an integer 0/1 ite expression. These are necessary constraints on every actual H; omitting further constraints on the unrepresented outside graph only enlarges the model set.

The fixed terminal/inner graph is rejected if it already contains a C4. The construction above preserves every edge among represented vertices and every outside vertex that can contribute to the last two terms of (1). In particular all sixteen P sets are determined by the fixed graph alone. For any actual H, setting e and o to their true incidence indicators satisfies all constraints.

## Exact expression for each state

For each state, p and t_P are fixed. The fixed edges in P contribute twice their count with minus sign in (1); every variable inner-inner edge with both endpoints in P contributes -2e. For each residual terminal v (original H-degree two), its fixed loss ell=|N_H(v) intersect P| gives penalty 0,2,5 for ell=0,1,2. For each residual inner vertex v (original H-degree three), its loss is its fixed terminal-neighbour loss plus the sum of variable e edges into P; its penalty is 0 for losses 0,1, 2 for loss 2, and 5 for loss 3. Each outside block of which exactly two or three vertices lie in P contributes 2o or 5o. These are precisely the contributions 2n_1+5n_0 in (1), including terminal degree deficits. All represented actual graphs therefore give the exact Delta value for each state.

To exclude every possible counterexample, impose Delta(P)>=4 simultaneously for all sixteen states. The checker uses exact QF_LIA SMT arithmetic; all edge/block variables are constrained to integers 0 or 1, and no real-number approximations occur.

## Sound inexpensive pruning

The checker first rejects a fixed graph with a C4. It also computes an upper bound on Delta for each state before constructing SMT. Ignore all negative contributions from inner-inner edges internal to P. Independently for each bipartition side of selected inner vertices, sum their capacities to obtain a stub budget B. Allocate these stubs to residual opposite-side inner vertices, allowing each such vertex any number j of additional losses between zero and the smaller of its capacity and the number of potentially adjacent selected inner vertices. A finite integer knapsack maximizes its exact penalty at cost j; it ignores conflicts and so is an upper bound.

Any outside vertex can lose at most two edges, since all selected inner vertices are neighbours of the two selected terminals and C4-freeness forbids two neighbours of one selected terminal at an outside vertex. An outside collision of two lost edges uses two selected stubs and yields penalty 2. If at least one eligible outside block intersects P twice, allow arbitrarily many such collisions subject only to the same stub budget; otherwise allow none. This is again a relaxation. Taking the maximum over stub allocations, then adding both side maxima and the fixed base, upper-bounds Delta. If any state's upper bound is below 4, the fixed pattern cannot be a counterexample.

The pruning permits unattainable allocations and never rejects a genuine counterexample. All patterns not eliminated by these two necessary tests are sent to the exact SMT solver. A SAT model would only be a local candidate, not an actual counterexample; UNKNOWN is a hard failure.

## Hosted certificate

- Script: [distance_three_boundary_smt_agent50.py](../sims/distance_three_boundary_smt_agent50.py), exact tested blob aef57cf255291ebcb4de8bef006ee97ea4e1cf17.
- Push-triggered test revision: 12dcd899fca0ba3fc58f03bb284c94b974c85a9d, branch ci/agent50.
- Workflow: .github/workflows/agent50-kostochka-boundary-skeleton.yml at that revision.
- Actions run: https://github.com/FlareZ123/sniper/actions/runs/50346407010, completed SUCCESS, all eight jobs checked via the read-only Actions log connector.

| Shard | Fixed C4 | State upper bound | SMT UNSAT | Total |
|---:|---:|---:|---:|---:|
| 0 | 68 | 1062 | 17 | 1147 |
| 1 | 70 | 1061 | 16 | 1147 |
| 2 | 55 | 1081 | 11 | 1147 |
| 3 | 77 | 1056 | 14 | 1147 |
| 4 | 74 | 1057 | 15 | 1146 |
| 5 | 73 | 1059 | 14 | 1146 |
| 6 | 50 | 1085 | 11 | 1146 |
| 7 | 69 | 1064 | 13 | 1146 |
| Total | 536 | 8525 | 111 | 9172 |

No SAT or UNKNOWN result occurred. Every actual H is represented, all pruned cases are impossible counterexamples, and the remaining 111 formulas are UNSAT. Hence some mixed state has Delta<=3, establishing the conditional theorem.

## Scope and next obligations

This is a computer-assisted theorem with a small exact finite case census and a transparent completeness argument; it is not Lean kernel-checked and the SMT UNSAT answers do not yet have a separate proof-certificate replay. Independent model/implementation review is required. The analytic proofs already cover distances four and at least five. The [touching-cycle companion](two-disjoint-c4-touching-smt-agent50.md) now treats distances one and two, including direct cycle edges and shared exterior terminals of degree one. The full Kostochka conjecture remains open and no original-problem result count changes.
