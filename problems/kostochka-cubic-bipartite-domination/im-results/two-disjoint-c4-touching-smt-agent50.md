# Exactly two vertex-disjoint C4s: closing distances one and two

**Status:** Conditional computer-assisted partial theorem. Exact hosted case census passed; independent model/implementation review is required. The underlying Cheng–Shen–Zhang Proposition 2.1 audit remains #6816. Together with the analytic distance-four and distance-five extensions and the computational distance-three theorem, this covers every possible distance between two vertex-disjoint 4-cycles.

## Theorem

Assume Proposition 2.1 of Cheng–Shen–Zhang, arXiv:2611.30512v1. Every finite simple cubic bipartite graph G with exactly two 4-cycles Q1,Q2, vertex-disjoint and at distance one or two, satisfies gamma(G)<=floor(N/3).

### Core and exterior

Delete the eight cycle vertices, obtaining a C4-free bipartite graph H, n=N-8. Each cycle vertex has exactly one edge outside its own cycle. Such an edge either joins the other cycle directly or goes to an exterior terminal. Direct inter-cycle edges form a matching between opposite colours. An exterior terminal is adjacent to at most one vertex of each cycle, since two neighbours on one cycle either violate bipartiteness or create a third C4. A terminal shared across cycles corresponds to a matching between unused cycle vertices of the same colour. A terminal incident with one or two cycle vertices has H-degree two or one, respectively. All other H vertices have degree three.

Label the four vertices of each square as two per colour; the square is K2,2 and independently swapping its two vertices in either colour is an automorphism. Enumerate every direct matching between the cycles using opposite-colour edges, then every shared-terminal matching on the remaining slots using same-colour pairs. Unmatched slots give singleton terminals. Canonicalize under the 16 independent within-colour swaps; keep exactly the cores with two C4s and at least one direct edge or shared pair. This produces 18 core types. Every actual graph of distance one or two induces one of them.

An H-edge between terminals attached to a common square would produce a third C4 (the corresponding square vertices have opposite colours and are adjacent). Thus all terminal-terminal edges connect opposite colours with disjoint attachment-cycle sets. Enumerate every subset of these possible edges subject to the known terminal degrees. Represent all other terminal neighbours as nonempty blocks of terminals of size at most three, exactly as in the distance-three certificate. Reject any fixed core-plus-exterior pattern already containing an additional C4. The enumeration deliberately need not ensure that an abstract pattern extends to a finite cubic graph; every actual graph is included.

### Local domination states

For each fixed pattern enumerate all subsets S of the cycle vertices and exterior terminals with 1<=s=|S|<=4 whose closed neighbourhood contains all eight cycle vertices. Let P=N_G[S] intersect H; all its vertices are already dominated by S. Because S contains only cycle vertices and terminals, P is completely determined by the fixed graph, including the terminal-neighbour blocks. Retain the cheapest S for each P. This includes but is not restricted to mixed states. There is always a state (choose two vertices per square).

For any such state, set F=H-P. Let D=sum_{v in H}(3-deg_H(v)), d_P=sum_{v in P}(3-deg_H(v)), p=|P|, e_P=e(H[P]), and n_i=count of degree-i vertices in F. D equals the number of edges from the two cycles to H. The degree sum gives

    sum_{v in F}(3-deg_F(v)) = D+3p-2d_P-2e_P.
    w(F) = 4n-p+D-2d_P-2e_P+2n_1+5n_0.

Consequently the excess over the desired weight 4(N-3s) is

    Delta(S) = D-32+12s-p-2d_P-2e_P+2n_1+5n_0.       (1)

If some state has Delta<=3, then for N=3k+r, 0<=r<=2, its residual weight is at most 12(k-s)+11. The unmarked bipartite C4-free case of Proposition 2.1 implies gamma(F)<=k-s by integrality. The set S together with a minimum dominating set of F dominates G, yielding gamma(G)<=k.

### Exact finite completion model

Use the same inner-edge and outer pair/triple-block variables, capacity constraints, and common-neighbour constraints as in the [distance-three certificate](two-disjoint-c4-distance-three-smt-agent50.md). The only changes are the core enumeration, the variable terminal degrees, and the general state list above. The outer vertices are precisely the nonterminals outside the terminal-neighbour sets. Those with at most one inner neighbour contribute no n_1 or n_0 penalty; those with two or three inner neighbours are represented by a 0/1 block. Every actual H maps into the finite constraint system by setting these indicators to their true values.

In (1), the terminal degree deficit d_P, fixed edge count and residual terminal penalties are fixed. In particular a terminal of H-degree one contributes 2 even when no edge is lost, and 5 if its sole edge is lost. For residual inner vertices (all originally cubic), count fixed neighbours in P and the selected variable edges into P; use penalty 0,0,2,5 for losses 0,1,2,3. A selected inner-inner edge contributes -2. An outer block contributes 2 or 5 when two or three of its neighbours lie in P. These expressions exactly equal (1) for actual graphs.

To prove existence of a successful state, require Delta>=4 for every enumerated state simultaneously. Fixed C4 patterns are impossible. The sound stub-budget upper bound of the distance-three checker generalizes directly: independently on each side, allow selected inner stubs to be used for residual inner penalties or outside collisions, ignoring conflicts and the negative internal-edge terms. Allow arbitrarily many pair collisions of cost two/profit two and triple collisions of cost three/profit five whenever a corresponding block is available. The integer knapsack maximizes a relaxation and therefore upper-bounds Delta; a state upper bound below four excludes the pattern. All survivors are sent to the exact QF_LIA SMT solver; SAT or UNKNOWN fails the run.

## Complete hosted census

- [touching_two_c4_boundary_smt_agent50.py](../sims/touching_two_c4_boundary_smt_agent50.py), exact tested blob 4dde757934ac469186ecdbf38f6a9b00ed3c1768.
- Imports the exact shared helpers from [distance_three_boundary_smt_agent50.py](../sims/distance_three_boundary_smt_agent50.py), blob aef57cf255291ebcb4de8bef006ee97ea4e1cf17.
- Push-triggered test head fea9e7a9d4a7ca81d92d52220cc5119afdfecb4d on ci/agent50.
- Actions run https://github.com/FlareZ123/sniper/actions/runs/50347613713, completed SUCCESS; all eight jobs' logs retrieved with the read-only Actions connector.
- 18 core types, 6,862 terminal/inner patterns. Counts per core index: 2337,138,2337,146,14,138,14,4,714,52,52,8,41,714,52,52,8,41.

| Shard | Fixed C4 | State upper bound | SMT UNSAT | Total |
|---:|---:|---:|---:|---:|
| 0 | 30 | 816 | 12 | 858 |
| 1 | 24 | 826 | 8 | 858 |
| 2 | 31 | 816 | 11 | 858 |
| 3 | 25 | 823 | 10 | 858 |
| 4 | 38 | 808 | 12 | 858 |
| 5 | 30 | 814 | 14 | 858 |
| 6 | 24 | 824 | 9 | 857 |
| 7 | 26 | 820 | 11 | 857 |
| Total | 228 | 6547 | 87 | 6862 |

All counterexample formulas were rejected or UNSAT, with no SAT/UNKNOWN outcomes. This proves the conditional finite boundary statement, hence the theorem, subject to independent review of the model, implementation and underlying external inequality.

## Combined conditional corollary

Every connected component of a finite simple cubic bipartite graph containing at most two 4-cycles satisfies the one-third domination bound, conditional on Proposition 2.1. With zero C4s use the external theorem; with one use the existing one-cycle reduction. If exactly two C4s meet, cubic degree forces a common edge; the exactly-two shared-edge theorem applies. If disjoint, use this theorem for distances 1–2, the finite boundary theorem for distance 3, the shared-neighbour argument for distance 4, and the parity argument for distance >=5. Sum the component bounds to handle disconnected graphs.

The full original conjecture still permits arbitrarily many C4s in a connected component. The result is a nontrivial restricted case, not an original-question solution-count increment. The 198 SMT UNSAT answers across the two finite computations have not been independently replayed or Lean kernel-checked; the shared-edge and analytic results have separate proof dependencies.
